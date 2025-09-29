-- 修复密码加密问题
-- 系统使用MD5加密，需要更新数据库中的密码

USE classroombookingDB;

-- 更新所有用户的密码为MD5加密的"123456"
-- MD5("123456") = e10adc3949ba59abbe56e057f20f883e

UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'admin';
UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'teacher1';
UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'teacher2';
UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'student1';
UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'student2';
UPDATE `users` SET `password` = 'e10adc3949ba59abbe56e057f20f883e' WHERE `username` = 'student3';

-- 验证更新结果
SELECT username, password FROM users;

