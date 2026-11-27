<?php

use App\Support\Paginering;

// Unit-test 1: class-method offset() berekent hoeveel records overgeslagen worden
test('offset geeft het aantal over te slaan records voor een pagina', function () {
    $paginering = new Paginering(4);

    expect($paginering->offset(1))->toBe(0)
        ->and($paginering->offset(2))->toBe(4)
        ->and($paginering->offset(3))->toBe(8)
        ->and($paginering->offset(0))->toBe(0)
        ->and($paginering->offset(-5))->toBe(0);
});

// Unit-test 2: class-method aantalPaginas() berekent het totaal aantal pagina's
test('aantalPaginas rondt omhoog af en geeft minimaal 1 pagina', function () {
    $paginering = new Paginering(4);

    expect($paginering->aantalPaginas(6))->toBe(2)
        ->and($paginering->aantalPaginas(8))->toBe(2)
        ->and($paginering->aantalPaginas(9))->toBe(3)
        ->and($paginering->aantalPaginas(0))->toBe(1);
});
