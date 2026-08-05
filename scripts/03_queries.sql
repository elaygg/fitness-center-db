-- =============================================================================
-- Database Project: Fitness Center Management System
-- Description: 25 SQL queries covering categories A through P + Relational Algebra
-- =============================================================================

--------------------------------------------------------------------------------
-- Query D1
-- Categories: A, B, F2, H2
-- Natural language: Které trenéři nemají žádné recenze?
-- Relational Algebra: trener[jmeno] \ {recenze * trener}[jmeno]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno
FROM TRENER
EXCEPT
SELECT DISTINCT jmeno
FROM RECENZE
NATURAL JOIN TRENER TRENER1;


--------------------------------------------------------------------------------
-- Query D2
-- Categories: A, C, F2, G2, H2
-- Natural language: Které trenéři měli trenink pouze v vybavené místnosti?
-- Relational Algebra: trener[jmeno] \ {{mistnost(nazev='Yoga Studio')[id_mistnost] * trenink} * trener}[jmeno]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno
FROM TRENER
EXCEPT
SELECT DISTINCT jmeno
FROM (
    SELECT DISTINCT id_mistnost
    FROM MISTNOST
    WHERE nazev = 'Yoga Studio'
) R1
NATURAL JOIN TRENINK
NATURAL JOIN TRENER TRENER1;


--------------------------------------------------------------------------------
-- Query D3
-- Categories: A, D1, F2, F3, G2, H2
-- Natural language: Které klienti si rezervovali všechny typy tréninků?
-- Relational Algebra: {{{trenink * rezervace}[id_klient, typ] ÷ trenink[typ]} * klient}[jmeno]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno
FROM (
    SELECT DISTINCT id_klient
    FROM (
        SELECT DISTINCT id_klient, typ
        FROM TRENINK
        NATURAL JOIN REZERVACE
    ) R1
    EXCEPT
    SELECT DISTINCT id_klient
    FROM (
        SELECT DISTINCT *
        FROM (
            SELECT DISTINCT id_klient
            FROM (
                SELECT DISTINCT id_klient, typ
                FROM TRENINK
                NATURAL JOIN REZERVACE
            ) R1
        ) R2
        CROSS JOIN (
            SELECT DISTINCT typ
            FROM TRENINK TRENINK1
        ) R3
        EXCEPT
        SELECT DISTINCT id_klient, typ
        FROM TRENINK
        NATURAL JOIN REZERVACE
    ) R4
) R5
NATURAL JOIN KLIENT;


--------------------------------------------------------------------------------
-- Query D4
-- Categories: A, F1, G1, I1, I2
-- Natural language: Jaké hodnocení obdržel trenér s nejvyšším počtem absolvovaných tréninků?
--------------------------------------------------------------------------------
SELECT t.jmeno, AVG(r.hodnoceni) as prumerne_hodnoceni
FROM trener t
JOIN recenze r ON r.id_trener = t.id_trener
WHERE t.id_trener = (
    SELECT id_trener
    FROM trenink
    GROUP BY id_trener
    ORDER BY COUNT(*) DESC
    LIMIT 1
)
GROUP BY t.jmeno;


--------------------------------------------------------------------------------
-- Query D5
-- Categories: H3
-- Natural language: Vyber klienti ktere napsali recenze a taky si dostali oznameni.
-- Relational Algebra: recenze[id_klient] ∩ oznameni[id_klient]
--------------------------------------------------------------------------------
SELECT DISTINCT id_klient
FROM RECENZE
INTERSECT
SELECT DISTINCT id_klient
FROM OZNAMENI;


--------------------------------------------------------------------------------
-- Query D6
-- Categories: H1
-- Natural language: vypište jména a pohlaví všech členů klubu
-- Relational Algebra: klient(pohlavi='Muž')[jmeno, pohlavi] ∪ klient(pohlavi='Žena')[jmeno, pohlavi]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno, pohlavi
FROM KLIENT
WHERE pohlavi = 'Muž'
UNION
SELECT DISTINCT jmeno, pohlavi
FROM KLIENT KLIENT1
WHERE pohlavi = 'Žena';


--------------------------------------------------------------------------------
-- Query D7
-- Categories: G3, I1
-- Natural language: Jake prumerne hodnoceni ma kazdy trener?
--------------------------------------------------------------------------------
SELECT
    t.jmeno,
    (SELECT AVG(r.hodnoceni)
     FROM recenze r
     WHERE r.id_trener = t.id_trener) AS prumerne_hodnoceni
FROM trener t;


--------------------------------------------------------------------------------
-- Query D8
-- Categories: A, D2, F2, G2, H2
-- Natural language: Kontrola dotazu D1(Které klienti si rezervovali všechny typy tréninků?)
-- Relational Algebra: trenink[typ] \ {{klient(jmeno = 'Tomáš Kulik') * rezervace[id_klient, id_trenink]} * trenink}[typ]
--------------------------------------------------------------------------------
SELECT DISTINCT typ
FROM TRENINK
EXCEPT
SELECT DISTINCT typ
FROM (
    SELECT DISTINCT *
    FROM KLIENT
    WHERE jmeno = 'Tomáš Kulik'
) R1
NATURAL JOIN (
    SELECT DISTINCT id_klient, id_trenink
    FROM REZERVACE
) R2
NATURAL JOIN TRENINK TRENINK1;


--------------------------------------------------------------------------------
-- Query D9
-- Categories: A, F1
-- Natural language: Vyber jména klientů a jména trenérů, na jejichž trénincích byli
--------------------------------------------------------------------------------
SELECT 
    k.jmeno AS jmeno_klienta, 
    t.jmeno AS jmeno_trenera
FROM klient k
JOIN rezervace r ON k.id_klient = r.id_klient
JOIN trenink tr ON r.id_trenink = tr.id_trenink
JOIN trener t ON tr.id_trener = t.id_trener;


--------------------------------------------------------------------------------
-- Query D10
-- Categories: A, F4
-- Natural language: Vyber vsheny jmena treneru a nazvy fitcentru v kterych pracuji
--------------------------------------------------------------------------------
SELECT t.jmeno, f.nazev
FROM trener t
LEFT JOIN fitcentrum f ON t.id_fitcentrum = f.id_fitcentrum;


--------------------------------------------------------------------------------
-- Query D11
-- Categories: A, F5
-- Natural language: Vyber vshechny klienty a vsechny treninky, Pokud klient byl na treninku, spoj.
--------------------------------------------------------------------------------
SELECT k.jmeno AS Klient, t.nazev AS Trenink
FROM klient k
FULL JOIN rezervace r ON k.id_klient = r.id_klient
FULL JOIN trenink t ON r.id_trenink = t.id_trenink;


--------------------------------------------------------------------------------
-- Query D12
-- Categories: G1, G4
-- Natural language: Vyber klienti, ktere nemeli zadny trenink.
--------------------------------------------------------------------------------
SELECT DISTINCT *
FROM klient k
WHERE NOT EXISTS (
    SELECT DISTINCT * 
    FROM rezervace r 
    WHERE k.id_klient = r.id_klient
);


--------------------------------------------------------------------------------
-- Query D13
-- Categories: A, F1, I1
-- Natural language: Kolik klientu maji studentsky tarif
--------------------------------------------------------------------------------
SELECT COUNT(*)
FROM klient k
JOIN clenstvi c ON k.id_clenstvi = c.id_clenstvi
WHERE c.nazev = 'Student';


--------------------------------------------------------------------------------
-- Query D14
-- Categories: A, F1, I1, I2, K
-- Natural language: Vyber fitcentry, kde klinti s pohlavim "Zena" maji >2 rezervaci a seradit podle klesajiciho poctu rezervaci
--------------------------------------------------------------------------------
SELECT f.nazev, COUNT(r.id_rezervace) as pocet_rezervaci
FROM fitcentrum f
JOIN klient k ON f.id_fitcentrum = k.id_fitcentrum
JOIN rezervace r ON r.id_klient = k.id_klient
WHERE k.pohlavi = 'Žena'
GROUP BY f.id_fitcentrum
HAVING COUNT(r.id_rezervace) > 2
ORDER BY pocet_rezervaci DESC;


--------------------------------------------------------------------------------
-- Query D15
-- Categories: A, F1, G1, H3, J
-- Natural language: Vyber id vshech klientu ktere psali recenze a dostali si oznameni.
--------------------------------------------------------------------------------
-- Formulation 1:
SELECT DISTINCT o.id_klient
FROM oznameni o
JOIN recenze r ON o.id_klient = r.id_klient;

-- Formulation 2:
SELECT DISTINCT id_klient
FROM recenze
WHERE id_klient IN (SELECT id_klient FROM oznameni);

-- Formulation 3:
SELECT DISTINCT id_klient FROM recenze
INTERSECT
SELECT DISTINCT id_klient FROM oznameni;


--------------------------------------------------------------------------------
-- Query D16
-- Categories: A, F1, L
-- Natural language: Vytvor tabulku s klienty ktere maji rocni clenstvi.
--------------------------------------------------------------------------------
CREATE VIEW dlouhodobe_klienti AS
SELECT k.jmeno, c.nazev
FROM klient k
JOIN clenstvi c ON c.id_clenstvi = k.id_clenstvi
WHERE c.nazev = 'Roční';

SELECT * FROM dlouhodobe_klienti;


--------------------------------------------------------------------------------
-- Query D17
-- Categories: A, F1, I1, M
-- Natural language: Vyber klienti, ktere byli na treninku. A spocitej jejich mnozstvi.
--------------------------------------------------------------------------------
WITH aktivni_klienti AS (
    SELECT DISTINCT k.id_klient
    FROM klient k
    JOIN rezervace r ON k.id_klient = r.id_klient
)
SELECT COUNT(id_klient) AS pocet_aktivnich_klientu
FROM aktivni_klienti;


--------------------------------------------------------------------------------
-- Query D18
-- Categories: A, F1, N
-- Natural language: Trener poslal klientum s clestvim "Gold" podekovani za to, ze pouzivaji clenstvi.
--------------------------------------------------------------------------------
BEGIN;

INSERT INTO oznameni (id_klient, id_trener, obsah, typ, datum)
SELECT 
    k.id_klient,
    1,
    'Dekujeme ze vyuzivate clentvi Gold!',
    'Podekovani',
    '2023-12-31'
FROM klient k
JOIN clenstvi c ON k.id_klient = c.id_clenstvi
WHERE c.nazev = 'Gold';

ROLLBACK;


--------------------------------------------------------------------------------
-- Query D19
-- Categories: G1, O
-- Natural language: Aktualizuj clenstvi klienta s jmenem "Lucie Krátká" na clenstvi "Gold".
--------------------------------------------------------------------------------
BEGIN;

UPDATE klient
SET id_clenstvi = 2
WHERE jmeno = (SELECT jmeno FROM klient WHERE jmeno = 'Lucie Krátká');

ROLLBACK;


--------------------------------------------------------------------------------
-- Query D20
-- Categories: G1, P
-- Natural language: Odeber z bazy trenera, ktery ma nejmin odpracovanych roku.
--------------------------------------------------------------------------------
BEGIN;

DELETE FROM trener
WHERE id_trener = (
    SELECT id_trener 
    FROM trener
    ORDER BY odpracovane_roky ASC
    LIMIT 1
);

ROLLBACK;


--------------------------------------------------------------------------------
-- Query D21
-- Categories: A, F2, G2, H2, H3
-- Natural language: Vyber ty klienty ktere dostali oznameni, ale nepsali recenze
-- Relational Algebra: klient[id_klient, jmeno] <* {oznameni[id_klient] ∩ {klient[id_klient] \ recenze[id_klient]}}
--------------------------------------------------------------------------------
SELECT DISTINCT id_klient, jmeno
FROM (
    SELECT DISTINCT id_klient, jmeno
    FROM KLIENT
) R1
NATURAL JOIN (
    SELECT DISTINCT id_klient
    FROM OZNAMENI
    INTERSECT (
        SELECT DISTINCT id_klient
        FROM KLIENT KLIENT1
        EXCEPT
        SELECT DISTINCT id_klient
        FROM RECENZE
    )
) R2;


--------------------------------------------------------------------------------
-- Query D22
-- Categories: G2, H2
-- Natural language: Vyber ty treneri, jmeno kterych neni "Petr Novák"
-- Relational Algebra: {trener \ trener(jmeno = 'Petr Novák')}[jmeno]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno
FROM (
    SELECT DISTINCT *
    FROM TRENER
    EXCEPT
    SELECT DISTINCT *
    FROM TRENER TRENER1
    WHERE jmeno = 'Petr Novák'
) R1;


--------------------------------------------------------------------------------
-- Query D23
-- Categories: A, F2
-- Natural language: Vyber fitcenter, ktery ma trenera "Ivan Hrozný"
-- Relational Algebra: {fitcentrum * trener(jmeno = 'Ivan Hrozný')}[nazev]
--------------------------------------------------------------------------------
SELECT DISTINCT nazev
FROM FITCENTRUM
NATURAL JOIN (
    SELECT DISTINCT *
    FROM TRENER
    WHERE jmeno = 'Ivan Hrozný'
) R1;


--------------------------------------------------------------------------------
-- Query D24
-- Categories: G1
-- Natural language: Vyber trenera, ktery ma nejmensi plat.
--------------------------------------------------------------------------------
SELECT jmeno
FROM trener k
WHERE plat = (
    SELECT plat 
    FROM trener
    ORDER BY plat ASC
    LIMIT 1
);


--------------------------------------------------------------------------------
-- Query D25
-- Categories: A, F2
-- Natural language: Vyberklienti ktere dostali oznameni "2023-11-01"
-- Relational Algebra: {klient * oznameni(datum = '2023-11-01')}[jmeno]
--------------------------------------------------------------------------------
SELECT DISTINCT jmeno
FROM KLIENT
NATURAL JOIN (
    SELECT DISTINCT *
    FROM OZNAMENI
    WHERE datum = '2023-11-01'
) R1;