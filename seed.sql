INSERT INTO PROVINCES (ProvinceCode, ProvinceName)
VALUES(seq_provinces.NEXTVAL,'Western Cape');

INSERT INTO PROVINCES(ProvinceCode,ProvinceName)
VALUES(seq_provinces.NEXTVAL,'Gauteng');

INSERT INTO MUNICIPALITIES(munCode, name, avgPopulation,ProvinceCode)
VALUES(
seq_municipalities.NEXTVAL,
'Cape Town',
460000,
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Western Cape')
);

INSERT INTO MUNICIPALITIES(munCode, name, avgPopulation, ProvinceCode)
Values(
seq_municipalities.NEXTVAL,
'Johannesburg',
5500000,
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Western Cape')
);

INSERT INTO FACILITIES(facilityID, name, Capacity, address, ProvinceCode, munCode)
VALUES (
seq_facilities.NEXTVAL,
'FNB Stadium',
90000,
'Nasrec, Johannesburg',
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Gauteng'),
(SELECT munCode FROM MUNICIPALITIES WHERE name='Johannesburg')
);

INSERT INTO FACILITIES(facilityID, name, Capacity, address, ProvinceCode, munCode)
VALUES (
seq_facilities.NEXTVAL,
'Cape Town Stadium',
55000,
'Green Point, Cape Town',
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Western Cape'),
(SELECT munCode FROM MUNICIPALITIES WHERE name='Cape Town')
);

INSERT INTO ROOMS(roomNo, description, facilityID)
VALUES(
seq_rooms.NEXTVAL,
'VIP Conference Room',
(SELECT facilityID FROM FACILITIES WHERE name='FNB Stadium')
);

INSERT INTO ROOMS (roomNo, description, facilityID)
VALUES(
seq_rooms.NEXTVAL,
'Media Room',
(SELECT facilityID FROM FACILITIES WHERE name='Cape Town Stadium')
);

INSERT INTO USES (roomNo, UseDate)
VALUES(
(SELECT roomNo FROM ROOMS WHERE description='VIP Conference Room'),
TO_DATE('2025-01-10','YYYY-MM-DD')
);

INSERT INTO USES (roomNo, UseDate)
VALUES (
(SELECT roomNo FROM ROOMS WHERE description='Media Room'),
TO_DATE('2025-02-20','YYYY-MM-DD')
);

INSERT INTO ACTIVITIES(actRef, activityName, munCode, ProvinceCode)
VALUES(
seq_activities.NEXTVAL,
'Soccer Match',
(SELECT munCode FROM MUNICIPALITIES WHERE name='Johannesburg'),
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Gauteng')
);

INSERT INTO ACTIVITIES(actRef, activityName, munCode, ProvinceCode)
VALUES(
seq_activities.NEXTVAL,
'Rugby Event',
(SELECT munCode FROM MUNICIPALITIES WHERE name='Cape Town'),
(SELECT ProvinceCode FROM PROVINCES WHERE ProvinceName='Western Cape')
);
