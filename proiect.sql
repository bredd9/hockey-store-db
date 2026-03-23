drop table client;
drop table FIRMA_CURIERAT;
drop table COMANDA;
drop table FURNIZOR;
drop table Factura;
drop table categorie;
drop table produs;
drop table detalii_comanda;





CREATE TABLE CLIENT(
    id_client NUMBER(10) NOT NULL,
    email VARCHAR2(50) NOT NULL,
    parola VARCHAR2(50) NOT NULL, 
    nume VARCHAR2(50) NOT NULL,
    prenume VARCHAR2(70) NOT NULL,
    nr_tlf VARCHAR2(10) NOT NULL UNIQUE,
    judet VARCHAR2(30) NOT NULL,
    oras VARCHAR2(30) NOT NULL,
    cod_postal VARCHAR2(10) NOT NULL,
    strada VARCHAR2(50) NOT NULL,
    CONSTRAINT pk_client PRIMARY KEY (id_client),
    CONSTRAINT chk_parola CHECK (LENGTH(parola) >= 8 and REGEXP_LIKE(parola,'[!\_/*]'))
);

CREATE TABLE FIRMA_CURIERAT (
    id_firma_curierat NUMBER(10) NOT NULL,
    email_contact VARCHAR2(50) NOT NULL UNIQUE,
    nume_firma VARCHAR2(60) NOT NULL UNIQUE,
    CONSTRAINT pk_firma_curierat PRIMARY KEY (id_firma_curierat)
);

CREATE TABLE COMANDA (
    id_comanda NUMBER(10) NOT NULL,
    id_client NUMBER(10) NOT NULL,
    id_firma_curierat NUMBER(10) NOT NULL,
    AWB NUMBER(10) UNIQUE,
    data_plasarii TIMESTAMP NOT NULL,
    CONSTRAINT pk_comanda PRIMARY KEY (id_comanda),
    CONSTRAINT fk_comanda_client FOREIGN KEY (id_client) REFERENCES CLIENT(id_client) ON DELETE CASCADE,
    CONSTRAINT fk_comanda_firma_curierat FOREIGN KEY (id_firma_curierat) REFERENCES FIRMA_CURIERAT(id_firma_curierat) ON DELETE CASCADE
);

CREATE TABLE FURNIZOR (
    id_furnizor NUMBER(10) NOT NULL,
    email_contact VARCHAR2(50) NOT NULL,
    nume_furnizor VARCHAR2(50) NOT NULL UNIQUE,
    CONSTRAINT pk_furnizor PRIMARY KEY (id_furnizor)
);

CREATE TABLE FACTURA (
    id_factura NUMBER (10) NOT NULL,
    id_comanda NUMBER (10) NOT NULL,
    metoda_plata VARCHAR2 (15) NOT NULL,
    CONSTRAINT pk_factura PRIMARY KEY (id_factura),
    CONSTRAINT fk_factura_comanda FOREIGN KEY (id_comanda) REFERENCES COMANDA(id_comanda) ON DELETE CASCADE
);

CREATE TABLE CATEGORIE (
    id_categorie NUMBER(5) NOT NULL,
    nume_categorie VARCHAR2(40) NOT NULL UNIQUE,
    CONSTRAINT pk_categorie PRIMARY KEY (id_categorie)
);

CREATE TABLE PRODUS (
    id_produs NUMBER(10) NOT NULL,
    id_furnizor NUMBER(10)  NOT NULL,
    id_categorie NUMBER(5),
    nume_produs VARCHAR2(50) NOT NULL,
    CONSTRAINT pk_produs PRIMARY KEY (id_produs),
    CONSTRAINT fk_produs_furnizor FOREIGN KEY (id_furnizor) REFERENCES FURNIZOR(id_furnizor) ON DELETE CASCADE,
    CONSTRAINT fk_produs_categorie FOREIGN KEY (id_categorie) REFERENCES CATEGORIE(id_categorie) ON DELETE SET NULL
);

CREATE TABLE DETALII_COMANDA (
    id_comanda NUMBER(10) NOT NULL,
    id_produs NUMBER(10) NOT NULL,
    comandat NUMBER(4) NOT NULL,
    CONSTRAINT chk_comandat CHECK (comandat > 0),
    CONSTRAINT pk_detalii_comanda PRIMARY KEY (id_comanda,id_produs),
    CONSTRAINT fk_detalii_comanda_comanda FOREIGN KEY (id_comanda) REFERENCES COMANDA(id_comanda) ON DELETE CASCADE,
    CONSTRAINT fk_detalii_comanda_produs  FOREIGN KEY (id_produs) REFERENCES PRODUS(id_produs)  ON DELETE CASCADE
);


INSERT ALL

 
INTO CLIENT VALUES (1, 'popescu.maria@gmail.com', 'Parola!123', 'Popescu', 'Maria', '0721123456', 'Cluj', 'Cluj-Napoca', '400000', 'Strada Primaverii Nr 10')
INTO CLIENT VALUES (2, 'ionescu.ion@yahoo.ro', 'ion_Parola1', 'Ionescu', 'Ion', '0722234567', 'Bucuresti', 'Bucuresti', '010101', 'Strada Libertatii Nr 15')
INTO CLIENT VALUES (3, 'marinescu.elena@gmail.com', 'Elena*2023', 'Marinescu', 'Elena', '0723345678', 'Timis', 'Timisoara', '300001', 'Strada Mihai Eminescu Nr 25')
INTO CLIENT VALUES (4, 'dobre.andrei@yahoo.com', 'dobre/1234', 'Dobre', 'Andrei', '0724456789', 'Iasi', 'Iasi', '700000', 'Strada Stefan cel Mare Nr 7')
INTO CLIENT VALUES (5, 'vasile.cristina@gmail.com', 'Cristina_!12', 'Vasile', 'Cristina', '0725567890', 'Brasov', 'Brasov', '500001', 'Strada Republicii Nr 18')
INTO CLIENT VALUES (6, 'radu.mihai@yahoo.ro', 'Mihai*2024', 'Radu', 'Mihai', '0726678901', 'Constanta', 'Constanta', '900100', 'Strada Marinarilor Nr 5')
INTO CLIENT VALUES (7, 'stanciu.alina@gmail.com', 'Alina_parola', 'Stanciu', 'Alina', '0727789012', 'Prahova', 'Ploiesti', '100100', 'Strada Zorilor Nr 22')
INTO CLIENT VALUES (8, 'diaconu.george@yahoo.com', 'george!pass', 'Diaconu', 'George', '0728890123', 'Bacau', 'Bacau', '600300', 'Strada Aviatorilor Nr 11')
INTO CLIENT VALUES (9, 'oprescu.monica@gmail.ro', 'monica_123!', 'Oprescu', 'Monica', '0729901234', 'Sibiu', 'Sibiu', '550000', 'Strada Victoriei Nr 33')
INTO CLIENT VALUES (10, 'matei.alex@yahoo.com', 'alex/Pass1', 'Matei', 'Alex', '0731012345', 'Arad', 'Arad', '310000', 'Strada Mihai Viteazul Nr 40')
INTO CLIENT VALUES (11, 'petrescu.livia@gmail.com', 'livia*12_3', 'Petrescu', 'Livia', '0732123456', 'Dolj', 'Craiova', '200200', 'Strada Unirii Nr 9')
INTO CLIENT VALUES (12, 'voinea.daniel@yahoo.ro', 'Daniel_2023!', 'Voinea', 'Daniel', '0733234567', 'Galati', 'Galati', '800300', 'Strada Traian Nr 20')
INTO CLIENT VALUES (13, 'neagu.andreea@gmail.com', 'andreea!pass', 'Neagu', 'Andreea', '0734345678', 'Bihor', 'Oradea', '410000', 'Strada Crisului Nr 13')
INTO CLIENT VALUES (14, 'luca.diana@yahoo.com', 'Diana_/pass', 'Luca', 'Diana', '0735456789', 'Suceava', 'Suceava', '720000', 'Strada Independentei Nr 6')
INTO CLIENT VALUES (15, 'marin.florin@gmail.ro', 'Florin*_par', 'Marin', 'Florin', '0736567890', 'Buzau', 'Buzau', '120000', 'Strada Soarelui Nr 19')
INTO CLIENT VALUES (16, 'grigore.ana@yahoo.com', 'ana/123456', 'Grigore', 'Ana', '0737678901', 'Vrancea', 'Focsani', '620000', 'Strada Eroilor Nr 2')
INTO CLIENT VALUES (17, 'popa.victor@gmail.com', 'Victor*2024', 'Popa', 'Victor', '0738789012', 'Alba', 'Alba Iulia', '510000', 'Strada Cetatii Nr 45')
INTO CLIENT VALUES (18, 'stoica.larisa@yahoo.ro', 'Larisa_pass!', 'Stoica', 'Larisa', '0739890123', 'Valcea', 'Ramnicu Valcea', '240000', 'Strada Oltului Nr 30')
INTO CLIENT VALUES (19, 'danciu.georgiana@gmail.ro', 'Georgiana*_', 'Danciu', 'Georgiana', '0740012345', 'Maramures', 'Baia Mare', '430000', 'Strada Bradului Nr 21')
INTO CLIENT VALUES (20, 'alexa.sebastian@yahoo.com', 'Sebastian/12!', 'Alexa', 'Sebastian', '0741123456', 'Neamt', 'Piatra Neamt', '610000', 'Strada Garii Nr 17')
INTO CLIENT VALUES (21, 'ungureanu.ana@gmail.com', 'Ana_pass/12', 'Ungureanu', 'Ana', '0742234567', 'Satu Mare', 'Satu Mare', '440000', 'Strada Codrului Nr 23')
INTO CLIENT VALUES (22, 'ivan.george@yahoo.ro', 'George!1234', 'Ivan', 'George', '0743345678', 'Harghita', 'Miercurea Ciuc', '530000', 'Strada Carpati Nr 27')
INTO CLIENT VALUES (23, 'petcu.irina@gmail.ro', 'Irina_2024!', 'Petcu', 'Irina', '0744456789', 'Covasna', 'Sfantu Gheorghe', '520000', 'Strada Primaverii Nr 35')
INTO CLIENT VALUES (24, 'moraru.mihnea@yahoo.com', 'mihnea*par1', 'Moraru', 'Mihnea', '0745567890', 'Ilfov', 'Voluntari', '077190', 'Strada Vulturilor Nr 3')
INTO CLIENT VALUES (25, 'stefanescu.claudia@gmail.com', 'Claudia!12_', 'Stefanescu', 'Claudia', '0746678901', 'Caras-Severin', 'Resita', '320000', 'Strada Castanilor Nr 8')

SELECT * FROM dual;


INSERT ALL

INTO FIRMA_CURIERAT VALUES (1000, 'contact@fancurier.ro', 'Fan Curier')
INTO FIRMA_CURIERAT VALUES (1001, 'contact@dhl.ro', 'DHL')
INTO FIRMA_CURIERAT VALUES (1002, 'contact@cargus.ro', 'Cargus')
INTO FIRMA_CURIERAT VALUES (1003, 'contact@sameday.ro', 'Sameday')
INTO FIRMA_CURIERAT VALUES (1004, 'contact@nemoexpress.ro', 'Nemo Express')

SELECT * FROM dual;


INSERT ALL

INTO COMANDA VALUES (1050, 1, 1000, 1928347562, TO_TIMESTAMP('2024-03-07 21:15:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1051, 5, 1002, 3849201756, TO_TIMESTAMP('2024-02-14 18:30:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1052, 22, 1004, 8593021746, TO_TIMESTAMP('2024-01-12 11:45:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1053, 8, 1001, 3948175026, TO_TIMESTAMP('2024-04-25 15:20:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1054, 4, 1003, 5723901486, TO_TIMESTAMP('2024-05-18 09:50:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1055, 2, 1000, 1203948576, TO_TIMESTAMP('2024-06-10 20:10:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1056, 15, 1002, 6728491357, TO_TIMESTAMP('2024-07-14 14:30:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1057, 9, 1004, 8192735406, TO_TIMESTAMP('2024-08-23 16:45:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1058, 6, 1001, 4839205716, TO_TIMESTAMP('2024-09-19 08:15:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1059, 20, 1003, 2948175306, TO_TIMESTAMP('2024-10-07 12:50:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1060, 2, 1000, 5729401386, TO_TIMESTAMP('2024-11-01 17:00:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1061, 14, 1002, 3948205716, TO_TIMESTAMP('2024-11-15 22:30:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1062, 11, 1004, 1829304756, TO_TIMESTAMP('2024-12-12 07:10:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1063, 18, 1001, 2938471056, TO_TIMESTAMP('2024-01-09 10:25:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1064, 14, 1003, 5819302476, TO_TIMESTAMP('2024-02-21 19:40:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1065, 10, 1000, 4958172036, TO_TIMESTAMP('2024-03-29 13:15:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1066, 10, 1002, 3849271506, TO_TIMESTAMP('2024-04-11 18:20:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1067, 19, 1004, 8471923056, TO_TIMESTAMP('2024-05-03 23:10:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1068, 21, 1001, 7502839146, TO_TIMESTAMP('2024-06-17 09:55:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1069, 25, 1003, 6849201573, TO_TIMESTAMP('2024-07-08 11:35:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1070, 17, 1000, 2938471025, TO_TIMESTAMP('2024-08-28 20:45:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1071, 16, 1002, 7203945816, TO_TIMESTAMP('2024-09-30 06:25:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1072, 14, 1004, 9482713056, TO_TIMESTAMP('2024-10-22 14:50:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1073, 24, 1001, 4920381576, TO_TIMESTAMP('2024-11-14 19:20:00', 'YYYY-MM-DD HH24:MI:SS'))
INTO COMANDA VALUES (1074, 22, 1003, 3849205716, TO_TIMESTAMP('2024-12-25 08:00:00', 'YYYY-MM-DD HH24:MI:SS'))
    
SELECT * FROM DUAL;


INSERT ALL

INTO FACTURA VALUES (105010, 1050, 'card')
INTO FACTURA VALUES (105110, 1051, 'card')
INTO FACTURA VALUES (105210, 1052, 'cash')
INTO FACTURA VALUES (105310, 1053, 'card')
INTO FACTURA VALUES (105410, 1054, 'cash')
INTO FACTURA VALUES (105510, 1055, 'cash')
INTO FACTURA VALUES (105610, 1056, 'cash')
INTO FACTURA VALUES (105710, 1057, 'cash')
INTO FACTURA VALUES (105810, 1058, 'cash')
INTO FACTURA VALUES (105910, 1059, 'card')
INTO FACTURA VALUES (106010, 1060, 'cash')
INTO FACTURA VALUES (106110, 1061, 'card')
INTO FACTURA VALUES (106210, 1062, 'cash')
INTO FACTURA VALUES (106310, 1063, 'cash')
INTO FACTURA VALUES (106410, 1064, 'cash')
INTO FACTURA VALUES (106510, 1065, 'cash')
INTO FACTURA VALUES (106610, 1066, 'cash')
INTO FACTURA VALUES (106710, 1067, 'card')
INTO FACTURA VALUES (106810, 1068, 'cash')
INTO FACTURA VALUES (106910, 1069, 'card')
INTO FACTURA VALUES (107010, 1070, 'cash')
INTO FACTURA VALUES (107110, 1071, 'card')
INTO FACTURA VALUES (107210, 1072, 'cash')
INTO FACTURA VALUES (107310, 1073, 'card')
INTO FACTURA VALUES (107410, 1074, 'card')
    
SELECT * FROM DUAL;


INSERT ALL

INTO FURNIZOR VALUES (900, 'contact@bauer.com', 'Bauer')
INTO FURNIZOR VALUES (901, 'contact@ccm.com', 'CCM')
INTO FURNIZOR VALUES (902, 'contact@warrior.com', 'Warrior')
INTO FURNIZOR VALUES (903, 'contact@reebok.com', 'Reebok')
INTO FURNIZOR VALUES (904, 'contact@hockeyshot.com', 'HockeyShot')
INTO FURNIZOR VALUES (905, 'contact@skatemaster.com', 'SkateMaster')
INTO FURNIZOR VALUES (906, 'contact@puckpower.com', 'PuckPower')
INTO FURNIZOR VALUES (907, 'contact@stickforce.com', 'StickForce')
INTO FURNIZOR VALUES (908, 'contact@goalieshield.com', 'GoalieShield')
INTO FURNIZOR VALUES (909, 'contact@frozenblades.com', 'FrozenBlades')
    
SELECT * FROM DUAL;



INSERT ALL

INTO CATEGORIE VALUES (800, 'Crose')
INTO CATEGORIE VALUES (801, 'Patine')
INTO CATEGORIE VALUES (802, 'Mingi și pucuri')
INTO CATEGORIE VALUES (803, 'Casti')
INTO CATEGORIE VALUES (804, 'Manusi')
INTO CATEGORIE VALUES (805, 'Protectii')
INTO CATEGORIE VALUES (806, 'Plase si porti de hockey')
INTO CATEGORIE VALUES (807, 'Geamantane si genti')
INTO CATEGORIE VALUES (808, 'Echipamente de portar')
INTO CATEGORIE VALUES (809, 'Accesorii diverse')
    
SELECT * FROM DUAL;


INSERT ALL

INTO PRODUS VALUES (500, 900, 800, 'Bat Bauer Vapor Hyperlite')
INTO PRODUS VALUES (501, 901, 800, 'Bat CCM Ribcor 80K')
INTO PRODUS VALUES (502, 902, 800, 'Bat Warrior Alpha LX Pro')
INTO PRODUS VALUES (503, 903, 801, 'Patine Reebok 20K')
INTO PRODUS VALUES (504, 904, 801, 'Patine Bauer Supreme Ultrasonic')
INTO PRODUS VALUES (505, 905, 802, 'Puc Warrior Pro')
INTO PRODUS VALUES (506, 906, 802, 'Puc Reebok Z-Bubble')
INTO PRODUS VALUES (507, 907, 803, 'Casti CCM FitLite 3DS')
INTO PRODUS VALUES (508, 908, 803, 'Casti Bauer Re-Akt 150')
INTO PRODUS VALUES (509, 909, 804, 'Manusi Warrior Alpha DX Pro')
INTO PRODUS VALUES (510, 900, 800, 'Bat Bauer Nexus 2N Pro')
INTO PRODUS VALUES (511, 901, 801, 'Patine CCM Super Tacks 9370')
INTO PRODUS VALUES (512, 902, 804, 'Manusi Reebok 9K')
INTO PRODUS VALUES (513, 903, 802, 'Puc Bauer Ice')
INTO PRODUS VALUES (514, 904, 803, 'Casti CCM FitLite 60')
INTO PRODUS VALUES (515, 905, 801, 'Patine Bauer Vapor X2.9')
INTO PRODUS VALUES (516, 906, 804, 'Manusi CCM Ribcor 70K')
INTO PRODUS VALUES (517, 907, 800, 'Bat Bauer Vapor X800')
INTO PRODUS VALUES (518, 908, 802, 'Puc Bauer Pro')
INTO PRODUS VALUES (519, 909, 803, 'Casti Warrior Alpha')
INTO PRODUS VALUES (520, 900, 801, 'Patine Reebok 16K')
INTO PRODUS VALUES (521, 901, 800, 'Bat CCM Super Tacks 9350')
INTO PRODUS VALUES (522, 902, 804, 'Manusi Warrior Dynasty AX1')
INTO PRODUS VALUES (523, 903, 802, 'Puc CCM Official')
INTO PRODUS VALUES (524, 904, 803, 'Casti Reebok 11K')
INTO PRODUS VALUES (525, 905, 800, 'Bat Warrior Alpha QX')
INTO PRODUS VALUES (526, 906, 806, 'Geamantan Bauer Elite')
INTO PRODUS VALUES (527, 907, 805, 'Echipament Portar CCM Extreme Flex E5.9')
INTO PRODUS VALUES (528, 908, 806, 'Geamantan CCM Super Tacks')
INTO PRODUS VALUES (529, 909, 805, 'Echipament Portar Bauer Vapor X2.9')
INTO PRODUS VALUES (530, 900, 807, 'Manusi Portar CCM Premier')
INTO PRODUS VALUES (531, 901, 807, 'Manusi Portar Bauer Prodigy')
INTO PRODUS VALUES (532, 902, 807, 'Manusi Portar Warrior Ritual GT')
INTO PRODUS VALUES (533, 903, 806, 'Geamantan Reebok 20K')
INTO PRODUS VALUES (534, 904, 805, 'Manusi Portar Reebok Premier 20K')
INTO PRODUS VALUES (535, 905, 808, 'Jambiere Portar CCM Extreme Flex')
INTO PRODUS VALUES (536, 906, 808, 'Jambiere Portar Bauer Vapor X2.7')
INTO PRODUS VALUES (537, 907, 806, 'Geamantan Warrior Alpha')
INTO PRODUS VALUES (538, 908, 805, 'Echipament Portar CCM Premier Pro')
INTO PRODUS VALUES (539, 909, 808, 'Jambiere Portar Warrior Ritual X')
    
SELECT * FROM DUAL;

INSERT ALL

INTO DETALII_COMANDA VALUES (1050, 500, 4)
INTO DETALII_COMANDA VALUES (1050, 501, 6)
INTO DETALII_COMANDA VALUES (1051, 502, 3)
INTO DETALII_COMANDA VALUES (1051, 503, 5)
INTO DETALII_COMANDA VALUES (1052, 504, 7)
INTO DETALII_COMANDA VALUES (1052, 505, 2)
INTO DETALII_COMANDA VALUES (1053, 506, 10)
INTO DETALII_COMANDA VALUES (1053, 507, 1)
INTO DETALII_COMANDA VALUES (1054, 508, 8)
INTO DETALII_COMANDA VALUES (1054, 509, 3)
INTO DETALII_COMANDA VALUES (1055, 510, 4)
INTO DETALII_COMANDA VALUES (1055, 511, 2)
INTO DETALII_COMANDA VALUES (1056, 512, 6)
INTO DETALII_COMANDA VALUES (1056, 513, 5)
INTO DETALII_COMANDA VALUES (1057, 514, 8)
INTO DETALII_COMANDA VALUES (1057, 515, 7)
INTO DETALII_COMANDA VALUES (1058, 516, 4)
INTO DETALII_COMANDA VALUES (1058, 517, 9)
INTO DETALII_COMANDA VALUES (1059, 518, 6)
INTO DETALII_COMANDA VALUES (1059, 519, 2)
INTO DETALII_COMANDA VALUES (1060, 521, 8)
INTO DETALII_COMANDA VALUES (1061, 522, 5)
INTO DETALII_COMANDA VALUES (1061, 523, 7)
INTO DETALII_COMANDA VALUES (1062, 524, 9)
INTO DETALII_COMANDA VALUES (1062, 525, 4)
INTO DETALII_COMANDA VALUES (1063, 526, 2)
INTO DETALII_COMANDA VALUES (1063, 527, 6)
INTO DETALII_COMANDA VALUES (1064, 528, 1)
INTO DETALII_COMANDA VALUES (1064, 529, 7)
INTO DETALII_COMANDA VALUES (1065, 530, 3)
INTO DETALII_COMANDA VALUES (1065, 531, 5)
INTO DETALII_COMANDA VALUES (1066, 532, 8)
INTO DETALII_COMANDA VALUES (1066, 533, 9)
INTO DETALII_COMANDA VALUES (1067, 534, 2)
INTO DETALII_COMANDA VALUES (1067, 535, 6)
INTO DETALII_COMANDA VALUES (1068, 536, 4)
INTO DETALII_COMANDA VALUES (1068, 500, 7)
INTO DETALII_COMANDA VALUES (1069, 501, 3)
INTO DETALII_COMANDA VALUES (1069, 502, 9)
INTO DETALII_COMANDA VALUES (1070, 503, 5)
INTO DETALII_COMANDA VALUES (1070, 504, 6)
INTO DETALII_COMANDA VALUES (1071, 505, 8)
INTO DETALII_COMANDA VALUES (1071, 506, 1)
INTO DETALII_COMANDA VALUES (1072, 507, 4)
INTO DETALII_COMANDA VALUES (1072, 508, 7)
INTO DETALII_COMANDA VALUES (1073, 509, 2)
INTO DETALII_COMANDA VALUES (1073, 510, 6)
INTO DETALII_COMANDA VALUES (1074, 511, 9)
INTO DETALII_COMANDA VALUES (1074, 512, 3)
    
SELECT * FROM DUAL;



INSERT ALL 

INTO CLIENT VALUES (99,'test@gmail.com', 'ParolaTest!',' Test', 'test', '0711111111','Bucuresti','Bucuresti','111111','Strada Unirii Nr 1')

select * from DUAL;

commit;

select * from client



SELECT c.nume, c.prenume FROM CLIENT c
    JOIN COMANDA co ON c.id_client = co.id_client
    JOIN DETALII_COMANDA dc ON co.id_comanda = dc.id_comanda
    JOIN FACTURA f ON co.id_comanda = f.id_comanda
    WHERE f.metoda_plata = 'card'
    GROUP BY c.nume, c.prenume
HAVING COUNT(dc.id_produs) > 1;


CREATE VIEW VIZUALIZARE_COMPUSA AS
SELECT c.id_client, c.nume, c.prenume, co.id_comanda, co.data_plasarii
FROM CLIENT c
JOIN COMANDA co ON c.id_client = co.id_client
WITH CHECK OPTION;


CREATE VIEW VIZUALIZARE_COMPLEXA AS
SELECT c.id_client, c.nume || ' ' || c.prenume AS nume_complet, COUNT(co.id_comanda) AS numar_comenzi, f.metoda_plata
FROM CLIENT c
JOIN COMANDA co ON c.id_client = co.id_client
JOIN FACTURA f ON co.id_comanda = f.id_comanda
GROUP BY c.id_client, c.nume, c.prenume, f.metoda_plata;



