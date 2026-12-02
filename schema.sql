create type title_status as enum ('announced', 'available', 'downloaded');
create type title_type as enum ('series', 'movie');
create type title_age as enum('U', '12', '15', '18');

create table title (
	id bigint generated always as identity primary key,
	name varchar(100) not null,
	release_year int not null,
	country varchar(25) not null,
	
	status title_status not null,
	type title_type not null,
	age title_age not null,
	trailer_available bool,

	unique (id, type)
);

create table season (
	id bigint generated always as identity primary key,
	number int not null,
	release_year int not null,
	title_id bigint not null,
	title_type title_type not null default 'series' check (title_type = 'series'),
	
	foreign key (title_id, title_type) references title (id, type),
	unique (title_id, number)
);

create table episode (
	id bigint generated always as identity primary key,
	season_id bigint not null,
	name varchar(100) not null,
	number int not null,
	duration_min int not null,

	foreign key (season_id) references season(id),
	unique (season_id, number)
);

create type role_type as enum ('main', 'secondary', 'guest');

create table actor (
	id bigint generated always as identity primary key,
	name varchar(20) not null,
	surname varchar(20) not null,
	country varchar(50) not null,
	dob date not null,
	active bool not null default true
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
	display_name varchar(10) not null,
	quality plan_quality not null,
	price decimal(5, 2) not null,
	max_screens int not null default 2,
	description varchar(1000)
);

create table subscriber (
	id bigint generated always as identity primary key,
	name varchar(20) not null,
	surname varchar(20) not null,
	dob date not null,
	city varchar(30) not null,
	email varchar(50) not null,
	country varchar(20) not null,

	constraint min_age check (dob <= CURRENT_DATE - INTERVAL '16 years')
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
	total_value decimal(6, 2) not null,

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
	foreign key (sub_id) references subscriber(id)
);

create table purchase (
	id bigint generated always as identity primary key,
	order_id bigint not null,
	title_id bigint not null,
	type purchase_type not null,
	foreign key (order_id) references sub_order(id),
	foreign key (title_id) references title(id)
);

create table rating (
	id bigint generated always as identity primary key,
	sub_id bigint not null,
	title_id bigint not null,
	date date not null default CURRENT_DATE,
	comment varchar(1000),
	rating int not null,
	check (rating between 1 and 10),
	foreign key (sub_id) references subscriber(id),
	foreign key (title_id) references title(id),
	unique (sub_id, title_id)
);

create type employee_role as enum ('admin', 'mod', 'support', 'editor');

create table employee (
	id bigint generated always as identity primary key,
	name varchar(20) not null,
	surname varchar(20) not null,
	dob date not null,
	role employee_role not null,
	contact varchar(50) not null,
	signed_nda bool not null default false,
	constraint min_age check (dob <= CURRENT_DATE - INTERVAL '18 years')
);
