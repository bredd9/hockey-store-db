from flask import Flask, render_template, request, redirect, url_for

import oracledb

app = Flask(__name__)

def get_db_connection():
    connection = oracledb.connect(user='hr', password='hr', dsn='localhost:1521/xepdb1')
    return connection

@app.context_processor
def utility_processor():
    return dict(zip=zip)

@app.route('/')
def index():
    return render_template('index.html')

# Cerinta AB
@app.route('/cerintaAB', methods=['GET', 'POST'])
def cerintaAB():
    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute("SELECT table_name FROM user_tables")
    tables = [table[0] for table in cursor.fetchall()]

    selected_table = None
    sorted_data = None
    columns = []

    if request.method == 'POST':
        action = request.form.get('action')
        selected_table = request.form.get('table')

        if selected_table:
            cursor.execute(f"SELECT column_name FROM user_tab_columns WHERE table_name = '{selected_table}'")
            columns = [column[0] for column in cursor.fetchall()]

        if action == 'load' and selected_table:
            cursor.execute(f"SELECT * FROM {selected_table}")
            sorted_data = cursor.fetchall()

        elif action == 'sort' and selected_table:
            sort_column = request.form.get('column')
            if sort_column:
                query = f"SELECT * FROM {selected_table} ORDER BY {sort_column}"
                cursor.execute(query)
                sorted_data = cursor.fetchall()

        cursor.close()
        connection.close()
        return render_template('cerintaAB.html', tables=tables, selected_table=selected_table, columns=columns, sorted_data=sorted_data)

    cursor.close()
    connection.close()
    return render_template('cerintaAB.html', tables=tables)

# Editare linie
@app.route('/cerintaAB/edit/<string:table>/<int:row_id>', methods=['GET', 'POST'])
def edit_row(table, row_id):
    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute(f"SELECT column_name FROM user_tab_columns WHERE table_name = UPPER(:1)", [table])
    columns = [col[0] for col in cursor.fetchall()]

    cursor.execute(f"SELECT * FROM {table} WHERE ROWID = (SELECT ROWID FROM {table} WHERE {columns[0]} = :1)", [row_id])
    row = cursor.fetchone()

    if request.method == 'POST':
        update_query = f"UPDATE {table} SET " + ", ".join([f"{col} = :{i + 1}" for i, col in enumerate(columns[1:])]) + f" WHERE {columns[0]} = :{len(columns)}"
        values = [request.form[col] for col in columns[1:]] + [row_id]

        try:
            cursor.execute(update_query, values)
            connection.commit()
        except Exception as e:
            print(f"Eroare la actualizare: {e}")
        finally:
            cursor.close()
            connection.close()

        return redirect(url_for('cerintaAB'))

    return render_template('edit_row.html', table=table, columns=columns, row=row)

# Stergere
@app.route('/delete_row/<table>/<row_id>', methods=['POST'])
def delete_row(table, row_id):
    if not table or not row_id:
        return "Invalid request parameters", 400

    try:
        connection = get_db_connection()
        cursor = connection.cursor()

        cursor.execute(f"SELECT column_name FROM all_tab_columns WHERE table_name = :table_name AND column_id = 1", table_name=table.upper())
        primary_key_column = cursor.fetchone()[0]

        query = f"DELETE FROM {table} WHERE {primary_key_column} = :row_id"
        cursor.execute(query, row_id=row_id)

        connection.commit()
        return redirect(url_for('index'))
    except Exception as e:
        return f"Error: {str(e)}", 500
    finally:
        cursor.close()
        connection.close()

# Cerinta C
@app.route('/cerintaC', methods=['GET', 'POST'])
def cerintaC():
    connection = get_db_connection()
    cursor = connection.cursor()

    results = []
    if request.method == 'POST':
        query = """
SELECT c.nume, c.prenume
FROM CLIENT c
JOIN COMANDA co ON c.id_client = co.id_client
JOIN DETALII_COMANDA dc ON co.id_comanda = dc.id_comanda
JOIN FACTURA f ON co.id_comanda = f.id_comanda
WHERE f.metoda_plata = 'card'
GROUP BY c.nume, c.prenume
HAVING COUNT(dc.id_produs) > 1
"""
        try:
            cursor.execute(query)
            results = cursor.fetchall()
        except Exception as e:
            print(f"Eroare la executarea interogarii: {e}")

    cursor.close()
    connection.close()
    return render_template('cerintaC.html', results=results)

# Cerinta D
@app.route('/cerintaD', methods=['GET', 'POST'])
def cerintaD():
    connection = get_db_connection()
    cursor = connection.cursor()

    results = []
    if request.method == 'POST':
        query = """
        SELECT f.metoda_plata, COUNT(co.id_comanda) AS numar_comenzi
        FROM FACTURA f
        JOIN COMANDA co ON f.id_comanda = co.id_comanda
        GROUP BY f.metoda_plata
        HAVING COUNT(co.id_comanda) > 1
        """
        try:
            cursor.execute(query)
            results = cursor.fetchall()
            print(f"Rezultate query cerintaD: {results}")
        except Exception as e:
            print(f"Eroare la executarea interogarii: {e}")

    cursor.close()
    connection.close()
    return render_template('cerintaD.html', results=results)

# Cerinta E
@app.route('/cerintaE', methods=['GET', 'POST'])
def cerintaE():
    connection = get_db_connection()
    cursor = connection.cursor()

    clients = []
    orders = []
    message = ""

    if request.method == 'POST':
        client_id = request.form.get('client_id')
        if client_id:
            try:
                cursor.execute("DELETE FROM CLIENT WHERE id_client = :id_client", {'id_client': client_id})
                connection.commit()
                message = f"Clientul cu ID {client_id} si comenzile sale asociate au fost sterse!"
            except Exception as e:
                message = f"Eroare la stergerea clientului: {e}"

    cursor.execute("SELECT id_client, nume, prenume FROM CLIENT")
    clients = cursor.fetchall()

    cursor.execute("""
    SELECT co.id_comanda, c.nume || ' ' || c.prenume AS client, co.data_plasarii
    FROM COMANDA co
    JOIN CLIENT c ON co.id_client = c.id_client
    """)
    orders = cursor.fetchall()

    cursor.close()
    connection.close()
    return render_template('cerintaE.html', clients=clients, orders=orders, message=message)

# Cerinta F
@app.route('/cerintaF', methods=['GET', 'POST'])
def cerintaF():
    connection = get_db_connection()
    cursor = connection.cursor()

    vizualizare_compusa = []
    vizualizare_complexa = []
    message = ""

    if request.method == 'POST':
        action = request.form.get('action')
        if action == 'delete':
            id_comanda = request.form.get('id_comanda')
            if id_comanda:
                try:
                    cursor.execute("""
                        DELETE FROM VIZUALIZARE_COMPUSA WHERE id_comanda = :id_comanda
                    """, {'id_comanda': id_comanda})
                    connection.commit()
                    message = f"Comanda cu ID {id_comanda} a fost ștearsă cu succes!"
                except Exception as e:
                    message = f"Eroare la ștergerea comenzii: {e}"

    cursor.execute("SELECT * FROM VIZUALIZARE_COMPUSA")
    vizualizare_compusa = cursor.fetchall()

    cursor.execute("SELECT * FROM VIZUALIZARE_COMPLEXA")
    vizualizare_complexa = cursor.fetchall()

    cursor.close()
    connection.close()
    return render_template('cerintaF.html', vizualizare_compusa=vizualizare_compusa, vizualizare_complexa=vizualizare_complexa, message=message)

if __name__ == '__main__':
    app.run(debug=True)
