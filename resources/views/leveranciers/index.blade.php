<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Overzicht Leveranciers') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-6">
                <table class="w-full text-left border border-gray-400 border-collapse">
                    <thead>
                        <tr class="border-b border-gray-400">
                            <th class="py-2 px-3 border-r border-gray-400">Naam</th>
                            <th class="py-2 px-3 border-r border-gray-400">Contactpersoon</th>
                            <th class="py-2 px-3 border-r border-gray-400">Leveranciernummer</th>
                            <th class="py-2 px-3 border-r border-gray-400">Mobiel</th>
                            <th class="py-2 px-3 text-center">Leverancier Details</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($leveranciers as $leverancier)
                            <tr class="border-b border-gray-400">
                                <td class="py-2 px-3 border-r border-gray-400">{{ $leverancier->Naam }}</td>
                                <td class="py-2 px-3 border-r border-gray-400">{{ $leverancier->ContactPersoon }}</td>
                                <td class="py-2 px-3 border-r border-gray-400">{{ $leverancier->LeverancierNummer }}</td>
                                <td class="py-2 px-3 border-r border-gray-400">{{ $leverancier->Mobiel }}</td>
                                <td class="py-2 px-3 text-center">
                                    <a href="{{ route('leveranciers.show', $leverancier->Id) }}" title="Leverancier Details van {{ $leverancier->Naam }}" class="inline-block text-gray-800 hover:text-indigo-600">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 inline" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
                                            <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931zm0 0L19.5 7.125M18 14v4.75A2.25 2.25 0 0115.75 21H5.25A2.25 2.25 0 013 18.75V8.25A2.25 2.25 0 015.25 6H10" />
                                        </svg>
                                    </a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>

                <div class="mt-4">
                    {{ $leveranciers->links() }}
                </div>

                <div class="flex justify-end mt-6">
                    <a href="{{ route('dashboard') }}" class="inline-block border border-gray-500 px-10 py-2 text-gray-800 hover:bg-gray-100">Home</a>
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
