<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Leverancier Details') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-6">
                <table class="w-full text-left border border-gray-400 border-collapse mb-6">
                    <tbody>
                        @foreach ([
                            'Naam' => $leverancier->Naam,
                            'Contactpersoon' => $leverancier->ContactPersoon,
                            'Leveranciernummer' => $leverancier->LeverancierNummer,
                            'Mobiel' => $leverancier->Mobiel,
                            'Straatnaam' => $leverancier->Straat,
                            'Huisnummer' => $leverancier->Huisnummer,
                            'Postcode' => $leverancier->Postcode,
                            'Stad' => $leverancier->Stad,
                        ] as $label => $waarde)
                            <tr class="border-b border-gray-400">
                                <th class="py-2 px-3 border-r border-gray-400 w-1/2 font-normal">{{ $label }}</th>
                                <td class="py-2 px-3">{{ $waarde }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>

                <div class="flex items-center justify-between">
                    <a href="{{ route('leveranciers.edit', $leverancier->Id) }}" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Wijzig</a>

                    <div class="flex gap-4">
                        <a href="{{ route('leveranciers.index') }}" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Terug</a>
                        <a href="{{ route('dashboard') }}" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Home</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
