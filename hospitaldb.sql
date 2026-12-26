-- Patients
create table patients (
   patient_id         varchar primary key,
   first_name         varchar,
   last_name          varchar,
   gender             varchar,
   date_of_birth      date,
   contact_number     varchar,
   address            varchar,
   registration_date  date,
   insurance_provider varchar,
   insurance_number   varchar,
   email              varchar
);

-- Doctors
create table doctors (
   doctor_id        varchar primary key,
   first_name       varchar,
   last_name        varchar,
   specialization   varchar,
   phone_number     varchar,
   years_experience int,
   hospital_branch  varchar,
   email            varchar
);

-- Appointments
create table appointments (
   appointment_id   varchar primary key,
   patient_id       varchar,
   doctor_id        varchar,
   appointment_date date,
   appointment_time time,
   reason_for_visit varchar,
   status           varchar,
   foreign key ( patient_id )
      references patients ( patient_id ),
   foreign key ( doctor_id )
      references doctors ( doctor_id )
);

-- Treatments
create table treatments (
   treatment_id   varchar primary key,
   appointment_id varchar,
   treatment_type varchar,
   description    varchar,
   cost           float,
   treatment_date date,
   foreign key ( appointment_id )
      references appointments ( appointment_id )
);

-- Billing
create table billing (
   bill_id        varchar primary key,
   patient_id     varchar,
   treatment_id   varchar,
   bill_date      date,
   amount         float,
   payment_method varchar,
   payment_status varchar,
   foreign key ( patient_id )
      references patients ( patient_id ),
   foreign key ( treatment_id )
      references treatments ( treatment_id )
);

-- Count total number of appointments per doctor

select d.doctor_id,
       first_name
       || ' '
       || d.last_name as doctor,
       count(a.appointment_id) as qty
  from appointments a
  left join doctors d
on a.doctor_id = d.doctor_id
 group by d.doctor_id,
          d.first_name,
          d.last_name
 order by qty;



--show all treatments with patient name and doctor name
select *
  from treatments;
select *
  from appointments;


select t.treatment_type,
       treatment_id,
       t.description,
       d.first_name
       || ' '
       || d.last_name as doctor,
       p.first_name
       || ' '
       || p.last_name as patient
  from treatments t
  left join appointments a
on t.appointment_id = t.appointment_id
  left join doctors d
on d.doctor_id = a.doctor_id
  left join patients p
on p.patient_id = a.patient_id
 group by t.treatment_type,
          treatment_id,
          t.description,
          doctor,
          patient;



--find total treatment cost per patient

select *
  from treatments;
select *
  from appointments;
select *
  from patients;


select t.treatment_id,
       p.first_name as patient_name,
       sum(t.cost) as total_cost
  from appointments a
  left join treatments t
on a.appointment_id = t.appointment_id
  left join patients p
on p.patient_id = a.patient_id
 group by 1,
          2;



-- Count the number of appointments per hospital branch

select d.hospital_branch,
       count(a.appointment_id) as qty_of_app_per_branch
  from appointments a
  left join doctors d
on a.doctor_id = d.doctor_id
 group by 1;