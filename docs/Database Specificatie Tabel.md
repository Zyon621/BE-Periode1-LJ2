# Database Specificatie Tabel - Jamin (opdracht 3)

| | |
| --- | --- |
| Auteur | Zyon Kolf |
| Klas | IO-SD-2509AB |
| Opdracht | BE-opdracht 03 |
| Database | MySQL 8.4 (`opdracht3-jamin`) |
| Create-script | `database/migrations/jamin-createscript-Zyon.sql` |
| Stored procedures | `database/migrations/2026_11_04_100000_create_stored_procedures_wijzigen_leverancier.php` |

## Systeemvelden (in alle zeven de tabellen)

| Veld | Datatype | NULL | Standaardwaarde | Omschrijving |
| --- | --- | --- | --- | --- |
| IsActief | BIT | Nee | 1 | Record is actief (1) of niet meer in gebruik (0) |
| Opmerking | VARCHAR(250) | Ja | NULL | Vrije opmerking bij het record |
| DatumAangemaakt | DATETIME(6) | Nee | NOW(6) | Moment waarop het record is aangemaakt |
| DatumGewijzigd | DATETIME(6) | Nee | NOW(6), bij wijziging NOW(6) | Moment van de laatste wijziging |

## Tabel Product

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer van het product |
| Naam | VARCHAR(50) | Nee | | Naam van het product |
| Barcode | VARCHAR(13) | Nee | UNIQUE | Barcode (EAN-13) |

## Tabel Magazijn

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| ProductId | TINYINT UNSIGNED | Nee | FK naar Product(Id) | Product in het magazijn |
| VerpakkingsEenheid | DECIMAL(4,1) UNSIGNED | Nee | | Verpakkingseenheid in kg |
| AantalAanwezig | SMALLINT UNSIGNED | Ja | | Aantal aanwezig (NULL = nog niet geleverd) |

## Tabel Allergeen

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| Naam | VARCHAR(50) | Nee | | Naam van het allergeen |
| Omschrijving | VARCHAR(100) | Nee | | Omschrijving van het allergeen |

## Tabel ProductPerAllergeen

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| ProductId | TINYINT UNSIGNED | Nee | FK naar Product(Id) | Product |
| AllergeenId | TINYINT UNSIGNED | Nee | FK naar Allergeen(Id) | Allergeen dat het product bevat |

## Tabel Contact

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| Straat | VARCHAR(50) | Nee | | Straatnaam |
| Huisnummer | VARCHAR(10) | Nee | | Huisnummer |
| Postcode | VARCHAR(7) | Nee | | Postcode |
| Stad | VARCHAR(50) | Nee | | Woonplaats |

## Tabel Leverancier

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| Naam | VARCHAR(50) | Nee | | Naam van de leverancier |
| ContactPersoon | VARCHAR(50) | Nee | | Naam van de contactpersoon |
| LeverancierNummer | VARCHAR(11) | Nee | UNIQUE | Leveranciernummer |
| Mobiel | VARCHAR(11) | Nee | | Mobiel nummer |
| ContactId | TINYINT UNSIGNED | Nee | FK naar Contact(Id) | Adresgegevens van de leverancier |

De Bron (Id 5) heeft IsActief = 0: wijzigen van deze leverancier mislukt (scenario_02, technische storing).

## Tabel ProductPerLeverancier

| Veld | Datatype | NULL | Sleutel | Omschrijving |
| --- | --- | --- | --- | --- |
| Id | TINYINT UNSIGNED | Nee | PK, auto-increment | Uniek nummer |
| LeverancierId | TINYINT UNSIGNED | Nee | FK naar Leverancier(Id) | Leverancier |
| ProductId | TINYINT UNSIGNED | Nee | FK naar Product(Id) | Geleverd product |
| DatumLevering | DATE | Nee | | Datum van de levering |
| Aantal | SMALLINT UNSIGNED | Nee | | Aantal geleverde producteenheden |
| DatumEerstvolgendeLevering | DATE | Ja | | Datum van de eerstvolgende levering |

## Stored procedures

| Naam | Parameters | Resultaat |
| --- | --- | --- |
| sp_GetAantalLeveranciers | - | Aantal (voor pagination) |
| sp_GetLeveranciersPagina | p_Limit, p_Offset | Id, Naam, ContactPersoon, LeverancierNummer, Mobiel (gesorteerd op Naam) |
| sp_GetLeverancierDetails | p_LeverancierId | Leverancier + adres uit Contact |
| sp_WijzigLeverancier | p_LeverancierId, p_Naam, p_ContactPersoon, p_LeverancierNummer, p_Mobiel, p_Straat, p_Huisnummer, p_Postcode, p_Stad | Succes (1/0) en Reden (ONBEKEND, NIET_ACTIEF, FOUT) |
