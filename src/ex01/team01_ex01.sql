select
    coalesce("user".name, 'not defined') as name
    , coalesce("user".lastname, 'not defined') as lastname
    , curr.name as currency_name
    , balance.money
    * coalesce(previev.rate_to_usd, next.rate_to_usd) as currency_in_usd
from balance
    left join "user"
        on "user".id = balance.user_id
    join (
        select distinct on (id)
            id
            , name
        from currency
        order by id, updated desc
    ) as curr
        on curr.id = balance.currency_id
    left join
        lateral (
            select c.rate_to_usd
            from currency c
            where
                c.id = balance.currency_id
                and c.updated <= balance.updated
            order by c.updated desc
            limit 1
        ) as previev
        on true
    left join
        lateral (
            select c.rate_to_usd
            from currency c
            where
                c.id = balance.currency_id
                and c.updated > balance.updated
            order by c.updated asc
            limit 1
        ) as next
        on true
order by
    name desc
    , lastname asc
    , currency_name asc;
