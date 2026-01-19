Create database TienTho_Book1 
Use TienTho_Book1

Create table Customer 
( C_ID nvarchar (10) not null, 
C_Fullname nvarchar (50),
);
ALTER TABLE Customer
ADD PRIMARY KEY (C_ID);

CREATE TABLE Publisher(
P_ID nvarchar (10) not null, 
P_Name nvarchar (50), 
P_Address nvarchar(50), 
Hotline nvarchar (15),
Primary key(P_ID)
);
CREATE TABLE Category (
Cate_ID nvarchar(10) not null, 
CategoryName nvarchar (50),
Primary key(Cate_ID)
);

CREATE TABLE Author(
A_ID nvarchar (10) not null, 
A_Fullname nvarchar(50),
Primary key (A_ID)
);

CREATE TABLE Book( 
B_ID nvarchar (10) not null,
Bookname nvarchar (30), 
Quantity nvarchar (20), 
Price money ,
A_ID nvarchar(10),
Cate_ID nvarchar(10),
P_ID nvarchar(10),
Primary key (B_ID),
Foreign Key(A_ID) References Author(A_ID), 
Foreign Key(Cate_ID) References Category(Cate_ID),
Foreign Key(P_ID) References Publisher(P_ID)
);
CREATE TABLE Staff(
S_ID nvarchar(10) not null, 
S_Fullname nvarchar (50), 
Gender nvarchar (10), 
DoB date, 
Phonenumber nvarchar (15), 
E_address nvarchar (50), 
Primary key (S_ID)
);

CREATE TABLE Supplier(
Supp_ID nvarchar(10) not null, 
Supp_Fullname nvarchar (50), 
E_address nvarchar (50), 
Primary key (Supp_ID)
);
CREATE TABLE Input_sheet (
 Input_sheet_ID nvarchar (10) not null, 
 Date_time datetime,
 S_ID nvarchar (10),
 Supp_ID nvarchar(10),
 Primary key (Input_sheet_ID),
 Foreign Key(S_ID) References Staff (S_ID),  
 Foreign Key(Supp_ID) References Supplier (Supp_ID)
 );

 CREATE TABLE Detail_Input_sheet (
Input_sheet_ID nvarchar(10) not null,
B_ID nvarchar(10) not null, 
Quantity int, 
Price money,
Primary key(Input_sheet_ID,B_ID),
Foreign Key(Input_sheet_ID) References Input_sheet(Input_sheet_ID), 
Foreign Key(B_ID) References Book(B_ID)
);
CREATE TABLE Output_sheet (
 Output_sheet_ID nvarchar (10) not null, 
 Date_time datetime,
 S_ID nvarchar (10),
 C_ID nvarchar(10),
 primary key (Output_sheet_ID),
 Foreign Key(S_ID) References Staff (S_ID),  
 Foreign Key(C_ID) References Customer(C_ID)
 );

 CREATE TABLE Detail_Output_sheet (
Output_sheet_ID nvarchar(10) not null,
B_ID nvarchar(10) not null, 
Quantity int, 
Price money,
Primary key( Output_sheet_ID,B_ID),
Foreign Key(Output_sheet_ID) References Output_sheet(Output_sheet_ID), 
Foreign Key(B_ID) References Book(B_ID)
);

INSERT INTO Customer (C_ID, C_Fullname )
Values ('C01',	'Hoang Thi Nhat Anh'), 
('C02', 'Bui Thu Hang'), 
('C03','Pham Ngoc Bich'),
('C04','Dang Thu Huyen '),
('C05','Dinh Van Chi'),
('C06','Do Ngoc Chau'),	
('C07','Vu Thi Mai'),
('C08','Ngo Hai An'),
('C09','Dao Hai Y'),	
('C10','Nguyen Thi Minh'),
('C11','Pham Phuong Anh'),
('C12','Dang Linh Mai'),
('C13','Nguyen Hoa Du'),
('C14','Hoang Ha'),
('C15', 'Tran Mai'),	
('C16','Ta Thanh Phuong'),
('C17','Hoang Ngoc C'),
('C18', 'Vuong Thu Huyen'),	
('C19', 'Ly Thao Ly'),
('C20',	'Tran Thi Hoa')

INSERT INTO Publisher (P_ID, P_Name,P_Address, Hotline)
Values ('P01','NXB Thanh Niên','Ha Noi','0982526569'),
('P02','NXB Dai hoc Quoc gia Ha Noi','Ha Noi','0399163883'),
('P03','NXB Kim Dong','Ha Noi','1900571595'),
('P04','NXB Dai hoc Su pham','Ha Noi','0902286635'),
('P05','NXB Da Nang','Da Nang','02363797814'),
('P06','NXB Giao duc Viet Nam','Ha Noi','02438220801'),
('P07','NXB Ton giao','Ha Noi','0912572299'),
('P08','NXB Chinh tri Quoc gia su that','Ho Chi Minh','02839325410'),
('P09','NXB Hoi nha van','Ha Noi','02438222135'),
('P10','NXB Hong Duc','Ha Noi','0439260024'),
('P11','NXB Van hoc','Ha Noi','0904907492'),
('P12','NXB The giơi','Ha Noi','02462821016'),
('P13','NXB Tong hop Thanh pho Ho Chi Minh','Ho Chi Minh','02838238191'),
('P14','NXB Cong thuong','Ha Noi','02439341562'),
('P15','NXB Tre','Ho Chi Minh','02839311433'),
('P16','NXB Phu nu', 'Ha Noi','02439710717'),
('P17','NXB Lao dong','Ha Noi','0438515380'),
('P18','NXB Dan tri','Ha Noi','02466860751'),
('P19','NXB Thong tin va Truyen thong', 'Ha Noi','02435772139'),
('P20','NXB Ha Noi','Ha Noi','02438252916')

INSERT INTO Category (Cate_ID,CategoryName)
VALUES ('Cate01','Trinh tham'),
('Cate02','Sach giao khoa'),
('Cate03','Truyen tranh'),
('Cate04','Tieu thuyet'),
('Cate05','Tu dien'),
('Cate06','Van hoa Nghe thuat'),	
('Cate07','Truyen ngan'),
('Cate08','Truyen thieu nhi'),	
('Cate09','Tieu su Hoi ky'),	
('Cate10','Truyen cuoi'),
('Cate11','Truyen co tich'),
('Cate12','Tam ly'),
('Cate13','Van hoc'),
('Cate14','Sach ngoai ngu'),
('Cate15','Luat'),	
('Cate16','Ky nang song'),
('Cate17','Quan tri'),
('Cate18','Ngon tinh'),	
('Cate19','Ton giao'),
('Cate20','Lam dep')

--Table Author--
INSERT INTO Author(A_ID,A_Fullname)
VALUES ('A01','Nguyen Truong Quy'),
('A02','Bach Lac Mai'),
('A03','Do Bich Thuy'),	
('A04','Nguyen Nhat Anh'),
('A05','Morgan Housel'),
('A06','Nguyen Mai Chi'),
('A07','Do Duc'),
('A08','Nguyen Phong Viet'),
('A09','Nguyen Minh Anh'),
('A10','Nhieu tac gia'),
('A11','Do Nhat Lam'),
('A12','Nguyen Bich Lan'),
('A13','Matthew'),
('A14','Luu Dinh Long'),
('A15','Nguyen Huy Tuong'),	
('A16','Koji Mitani'),
('A17','Binh Nguyen Loc'),	
('A18','Pham Van Tuyen'),
('A19','Pha Nguyen'),
('A20','Vu Khuc')

--Table Book--
INSERT INTO Book( B_ID, Bookname, Quantity, Price, A_ID, Cate_ID, P_ID)
VALUES ('PVN1181','Mot thoi Ha Noi hat','100','210000','A01','Cate09','P10'),
('PVN2303','Dau xua vui lanh','50','118000','A02','Cate18','P20'),
('LDD','Luat dat dai','20','54000','A03','Cate15','P17'),
('NPTA','Ngu phap tieng Anh','55','120000','A12','Cate14','P03'),
('PVN1493','Tam ly hoc ve tien','33','189000','A05','Cate12','P18'),
('NTC12','Nang tien ca','60','55000','A06','Cate11','P16'),
('CVB','Cuoi vo bung','68','45000','A07','Cate10','P17'),
('PVN2233','Con duong an vui','80','120000','A08','Cate19','P10'),
('PVN468','Kinh van hoa','120','69000','A09','Cate08','P01'),
('TDTV','Tu dien Tieng Viet','90','89000','A10','Cate05','P18'),
('PVN471','Nhung manh ghep sac mau','45','118000','A11','Cate06','P01'),
('KGNTTNBL','Khong guc nga','57','98000','A12','Cate09','P09'),
('PVN2167','Giai thoat','68','145000','A13','Cate04','P03'),
('PVN2230','Lang nghe hoi tho','39','110000','A14','Cate16','P18'),
('PVN484','Kich va tho','52','50000','A15','Cate13','P01'),
('PVN1492','Quan ly chien luoc','36','169000','A16','Cate17','P14'),
('PVN2151','Mua thu nho tam','75','95000','A17','Cate07','P15'),
('MT1','My thuat 1','86','13000','A18','Cate02','P04'),
('PVN2154','Ke san chuot','56','95000','A19','Cate07','P15'),
('PVN2275','Ac quy','78','95000','A20','Cate13','P03')

--Staff Table--
INSERT INTO Staff(S_ID,S_Fullname,Gender,DoB,Phonenumber,E_address)
Values ('S01','Tran Minh Anh', 'F','05/20/1999','0277294839','Ha Noi'), 
('S02','Nguyen Minh Anh', 'F' ,'03/27/1999','0576589900','Ha Noi'),
('S03','Le Thu Huyen','F','3/4/2001','0739834456','Ha Noi'),
('S04','Vu Luu Ly','F','3/29/2000','0834938498','Ha Noi'),
('S05','Nguyen Nhu Ngoc','F','12/4/2002','0384923783','Ha Noi'),
('S06','Pham Hai Chau',	'F','3/9/2003','0347333093','Ha Noi'), 
('S07','Nguyen Nhu Hau','F','9/1/1999','0949489733','Ha Noi'),
('S08','Tran Hoang Anh','M','2/18/2002','0485768443','Ha Noi'),
('S09','Tran Nhu Diem','F','9/12/1998','0447934244','Ha Noi'),
('S10','Nguyen Thu Phuong',	'F','7/2/2003','0082922893','Ha Noi'),
('S11','Dao Thu Phuong','F','6/13/2002','0389283833','Ha Noi'),
('S12','Nguuyen Thanh Huyen','F','12/30/2000','0848474367','Ha Noi'),
('S13','Vu Thuy Linh','F','10/10/2001','0348379485','Ha Noi'),
('S14','Vu Huong Tra','F','10/13/1999','0475837844','Ha Noi'),
('S15','Nguyen Thi Thanh','F','2/5/2003','0748374893','Ha Noi'),
('S16','Do Thi Phuong','F','1/7/1998','0294985984','Ha Noi'),
('S17','Nguyen Lan Anh','F','6/1/2000','0834594940','Ha Noi'),
('S18','Nguyen Viet Phuong','M','10/2/1999','0475834739','Ha Noi'),
('S19','To Ha Linh','F','8/2/2001','0748895008','Ha Noi'),
('S20','Nguyen Van Phong','M','9/5/1999','0738848993','Ha Noi')

--Table Supplier-
INSERT INTO Supplier(Supp_ID,Supp_Fullname,E_address)
Values ('Supp01','Scholastic','My'),
('Supp02',' Ca chep','Ha Noi'),
('Supp03','Nha Nam','Ha Noi'),
('Supp04','Anybook','Ha Noi'),
('Supp05',' Da Nang','Da Nang'),
('Supp06',' Giao duc Viet Nam','Ha Noi'),
('Supp07',' The gioi','Ha Noi'),
('Supp08',' Chinh tri Quoc gia su that','Ho Chi Minh'),
('Supp09',' Hoi nha van','Ha Noi'),
('Supp10',' Hong Duc','Ha Noi'),
('Supp11',' Van hoc','Ha Noi'),
('Supp12',' Ton giao','Ha Noi'),
('Supp13',' Tong hop Thanh pho Ho Chi Minh','Ho Chi Minh'),
('Supp14',' Cong thuong','Ha Noi'),
('Supp15',' Tre','Ho Chi Minh'),
('Supp16',' Phu nu', 'Ha Noi'),
('Supp17',' Lao dong','Ha Noi'),
('Supp18','Dan tri','Ha Noi'),
('Supp19','Thong tin va Truyen thong', 'Ha Noi'),
('Supp20','Ha Noi','Ha Noi')

--Input sheet --
INSERT INTO Input_sheet(Input_sheet_ID,Date_time,S_ID,Supp_ID)
VALUES ('IS01','03/02/2023','S01','Supp10'),
('IS02','03/02/2023','S02','Supp20'),
('IS03','03/02/2023','S13','Supp17'),
('IS04','03/02/2023','S04','Supp03'),
('IS05','03/02/2023','S05','Supp18'),
('IS06','03/05/2023','S12','Supp16'),
('IS07','03/05/2023','S02','Supp17'),
('IS08','03/05/2023','S03','Supp10'),
('IS09','03/05/2023','S04','Supp01'),
('IS10','03/05/2023','S05','Supp18'),
('IS11','04/09/2023','S01','Supp01'),
('IS12','04/09/2023','S02','Supp09'),
('IS13','04/09/2023','S10','Supp03'),
('IS14','04/09/2023','S04','Supp18'),
('IS15','04/09/2023','S15','Supp01'),
('IS16','04/15/2023','S01','Supp14'),
('IS17','04/15/2023','S20','Supp15'),
('IS18','04/15/2023','S03','Supp04'),
('IS19','04/15/2023','S04','Supp15'),
('IS20','04/15/2023','S05','Supp03')

--Table Detail_Input_Sheet
INSERT INTO Detail_Input_sheet(Input_sheet_ID, B_ID, Quantity, Price)
VALUES ('IS01','PVN1181','200','36000000'),
('IS01','PVN2303','100','800000'),
('IS02','MT1','300','2700000'),
('IS02','NPTA','100','6000000'),
('IS02','PVN1493','150','1500000'),
('IS02','NTC12','150','3000000'),
('IS03','CVB','200','5000000'),
('IS03','PVN2233','150','7500000'),
('IS03','PVN468','200','4000000'),
('IS03','TDTV','300','6600000'),
('IS04','PVN2303','100','500000'),
('IS04','KGNTTNBL','200','7000000'),
('IS04','PVN2167','150','9000000'),
('IS04','PVN2230','100','5000000'),
('IS05','PVN1181','50','9000000'),
('IS05','PVN1492','150','15000000'),
('IS05','PVN2151','250','11250000'),
('IS05','MT1','100','900000'),
('IS05','PVN2154','100','4000000'),
('IS05','CVB','50','1250000')

--Table Output_sheet--
INSERT INTO Output_sheet( Output_sheet_ID, Date_time, S_ID,C_ID)
VALUES ('ID01','05/01/2023','S06','C01'),
('IS02','05/01/2023','S06','C02'),
('IS03','05/01/2023','S06','C03'),
('IS04','05/02/2023','S07','C04'),
('IS05','05/03/2023','S08','C05'),
('IS06','05/03/2023','S08','C06'),
('IS07','05/04/2023','S09','C07'),
('IS08','05/05/2023','S10','C08'),
('IS09','05/05/2023','S10','C09'),
('IS10','05/06/2023','S11','C10'),
('IS11','05/06/2023','S11','C11'),
('IS12','05/07/2023','S12','C12'),
('IS13','05/08/2023','S13','C13'),
('IS14','05/09/2023','S14','C14'),
('IS15','05/10/2023','S15','C15'),
('IS16','05/11/2023','S16','C16'),
('IS17','05/12/2023','S17','C17'),
('IS18','05/13/2023','S18','C18'),
('IS19','05/14/2023','S19','C19'),
('IS20','05/15/2023','S20','C20')

--Table Detail_Output_sheet--
 INSERT INTO Detail_Output_sheet(Output_sheet_ID,B_ID, Quantity, Price)
 VALUES ('ID01','PVN1181','2','420000'),
('IS02','PVN2303','4','472000'),
('IS03','PVN2167','5','725000'),
('IS03','NPTA','2','140000'),
('IS03','PVN2230','1','110000'),
('IS04','NTC12','1','55000'),
('IS05','CVB','2','90000'),
('IS05','PVN2233','1','120000'),
('IS06','MT1','9','117000'),
('IS06','TDTV','1','89000'),
('IS06','PVN471','1','118000'),
('IS07','KGNTTNBL','1','98000'),
('IS07','PVN2167','1','145000'),
('IS08','PVN2167','1','145000'),
('IS08','PVN484','2','100000'),
('IS09','PVN1492','1','169000'),
('IS09','PVN2151','1','95000'),
('IS10','MT1','3','39000'),
('IS10','PVN2154','2','190000'),
('IS10','TDTV','2','178000')