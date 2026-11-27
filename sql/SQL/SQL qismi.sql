create database project4
use project4

-- 4.1 a) jadvallarni yaratish

-- first table
CREATE TABLE HourlyDemand (
    Soat TIME PRIMARY KEY,
    Buyurtmalar INT,
    Bajarilgan INT,
    Onlayn_haydovchilar INT
);

INSERT INTO HourlyDemand
(Soat, Buyurtmalar, Bajarilgan, Onlayn_haydovchilar)
VALUES
('00:00', 420, 405, 310),
('01:00', 260, 250, 190),
('02:00', 150, 144, 120),
('03:00', 110, 106, 95),
('04:00', 180, 171, 150),
('05:00', 640, 595, 410),
('06:00', 1850, 1520, 760),
('07:00', 3600, 2520, 1010),
('08:00', 4200, 2950, 1180),
('09:00', 3100, 2480, 1150),
('10:00', 1900, 1805, 1290),
('11:00', 1620, 1555, 1360),
('12:00', 1780, 1700, 1420),
('13:00', 1500, 1455, 1480),
('14:00', 1350, 1320, 1520),
('15:00', 1480, 1435, 1490),
('16:00', 2100, 1995, 1380),
('17:00', 3900, 2730, 1170),
('18:00', 4400, 3080, 1220),
('19:00', 3500, 2660, 1130),
('20:00', 2300, 2140, 1020),
('21:00', 1600, 1520, 880),
('22:00', 1100, 1056, 700),
('23:00', 700, 679, 520);

-- second table
CREATE TABLE DriverRetention (
    Hafta INT PRIMARY KEY,
    Faol_qolganlar INT
);

INSERT INTO DriverRetention
(Hafta, Faol_qolganlar)
VALUES
(1, 1000),
(2, 870),
(3, 690),
(4, 560),
(6, 470),
(8, 425),
(12, 390),
(24, 355);

-- third table 
CREATE TABLE DriverActivitySegments (
    Safarlar_soni NVARCHAR(50) PRIMARY KEY,
    Haydovchilar_ulushi DECIMAL(5,2),
    a12_haftada_faol_qolganlar DECIMAL(5,2)
);

INSERT INTO DriverActivitySegments
(Safarlar_soni, Haydovchilar_ulushi,
 a12_haftada_faol_qolganlar)
VALUES
(N'20 tadan kam', 38, 14),
(N'20–39 ta', 34, 31),
(N'40 ta va undan ko‘p', 28, 63);

-- fourth table
CREATE TABLE EconomicParameters (
    Parametr NVARCHAR(150) PRIMARY KEY,
    Qiymat NVARCHAR(200)
);

INSERT INTO EconomicParameters
(Parametr, Qiymat)
VALUES
(N'O‘rtacha safar narxi', N'24 000 so‘m'),
(N'Komissiya (take rate)', N'18%'),
(N'Hozirgi bonus sharti',
 N'Haftada 100+ safar → 400 000 so‘m'),
(N'Bonus byudjeti', N'2 400 000 000 so‘m / oy'),
(N'Yangi haydovchini jalb qilish xarajati',
 N'180 000 so‘m'),
(N'Yangi haydovchilar oqimi', N'2 400 / oy'),
(N'Yangi haydovchining birinchi haftadagi o‘rtacha safarlari',
 N'45 ta'),
(N'Toshkentdagi ish kunlari soni (oyiga)', N'22 kun'),
(N'Dam olish kunlarida talab ish kunining necha foizi',
 N'68%');

 select * from HourlyDemand
 select * from DriverRetention 
 select * from DriverActivitySegments 
 select * from EconomicParameters

 -- 4.1 b) kunlik jami buyurtmalar, bajarilganlar, bajarilmaganlar va bajarilish darajasi.

-- kunlik jami buyurtmalar
select
	sum(Buyurtmalar) as [kunlik jami buyurtmalar]
from HourlyDemand

-- bajarilganlar
select
	sum(Bajarilgan) as [bajarilganlar]
from HourlyDemand

-- Bajarilmaganlar
select
	sum(Buyurtmalar - Bajarilgan) as Bajarilmaganlar
from HourlyDemand

-- Bajarilish darajasi
select
	cast(round(sum(Bajarilgan) * 100.00/sum(Buyurtmalar), 1) as decimal(10,1)) as [Bajarilish darajasi(%)]
from HourlyDemand

-- 4.1 c) Har bir soat uchun utilizatsiya (safar / haydovchi) va bajarilish darajasin

select
	Soat,
	cast(round(sum(Bajarilgan *1.0/ Onlayn_haydovchilar), 2) as decimal(10,2)) as utilizatsiya,
	cast(round(sum(Bajarilgan) * 100.00/sum(Buyurtmalar), 1) as decimal(10,1)) as [Bajarilish darajasi(%)]
from HourlyDemand
group by Soat

-- 4.1 d) Soatlarni ikki guruhga ajrating: bajarilish darajasi 85% dan past bo’lganlar va qolganlar. Har bir
-- guruh uchun jami bajarilmagan buyurtmalar sonini chiqaring.

;with cte as (
select
	Soat,
	sum(Buyurtmalar - Bajarilgan) as Bajarilmaganlar,
	cast(round(sum(Bajarilgan) * 100.00/sum(Buyurtmalar), 1) as decimal(10,1)) as [Bajarilish darajasi(%)]
from HourlyDemand 
group by Soat
	),
cte2 as ( 
select
	*,
	case 
		when [Bajarilish darajasi(%)] >= 85.0 then 'Yuqori 85+'
		else 'Past'
		end as Bajarish_statusi
from cte 
)
select
	Bajarish_statusi,
	sum(Bajarilmaganlar) as jami_bajarilmaganlar
from cte2
group by Bajarish_statusi 
--- 4.1 d topshiriq to'liq bajarildi va "(d) bandida guruh chegarasini so’rov ichida hisoblang, qo’lda soatlarni sanab yozmang. Agar ertaga ma’lumot
-- yangilansa, so’rovingiz o’z-o’zidan to’g’ri ishlashi kerak." shu shart ham hisobga olinib kod dynamic ko'rinishga keltirildi.

-- 4.2 A) Peak soatlar (bajarilish darajasi past bo’lgan soatlar) va kunduzgi soatlar (10:00–15:00) uchun
-- o’rtacha utilizatsiyani alohida hisoblang.

-- Peak soatlar uchun ortacha topish
;with peak as (
select 
	Soat,
	avg(Bajarilgan *1.0/ Onlayn_haydovchilar) as ortacha_utilizatsiya,
	case 
		when sum(Bajarilgan) * 100.00/sum(Buyurtmalar) >= 85 then 'Yuqori'
		else 'Past'
		end as bajarilish_darajas_statusi,
	sum(Onlayn_haydovchilar) as jami_haydovchilar
from HourlyDemand
group by Soat
	)
select
	avg(ortacha_utilizatsiya) as [ortacha utilizatsiya peak soatlar uchun],
	sum(jami_haydovchilar) as jami_haydovchi
from peak
where bajarilish_darajas_statusi = 'Past'

-- 10:00-15:00 uchun ortacha utilizatsiya
select
	avg(Bajarilgan * 1.0 / Onlayn_haydovchilar) as [ortacha_utilizatsiya(10-15)],
	sum(Onlayn_haydovchilar) as jami_haydovchilar
from HourlyDemand
where Soat between '10:00:00.0000000' and '15:00:00.0000000'

-- 4.2 B) Ikkala raqamni solishtiring. Operatsion direktorning savoliga bir paragrafda javob bering — va
-- javobingizda "kam" yoki "ko’p" so’zidan foydalanmang.
/* Operatsion direktorning savoli:
Sardor Toshmatov — Operatsion direktor Yig’ilishda
"Menda javobi yo’q bitta savol bor: bizda haydovchi kammi yoki ko’pmi?
Ertalab soat 8 da mijozlar mashina topa olmayapti — demak kam. Lekin haydovchilar ‘buyurtma yo’q, kun
bo’yi bo’sh turibmiz’ deb shikoyat qilyapti — demak ko’p. Ikkalasi bir vaqtda to’g’ri bo’lishi mumkinmi?"
*/
--------- Savolga javob ------------------17,754.6, 1,284, 8,904, 1.993935309973046, 7,276, 1.285176470588235
/*
qisqa javob:
Asosiy muammo, haydovchi va mijozlarning talabi bir vaqtda keishmasligida ya'ni Mijozlarga mashina kerak bo'lgan payt kamroq haydovchilar onlayn bo'ladi.
Aksincha, Haydovchilar ko'paygan payt mijozlarning buyurtmasi kamaygan bo'ladi.

To'liq variantda:
peak soatlar payti Mijozlar aytganidek mashina bo'lmaydi buning asosiy sababi Buyurtmalar juda ko'p bo'ladi lekin haydovchilar kam bo'ladi.
Oqibatda Mijozlar o'zlariga kerakli paytda mashina topa olishmayd. Lekin shuni ham aytib o'tish kerak, Haydovchilar peak payti ishga chiqishsa ancha ko'proq safar 
qilishadi. Misol uchun peak soatlarda har bir haydovchi o'rtacha 2tadan oshiqroq safar qiladi. 
Haydovchilar soat 10:00-15:00 oralig'ida ishga chiqishadi lekin bu paytda buyurtma kam bo'ladi mashina ko'p natijada o'rtacha utilizatsiya ko'rsatkichi 1.0 ga tushib qoladi 
*/
