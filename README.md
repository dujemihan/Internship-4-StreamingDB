# StreamingDB

### Setup instructions

1. Create a new database in pgAdmin
2. Run `schema.sql`
3. Run all scripts under `seed/`, taking care of the following dependency "graph":

   * `manual.sql` must be first, everything else depends on it
   * `titles.sql`, `employees.sql`, `actors.sql`, `subscribers.sql` are independent (besides `manual.sql`)
   * `roles.sql` depends on `titles.sql` and `actors.sql`
   * `title\_genre.sql` depends on `titles.sql`
   * `subscriptions.sql` depends on `subscribers.sql`
   * `seasons.sql` depends on `titles.sql`
   * `episodes.sql` depends on `seasons.sql`
   * `orders.sql` depends on `subscribers.sql`
   * `purchases.sql` depends on `orders.sql` and `titles.sql`
   * `ratings.sql` depends on `subscribers.sql` and `titles.sql`
4. Execute queries from `queries.sql` as desired

