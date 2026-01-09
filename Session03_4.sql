-- Tạo schema hospital
create schema hospital;

-- Tạo bảng Patients
create table hospital.patients (
	patient_id serial primary key,
	full_name varchar(100) not null,
	date_of_birth date,
	sex varchar(10),
	address text not null,
	phone varchar(15) not null
);

-- Tạo bảng Departments
create table hospital.departments (
	department_id serial primary key,
	department_name varchar(200) not null,
	de_location text
);

-- Tạo bảng Doctors
create table hospital.doctors (
	doctor_id serial primary key,
	full_name varchar(100) not null,
	phone varchar(15) not null,
	specialization text not null,
	department_id int references hospital.departments(department_id)
);

-- Tạo bảng Medical_Records
create table hospital.medical_records (
	record_id serial primary key,
	visit_date date not null,
	diagnoisis text not null,
	treatment_plan text not null,
	patient_id int references hospital.patients(patient_id),
	doctor_id int references hospital.doctors(doctor_id)
);