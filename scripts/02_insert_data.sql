INSERT INTO clenstvi (nazev, popis_vyhod, cena, platnost) VALUES
('Basic', 'Vstup pouze do posilovny (08:00 - 20:00)', 800, 30),
('Gold', 'Neomezeny vstup, sauna, bazén, ručníky zdarma', 1500, 30),
('Student', 'Vstup do 16:00, sleva pro ISIC držitele', 600, 30),
('Roční', 'Neomezeny vstup po cely rok + 2x osobní trénink', 12000, 365);


INSERT INTO fitcentrum (nazev, pocet_treneru, pocet_vybaveni) VALUES
('Iron Gym Praha', 15, 120),
('Fitness Brno Center', 10, 80),
('Ostrava PowerHouse', 8, 60);


INSERT INTO mistnost (nazev, stav) VALUES
('Hlavní sál', 'Dostupná'),
('Yoga Studio', 'Dostupná'),
('Spinning Room', 'V rekonstrukci'),
('Kardio zóna', 'Dostupná'),
('Boxerský ring', 'Dostupná'),
('Bazén', 'Čištění');


INSERT INTO trener (id_fitcentrum, jmeno, pohlavi, plat, odpracovane_roky, specializace) VALUES
-- Praha
(1, 'Petr Novák', 'Muž', 35000, 5, 'Kulturistika'),
(1, 'Jana Dvořáková', 'Žena', 32000, 3, 'Yoga a Pilates'),
(1, 'Marek Silný', 'Muž', 40000, 8, 'Box a MMA'),
-- Brno
(2, 'Tomáš Černý', 'Muž', 28000, 2, 'Crossfit'),
(2, 'Eva Malá', 'Žena', 30000, 4, 'Kardio a Hubnutí'),
(2, 'Karolína Rychlá', 'Žena', 29000, 3, 'Zumba a Tanec'),
-- Ostrava
(3, 'Ivan Hrozný', 'Muž', 31000, 6, 'Powerlifting'),
(3, 'Lenka Bílá', 'Žena', 27000, 1, 'Rehabilitace'),
-- Doplneni
(1, 'Newbie Nick', 'Muž', 19000, 0, 'Zdravi a Telesna Vychova');


INSERT INTO klient (id_fitcentrum, id_clenstvi, vek, pohlavi, jmeno, pocet_navstev) VALUES
-- Klienty v Praze
(1, 2, 28, 'Muž', 'Jakub Svoboda', 12),
(1, 1, 35, 'Žena', 'Lucie Krátká', 5),
(1, 2, 40, 'Žena', 'Simona Rychlá', 45),
(1, 4, 52, 'Muž', 'Karel Nový', 120),
(1, 3, 20, 'Žena', 'Petra Mladá', 8),
-- Klienty v Brne
(2, 3, 22, 'Muž', 'Martin Veselý', 20),
(2, 1, 25, 'Muž', 'Lukáš Podivný', 3),
(2, 1, 30, 'Žena', 'Veronika Zelená', 15),
(2, 2, 33, 'Muž', 'Jan Dlouhý', 50),
-- Klienty v Ostrave
(3, 1, 19, 'Muž', 'David Polák', 2),
(3, 4, 45, 'Žena', 'Ivana Ostravská', 80),
(3, 2, 29, 'Muž', 'Pavel Kovář', 10),
(3, 3, 21, 'Žena', 'Jana Malá', 18),
(3, 1, 38, 'Muž', 'Roman Tlustý', 1),
(3, 1, 27, 'Žena', 'Monika Hezká', 6),
-- Doplneni
(1, 2, 35, 'Muž', 'Tomáš Kulik', 935);


INSERT INTO trenink (id_mistnost, id_trener, datum, nazev, typ, kapacita) VALUES
-- Praha
(2, 2, '2023-11-01 18:00:00', 'Večerní Yoga', 'Relaxace', 15),
(1, 1, '2023-11-01 19:00:00', 'Hardcore Trénink', 'Silový', 10),
(5, 3, '2023-11-02 17:00:00', 'Box pro začátečníky', 'Bojové', 12),
(2, 2, '2023-11-03 07:00:00', 'Ranní Pilates', 'Protahování', 10),
-- Brno
(4, 5, '2023-11-01 16:00:00', 'Hubneme do plavek', 'Kardio', 20),
(1, 4, '2023-11-02 18:00:00', 'Crossfit WOD', 'Kondiční', 15),
(1, 6, '2023-11-03 19:00:00', 'Zumba Party', 'Tanec', 25),
-- Ostrava
(1, 7, '2023-11-01 15:00:00', 'Silový trojboj', 'Silový', 5),
(4, 8, '2023-11-02 10:00:00', 'Zdravá záda', 'Zdravotní', 8),
(1, 7, '2023-11-04 14:00:00', 'Deadlift Workshop', 'Technika', 10),
-- Doplneni
(2, 2, '2023-11-05 18:00:00', 'Nedělní Relax', 'Relaxace', 15),
(5, 3, '2023-11-05 19:00:00', 'Sparring', 'Bojové', 6),
(2, 9, '2023-11-15 10:00:00', 'Rozcvicka', 'Zdravotní', 15),
(1, 9, '2023-11-15 12:00:00', 'Hard Training', 'Silový', 15);


INSERT INTO rezervace (id_klient, id_trenink, stav) VALUES
(1, 2, 'Potvrzeno'), -- Jakub -> Hardcore
(3, 4, 'Potvrzeno'), -- Simona -> Pilates
(2, 2, 'Zrušeno'),   -- Lucie -> Cancelled Hardcore
(5, 1, 'Potvrzeno'), -- Petra -> Yoga
(6, 6, 'Potvrzeno'), -- Martin -> Crossfit
(8, 6, 'Potvrzeno'), -- Veronika -> Crossfit
(9, 7, 'Čeká se'),   -- Jan -> Waitlist for Zumba
(10, 8, 'Potvrzeno'),-- David -> Trojboj
(11, 9, 'Potvrzeno'),-- Ivana -> Zdravá záda
(12, 8, 'Zamítnuto'),-- Pavel -> Rejected (maybe didn't pay)
(4, 3, 'Potvrzeno'), -- Karel -> Box
(1, 3, 'Potvrzeno'), -- Jakub -> Box (active guy!)
(15, 7, 'Potvrzeno'),-- Monika -> Zumba
(16, 1, 'Potvrzeno'), -- Relaxace
(16, 2, 'Potvrzeno'), -- Silový
(16, 3, 'Potvrzeno'), -- Bojové
(16, 4, 'Potvrzeno'), -- Protahování
(16, 5, 'Potvrzeno'), -- Kardio
(16, 6, 'Potvrzeno'), -- Kondiční
(16, 7, 'Potvrzeno'), -- Tanec
(16, 9, 'Potvrzeno'), -- Zdravotní
(16, 10, 'Potvrzeno'); -- Technika


INSERT INTO recenze (id_klient, id_trener, datum, hodnoceni, obsah) VALUES
(1, 1, '2023-10-25', 5, 'Petr je bestie, zničil mě, ale skvělý trénink.'),
(3, 2, '2023-10-26', 5, 'Jana má velmi uklidňující hlas, super yoga.'),
(6, 4, '2023-10-20', 3, 'Trénink dobrý, ale v gymu bylo hrozné vedro.'),
(10, 7, '2023-10-28', 5, 'Ivan je profík, zlepšil jsem si maximálku o 10kg.'),
(2, 1, '2023-10-15', 2, 'Na mě moc agresivní přístup, nevyhovovalo mi to.'),
(8, 6, '2023-10-29', 4, 'Zumba byla zábavná, ale hudba moc nahlas.'),
(4, 3, '2023-10-30', 5, 'Boxerský trénink byl top! Doporučuji Marka.');


INSERT INTO oznameni (id_klient, id_trener, obsah, typ, datum) VALUES
(1, 1, 'Nezapomeň si vzít vlastní rukavice na box.', 'Upozornění', '2023-11-01'),
(3, 2, 'Lekce Yogy se přesouvá do sálu 2.', 'Změna', '2023-11-01'),
(6, 4, 'Platnost členství brzy vyprší.', 'Systém', '2023-11-02'),
(10, 7, 'Gratulujeme k rekordu v mrtvém tahu!', 'Gratulace', '2023-11-02'),
(11, 8, 'Zítřejší lekce Zdravá záda je zrušena pro nemoc.', 'Zrušení', '2023-11-01'),
(1, 3, 'Máme nové proteiny na baru, stav se.', 'Reklama', '2023-11-03'),
(9, 6, 'Uvolnilo se místo na Zumbu!', 'Upozornění', '2023-11-03');