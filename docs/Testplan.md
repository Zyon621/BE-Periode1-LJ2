# Testplan - Jamin (opdracht 3)

| | |
| --- | --- |
| Auteur | Zyon Kolf |
| Klas | IO-SD-2509AB |
| Opdracht | BE-opdracht 03 - Userstory 01: Wijzigen leverancier |
| Testomgeving | Laravel, MySQL 8.4, Chrome, `php artisan serve` (http://localhost:8000) |
| Testdata | `php artisan migrate:fresh --seed` |
| Inloggen | manager@test.com / password |

## Testformulier TC-01 - Scenario_01: Ik kan leveranciergegevens wijzigen

**Beginsituatie:** database net opgebouwd met `migrate:fresh --seed`, ingelogd als manager.

| Stap | Handeling | Verwacht resultaat |
| --- | --- | --- |
| 1 | Klik op de link Wijzigen Leveranciers op de Manager homepage | Scherm Overzicht Leveranciers (wireframe-02) met 4 leveranciers: Astra Sweets, Basset, De Bron, Haribo en paginering naar pagina 2 |
| 2 | Klik op het pen-icoon van Astra Sweets | Pagina Leverancier Details van Astra Sweets (wireframe-03) |
| 3 | Klik op de knop Wijzig | Pagina Wijzig Leveranciergegevens met alle velden gevuld (wireframe-04) |
| 4 | Wijzig Mobiel in 06-39398825 en Straatnaam in Den Dolderlaan | Velden bevatten de nieuwe waarden |
| 5 | Klik op Sla op | Melding "De wijzigingen zijn doorgevoerd" |
| 6 | Wacht 3 seconden | Doorgestuurd naar Leverancier Details van Astra Sweets met Mobiel 06-39398825 en Straatnaam Den Dolderlaan |

## Testformulier TC-02 - Scenario_02: Ik kan niet leveranciergegevens wijzigen

**Beginsituatie:** database net opgebouwd met `migrate:fresh --seed`, ingelogd als manager.

| Stap | Handeling | Verwacht resultaat |
| --- | --- | --- |
| 1 | Klik op de link Wijzigen Leveranciers op de Manager homepage | Scherm Overzicht Leveranciers (wireframe-02) met 4 leveranciers |
| 2 | Klik op het pen-icoon van De Bron | Pagina Leverancier Details van De Bron |
| 3 | Klik op de knop Wijzig | Pagina Wijzig Leveranciergegevens |
| 4 | Wijzig Mobiel in 06-39398825 | Veld bevat de nieuwe waarde |
| 5 | Klik op Sla op | Melding "Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens" |
| 6 | Wacht 3 seconden | Doorgestuurd naar Leverancier Details van De Bron; Mobiel is nog 06-34291234 |

## Testformulier TC-03 - Pagination

| Stap | Handeling | Verwacht resultaat |
| --- | --- | --- |
| 1 | Open Overzicht Leveranciers | Maximaal 4 records (Astra Sweets, Basset, De Bron, Haribo) |
| 2 | Klik op pagina 2 | Quality Street en Venco |

## Testformulier TC-04 - Validatie en autorisatie

| Stap | Handeling | Verwacht resultaat |
| --- | --- | --- |
| 1 | Maak een verplicht veld leeg en klik Sla op | Foutmelding bij het veld, niets opgeslagen |
| 2 | Vul een bestaand leveranciernummer van een andere leverancier in | Melding technische storing, niets gewijzigd |
| 3 | Ga als klant naar /leveranciers | 403 Forbidden |
| 4 | Ga niet ingelogd naar /leveranciers | Doorsturen naar login |

## Unit-tests (automatisch)

| Test | Class-method | Verwacht resultaat |
| --- | --- | --- |
| Unit-test 1 | Paginering::offset() | pagina 1 = 0, pagina 2 = 4, pagina 3 = 8, pagina 0 of negatief = 0 |
| Unit-test 2 | Paginering::aantalPaginas() | 6 records = 2, 8 = 2, 9 = 3, 0 = 1 |

Uitvoeren: `php artisan test`
