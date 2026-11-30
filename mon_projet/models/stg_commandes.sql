select
    id_cmd as commande_id,
    id_client as client_id,
    cast(montant_ht as decimal(10,2)) as montant_ht,
    cast(date_cmd as date) as date_commande,
    cast(montant_ht * 1.2 as decimal(10,2)) as montant_ttc
from {{ ref('raw_commandes') }}