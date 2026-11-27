<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Aantal leveranciers voor de pagination
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetAantalLeveranciers');
        DB::unprepared('
            CREATE PROCEDURE sp_GetAantalLeveranciers()
            BEGIN
                SELECT      COUNT(*)    AS Aantal

                FROM        Leverancier;
            END
        ');

        // Eén pagina van het scherm Overzicht leveranciers (server-side pagination)
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetLeveranciersPagina');
        DB::unprepared('
            CREATE PROCEDURE sp_GetLeveranciersPagina(IN p_Limit INT UNSIGNED, IN p_Offset INT UNSIGNED)
            BEGIN
                SELECT      LEV.Id
                           ,LEV.Naam
                           ,LEV.ContactPersoon
                           ,LEV.LeverancierNummer
                           ,LEV.Mobiel

                FROM        Leverancier AS LEV

                ORDER BY    LEV.Naam ASC
                           ,LEV.Id ASC

                LIMIT       p_Limit
                OFFSET      p_Offset;
            END
        ');

        // Alle gegevens van één leverancier inclusief het adres uit de tabel Contact
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetLeverancierDetails');
        DB::unprepared('
            CREATE PROCEDURE sp_GetLeverancierDetails(IN p_LeverancierId TINYINT UNSIGNED)
            BEGIN
                SELECT      LEV.Id
                           ,LEV.Naam
                           ,LEV.ContactPersoon
                           ,LEV.LeverancierNummer
                           ,LEV.Mobiel
                           ,CON.Straat
                           ,CON.Huisnummer
                           ,CON.Postcode
                           ,CON.Stad

                FROM        Leverancier AS LEV

                INNER JOIN  Contact     AS CON
                        ON  CON.Id = LEV.ContactId

                WHERE       LEV.Id = p_LeverancierId;
            END
        ');

        // Wijzigt de leverancier en het bijbehorende contact in één transactie.
        // Succes = 1 bij gelukt; Succes = 0 met Reden ONBEKEND, NIET_ACTIEF of FOUT.
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_WijzigLeverancier');
        DB::unprepared('
            CREATE PROCEDURE sp_WijzigLeverancier(
                 IN p_LeverancierId         TINYINT UNSIGNED
                ,IN p_Naam                  VARCHAR(50)
                ,IN p_ContactPersoon        VARCHAR(50)
                ,IN p_LeverancierNummer     VARCHAR(11)
                ,IN p_Mobiel                VARCHAR(11)
                ,IN p_Straat                VARCHAR(50)
                ,IN p_Huisnummer            VARCHAR(10)
                ,IN p_Postcode              VARCHAR(7)
                ,IN p_Stad                  VARCHAR(50)
            )
            BEGIN
                DECLARE v_ContactId TINYINT UNSIGNED DEFAULT NULL;
                DECLARE v_IsActief  INT DEFAULT NULL;

                DECLARE EXIT HANDLER FOR SQLEXCEPTION
                BEGIN
                    ROLLBACK;
                    SELECT 0 AS Succes, "FOUT" AS Reden;
                END;

                SELECT      LEV.ContactId
                           ,LEV.IsActief + 0
                INTO        v_ContactId
                           ,v_IsActief
                FROM        Leverancier AS LEV
                WHERE       LEV.Id = p_LeverancierId;

                IF v_ContactId IS NULL THEN
                    SELECT 0 AS Succes, "ONBEKEND" AS Reden;
                ELSEIF v_IsActief = 0 THEN
                    SELECT 0 AS Succes, "NIET_ACTIEF" AS Reden;
                ELSE
                    START TRANSACTION;

                    UPDATE  Leverancier
                    SET     Naam                = p_Naam
                           ,ContactPersoon      = p_ContactPersoon
                           ,LeverancierNummer   = p_LeverancierNummer
                           ,Mobiel              = p_Mobiel
                    WHERE   Id = p_LeverancierId;

                    UPDATE  Contact
                    SET     Straat      = p_Straat
                           ,Huisnummer  = p_Huisnummer
                           ,Postcode    = p_Postcode
                           ,Stad        = p_Stad
                    WHERE   Id = v_ContactId;

                    COMMIT;

                    SELECT 1 AS Succes, NULL AS Reden;
                END IF;
            END
        ');
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_WijzigLeverancier');
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetLeverancierDetails');
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetLeveranciersPagina');
        DB::unprepared('DROP PROCEDURE IF EXISTS sp_GetAantalLeveranciers');
    }
};
