create table patient (
  patient_id int primary key,
  patient_name varchar(100)
);

create table patient_phone (
  phone_id int primary key,
  patient_id int,
  phone_number varchar(15),
  foreign key (patient_id) references patient(patient_id)
);

create table hospital (
  hospital_id int primary key,
  hospital_name varchar(100)
);

create table doctor (
  doctor_id int primary key,
  doctor_name varchar(100),
  experience int,
  hospital_id int,
  foreign key (hospital_id) references hospital(hospital_id)
);

create table doctor_specialization (
  doctor_id int,
  specialization varchar(100),
  primary key (doctor_id, specialization),
  foreign key (doctor_id) references doctor(doctor_id)
);

create table appointment (
  appointment_id int primary key,
  appointment_date date,
  patient_id int,
  foreign key (patient_id) references patient(patient_id)
);

create table diagnosis (
  diagnosis_id int primary key,
  patient_id int,
  doctor_id int,
  diagnosis varchar(255),
  foreign key (patient_id) references patient(patient_id),
  foreign key (doctor_id) references doctor(doctor_id)
);

create table treatment (
  treatment_id int primary key,
  diagnosis_id int,
  treatment_name varchar(255),
  foreign key (diagnosis_id) references diagnosis(diagnosis_id)
);

create table prescription (
  prescription_id int primary key,
  patient_id int,
  doctor_id int,
  foreign key (patient_id) references patient(patient_id),
  foreign key (doctor_id) references doctor(doctor_id)
);

create table medicine (
  medicine_id int primary key,
  medicine_name varchar(100),
  medicine_price decimal(10,2)
);

create table prescription_medicine (
  prescription_id int,
  medicine_id int,
  primary key (prescription_id, medicine_id),
  foreign key (prescription_id) references prescription(prescription_id),
  foreign key (medicine_id) references medicine(medicine_id)
);

create table bill (
  bill_id int primary key,
  appointment_id int,
  bill_amount decimal(10,2),
  payment_status varchar(20),
  date date,
  foreign key (appointment_id) references appointment(appointment_id)
);


create table consultation (
  consultation_id int primary key,
  appointment_id int,
  consultation_date date,
  notes varchar(255),
  foreign key (appointment_id) references appointment(appointment_id)
);

create table consultation_doctor (
  consultation_id int,
  doctor_id int,
  contribution varchar(100),
  primary key (consultation_id, doctor_id),
  foreign key (consultation_id) references consultation(consultation_id),
  foreign key (doctor_id) references doctor(doctor_id)
);


drop table diagnosis;

create table diagnosis (
  diagnosis_id int primary key,
  consultation_id int,
  diagnosis varchar(255),
  foreign key (consultation_id) references consultation(consultation_id)
);

drop table prescription;

create table prescription (
  prescription_id int primary key,
  consultation_id int,
  foreign key (consultation_id) references consultation(consultation_id)
);




insert into patient values
(1, 'john doe'),
(2, 'alice smith'),
(3, 'bob johnson'),
(4, 'emma brown'),
(5, 'chris lee');

select * from patient ;

insert into patient_phone values
(1, 1, '9876543210'),
(2, 2, '9123456780'),
(3, 3, '9988776655'),
(4, 4, '9090909090'),
(5, 5, '8888888888');

insert into hospital values
(1, 'city hospital'),
(2, 'apollo hospital'),
(3, 'global care'),
(4, 'sunrise clinic'),
(5, 'metro hospital');

insert into doctor values
(1, 'dr. smith', 10, 1),
(2, 'dr. adams', 8, 2),
(3, 'dr. clark', 12, 3),
(4, 'dr. patel', 6, 4),
(5, 'dr. khan', 15, 5);

insert into doctor_specialization values
(1, 'cardiology'),
(2, 'neurology'),
(3, 'orthopedics'),
(4, 'dermatology'),
(5, 'general medicine');

insert into appointment values
(1, '2026-04-20', 1),
(2, '2026-04-21', 2),
(3, '2026-04-22', 3),
(4, '2026-04-23', 4),
(5, '2026-04-24', 5);

insert into consultation values
(1, 1, '2026-04-20', 'routine checkup'),
(2, 2, '2026-04-21', 'headache issue'),
(3, 3, '2026-04-22', 'knee pain'),
(4, 4, '2026-04-23', 'skin allergy'),
(5, 5, '2026-04-24', 'fever');

insert into consultation_doctor values
(1, 1, 'primary'),
(2, 2, 'primary'),
(3, 3, 'primary'),
(4, 4, 'primary'),
(5, 5, 'primary');

insert into diagnosis values
(1, 1, 'high bp'),
(2, 2, 'migraine'),
(3, 3, 'arthritis'),
(4, 4, 'eczema'),
(5, 5, 'viral fever');

insert into prescription values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

insert into medicine values
(1, 'amlodipine', 50.00),
(2, 'paracetamol', 10.00),
(3, 'ibuprofen', 20.00),
(4, 'cetirizine', 15.00),
(5, 'azithromycin', 80.00);

insert into prescription_medicine values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

insert into bill values
(1, 1, 500.00, 'paid', '2026-04-20'),
(2, 2, 700.00, 'paid', '2026-04-21'),
(3, 3, 650.00, 'pending', '2026-04-22'),
(4, 4, 400.00, 'paid', '2026-04-23'),
(5, 5, 550.00, 'pending', '2026-04-24');


select p.patient_id , p.patient_name , c.consultation_id, c.consultation_date, c.notes, 
		d.doctor_id, d.doctor_name, cd.contribution, dg.diagnosis, m.medicine_name, 
		m.medicine_price
		from patient p 
		join appointment a on p.patient_id = a.patient_id 
		join consultation c on a.appointment_id =c.appointment_id 
		join consultation_doctor cd on c.consultation_id  = cd.consultation_id 
		join doctor d on cd.doctor_id = d.doctor_id 
		left join diagnosis dg on c.consultation_id = dg.consultation_id 
		left join prescription pr on c.consultation_id = pr.consultation_id 
		left join prescription_medicine pm  on pr.prescription_id  =pm.prescription_id 
		left join medicine  m on pm.medicine_id = m.medicine_id 
		where p.patient_id =1;
	

select d.doctor_id , d.doctor_name, 
count (cd.consultation_id ) as total_consultaions
from doctor d
 join consultation_doctor cd  on d.doctor_id = cd.doctor_id
 group by d.doctor_id, d.doctor_name 
 order by total_consultaions desc;


select p.patient_id, p.patient_name, sum(b.bill_amount) as total_outstanding
from patient p
join appointment a on p.patient_id = a.patient_id
join bill b  on a.appointment_id = b.appointment_id
where b.payment_status = 'pending'
group by p.patient_id ,p.patient_name;


begin transaction ;
insert into consultation values (6,1,'2026-04-28','follow--up visit');
insert into diagnosis values (6,6,'mild hypertensio');
insert into prescription values(6,6);
insert into medicine values(6,'losartan',60.00);
insert into  prescription_medicine values (6,6);
insert into bill values (6,1,800.00,'pending ','2026-04-28')
commit ;

select * from consultation;

select * from diagnosis;

select * from prescription;

select * from medicine;

select * from bill;

