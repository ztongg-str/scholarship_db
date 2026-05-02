create database scholarship_db;
-- delete database scholarship_db;
use scholarship_db;

show tables;


create table if not exists user(
	user_id int auto_increment primary key,
    username varchar(75),
    password varchar(50),
    dob date,
    phone varchar(25),
    address varchar(100)
); 

create table if not exists experience_info (
    experience_id  int           auto_increment primary key,
    start_date     date          not null,
    end_date       date,
    action_type    varchar(50)   not null,
    status         varchar(50)   not null,
    impact         text,
    user_id        int           not null,
    foreign key (user_id) references user(user_id)
);

create table if not exists preference_form (
    form_id           int           auto_increment primary key,
    budget            decimal(10,2),
    scholarship_type  varchar(100),
    location          varchar(100),
    degree            varchar(100)
);

create table if not exists chat (
    chat_id    int          auto_increment primary key,
    chat_name  varchar(100) not null,
    user_id    int          not null,
    foreign key (user_id) references user(user_id)
);

create table if not exists response (
    response_id     int          auto_increment primary key,
    question_value  text         not null,
    answer_value    text         not null,
    chat_id         int          not null,
    foreign key (chat_id) references chat(chat_id)
);

create table if not exists school (
    school_id       int          auto_increment primary key,
    school_name     varchar(150) not null,
    address         varchar(255),
    principle_name  varchar(100),
    phone_number    varchar(20)
);

create table if not exists scholarship_info (
    scholarship_id             int          auto_increment primary key,
    scholarship_name           varchar(150) not null,
    start_date                 date,
    end_date                   date,
    registration_start_date    date,
    registration_end_date      date,
    chat_id                    int,
    foreign key (chat_id) references chat(chat_id)
);

create table if not exists selection_major (
    major_id        int          auto_increment primary key,
    major_name      varchar(100) not null,
    school_id       int          not null,
    scholarship_id  int          not null,
    foreign key (school_id)      references school(school_id),
    foreign key (scholarship_id) references scholarship_info(scholarship_id)
);



-- ─────────────────────────────────────────
-- INSERT DATA FOR scholarship_db
-- ─────────────────────────────────────────

-- user
insert into user (username, password, dob, phone, address) values
('sokchea_kor',     'pass1234',  '2000-03-15', '012345601', 'Phnom Penh'),
('layhok_leng',     'pass1234',  '1999-07-22', '012345602', 'Siem Reap'),
('zhiangtong_him',  'pass1234',  '2001-01-10', '012345603', 'Battambang'),
('lundy_samolty',   'pass1234',  '2000-11-05', '012345604', 'Kampot'),
('bopha_chan',       'pass5678',  '1998-06-30', '012345605', 'Kandal'),
('ratha_sok',       'pass5678',  '2002-04-18', '012345606', 'Prey Veng'),
('sreymom_pich',    'pass5678',  '1997-09-25', '012345607', 'Takeo'),
('dara_nou',        'pass9012',  '2003-12-01', '012345608', 'Kampong Cham'),
('mony_keo',        'pass9012',  '2000-08-14', '012345609', 'Kratie'),
('vicheka_lim',     'pass9012',  '1999-02-28', '012345610', 'Phnom Penh');

-- school
insert into school (school_name, address, principle_name, phone_number) values
('Cambodia Academy of Digital Technology',  'Phnom Penh',     'Dr. Sovanratana',   '023900100'),
('Royal University of Phnom Penh',          'Phnom Penh',     'Dr. Chhay Lim',     '023880200'),
('Institute of Technology of Cambodia',     'Phnom Penh',     'Dr. Tola Nhem',     '023880300'),
('National University of Management',       'Phnom Penh',     'Dr. Sopheak Meas',  '023880400'),
('Paragon International University',        'Phnom Penh',     'Dr. Keo Ratanak',   '023880500'),
('Royal University of Agriculture',         'Phnom Penh',     'Dr. Bunna Sann',    '023880600'),
('University of Health Sciences',           'Phnom Penh',     'Dr. Vanna Prum',    '023880700'),
('Pannasastra University of Cambodia',      'Phnom Penh',     'Dr. Reaksa Heng',   '023880800'),
('Zaman University',                        'Phnom Penh',     'Dr. Ali Yusuf',     '023880900'),
('Western University',                      'Phnom Penh',     'Dr. Makara Chea',   '023881000');

-- chat
insert into chat (chat_name, user_id) values
('Scholarship Search Session 1',   1),
('JICA Inquiry',                   2),
('KOICA Options',                  3),
('ADB Scholarship Chat',           4),
('Erasmus Exploration',            5),
('DAAD Germany Chat',              6),
('Japan MEXT Discussion',          7),
('Fulbright Inquiry',              8),
('IELTS Scholarship Search',       9),
('General Scholarship Chat',       10),
('Masters Abroad Session',         1),
('Phnom Penh Local Grants',        2);

-- scholarship_info
insert into scholarship_info (scholarship_name, start_date, end_date, registration_start_date, registration_end_date, chat_id) values
('JICA Scholarship 2025',              '2025-09-01', '2027-08-31', '2025-01-01', '2025-03-31', 1),
('KOICA Global Korea Scholarship',     '2025-08-01', '2029-07-31', '2025-02-01', '2025-04-30', 2),
('ADB-JSP Scholarship',                '2025-09-01', '2027-08-31', '2025-01-15', '2025-04-15', 3),
('Erasmus Mundus 2025',                '2025-10-01', '2027-09-30', '2024-11-01', '2025-01-31', 4),
('DAAD Development Scholarship',       '2025-10-01', '2027-09-30', '2025-01-01', '2025-03-15', 5),
('Japan MEXT Scholarship',             '2025-04-01', '2028-03-31', '2024-12-01', '2025-01-31', 6),
('Fulbright Foreign Student Program',  '2025-08-01', '2027-05-31', '2025-02-01', '2025-05-15', 7),
('Chevening Scholarship UK',           '2025-09-01', '2026-08-31', '2024-08-01', '2024-11-05', 8),
('Australia Awards Scholarship',       '2025-07-01', '2027-06-30', '2025-02-01', '2025-04-30', 9),
('Chinese Government Scholarship',     '2025-09-01', '2028-06-30', '2025-01-01', '2025-03-01', 10),
('CADT Internal Scholarship',          '2025-10-01', '2026-09-30', '2025-07-01', '2025-08-31', 11),
('Hun Sen Scholarship Fund',           '2025-09-01', '2026-08-31', '2025-06-01', '2025-07-31', 12);

-- selection_major
insert into selection_major (major_name, school_id, scholarship_id) values
('Information Technology',          1,  1),
('Computer Science',                1,  2),
('Data Science',                    1,  3),
('Artificial Intelligence',         1,  11),
('Civil Engineering',               3,  1),
('Electrical Engineering',          3,  4),
('Mechanical Engineering',          3,  5),
('Environmental Science',           6,  6),
('Agronomy',                        6,  9),
('Public Health',                   7,  7),
('Medicine',                        7,  8),
('Business Administration',         4,  2),
('Finance and Banking',             4,  10),
('Economics',                       4,  3),
('International Relations',         2,  4),
('English Literature',              2,  8),
('Law',                             2,  5),
('Education',                       2,  12),
('Architecture',                    5,  6),
('Digital Marketing',               5,  11),
('Media and Communication',         8,  7),
('Social Work',                     8,  12),
('Tourism Management',              9,  9),
('Hospitality Management',          9,  10),
('Software Engineering',            10, 3);

-- experience_info
insert into experience_info (start_date, end_date, action_type, status, impact, user_id) values
('2022-06-01', '2022-12-31', 'internship',    'completed', 'Gained hands-on experience in web development',        1),
('2023-01-15', '2023-06-30', 'volunteer',     'completed', 'Taught coding to rural students in Kampong Cham',      2),
('2023-03-01', '2023-09-30', 'research',      'completed', 'Published paper on AI triage systems',                 3),
('2022-09-01', '2023-01-31', 'internship',    'completed', 'Worked at a fintech startup in Phnom Penh',            4),
('2023-07-01', null,         'part-time job', 'ongoing',   'Working as junior backend developer',                   5),
('2022-01-01', '2022-07-31', 'volunteer',     'completed', 'Community clean-up and environment awareness program',  6),
('2023-05-01', '2023-11-30', 'research',      'completed', 'Studied NLP models for Khmer language processing',     7),
('2023-08-01', null,         'internship',    'ongoing',   'Data analysis internship at local NGO',                 8),
('2022-04-01', '2022-10-31', 'leadership',    'completed', 'Led university robotics club for one semester',         9),
('2023-09-01', null,         'part-time job', 'ongoing',   'Freelance UI/UX design for local businesses',           10),
('2021-11-01', '2022-05-31', 'volunteer',     'completed', 'Scholarship mentoring for high school students',        1),
('2023-02-01', '2023-08-31', 'leadership',    'completed', 'Organized national hackathon with 200+ participants',   2);

-- preference_form
insert into preference_form (budget, scholarship_type, location, degree) values
(500.00,   'full',    'Japan',       'Masters'),
(0.00,     'full',    'South Korea', 'Masters'),
(1000.00,  'partial', 'Germany',     'Masters'),
(800.00,   'full',    'Europe',      'Masters'),
(0.00,     'full',    'USA',         'Masters'),
(0.00,     'full',    'Japan',       'Undergraduate'),
(1500.00,  'partial', 'UK',          'Masters'),
(0.00,     'full',    'Australia',   'Masters'),
(200.00,   'partial', 'China',       'Undergraduate'),
(0.00,     'full',    'Cambodia',    'Undergraduate'),
(300.00,   'partial', 'Cambodia',    'Masters'),
(0.00,     'full',    'USA',         'PhD');

-- response
insert into response (question_value, answer_value, chat_id) values
('What scholarships are available for IT students?',            'JICA, KOICA, and CADT Internal Scholarship are great options for IT.',                    1),
('What is the application deadline for JICA?',                  'The registration deadline for JICA 2025 is March 31, 2025.',                              1),
('Do I need IELTS for KOICA?',                                  'Yes, KOICA typically requires an English proficiency score. IELTS 5.5+ is recommended.',   2),
('What documents are needed for ADB scholarship?',              'You need transcripts, a recommendation letter, passport copy, and a study plan.',          3),
('Is Erasmus available for Cambodian students?',                'Yes, Cambodian students can apply through partner universities.',                           4),
('What is the DAAD scholarship for?',                           'DAAD supports graduate studies and research programs in Germany.',                          5),
('How competitive is the MEXT scholarship?',                    'MEXT is highly competitive. Strong academic results and Japanese interest help a lot.',     6),
('What field does Fulbright cover?',                            'Fulbright covers almost all academic fields for graduate study in the USA.',                 7),
('How long is the Chevening scholarship?',                      'Chevening covers one year of Masters study in the UK.',                                     8),
('Does Australia Awards cover living expenses?',                'Yes, it covers tuition, living allowance, and travel costs.',                               9),
('What majors qualify for the Chinese Government Scholarship?', 'Most majors qualify including engineering, medicine, business, and humanities.',            10),
('Is the CADT scholarship renewable?',                          'Yes, it is renewable each academic year based on performance.',                             11);


select * from user;
select * from preference_form;
select * from  experience_info;
select * from chat;
select * from response;
select * from scholarship_info;
select * from selection_major;
select * from school;






