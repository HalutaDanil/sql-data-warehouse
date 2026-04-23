select
    coalesce("user".name, 'not defined') as name
    , coalesce("user".lastname, 'not defined') as lastname
    , balance.type
    , sum(balance.money) as volume
    , coalesce(rate.name, 'not defined') as currency_name
    , coalesce(rate.rate_to_usd, 1) as last_rate_to_usd
    , sum(balance.money) * coalesce(rate.rate_to_usd, 1) as total_volume_in_usd
from balance
    full join "user" on "user".id = balance.user_id
    full join (
        select
            id
            , name
            , rate_to_usd
        from
            (
                select
                    *
                    , row_number()
                        over (partition by id order by updated desc)
                        as rn
                from currency
            ) temp
        where rn = 1
    ) as rate on rate.id = balance.currency_id
group by
    coalesce("user".name, 'not defined')
    , coalesce("user".lastname, 'not defined')
    , balance.type
    , coalesce(rate.name, 'not defined')
    , coalesce(rate.rate_to_usd, 1)
order by
    name desc
    , lastname
    , balance.type;
