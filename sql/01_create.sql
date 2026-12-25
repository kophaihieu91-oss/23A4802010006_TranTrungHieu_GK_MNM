CREATE DATABASE gk_diemsv;

\c gk_diemsv;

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
