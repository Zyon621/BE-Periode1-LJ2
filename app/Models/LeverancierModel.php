<?php

namespace App\Models;

class LeverancierModel extends DatabaseModel
{
    /**
     * Eén pagina van het overzicht leveranciers.
     *
     * @return array<int, object>
     */
    public function getPagina(int $limit, int $offset): array
    {
        return $this->callProcedure('sp_GetLeveranciersPagina', [$limit, $offset]);
    }

    public function getAantal(): int
    {
        return (int) $this->callProcedureFirst('sp_GetAantalLeveranciers')->Aantal;
    }

    /**
     * Leveranciergegevens inclusief adres (tabel Contact).
     */
    public function getDetails(int $leverancierId): ?object
    {
        return $this->callProcedureFirst('sp_GetLeverancierDetails', [$leverancierId]);
    }

    /**
     * Wijzigt een leverancier. Geeft Succes (1/0) en bij mislukken de Reden
     * (ONBEKEND, NIET_ACTIEF of FOUT) terug.
     *
     * @param  array<string, string>  $gegevens
     */
    public function wijzig(int $leverancierId, array $gegevens): object
    {
        return $this->callProcedureFirst('sp_WijzigLeverancier', [
            $leverancierId,
            $gegevens['Naam'],
            $gegevens['ContactPersoon'],
            $gegevens['LeverancierNummer'],
            $gegevens['Mobiel'],
            $gegevens['Straat'],
            $gegevens['Huisnummer'],
            $gegevens['Postcode'],
            $gegevens['Stad'],
        ]);
    }
}
