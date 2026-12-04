create table country (
	id bigint generated always as identity primary key,
	code char(2) not null,
	name varchar(50) not null,
	unique (code)
);

create table genre (
	id bigint generated always as identity primary key,
	name text
);

create type title_status as enum ('announced', 'available', 'downloaded');
create type title_type as enum ('series', 'movie');
create type title_age as enum('U', '12', '15', '18');

create table title (
	id bigint generated always as identity primary key,
	name text not null,
	release_year int not null,
	country_id bigint not null,
	status title_status not null,
	type title_type not null,
	age title_age not null,
	trailer_available bool not null,
	check (release_year > 0),
	foreign key (country_id) references country(id)
);

create table title_genre (
	id bigint generated always as identity primary key,
	title_id bigint not null,
	genre_id bigint not null,
	foreign key (title_id) references title(id),
	foreign key (genre_id) references genre(id),
	unique (title_id, genre_id)
);

create table season (
	id bigint generated always as identity primary key,
	number int not null,
	release_year int not null,
	title_id bigint not null,
	foreign key (title_id) references title(id),
	check (number > 0),
	check (release_year > 0),
	unique (title_id, number)
);

create table episode (
	id bigint generated always as identity primary key,
	season_id bigint not null,
	name text not null,
	number int not null,
	duration_min int not null,
	foreign key (season_id) references season(id),
	check (duration_min > 0),
	check (number > 0),
	unique (season_id, number)
);

create type role_type as enum ('main', 'secondary', 'guest');

create table actor (
	id bigint generated always as identity primary key,
	name varchar(20) not null,
	surname varchar(20) not null,
	country_id bigint not null,
	dob date not null,
	active bool not null default true,
	foreign key (country_id) references country(id)
);

create table role (
	id bigint generated always as identity primary key,
	actor_id bigint not null,
	title_id bigint not null,
	character_name varchar(50) not null,
	type role_type not null,
	foreign key (actor_id) references actor(id),
	foreign key (title_id) references title(id),
	unique (actor_id, title_id, character_name)
);

create type plan_quality as enum ('HD', 'FHD', 'UHD');

create table plan (
	id bigint generated always as identity primary key,
	display_name text not null,
	quality plan_quality not null,
	price decimal(10, 2) not null,
	max_screens int not null default 2,
	description text,
	check (price >= 0),
	check (max_screens > 0),
	unique (display_name)
);

create table subscriber (
	id bigint generated always as identity primary key,
	name varchar(50) not null,
	surname varchar(50) not null,
	dob date not null,
	city varchar(30) not null,
	email varchar(50) not null,
	country_id bigint not null,
	constraint min_age check (dob <= CURRENT_DATE - INTERVAL '16 years'),
	foreign key (country_id) references country(id),
	unique(email)
);

create type sub_status as enum ('active', 'canceled', 'expired');

create extension if not exists btree_gist;

create table subscription (
	id bigint generated always as identity primary key,
	plan_id bigint not null,
	sub_id bigint not null,
	start_date date not null,
	end_date date not null,
	status sub_status not null default 'active',
	total_value decimal(10, 2) not null,
	check (total_value >= 0),
	foreign key (plan_id) references plan(id),
	foreign key (sub_id) references subscriber(id),
	constraint valid_range check (start_date <= end_date),
	constraint no_overlapping_subscriptions exclude using gist (
        sub_id with =,
        daterange(start_date, end_date, '[]') with &&
    )
);

create type purchase_type as enum ('buy', 'rent');

create table sub_order (
	id bigint generated always as identity primary key,
	sub_id bigint not null,
	purchase_time timestamp not null default now(),
	subtotal decimal(10, 2) not null,
	check (subtotal >= 0),
	foreign key (sub_id) references subscriber(id)
);

create table purchase (
	id bigint generated always as identity primary key,
	order_id bigint not null,
	title_id bigint not null,
	type purchase_type not null,
	price decimal(10, 2) not null,
	foreign key (order_id) references sub_order(id),
	foreign key (title_id) references title(id),
	check (price >= 0),
	unique (order_id, title_id, type)
);

create table rating (
	id bigint generated always as identity primary key,
	sub_id bigint not null,
	title_id bigint not null,
	created_at timestamp not null default now(),
	updated_at timestamp not null default now(),
	comment text,
	rating int not null,
	check (rating between 1 and 10),
	check (created_at <= updated_at),
	foreign key (sub_id) references subscriber(id),
	foreign key (title_id) references title(id),
	unique (sub_id, title_id)
);

create type employee_role as enum ('admin', 'mod', 'support', 'editor');

create table employee (
	id bigint generated always as identity primary key,
	name varchar(50) not null,
	surname varchar(50) not null,
	dob date not null,
	role employee_role not null,
	contact text not null,
	signed_nda bool not null default false,
	constraint min_age check (dob <= CURRENT_DATE - INTERVAL '18 years')
);

