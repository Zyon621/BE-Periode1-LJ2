<?php

namespace App\Support;

use InvalidArgumentException;

/**
 * Berekeningen voor server-side pagination.
 */
class Paginering
{
    public function __construct(private int $perPagina)
    {
        if ($perPagina < 1) {
            throw new InvalidArgumentException('Het aantal records per pagina moet minimaal 1 zijn.');
        }
    }

    public function perPagina(): int
    {
        return $this->perPagina;
    }

    /**
     * Aantal records dat overgeslagen moet worden voor de gevraagde pagina.
     * Een pagina kleiner dan 1 wordt als pagina 1 behandeld.
     */
    public function offset(int $pagina): int
    {
        return (max(1, $pagina) - 1) * $this->perPagina;
    }

    /**
     * Totaal aantal pagina's voor het opgegeven aantal records (minimaal 1).
     */
    public function aantalPaginas(int $totaalRecords): int
    {
        return max(1, (int) ceil($totaalRecords / $this->perPagina));
    }
}
