# VOORBEELDEXAMEN JANUARI 2022
-- VRAAG 1
USE oefengamemania_db;
CREATE TABLE IF NOT EXISTS tblPromotions( 
	id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    date_from DATE NOT NULL,
    date_until DATE,
    vat_perc DECIMAL(3,2) NOT NULL DEFAULT 0.21,
    price_vat_excl DECIMAL(6,2),
    description VARCHAR(100)
)AUTO_INCREMENT=1;
CREATE TABLE IF NOT EXISTS tblPromotionItems(
	id INT AUTO_INCREMENT PRIMARY KEY,
    promotion_id SMALLINT NOT NULL,
    gamedefinition_id INT,
    console_id INT,
    sortorder INT UNIQUE,
    FOREIGN KEY (promotion_id)
    REFERENCES tblPromotions(id)
    ON DELETE CASCADE,
    FOREIGN KEY (gamedefinition_id)
    REFERENCES tblGameDefinitions(id)
    ON DELETE RESTRICT,
    FOREIGN KEY (console_id)
    REFERENCES tblConsoles(id)
    ON DELETE RESTRICT
)AUTO_INCREMENT=1;

-- VRAAG 2
USE oefentennis_db;
ALTER TABLE wedstrijden ADD points TINYINT NOT NULL DEFAULT 0;

UPDATE wedstrijden SET points = 2 WHERE GEWONNEN > VERLOREN;
SELECT * FROM wedstrijden;

-- VRAAG 3
USE oefengamemania_db;
SELECT * FROM tblConsoles;
SELECT AVG(prijs) as average_price FROM tblConsoles WHERE eindeproduktie IS NOT NULL AND fabrikant = "Sony";

-- VRAAG 4
USE oefengamemania_db;
SELECT naam, uitgever, YEAR(releasedatum) AS released FROM tblgamedefinitions WHERE RIGHT(naam, 1) = "2" AND YEAR(releasedatum) >= 2010 ORDER BY YEAR(releasedatum) DESC, naam;

-- VRAAG 5
USE oefengamemania_db;
SELECT * FROM tblUitgevers;
SELECT u.naam, CASE 
	WHEN (MIN(YEAR(gd.releasedatum)) < 2010) THEN "Pioneer"
    WHEN (MIN(YEAR(gd.releasedatum)) > 2010) THEN "Experienced"
    ELSE "Startup"
END AS experiencelevel FROM tblUitgevers u LEFT JOIN tblGameDefinitions gd ON u.id = gd.uitgever GROUP BY u.naam;

-- VRAAG 6
USE oefengamemania_db;
SELECT * FROM tblGameDefinitions;
SELECT u.naam, CASE 
	WHEN gd.naam IS NULL THEN "No games"
    ELSE gd.naam
END AS gamenaam
FROM tblUitgevers u LEFT JOIN tblGameDefinitions gd ON u.id = gd.uitgever WHERE gd.naam IS NULL OR YEAR(gd.releasedatum) >= 2010 ORDER BY u.naam, gd.naam;