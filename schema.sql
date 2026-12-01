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
