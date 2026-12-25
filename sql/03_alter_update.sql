ALTER TABLE sinh_vien
ADD COLUMN email VARCHAR(100);

UPDATE sinh_vien
SET email = 'nam.nguyen@example.com'
WHERE ma_sv = 'SV01';

UPDATE ket_qua
SET diem = diem + 0.5
WHERE ma_mh = 'MH02' AND diem <= 9.5;

INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc)
VALUES ('SV09', 'Ngo Thi Thu', 'CNTT25B', 'CNTT', 2025);

INSERT INTO ket_qua (ma_sv, ma_mh, diem)
VALUES
    ('SV09', 'MH01', 8.0),
    ('SV09', 'MH06', 7.0);

DELETE FROM mon_hoc
WHERE ma_mh = 'MH08';
