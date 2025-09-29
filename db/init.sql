-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS classroombookingDB CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 使用数据库
USE classroombookingDB;

-- 设置字符集
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 这里可以包含你的数据库表结构和初始数据
-- 你可以将 classroombookingdb.sql 的内容复制到这里
-- 或者保持这个文件为空，让Docker自动执行其他SQL文件

