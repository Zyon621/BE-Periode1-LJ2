# Jamin - opdracht 3

Webapplicatie voor het magazijn van Jamin, gebouwd met Laravel (MVC), OOP, PDO en stored procedures.

## User story

1. **Wijzigen leverancier** - als manager leveranciergegevens wijzigen (wireframe-01 t/m 04). Scenario_01: wijzigen lukt (Astra Sweets). Scenario_02: wijzigen mislukt met technische storing (De Bron). Het overzicht gebruikt server-side pagination met maximaal 4 records.

## Opbouw

| Laag | Bestanden |
| --- | --- |
| Model (PDO + stored procedures) | `app/Models/DatabaseModel.php`, `LeverancierModel.php` |
| Controller | `app/Http/Controllers/LeverancierController.php` |
| View | `resources/views/leveranciers` |
| Pagination-berekening | `app/Support/Paginering.php` |
| Create-script | `database/migrations/jamin-createscript-Zyon.sql` |
| Stored procedures | `database/migrations/2026_11_04_100000_*` |
| Documenten | `docs/` |

## Installeren

```
composer install
npm install && npm run build
cp .env.example .env     # zet DB_DATABASE op opdracht3-jamin
php artisan key:generate
php artisan migrate:fresh --seed
php artisan serve
```

Inloggen als manager: `manager@test.com` / `password`.

## Tests

De tests gebruiken MySQL (database `opdracht3-jamin-test`) omdat de stored procedures niet in SQLite bestaan.

```
php artisan test
```
