SET client_encoding = 'UTF8';

CREATE TABLE khoa (
    ma_khoa VARCHAR(5) PRIMARY KEY,
    ten_khoa VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE sinh_vien (
    ma_sv VARCHAR(10) PRIMARY KEY,
    ho_ten VARCHAR(80) NOT NULL,
    lop VARCHAR(20),
    ma_khoa VARCHAR(5) NOT NULL,
    nam_nhap_hoc INTEGER NOT NULL DEFAULT 2025 CHECK (nam_nhap_hoc >= 2000),
    email VARCHAR(100),
    FOREIGN KEY (ma_khoa) REFERENCES khoa(ma_khoa)
);

CREATE TABLE mon_hoc (
    ma_mh VARCHAR(10) PRIMARY KEY,
    ten_mh VARCHAR(80) NOT NULL,
    so_tin_chi INTEGER NOT NULL DEFAULT 3 CHECK (so_tin_chi > 0)
);

CREATE TABLE ket_qua (
    ma_sv VARCHAR(10) NOT NULL,
    ma_mh VARCHAR(10) NOT NULL,
    diem NUMERIC(4,2) NOT NULL CHECK (diem BETWEEN 0 AND 10),
    PRIMARY KEY (ma_sv, ma_mh),
    FOREIGN KEY (ma_sv) REFERENCES sinh_vien(ma_sv),
    FOREIGN KEY (ma_mh) REFERENCES mon_hoc(ma_mh)
);

INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('CNTT', 'Cong nghe thong tin');
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('KT', 'Kinh te');
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('HOA', 'Hoa hoc');
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('MT', 'Moi truong');
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('NN', 'Ngoai ngu');
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES ('DL', 'Du lich');

INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV01', 'Nguyen Van Nam', 'CNTT25A', 'CNTT', 2025, 'nam.nguyen@example.com');
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV02', 'Tran Thi Hoa', 'CNTT25A', 'CNTT', 2025, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV03', 'Le Van Tuan', 'CNTT23B', 'CNTT', 2023, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV04', 'Pham Thi Mai', 'KT24A', 'KT', 2024, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV05', 'Hoang Van Binh', 'KT22A', 'KT', 2022, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV06', 'Vu Thi Nga', 'HOA23A', 'HOA', 2023, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV07', 'Do Van Quan', 'MT24A', 'MT', 2024, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV08', 'Bui Thi Yen', 'HOA25A', 'HOA', 2025, NULL);
INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES ('SV09', 'Ngo Thi Thu', 'CNTT25B', 'CNTT', 2025, NULL);

INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH01', 'Tin hoc dai cuong', 3);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH02', 'Co so du lieu', 3);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH03', 'Lap trinh Java', 4);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH04', 'Kinh te vi mo', 3);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH05', 'Hoa dai cuong', 2);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH06', 'Tieng Anh 1', 3);
INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES ('MH07', 'Sinh thai moi truong', 2);

INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV01', 'MH01', 8.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV01', 'MH02', 9.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV01', 'MH06', 7.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV02', 'MH01', 9);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV02', 'MH02', 8.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV02', 'MH03', 8.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV03', 'MH02', 7);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV03', 'MH03', 7);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV04', 'MH04', 7.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV04', 'MH06', 8);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV05', 'MH04', 5.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV05', 'MH06', 6);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV06', 'MH05', 8);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV06', 'MH06', 9);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV07', 'MH07', 7);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV07', 'MH05', 6.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV08', 'MH05', 8.50);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV09', 'MH01', 8);
INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES ('SV09', 'MH06', 7);
