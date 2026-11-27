<?php

use App\Models\User;
use Illuminate\Support\Facades\DB;

beforeEach(function () {
    $this->manager = User::factory()->create(['role' => 'manager']);
});

// sp_WijzigLeverancier voert zelf een COMMIT uit, daarom wordt de database na elke test opnieuw opgebouwd.
afterEach(function () {
    $this->artisan('migrate:fresh');
});

function leverancierIdVan(string $naam): int
{
    return (int) DB::table('leverancier')->where('Naam', $naam)->value('Id');
}

function geldigeGegevens(array $overschrijf = []): array
{
    return array_merge([
        'Naam' => 'Astra Sweets',
        'ContactPersoon' => 'Jasper del Monte',
        'LeverancierNummer' => 'L1029284315',
        'Mobiel' => '06-39398825',
        'Straat' => 'Den Dolderlaan',
        'Huisnummer' => '2',
        'Postcode' => '1067RC',
        'Stad' => 'Utrecht',
    ], $overschrijf);
}

test('de manager homepage heeft een link naar Wijzigen Leveranciers', function () {
    $this->actingAs($this->manager)
        ->get('/dashboard')
        ->assertOk()
        ->assertSee('Wijzigen Leveranciers')
        ->assertSee(route('leveranciers.index'), false);
});

test('overzicht leveranciers toont maximaal 4 leveranciers per pagina (server-side pagination)', function () {
    $this->actingAs($this->manager)
        ->get('/leveranciers')
        ->assertOk()
        ->assertSeeInOrder(['Astra Sweets', 'Basset', 'De Bron', 'Haribo'])
        ->assertDontSee('Quality Street')
        ->assertDontSee('Venco')
        ->assertSee('page=2', false);

    $this->actingAs($this->manager)
        ->get('/leveranciers?page=2')
        ->assertOk()
        ->assertSeeInOrder(['Quality Street', 'Venco'])
        ->assertDontSee('Astra Sweets');
});

test('scenario 01: pen-icoon opent Leverancier Details van Astra Sweets met adresgegevens', function () {
    $astra = leverancierIdVan('Astra Sweets');

    $this->actingAs($this->manager)
        ->get('/leveranciers')
        ->assertSee(route('leveranciers.show', $astra), false);

    $this->actingAs($this->manager)
        ->get("/leveranciers/{$astra}")
        ->assertOk()
        ->assertSeeInOrder(['Leverancier Details', 'Astra Sweets', 'Jasper del Monte', 'L1029284315', '06-39398734', 'Den Dolderpad', '2', '1067RC', 'Utrecht'])
        ->assertSee('Wijzig')
        ->assertSee(route('leveranciers.edit', $astra), false);
});

test('scenario 01: wijzigen van Mobiel en Straatnaam geeft melding en stuurt na 3 seconden door', function () {
    $astra = leverancierIdVan('Astra Sweets');

    $this->actingAs($this->manager)
        ->get("/leveranciers/{$astra}/wijzig")
        ->assertOk()
        ->assertSee('Wijzig Leveranciergegevens')
        ->assertSee('06-39398734')
        ->assertSee('Den Dolderpad');

    $this->actingAs($this->manager)
        ->put("/leveranciers/{$astra}", geldigeGegevens())
        ->assertOk()
        ->assertSee('De wijzigingen zijn doorgevoerd')
        ->assertSee('}, 3000);', false)
        ->assertSee(route('leveranciers.show', $astra), false);

    expect(DB::table('leverancier')->where('Id', $astra)->value('Mobiel'))->toBe('06-39398825')
        ->and(DB::table('contact')->where('Id', 2)->value('Straat'))->toBe('Den Dolderlaan');

    $this->actingAs($this->manager)
        ->get("/leveranciers/{$astra}")
        ->assertSeeInOrder(['06-39398825', 'Den Dolderlaan']);
});

test('scenario 02: wijzigen van De Bron geeft melding technische storing en stuurt na 3 seconden door', function () {
    $bron = leverancierIdVan('De Bron');

    $this->actingAs($this->manager)
        ->get("/leveranciers/{$bron}")
        ->assertOk()
        ->assertSee('De Bron');

    $this->actingAs($this->manager)
        ->put("/leveranciers/{$bron}", geldigeGegevens([
            'Naam' => 'De Bron',
            'ContactPersoon' => 'Remco Veenstra',
            'LeverancierNummer' => 'L1023857736',
            'Straat' => 'Leon van Bonstraat',
            'Huisnummer' => '213',
            'Postcode' => '145XC',
            'Stad' => 'Lunteren',
        ]))
        ->assertOk()
        ->assertSee('Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens')
        ->assertDontSee('De wijzigingen zijn doorgevoerd')
        ->assertSee('}, 3000);', false)
        ->assertSee(route('leveranciers.show', $bron), false);

    expect(DB::table('leverancier')->where('Id', $bron)->value('Mobiel'))->toBe('06-34291234');
});

test('een dubbel leveranciernummer geeft een technische storing en wijzigt niets', function () {
    $astra = leverancierIdVan('Astra Sweets');

    $this->actingAs($this->manager)
        ->put("/leveranciers/{$astra}", geldigeGegevens(['LeverancierNummer' => 'L1029384719']))
        ->assertOk()
        ->assertSee('Door een technische storing');

    expect(DB::table('leverancier')->where('Id', $astra)->value('Mobiel'))->toBe('06-39398734');
});

test('wijzigen met een leeg verplicht veld wordt niet opgeslagen', function () {
    $astra = leverancierIdVan('Astra Sweets');

    $this->actingAs($this->manager)
        ->put("/leveranciers/{$astra}", geldigeGegevens(['Mobiel' => '']))
        ->assertSessionHasErrors('Mobiel');

    expect(DB::table('leverancier')->where('Id', $astra)->value('Mobiel'))->toBe('06-39398734');
});

test('een klant heeft geen toegang tot Wijzigen Leveranciers', function () {
    $klant = User::factory()->create(['role' => 'klant']);

    $this->actingAs($klant)->get('/leveranciers')->assertForbidden();
});

test('een niet ingelogde gebruiker wordt doorgestuurd naar de login', function () {
    $this->get('/leveranciers')->assertRedirect('/login');
});
