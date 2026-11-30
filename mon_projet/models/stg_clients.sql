select
    id as client_id,
    upper(trim(nom)) as nom_client,
    upper(pays) as code_pays
from {{ ref('raw_clients') }}