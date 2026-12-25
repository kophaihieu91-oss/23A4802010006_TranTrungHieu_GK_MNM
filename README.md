# Bài kiểm tra giữa học phần - Ứng dụng mã nguồn mở

## 1. Thông tin sinh viên
- **Họ và tên:** Trần Trung Hiếu
- **MSSV:** 23A4802010006
- **Lớp:** UDMNM-CaiThien
- **Đề số:** 04

## 2. Mô tả cơ sở dữ liệu
Cơ sở dữ liệu PostgreSQL tên `gk_diemsv` quản lý sinh viên, khoa, môn học và kết quả học tập, gồm 4 bảng:
- `khoa`: Lưu thông tin các khoa (`ma_khoa`, `ten_khoa`).
- `sinh_vien`: Lưu thông tin sinh viên (`ma_sv`, `ho_ten`, `lop`, `ma_khoa`, `nam_nhap_hoc`, bổ sung `email` ở câu 2a).
- `mon_hoc`: Lưu thông tin các môn học (`ma_mh`, `ten_mh`, `so_tin_chi`).
- `ket_qua`: Lưu điểm thi theo từng sinh viên và môn học (`ma_sv`, `ma_mh`, `diem`).

## 3. Thứ tự chạy các file
1. `sql/01_create.sql` – Tạo cơ sở dữ liệu `gk_diemsv` và 4 bảng.
2. `sql/02_data.sql` – Nạp dữ liệu mẫu (`DuLieuMau_De4.sql`).
3. `sql/03_alter_update.sql` – Thêm cột, cập nhật, thêm mới và xóa dữ liệu theo câu 2.
4. `sql/04_query.sql` – Thực hiện các truy vấn SELECT theo câu 3.

## 4. Trích xuất dữ liệu
### 4.1. Xuất kết quả truy vấn câu 3.4 ra file CSV
```bash
psql -U postgres -d gk_diemsv -c "\copy (SELECT sv.ma_sv, sv.ho_ten, ROUND(AVG(kq.diem), 2) AS diem_tb FROM sinh_vien sv JOIN ket_qua kq ON sv.ma_sv = kq.ma_sv GROUP BY sv.ma_sv, sv.ho_ten HAVING AVG(kq.diem) >= 8.0 ORDER BY diem_tb DESC, sv.ma_sv ASC) TO 'export/ketqua_cau3_4.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')"
```

### 4.2. Sao lưu toàn bộ cơ sở dữ liệu `gk_diemsv`
```bash
pg_dump -U postgres -d gk_diemsv -f export/gk_diemsv_backup.sql
```
