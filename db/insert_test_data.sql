-- 插入测试数据
USE classroombookingDB;

-- 1. 插入院系数据
INSERT INTO `departments` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
(1, '计算机科学与技术学院', 'CS', NOW(), NOW()),
(2, '电子工程学院', 'EE', NOW(), NOW()),
(3, '机械工程学院', 'ME', NOW(), NOW()),
(4, '管理学院', 'MGT', NOW(), NOW()),
(5, '外国语学院', 'FL', NOW(), NOW());

-- 2. 插入建筑数据
INSERT INTO `buildings` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, '教学楼A', '主要教学区域，包含多个教室和实验室', NOW(), NOW()),
(2, '教学楼B', '现代化教学楼，配备先进教学设备', NOW(), NOW()),
(3, '实验楼', '各类实验室和科研场所', NOW(), NOW()),
(4, '图书馆', '学习中心，包含研讨室和多媒体教室', NOW(), NOW()),
(5, '艺术楼', '艺术类课程和活动场所', NOW(), NOW());

-- 3. 插入教室类型数据
INSERT INTO `room_types` (`id`, `type_name`, `description`, `created_at`, `updated_at`) VALUES
(1, '普通教室', '标准教学教室，配备黑板和投影设备', NOW(), NOW()),
(2, '多媒体教室', '配备电脑、投影仪、音响等多媒体设备', NOW(), NOW()),
(3, '实验室', '专业实验室，配备实验设备和器材', NOW(), NOW()),
(4, '研讨室', '小型讨论室，适合小组讨论和会议', NOW(), NOW()),
(5, '阶梯教室', '大型阶梯教室，可容纳200人以上', NOW(), NOW()),
(6, '机房', '计算机机房，配备多台电脑', NOW(), NOW());

-- 4. 插入用户数据（密码都是123456的加密结果）
INSERT INTO `users` (`id`, `username`, `password`, `real_name`, `student_id`, `email`, `phone`, `user_type`, `department_id`, `avatar_url`, `status`, `last_login_time`, `last_login_ip`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '系统管理员', 'A001', 'admin@university.edu.cn', '13800138000', 'super_admin', 1, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW()),
(2, 'teacher1', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '张教授', 'T001', 'zhang@university.edu.cn', '13800138001', 'teacher', 1, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW()),
(3, 'teacher2', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '李老师', 'T002', 'li@university.edu.cn', '13800138002', 'teacher', 2, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW()),
(4, 'student1', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '王小明', '2021001', 'wang@student.university.edu.cn', '13800138003', 'student', 1, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW()),
(5, 'student2', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '李小红', '2021002', 'lihong@student.university.edu.cn', '13800138004', 'student', 2, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW()),
(6, 'student3', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '张小华', '2021003', 'zhanghua@student.university.edu.cn', '13800138005', 'student', 3, NULL, 1, NOW(), '127.0.0.1', NOW(), NOW());

-- 5. 插入教室数据
INSERT INTO `rooms` (`id`, `room_number`, `name`, `floor`, `building_id`, `capacity`, `room_type_id`, `facilities`, `status`, `description`, `created_at`, `updated_at`, `department_id`) VALUES
(1, 'A101', '教学楼A-101教室', 1, 1, 50, 1, '{"黑板": true, "投影仪": true, "空调": true, "音响": false}', 1, '标准教学教室，适合理论课程', NOW(), NOW(), 1),
(2, 'A102', '教学楼A-102教室', 1, 1, 50, 1, '{"黑板": true, "投影仪": true, "空调": true, "音响": false}', 1, '标准教学教室，适合理论课程', NOW(), NOW(), 1),
(3, 'A201', '教学楼A-201多媒体教室', 2, 1, 80, 2, '{"电脑": true, "投影仪": true, "音响": true, "空调": true, "白板": true}', 1, '多媒体教室，配备先进教学设备', NOW(), NOW(), 1),
(4, 'A202', '教学楼A-202多媒体教室', 2, 1, 80, 2, '{"电脑": true, "投影仪": true, "音响": true, "空调": true, "白板": true}', 1, '多媒体教室，配备先进教学设备', NOW(), NOW(), 1),
(5, 'A301', '教学楼A-301阶梯教室', 3, 1, 200, 5, '{"投影仪": true, "音响": true, "空调": true, "麦克风": true, "白板": true}', 1, '大型阶梯教室，适合讲座和大型课程', NOW(), NOW(), 1),
(6, 'B101', '教学楼B-101研讨室', 1, 2, 20, 4, '{"白板": true, "投影仪": true, "空调": true, "圆桌": true}', 1, '小型研讨室，适合小组讨论', NOW(), NOW(), 2),
(7, 'B102', '教学楼B-102研讨室', 1, 2, 20, 4, '{"白板": true, "投影仪": true, "空调": true, "圆桌": true}', 1, '小型研讨室，适合小组讨论', NOW(), NOW(), 2),
(8, 'B201', '教学楼B-201实验室', 2, 2, 30, 3, '{"实验台": true, "电脑": true, "投影仪": true, "空调": true, "实验器材": true}', 1, '专业实验室，配备实验设备', NOW(), NOW(), 2),
(9, 'C101', '实验楼-101机房', 1, 3, 40, 6, '{"电脑": 40, "投影仪": true, "空调": true, "网络": true}', 1, '计算机机房，配备40台电脑', NOW(), NOW(), 1),
(10, 'C102', '实验楼-102机房', 1, 3, 40, 6, '{"电脑": 40, "投影仪": true, "空调": true, "网络": true}', 1, '计算机机房，配备40台电脑', NOW(), NOW(), 1),
(11, 'D101', '图书馆-101研讨室', 1, 4, 15, 4, '{"白板": true, "投影仪": true, "空调": true, "沙发": true}', 1, '图书馆研讨室，安静的学习环境', NOW(), NOW(), 3),
(12, 'D102', '图书馆-102研讨室', 1, 4, 15, 4, '{"白板": true, "投影仪": true, "空调": true, "沙发": true}', 1, '图书馆研讨室，安静的学习环境', NOW(), NOW(), 3),
(13, 'E101', '艺术楼-101教室', 1, 5, 30, 1, '{"钢琴": true, "音响": true, "投影仪": true, "空调": true}', 1, '艺术类教室，配备钢琴和音响设备', NOW(), NOW(), 5),
(14, 'E201', '艺术楼-201舞蹈室', 2, 5, 50, 1, '{"镜子": true, "音响": true, "空调": true, "木地板": true}', 1, '舞蹈教室，配备镜子和音响设备', NOW(), NOW(), 5);

-- 6. 插入预约数据
INSERT INTO `reservations` (`id`, `user_id`, `room_id`, `title`, `purpose`, `start_time`, `end_time`, `attendees`, `status`, `remarks`, `reviewer_id`, `review_time`, `review_remarks`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '数据结构课程讨论', '数据结构课程小组讨论，讨论算法实现', '2024-01-15 14:00:00', '2024-01-15 16:00:00', 8, 'approved', '需要准备白板笔', 2, '2024-01-15 10:30:00', '同意使用，注意保持教室整洁', NOW(), NOW()),
(2, 5, 3, 'Java项目开发', 'Java课程项目开发，需要多媒体设备', '2024-01-16 09:00:00', '2024-01-16 12:00:00', 6, 'approved', '需要连接网络', 2, '2024-01-16 08:45:00', '同意使用，注意设备使用规范', NOW(), NOW()),
(3, 6, 6, '机械设计讨论', '机械设计课程小组讨论', '2024-01-17 15:00:00', '2024-01-17 17:00:00', 5, 'pending', '讨论机械零件设计', NULL, NULL, NULL, NOW(), NOW()),
(4, 4, 9, '编程实践', 'C++编程实践课程', '2024-01-18 10:00:00', '2024-01-18 12:00:00', 25, 'approved', '需要40台电脑', 2, '2024-01-18 09:30:00', '同意使用机房', NOW(), NOW()),
(5, 5, 11, '英语口语练习', '英语口语练习小组活动', '2024-01-19 19:00:00', '2024-01-19 21:00:00', 10, 'approved', '需要安静环境', 3, '2024-01-19 18:30:00', '同意使用图书馆研讨室', NOW(), NOW());

-- 7. 插入公告数据
INSERT INTO `announcements` (`id`, `title`, `content`, `publisher_id`, `priority`, `status`, `start_time`, `end_time`, `view_count`, `created_at`, `updated_at`, `type`) VALUES
(1, '教室预约系统使用说明', '欢迎使用教室预约系统！请各位师生在使用前仔细阅读使用说明，合理预约教室资源。预约时请填写详细的用途说明，以便管理员审核。', 1, 1, 1, '2024-01-01 00:00:00', '2024-12-31 23:59:59', 156, NOW(), NOW(), '通知'),
(2, '教学楼A维护通知', '教学楼A将于2024年1月20日进行空调系统维护，届时A101-A105教室将暂停使用，请提前调整预约安排。', 1, 2, 1, '2024-01-10 00:00:00', '2024-01-25 23:59:59', 89, NOW(), NOW(), '维护'),
(3, '新增多媒体教室', '教学楼B新增两间多媒体教室B301和B302，配备最新教学设备，欢迎师生预约使用。', 1, 0, 1, '2024-01-05 00:00:00', '2024-12-31 23:59:59', 45, NOW(), NOW(), '通知'),
(4, '期末复习周教室开放', '期末复习周期间，图书馆研讨室将延长开放时间至晚上10点，为同学们提供更多学习空间。', 1, 1, 1, '2024-01-15 00:00:00', '2024-01-30 23:59:59', 78, NOW(), NOW(), '活动');

-- 8. 插入反馈数据
INSERT INTO `feedbacks` (`id`, `feedback_type`, `content`, `contact_info`, `created_at`, `updated_at`, `status`, `user_id`) VALUES
(1, 'SUGGESTION', '建议在教室预约页面增加教室照片预览功能，这样能更直观地了解教室环境。', 'wang@student.university.edu.cn', NOW(), NOW(), 0, 4),
(2, 'BUG', '预约成功后没有收到邮件通知，请检查邮件发送功能。', 'lihong@student.university.edu.cn', NOW(), NOW(), 1, 5),
(3, 'OTHER', '希望增加教室使用评价功能，方便其他用户了解教室使用体验。', 'zhanghua@student.university.edu.cn', NOW(), NOW(), 0, 6);

-- 9. 插入通知设置数据
INSERT INTO `notification_settings` (`id`, `user_id`, `email_reservation`, `email_reminder`, `email_announcement`, `sms_reservation`, `sms_reminder`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 0, 1, NOW(), NOW()),
(2, 2, 1, 1, 1, 0, 1, NOW(), NOW()),
(3, 3, 1, 1, 1, 0, 1, NOW(), NOW()),
(4, 4, 1, 1, 1, 0, 1, NOW(), NOW()),
(5, 5, 1, 1, 1, 0, 1, NOW(), NOW()),
(6, 6, 1, 1, 1, 0, 1, NOW(), NOW());

-- 10. 插入操作日志数据
INSERT INTO `operation_logs` (`id`, `username`, `operation_module`, `operation_type`, `operation_desc`, `request_url`, `request_method`, `request_ip`, `request_param`, `response_result`, `status`, `error_msg`, `created_at`) VALUES
(1, 'admin', '用户管理', '新增', '创建新用户：王小明', '/api/users', 'POST', '127.0.0.1', '{"username":"student1","real_name":"王小明"}', '{"code":200,"msg":"创建成功"}', 1, NULL, NOW()),
(2, 'admin', '教室管理', '新增', '创建新教室：A101', '/api/rooms', 'POST', '127.0.0.1', '{"room_number":"A101","name":"教学楼A-101教室"}', '{"code":200,"msg":"创建成功"}', 1, NULL, NOW()),
(3, 'teacher1', '预约管理', '审核', '审核预约：数据结构课程讨论', '/api/reservations/1/approve', 'PUT', '127.0.0.1', '{"status":"approved","review_remarks":"同意使用"}', '{"code":200,"msg":"审核成功"}', 1, NULL, NOW()),
(4, 'student1', '预约管理', '新增', '创建新预约：Java项目开发', '/api/reservations', 'POST', '127.0.0.1', '{"room_id":3,"title":"Java项目开发"}', '{"code":200,"msg":"预约成功"}', 1, NULL, NOW()),
(5, 'admin', '公告管理', '新增', '发布公告：教室预约系统使用说明', '/api/announcements', 'POST', '127.0.0.1', '{"title":"教室预约系统使用说明","content":"欢迎使用..."}', '{"code":200,"msg":"发布成功"}', 1, NULL, NOW());

-- 11. 插入教室维护记录数据
INSERT INTO `room_maintenance` (`id`, `room_id`, `start_time`, `end_time`, `reason`, `created_at`, `updated_at`, `maintenance_type`, `status`) VALUES
(1, 1, '2024-01-20 08:00:00', '2024-01-20 12:00:00', '空调系统维护，更换滤网和检查制冷效果', NOW(), NOW(), '定期维护', '已完成'),
(2, 3, '2024-01-22 14:00:00', '2024-01-22 18:00:00', '投影仪设备升级，更换为4K投影仪', NOW(), NOW(), '设备升级', '已完成'),
(3, 9, '2024-01-25 09:00:00', '2024-01-25 17:00:00', '电脑系统更新，安装最新软件和补丁', NOW(), NOW(), '设备维护', '进行中');

-- 12. 插入系统配置数据
INSERT INTO `system_config` (`id`, `system_name`, `logo_url`, `description`, `admin_email`, `contact_phone`, `created_at`, `updated_at`) VALUES
(1, '教室预约管理系统', '/images/logo.png', '{"max_reservation_days": 30, "advance_booking_hours": 2, "auto_approve": false, "email_notifications": true, "sms_notifications": false, "max_attendees": 200, "reservation_timeout": 30}', 'admin@university.edu.cn', '400-123-4567', NOW(), NOW());

-- 重置自增ID
ALTER TABLE `departments` AUTO_INCREMENT = 6;
ALTER TABLE `buildings` AUTO_INCREMENT = 6;
ALTER TABLE `room_types` AUTO_INCREMENT = 7;
ALTER TABLE `users` AUTO_INCREMENT = 7;
ALTER TABLE `rooms` AUTO_INCREMENT = 15;
ALTER TABLE `reservations` AUTO_INCREMENT = 6;
ALTER TABLE `announcements` AUTO_INCREMENT = 5;
ALTER TABLE `feedbacks` AUTO_INCREMENT = 4;
ALTER TABLE `notification_settings` AUTO_INCREMENT = 7;
ALTER TABLE `operation_logs` AUTO_INCREMENT = 6;
ALTER TABLE `room_maintenance` AUTO_INCREMENT = 4;
ALTER TABLE `system_config` AUTO_INCREMENT = 2;
