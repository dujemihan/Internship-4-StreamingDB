-- Small, self-contained and mostly manual tables

-- Countries
insert into country (code, name) values ('PE', 'Peru');
insert into country (code, name) values ('HN', 'Honduras');
insert into country (code, name) values ('MG', 'Madagascar');
insert into country (code, name) values ('FR', 'France');
insert into country (code, name) values ('FI', 'Finland');
insert into country (code, name) values ('KG', 'Kyrgyzstan');
insert into country (code, name) values ('ID', 'Indonesia');
insert into country (code, name) values ('CZ', 'Czech Republic');
insert into country (code, name) values ('CN', 'China');
insert into country (code, name) values ('JP', 'Japan');
insert into country (code, name) values ('PH', 'Philippines');
insert into country (code, name) values ('ZA', 'South Africa');

-- Genres
insert into genre (name) values ('horror'), ('thriller'), ('action'), ('documentary'),
	('musical');

-- Plans
insert into plan (display_name, quality, price, max_screens) values
	('Starter', 'HD', 12.99, 1),
	('Basic', 'HD', 14.49, 3),
	('Standard', 'FHD', 16.99, 3),
	('Premium', 'UHD', 19.49, 3),
	('Ultra', 'UHD', 22.99, 10);