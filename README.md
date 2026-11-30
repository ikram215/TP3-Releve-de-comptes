# TP3 - Relevé de comptes

## 1- Représentation graphique de l'arbre XML

```
┌────────┐
│ releve │
└───┬────┘
    ├── @RIB
    │
    │   ┌────────────┐
    ├───┤ dateReleve │
    │   └────────────┘
    │
    │   ┌───────┐
    ├───┤ solde │
    │   └───────┘
    │
    │   ┌────────────┐
    └───┤ operations │
        └─────┬──────┘
              ├── @dateDebut
              ├── @dateFin
              │
              │        ┌───────────┐
              └──(+)───┤ operation │
                       └─────┬─────┘
                             ├── @type (CREDIT | DEBIT)
                             ├── @date
                             ├── @montant
                             └── @description
```

`(+)` : l'élément `operation` peut apparaître une ou plusieurs fois.

## Resultat

### Relevé de compte (`releve.xsl`)

![Relevé de compte avec total des débits et des crédits](images/releve.png)

### Opérations de type CREDIT (`releve-credit.xsl`)

![Opérations de type CREDIT](images/credit.png)
