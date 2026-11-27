<?php

namespace App\Http\Controllers;

use App\Models\LeverancierModel;
use App\Support\Paginering;
use Illuminate\Http\Request;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\View\View;

class LeverancierController extends Controller
{
    public const PER_PAGINA = 4;

    public function __construct(private LeverancierModel $leverancierModel)
    {
    }

    /**
     * Wireframe-02: Overzicht leveranciers met server-side pagination (max 4 records).
     */
    public function index(Request $request): View
    {
        $paginering = new Paginering(self::PER_PAGINA);
        $totaal = $this->leverancierModel->getAantal();
        $pagina = min(max(1, (int) $request->query('page', 1)), $paginering->aantalPaginas($totaal));

        $leveranciers = new LengthAwarePaginator(
            $this->leverancierModel->getPagina($paginering->perPagina(), $paginering->offset($pagina)),
            $totaal,
            $paginering->perPagina(),
            $pagina,
            ['path' => route('leveranciers.index')],
        );

        return view('leveranciers.index', compact('leveranciers'));
    }

    /**
     * Wireframe-03: Leverancier Details.
     */
    public function show(int $leverancierId): View
    {
        $leverancier = $this->leverancierModel->getDetails($leverancierId);

        abort_if($leverancier === null, 404);

        return view('leveranciers.show', compact('leverancier'));
    }

    /**
     * Wireframe-04: Wijzig Leveranciergegevens.
     */
    public function edit(int $leverancierId): View
    {
        $leverancier = $this->leverancierModel->getDetails($leverancierId);

        abort_if($leverancier === null, 404);

        return view('leveranciers.edit', compact('leverancier'));
    }

    /**
     * Scenario_01 (melding gelukt) en scenario_02 (melding technische storing):
     * in beide gevallen wordt na 3 seconden doorgestuurd naar Leverancier Details.
     */
    public function update(Request $request, int $leverancierId): View
    {
        $bestaand = $this->leverancierModel->getDetails($leverancierId);

        abort_if($bestaand === null, 404);

        $gegevens = $request->validate([
            'Naam' => ['required', 'string', 'max:50'],
            'ContactPersoon' => ['required', 'string', 'max:50'],
            'LeverancierNummer' => ['required', 'string', 'max:11'],
            'Mobiel' => ['required', 'string', 'max:11'],
            'Straat' => ['required', 'string', 'max:50'],
            'Huisnummer' => ['required', 'string', 'max:10'],
            'Postcode' => ['required', 'string', 'max:7'],
            'Stad' => ['required', 'string', 'max:50'],
        ]);

        $resultaat = $this->leverancierModel->wijzig($leverancierId, $gegevens);

        abort_if($resultaat->Succes != 1 && $resultaat->Reden === 'ONBEKEND', 404);

        $gelukt = $resultaat->Succes == 1;

        $melding = $gelukt
            ? 'De wijzigingen zijn doorgevoerd'
            : 'Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens';

        $leverancier = (object) ($gelukt ? $gegevens : (array) $bestaand);
        $leverancier->Id = $leverancierId;

        return view('leveranciers.edit', compact('leverancier', 'melding', 'gelukt'));
    }
}
