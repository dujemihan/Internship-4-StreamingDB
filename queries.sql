select t.*, g.name from title t
	inner join title_genre tg on tg.title_id = t.id
	inner join genre g on tg.genre_id = g.id
	where t.release_year = 2025
	and g.name = 'horror';

select a.name, a.surname, t.name, r.character_name from role r
	inner join title t on t.id = r.title_id
	inner join actor a on a.id = r.actor_id;

select * from title t
	where t.release_year = 2025;

select * from title t
	where t.age = '18';

select * from episode e
	where e.duration_min >= 60;

select * from title t
	where t.trailer_available = true;

select * from actor a
	where a.dob <= '1985-01-01';

select * from actor a
	where a.active = true;

select * from subscriber s
	where s.city = 'Split';

select * from subscriber s
	where s.email like '%@gmail.com';

select * from subscriber s
	where s.dob > CURRENT_DATE - INTERVAL '25 years';

select * from plan p
	where p.price >= 12;

select s.*, p.display_name as plan from subscription s
	inner join plan p on p.id = s.plan_id
	where p.display_name = 'Premium';

select * from subscription s
	where s.end_date > CURRENT_DATE;

select * from employee e
	where e.signed_nda = true;

select t.*, c.name as country from title t
	inner join country c on c.id = t.country_id
	where c.code = 'CN'
	order by t.name asc;

select t.name as title, count(e.id) as num_episodes from title t
	inner join season s on s.title_id = t.id
	inner join episode e on e.season_id = s.id
	group by t.name;
