create database healthcare_org;
use healthcare_org;

create table patients(
	patientID int primary key,
    name varchar(100),
    address varchar(100),
    DOB date,
    phone varchar(15),
    email varchar(100));
    
create table physicians(
	physicianID int primary key, 
    name varchar(100),
    speciality varchar(100),
    phone varchar(15),
    address varchar(100),
    email varchar(100));
   
create table appointments(
	appointmentID int primary key,
    appointmentDateTime datetime,
    AdmittedOn date,
    DischargedOn date,
    patientID int,
    physicianID int,
    foreign key(patientID) references patients(patientID),
    foreign key(physicianID) references physicians(physicianID));
    
    create table medications(
	medicationID int primary key,
    medicationName varchar(100),
    medicationStart date,
    medicationEnd date,
    dosage varchar(100),
    instructions varchar(200),
    patientID int,
    physicianID int,
    foreign key(patientID) references patients(patientID),
    foreign key(physicianID) references physicians(physicianID));
    
    create table diagnosis(
	diagnosisID int primary key,
    diagnosisCode varchar(100),
    diagnosisDesc varchar(200),
    diagnosisDate date,
    patientID int,
    physicianID int,
    foreign key(patientID) references patients(patientID),
    foreign key(physicianID) references physicians(physicianID));
    

create table medicalHistory(
	medicalHistoryID int primary key,
    patientID int,
    fromDate date,
    toDate date,
    diagnosisID int,
    medicationID int,
    physicianID int,
    foreign key(patientID) references patients(patientID),
    foreign key(physicianID) references physicians(physicianID),
    foreign key(diagnosisID) references diagnosis(diagnosisID),
    foreign key(medicationID) references medications(medicationID));
    

create table insurance(
	insuranceID int primary key,
    patientID int,
    policyNo varchar(100),
    insuranceComp varchar(150),
    coverageDetails varchar(100),
    foreign key(patientID) references patients(patientID));
  


create table procedures(
	procedureID int primary key,
    procedureCode varchar(100),
    procedureDesc varchar(200),
    procedureDate date,
    patientID int,
    physicianID int,
    foreign key(patientID) references patients(patientID),
    foreign key(physicianID) references physicians(physicianID));

describe patients;
describe physicians;
describe appointments;
describe medicalHistory;
describe diagnosis;
describe insurance;
describe medications;
describe procedures;

alter table patients modify column phone varchar(15);
insert into patients (patientID, name, address, DOB, phone, email) values
	(1, 'Siddharth Sharma', '123, Vasant Kunj, Delhi', '1985-05-18', '9999988888', 'siddharth.sharma@example.com'),
	(2, 'Anjali Patel', '456, Mira Road, Mumbai', '1990-03-12', '7777766666', 'anjali.patel@example.com'),
	(3, 'Rahul Singh', '789, Gomti Nagar, Lucknow', '1983-11-26', '8888877777', 'rahul.singh@example.com'),
	(4, 'Aarti Gupta', '234, Janakpuri, Delhi', '1978-09-14', '977766666', 'aarti.gupta@example.com'),
	(5, 'Karthik Reddy', '567, Jubilee Hills, Hyderabad', '1995-01-31', '9999988888', 'karthik.reddy@example.com'),
	(6, 'Pooja Desai', '890, Thane West, Mumbai', '1987-08-22', '7777766656', 'pooja.desai@example.com'),
	(7, 'Rajesh Kumar', '1234, Greater Kailash, Delhi', '1993-07-02', '0888877777', 'rajesh.kumar@example.com'),
	(8, 'Ananya Banerjee', '5678, Salt Lake City, Kolkata', '1980-04-11', '9977766666', 'ananya.banerjee@example.com'),
	(9, 'Amit Singhania', '9012, Malabar Hill, Mumbai', '1975-02-03', '9991088888', 'amit.singhania@example.com'),
	(10, 'Kavya Menon', '3456, Panampilly Nagar, Kochi', '1989-12-27', '5577746666', 'kavya.menon@example.com'),
	(11, 'Rajiv Gupta', '123, Hauz Khas, Delhi', '1992-06-08', '9999988834', 'rajiv.gupta@example.com'),
	(12, 'Mridula Nair', '456, Marathahalli, Bangalore', '1981-09-20', '7777556666', 'mridula.nair@example.com'),
	(13, 'Kunal Mehta', '789, Nariman Point, Mumbai', '1976-11-12', '8888977777', 'kunal.mehta@example.com'),
	(14, 'Neha Khanna', '234, Andheri West, Mumbai', '1998-02-01', '7771166666', 'neha.khanna@example.com'),
	(15, 'Rajni Verma', '567, Rohini, Delhi', '1984-04-25', '9999900888', 'rajni.verma@example.com'),
	(16, 'Amitava Das', '890, Salt Lake City, Kolkata', '1991-12-09', '0777766666', 'amitava.das@example.com'),
	(17, 'Deepak Rajput', '1234, Kalkaji, Delhi', '1979-10-02', '88888897777', 'deepak.rajput@example.com'),
	(18, 'Ankita Gupta', '5678, Pashan, Pune', '1993-05-18', '7777896666', 'ankita.gupta@example.com'),
	(19, 'Saurabh Shukla', '9012, Gomti Nagar, Lucknow', '1987-03-30', '9299988888', 'saurabh.shukla@example.com'),
	(20, 'Trisha Menon', '3456, Vyttila, Kochi', '1995-08-12', '8977766666', 'trisha.menon@example.com');

insert into physicians (physicianID, name ,address, phone, speciality) values
	(101, 'Dr. Anjali Sharma', '123, Karol Bagh, Delhi', '9999988888', 'Cardiology'),
	(102, 'Dr. Akash Gupta', '456, MG Road, Bangalore', '8888877777', 'Pediatrics'),
	(103, 'Dr. Neha Singh', '789, Powai, Mumbai', '7777766666', 'Oncology'),
	(104, 'Dr. Rajesh Patel', '234, Andheri West, Mumbai', '6666655555', 'Orthopedics'),
	(105, 'Dr. Rahul Mehra', '567, Gurgaon, Delhi', '9999944444', 'Neurology'),
	(106, 'Dr. Smita Shah', '890, Salt Lake City, Kolkata', '7777733333', 'Psychiatry'),
	(107, 'Dr. Sameer Jain', '1234, Kalkaji, Delhi', '8888822222', 'Cardiology'),
	(108, 'Dr. Nisha Gupta', '5678, Koregaon Park, Pune', '7777711111', 'Dermatology'),
	(109, 'Dr. Manoj Kumar', '9012, Noida, Delhi', '9999977777', 'ENT'),
	(110, 'Dr. Renuka Joshi', '3456, Kochi, Kerala', '7777799999', 'Gynecology'),
	(111, 'Dr. Alok Mishra', '7890, Hinjewadi, Pune', '8888866666', 'Ophthalmology'),
	(112, 'Dr. Rohan Desai', '2468, Jayanagar, Bangalore', '7777744444', 'Dentistry'),
	(113, 'Dr. Priya Singhania', '1357, Connaught Place, Delhi', '9999944444', 'Gastroenterology'),
	(114, 'Dr. Rakesh Sharma', '8642, Jubilee Hills, Hyderabad', '7777722222', 'Urology'),
	(115, 'Dr. Ritu Khanna', '7531, Aliganj, Lucknow', '8888881111', 'Dermatology'),
	(116, 'Dr. Siddharth Nair', '2468, Aundh, Pune', '7777774444', 'Orthopedics'),
	(117, 'Dr. Kavita Srinivasan', '349, MG Road, Bangalore', '9999966666', 'ENT'),
	(118, 'Dr. Deepak Gupta', '245, South Extension, Delhi', '7777755555', 'Cardiology'),
	(119, 'Dr. Anuja Reddy', '467, Kukatpally, Hyderabad', '8888899999', 'Neurology'),
	(120, 'Dr. Ravi Menon', '129, Vyttila, Kochi', '7777766666', 'Psychiatry');

insert into appointments (appointmentID, physicianID, patientID, appointmentDateTime) values
	(1, 101, 1, '2023-04-25 10:00:00'),
	(2, 102, 2, '2023-04-26 11:00:00'),
	(3, 103, 3, '2023-04-27 12:00:00'),
	(4, 104, 4, '2023-04-28 13:00:00'),
	(5, 105, 5, '2023-04-29 14:00:00'),
	(6, 106, 6, '2023-04-30 15:00:00'),
	(7, 107, 7, '2023-05-01 16:00:00'),
	(8, 108, 8, '2023-05-02 17:00:00'),
	(9, 109, 9, '2023-05-03 18:00:00'),
	(10, 110, 10, '2023-05-04 10:00:00'),
	(11, 111, 11, '2023-05-05 11:00:00'),
	(12, 112, 12, '2023-05-06 12:00:00'),
	(13, 113, 13, '2023-05-07 13:00:00'),
	(14, 114, 14, '2023-05-08 14:00:00'),
	(15, 115, 15, '2023-05-09 15:00:00'),
	(16, 116, 16, '2023-05-10 16:00:00'),
	(17, 117, 17, '2023-05-11 17:00:00'),
	(18, 118, 18, '2023-05-12 18:00:00'),
	(19, 119, 19, '2023-05-13 10:00:00'),
	(20, 120, 20, '2023-05-14 11:00:00');




insert into medications (medicationID, medicationName, dosage, instructions, patientID, physicianID) values
	(1, 'Aspirin', '100mg', 'Take once daily with food.', 4, 101),
	(2, 'Ibuprofen', '400mg', 'Take every 4-6 hours with food.', 8,105),
	(3, 'Amoxicillin', '500mg', 'Take every 8 hours on empty stomach.', 12, 109),
	(4, 'Lisinopril', '20mg', 'Take once daily in the morning.', 16, 113),
	(5, 'Metformin', '1000mg', 'Take twice daily with meals.', 20, 117),
	(6, 'Levothyroxine', '75mcg', 'Take once daily on empty stomach.', 5,102),
	(7, 'Simvastatin', '40mg', 'Take once daily in the evening.', 9, 106),
	(8, 'Cephalexin', '250mg', 'Take every 6 hours with food.', 13, 110),
	(9, 'Amlodipine', '10mg', 'Take once daily in the morning.', 17, 114),
	(10, 'Metoprolol', '50mg', 'Take twice daily with food.', 1, 118),
	(11, 'Lorazepam', '1mg', 'Take as needed for anxiety.', 2, 103),
	(12, 'Albuterol', '90mcg', 'Inhale every 4-6 hours as needed.', 6, 107),
	(13, 'Prednisone', '10mg', 'Take once daily with food.', 10, 111),
	(14, 'Omeprazole', '20mg', 'Take once daily on empty stomach.', 14, 115),
	(15, 'Furosemide', '40mg', 'Take once daily in the morning.', 18, 119),
	(16, 'Doxycycline', '100mg', 'Take every 12 hours with food.', 3, 102),
	(17, 'Gabapentin', '300mg', 'Take three times daily with food.', 7, 106),
	(18, 'Warfarin', '5mg', 'Take once daily with or without food.', 11, 110),
	(19, 'Hydrochlorothiazide', '25mg', 'Take once daily in the morning.', 15, 114),
	(20, 'Lantus', '100units', 'Inject once daily at bedtime.', 19, 118);

insert into diagnosis (diagnosisID, diagnosisCode, diagnosisDesc, diagnosisDate, patientID, physicianID) values
	(1, 'A01.0', 'Typhoid fever', '2022-01-01', 1, 101),
	(2, 'B34.9', 'Viral infection, unspecified', '2022-01-02', 2, 102),
	(3, 'J01.90', 'Acute sinusitis, unspecified', '2022-01-03', 3, 103),
	(4, 'I10', 'Essential (primary) hypertension', '2022-01-04', 4, 104),
	(5, 'R21', 'Rash and other nonspecific skin eruption', '2022-01-05', 5, 105),
	(6, 'J20.9', 'Acute bronchitis, unspecified', '2022-01-06', 6, 116),
	(7, 'J02.9', 'Acute pharyngitis, unspecified', '2022-01-07', 7, 117),
	(8, 'R50.9', 'Fever, unspecified', '2022-01-08', 8, 108),
	(9, 'M54.5', 'Low back pain', '2022-01-09', 9, 119),
	(10, 'M79.1', 'Myalgia', '2022-01-10', 10, 110),
	(11, 'M72.0', 'Palindromic rheumatism', '2022-01-11', 11, 111),
	(12, 'D48.9', 'Neoplasm of uncertain behavior of unspecified site', '2022-01-12', 12, 112),
	(13, 'H25.9', 'Unspecified age-related cataract', '2022-01-13', 13, 113),
	(14, 'H54.7', 'Unspecified visual loss', '2022-01-14', 14, 114),
	(15, 'D12.9', 'Benign neoplasm of colon, unspecified', '2022-01-15', 15, 115),
	(16, 'K21.9', 'Gastro-esophageal reflux disease without esophagitis', '2022-01-16', 16, 116),
	(17, 'E11.9', 'Type 2 diabetes mellitus without complications', '2022-01-17', 17, 107),
	(18, 'G43.909', 'Migraine, not intractable, without status migrainosus', '2022-01-18', 18, 108),
	(19, 'G44.209', 'Tension-type headache, unspecified, not intractable', '2022-01-19', 19, 109),
	(20, 'R07.9', 'Chest pain, unspecified', '2022-01-20', 20, 120);
    
    insert into medicalHistory (medicalHistoryID, patientID, diagnosisID, medicationID,physicianID) values
	(1, 1, 1, 1,101),
	(2, 2, 2, 2,102),
	(3, 3, 3, 3,103),
	(4, 4, 4, 4,104),
	(5, 5, 5, 5,105),
	(6, 6, 6, 6,106),
	(7, 7, 7, 7,107),
	(8, 8, 8, 8,108),
	(9, 9, 9, 9,109),
	(10, 10, 10, 10,110),
	(11, 11, 11, 11,111),
	(12, 12, 12, 12,112),
	(13, 13, 13, 13,113),
	(14, 14, 14, 14,114),
	(15, 15, 15, 15,115),
	(16, 16, 16, 16,116),
	(17, 17, 17, 17,117),
	(18, 18, 18, 18,118),
	(19, 19, 19, 19,119),
	(20, 20, 20, 20,120);
    
    insert into insurance (insuranceID, patientID, policyNo, insuranceComp, coverageDetails) values
	(1, 4, 'POL001', 'ABC Insurance', 'Hospitalization'),
	(2, 8, 'POL002', 'XYZ Insurance', 'Dental and vision'),
	(3, 12, 'POL003', 'PQR Insurance', 'Maternity care'),
	(4, 16, 'POL004', 'DEF Insurance', 'Prescription drugs'),
	(5, 20, 'POL005', 'MNO Insurance', 'Mental health'),
	(6, 5, 'POL006', 'ABC Insurance', 'Emergency services'),
	(7, 9, 'POL007', 'XYZ Insurance', 'Physical therapy'),
	(8, 13, 'POL008', 'PQR Insurance', 'Outpatient services'),
	(9, 17, 'POL009', 'DEF Insurance', 'Lab tests'),
	(10, 1, 'POL010', 'MNO Insurance', 'Pediatric services'),
	(11, 2, 'POL011', 'ABC Insurance', 'Ambulance services'),
	(12, 6, 'POL012', 'XYZ Insurance', 'Chiropractic services'),
	(13, 10, 'POL013', 'PQR Insurance', 'Home health services'),
	(14, 14, 'POL014', 'DEF Insurance', 'Rehabilitation services'),
	(15, 18, 'POL015', 'MNO Insurance', 'Diagnostic imaging'),
	(16, 3, 'POL016', 'ABC Insurance', 'Urgent care'),
	(17, 7, 'POL017', 'XYZ Insurance', 'Skilled nursing care'),
	(18, 11, 'POL018', 'PQR Insurance', 'Hospice and palliative care'),
	(19, 15, 'POL019', 'DEF Insurance', 'Inpatient care'),
	(20, 19, 'POL020', 'MNO Insurance', 'Specialist care');

insert into procedures (procedureID, procedureCode, procedureDesc, procedureDate, patientID, physicianID) values
	(1, 'P01', 'Appendectomy', '2022-02-12', 1,101 ),
	(2, 'P02', 'Knee Replacement', '2022-03-15', 2,102),
	(3, 'P03', 'Gallbladder Surgery', '2022-04-22', 3, 103),
	(4, 'P04', 'Cataract Surgery', '2022-05-02', 2,113),
	(5, 'P05', 'Heart Bypass Surgery', '2022-06-08', 7, 111),
	(6, 'P06', 'Colonoscopy', '2022-07-11', 4, 108),
	(7, 'P07', 'Hip Replacement', '2022-08-19', 8, 104),
	(8, 'P08', 'Laser Eye Surgery', '2022-09-25', 5, 102),
	(9, 'P09', 'Hernia Repair', '2022-10-31', 1, 115),
	(10, 'P10', 'Angioplasty', '2022-11-15', 3, 117),
	(11, 'P11', 'Root Canal', '2022-12-22', 2, 106),
	(12, 'P12', 'Tonsillectomy', '2023-01-03', 7, 113),
	(13, 'P13', 'Joint Fusion', '2023-02-10', 4, 112),
	(14, 'P14', 'Lung Biopsy', '2023-03-18', 8, 109),
	(15, 'P15', 'Laparoscopic Surgery', '2023-04-25', 5, 104),
	(16, 'P16', 'Coronary Stent', '2023-05-02', 1, 105),
	(17, 'P17', 'Gastroscopy', '2023-06-13', 3, 117),
	(18, 'P18', 'Tubal Ligation', '2023-07-19', 2, 106),
	(19, 'P19', 'Skin Biopsy', '2023-08-24', 7, 103),
	(20, 'P20', 'Prostatectomy', '2023-09-30', 4, 108);

select * from patients;
select * from physicians;
select * from appointments;
select * from medicalHistory;
select * from insurance;
select * from medications;
select * from diagnosis;
select * from procedures;
