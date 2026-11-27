# Testrapport - Jamin (opdracht 3)

| | |
| --- | --- |
| Tester | Zyon Kolf |
| Klas | IO-SD-2509AB |
| Opdracht | BE-opdracht 03 - Userstory 01: Wijzigen leverancier |
| Datum test | 27-11-2026 |
| Testomgeving | Windows 11, PHP 8.4, MySQL 8.4, Brave-browser (Playwright), http://localhost:8000 |
| Testplan | `docs/Testplan.md` |

## Resultaten testformulieren

| Testcase | Omschrijving | Methode | Resultaat |
| --- | --- | --- | --- |
| TC-01 | Scenario_01: leveranciergegevens wijzigen (Astra Sweets) | Browser + feature-test | Geslaagd |
| TC-02 | Scenario_02: wijzigen mislukt (De Bron) | Browser + feature-test | Geslaagd |
| TC-03 | Pagination (max 4 records) | Browser (pagina 1) + feature-test (pagina 1 en 2) | Geslaagd |
| TC-04 | Validatie en autorisatie | Feature-test | Geslaagd |
| Unit-test 1 | Paginering::offset() | Pest | Geslaagd |
| Unit-test 2 | Paginering::aantalPaginas() | Pest | Geslaagd |

## Details per testcase

### TC-01 Scenario_01
| Stap | Verwacht | Werkelijk | OK |
| --- | --- | --- | --- |
| 1 | Overzicht met 4 leveranciers en paginering | 4 rijen, link naar pagina 2 aanwezig | Ja |
| 2 | Leverancier Details Astra Sweets | Details getoond (o.a. Jasper del Monte) | Ja |
| 3-4 | Wijzig-formulier, Mobiel en Straatnaam aangepast | Velden gevuld en aangepast | Ja |
| 5 | Melding "De wijzigingen zijn doorgevoerd" | Melding getoond | Ja |
| 6 | Na 3 seconden naar Leverancier Details met nieuwe waarden | Doorgestuurd; 06-39398825 en Den Dolderlaan getoond | Ja |

### TC-02 Scenario_02
| Stap | Verwacht | Werkelijk | OK |
| --- | --- | --- | --- |
| 1-3 | Overzicht, Details en Wijzig-formulier van De Bron | Zoals verwacht | Ja |
| 5 | Melding technische storing | Melding "Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens" | Ja |
| 6 | Na 3 seconden naar Leverancier Details De Bron, Mobiel ongewijzigd | Doorgestuurd; Mobiel nog 06-34291234 | Ja |

### TC-03 Pagination
Pagina 1 toont Astra Sweets, Basset, De Bron en Haribo (4 records). Pagina 2 (Quality Street en Venco) is gecontroleerd met de feature-test; de klik op de paginalink in de browser is niet in de browsertest uitgevoerd omdat het script de verkeerde (op dit scherm verborgen) link selecteerde.

### TC-04 Validatie en autorisatie
Leeg verplicht veld geeft een foutmelding; een dubbel leveranciernummer geeft de technische-storingsmelding zonder wijziging; een klant krijgt 403; een niet ingelogde gebruiker gaat naar de login.

## Automatische tests

`php artisan test`: 34 van 34 tests geslaagd (112 assertions), inclusief de twee unit-tests en de feature-tests voor beide scenario's. Bij een eerdere run faalde een van mijn eigen tests (de ingelogde gebruiker bleef actief bij de login-controle); die test is gesplitst.

## Conclusie
Beide scenario's van userstory 01 werken. Er zijn geen openstaande bevindingen.
