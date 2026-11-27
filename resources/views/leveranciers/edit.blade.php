<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Wijzig Leveranciergegevens') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-6">
                @isset($melding)
                    <div id="melding" class="mb-6 p-4 rounded-md {{ $gelukt ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800' }}">
                        {{ $melding }}
                    </div>
                @endisset

                <form method="POST" action="{{ route('leveranciers.update', $leverancier->Id) }}">
                    @csrf
                    @method('PUT')

                    @foreach ([
                        'Naam' => ['Naam', 'Naam', 50],
                        'ContactPersoon' => ['Contactpersoon', 'ContactPersoon', 50],
                        'LeverancierNummer' => ['Leveranciernummer', 'LeverancierNummer', 11],
                        'Mobiel' => ['Mobiel', 'Mobiel', 11],
                        'Straat' => ['Straatnaam', 'Straat', 50],
                        'Huisnummer' => ['Huisnummer', 'Huisnummer', 10],
                        'Postcode' => ['Postcode', 'Postcode', 7],
                        'Stad' => ['Stad', 'Stad', 50],
                    ] as $veld => [$label, $eigenschap, $max])
                        <div class="mb-4 grid grid-cols-[10rem_1fr] items-center gap-2">
                            <x-input-label :for="$veld" :value="$label . ':'" />
                            <div>
                                <x-text-input :id="$veld" :name="$veld" type="text" :maxlength="$max" class="block w-full" :value="old($veld, $leverancier->$eigenschap)" required />
                                <x-input-error :messages="$errors->get($veld)" class="mt-1" />
                            </div>
                        </div>
                    @endforeach

                    <div class="flex items-center justify-between mt-6">
                        <button type="submit" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Sla op</button>

                        <div class="flex gap-4">
                            <a href="{{ route('leveranciers.show', $leverancier->Id) }}" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Terug</a>
                            <a href="{{ route('dashboard') }}" class="inline-block border border-gray-500 px-8 py-2 text-gray-800 hover:bg-gray-100">Home</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    @isset($melding)
        <script>
            setTimeout(function () {
                window.location.href = "{{ route('leveranciers.show', $leverancier->Id) }}";
            }, 3000);
        </script>
    @endisset
</x-app-layout>
