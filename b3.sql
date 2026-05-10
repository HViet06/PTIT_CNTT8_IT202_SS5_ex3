/*
Input:
status: trạng thái hoạt động của tài xế (chỉ lấy 'AVAILABLE')
trust_score: điểm tín nhiệm (≥ min_trust_score, mặc định ≥ 80)
distance_km: khoảng cách từ tài xế đến quán

Output (thông tin cần trả về):
driver_id hoặc driver_name (để nhận diện tài xế)
status (đảm bảo đúng 'AVAILABLE')
trust_score (để hiển thị độ uy tín)
distance_km (để sắp xếp và hiển thị cho logic gán đơn)

Mệnh đề where sẽ lọc status = available, trust_score >= greatest(min_trust_score, 0)
order by: distance_km ASC để ưu tiên tài xế gần nhất, nếu trùng khoảng cách thì dùng trust_score DESC để
xem ai có điểm tín nhiệm cao hơn 

đề xuất trông bãy dữ liệu
sử dụng hàm GREATEST(min_trust_score, 0) để đảm bảo ngưỡng lọc không bao giờ nhỏ hơn 0
khi nhập số ấm tự động nâng lên thanhf 0
*/

SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
AND trust_score >= GREATEST(min_trust_score, 0)
ORDER BY distance_km ASC, trust_score DESC;
