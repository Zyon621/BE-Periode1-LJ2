# Class-diagram - Jamin (opdracht 3)

Userstory 01: Wijzigen leverancier

```mermaid
classDiagram
    class Controller {
        <<abstract>>
    }
    class LeverancierController {
        +int PER_PAGINA = 4
        -LeverancierModel leverancierModel
        +index(Request) View
        +show(int leverancierId) View
        +edit(int leverancierId) View
        +update(Request, int leverancierId) View
    }
    class DatabaseModel {
        <<abstract>>
        #PDO pdo
        #callProcedure(string procedure, array parameters) array
        #callProcedureFirst(string procedure, array parameters) object
    }
    class LeverancierModel {
        +getPagina(int limit, int offset) array
        +getAantal() int
        +getDetails(int leverancierId) object
        +wijzig(int leverancierId, array gegevens) object
    }
    class Paginering {
        -int perPagina
        +perPagina() int
        +offset(int pagina) int
        +aantalPaginas(int totaalRecords) int
    }

    Controller <|-- LeverancierController
    DatabaseModel <|-- LeverancierModel
    LeverancierController --> LeverancierModel : gebruikt
    LeverancierController --> Paginering : gebruikt
    LeverancierModel ..> sp_GetLeveranciersPagina : CALL
    LeverancierModel ..> sp_GetAantalLeveranciers : CALL
    LeverancierModel ..> sp_GetLeverancierDetails : CALL
    LeverancierModel ..> sp_WijzigLeverancier : CALL
```

## Database (relaties)

```mermaid
erDiagram
    Contact ||--o{ Leverancier : "ContactId"
    Leverancier ||--o{ ProductPerLeverancier : "LeverancierId"
    Product ||--o{ ProductPerLeverancier : "ProductId"
    Product ||--o{ Magazijn : "ProductId"
    Product ||--o{ ProductPerAllergeen : "ProductId"
    Allergeen ||--o{ ProductPerAllergeen : "AllergeenId"
```
