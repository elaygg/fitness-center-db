-- Remove conflicting tables
DROP TABLE IF EXISTS clenstvi CASCADE;
DROP TABLE IF EXISTS fitcentrum CASCADE;
DROP TABLE IF EXISTS klient CASCADE;
DROP TABLE IF EXISTS mistnost CASCADE;
DROP TABLE IF EXISTS oznameni CASCADE;
DROP TABLE IF EXISTS recenze CASCADE;
DROP TABLE IF EXISTS rezervace CASCADE;
DROP TABLE IF EXISTS trener CASCADE;
DROP TABLE IF EXISTS trenink CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
-- End of removing

CREATE TABLE clenstvi (
    id_clenstvi SERIAL NOT NULL,
    nazev VARCHAR(256) NOT NULL,
    popis_vyhod VARCHAR(256) NOT NULL,
    cena INTEGER NOT NULL,
    platnost INTEGER NOT NULL
);
ALTER TABLE clenstvi ADD CONSTRAINT pk_clenstvi PRIMARY KEY (id_clenstvi);

CREATE TABLE fitcentrum (
    id_fitcentrum SERIAL NOT NULL,
    nazev VARCHAR(256) NOT NULL,
    pocet_treneru INTEGER NOT NULL,
    pocet_vybaveni INTEGER NOT NULL
);
ALTER TABLE fitcentrum ADD CONSTRAINT pk_fitcentrum PRIMARY KEY (id_fitcentrum);

CREATE TABLE klient (
    id_klient SERIAL NOT NULL,
    id_fitcentrum INTEGER NOT NULL,
    id_clenstvi INTEGER NOT NULL,
    vek INTEGER NOT NULL,
    pohlavi VARCHAR(256) NOT NULL,
    jmeno VARCHAR(256) NOT NULL,
    pocet_navstev INTEGER NOT NULL
);
ALTER TABLE klient ADD CONSTRAINT pk_klient PRIMARY KEY (id_klient);

CREATE TABLE mistnost (
    id_mistnost SERIAL NOT NULL,
    nazev VARCHAR(256) NOT NULL,
    stav VARCHAR(256) NOT NULL
);
ALTER TABLE mistnost ADD CONSTRAINT pk_mistnost PRIMARY KEY (id_mistnost);

CREATE TABLE oznameni (
    id_oznameni SERIAL NOT NULL,
    id_klient INTEGER NOT NULL,
    id_trener INTEGER NOT NULL,
    obsah VARCHAR(256) NOT NULL,
    typ VARCHAR(256) NOT NULL,
    datum VARCHAR(256) NOT NULL
);
ALTER TABLE oznameni ADD CONSTRAINT pk_oznameni PRIMARY KEY (id_oznameni);

CREATE TABLE recenze (
    id_recenze SERIAL NOT NULL,
    id_klient INTEGER NOT NULL,
    id_trener INTEGER NOT NULL,
    datum VARCHAR(256) NOT NULL,
    hodnoceni INTEGER NOT NULL,
    obsah VARCHAR(256) NOT NULL
);
ALTER TABLE recenze ADD CONSTRAINT pk_recenze PRIMARY KEY (id_recenze);

CREATE TABLE rezervace (
    id_rezervace SERIAL NOT NULL,
    id_klient INTEGER NOT NULL,
    id_trenink INTEGER NOT NULL,
    stav VARCHAR(256) NOT NULL
);
ALTER TABLE rezervace ADD CONSTRAINT pk_rezervace PRIMARY KEY (id_rezervace);

CREATE TABLE trener (
    id_trener SERIAL NOT NULL,
    id_fitcentrum INTEGER NOT NULL,
    jmeno VARCHAR(256) NOT NULL,
    pohlavi VARCHAR(256) NOT NULL,
    plat INTEGER NOT NULL,
    odpracovane_roky INTEGER NOT NULL,
    specializace VARCHAR(256) NOT NULL
);
ALTER TABLE trener ADD CONSTRAINT pk_trener PRIMARY KEY (id_trener);

CREATE TABLE trenink (
    id_trenink SERIAL NOT NULL,
    id_mistnost INTEGER NOT NULL,
    id_trener INTEGER NOT NULL,
    datum VARCHAR(256) NOT NULL,
    nazev VARCHAR(256) NOT NULL,
    typ VARCHAR(256) NOT NULL,
    kapacita INTEGER NOT NULL
);
ALTER TABLE trenink ADD CONSTRAINT pk_trenink PRIMARY KEY (id_trenink);

ALTER TABLE klient ADD CONSTRAINT fk_klient_fitcentrum FOREIGN KEY (id_fitcentrum) REFERENCES fitcentrum (id_fitcentrum) ON DELETE CASCADE;
ALTER TABLE klient ADD CONSTRAINT fk_klient_clenstvi FOREIGN KEY (id_clenstvi) REFERENCES clenstvi (id_clenstvi) ON DELETE CASCADE;

ALTER TABLE oznameni ADD CONSTRAINT fk_oznameni_klient FOREIGN KEY (id_klient) REFERENCES klient (id_klient) ON DELETE CASCADE;
ALTER TABLE oznameni ADD CONSTRAINT fk_oznameni_trener FOREIGN KEY (id_trener) REFERENCES trener (id_trener) ON DELETE CASCADE;

ALTER TABLE recenze ADD CONSTRAINT fk_recenze_klient FOREIGN KEY (id_klient) REFERENCES klient (id_klient) ON DELETE CASCADE;
ALTER TABLE recenze ADD CONSTRAINT fk_recenze_trener FOREIGN KEY (id_trener) REFERENCES trener (id_trener) ON DELETE CASCADE;

ALTER TABLE rezervace ADD CONSTRAINT fk_rezervace_klient FOREIGN KEY (id_klient) REFERENCES klient (id_klient) ON DELETE CASCADE;
ALTER TABLE rezervace ADD CONSTRAINT fk_rezervace_trenink FOREIGN KEY (id_trenink) REFERENCES trenink (id_trenink) ON DELETE CASCADE;

ALTER TABLE trener ADD CONSTRAINT fk_trener_fitcentrum FOREIGN KEY (id_fitcentrum) REFERENCES fitcentrum (id_fitcentrum) ON DELETE CASCADE;

ALTER TABLE trenink ADD CONSTRAINT fk_trenink_mistnost FOREIGN KEY (id_mistnost) REFERENCES mistnost (id_mistnost) ON DELETE CASCADE;
ALTER TABLE trenink ADD CONSTRAINT fk_trenink_trener FOREIGN KEY (id_trener) REFERENCES trener (id_trener) ON DELETE CASCADE;