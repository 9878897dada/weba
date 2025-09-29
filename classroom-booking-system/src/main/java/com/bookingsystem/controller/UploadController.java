package com.bookingsystem.controller;

import com.bookingsystem.pojo.Result;
import com.bookingsystem.utils.AliOssUtil;
import com.bookingsystem.utils.LocalFileUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.UUID;

@Slf4j
@RestController
public class UploadController {

    @Autowired
    private AliOssUtil aliOssUtil;
    
    @Autowired
    private LocalFileUtil localFileUtil;
    
    @Value("${file.storage.type:local}")
    private String storageType;

    @PostMapping("/upload")
    public Result upload(MultipartFile file){
        if (file == null || file.isEmpty()) {
            return Result.error("请选择要上传的文件");
        }
        
        try {
            String filePath;
            
            // 根据配置选择存储方式
            if ("oss".equals(storageType)) {
                // 使用阿里云OSS
                String originalFilename = file.getOriginalFilename();
                String extension = originalFilename.substring(originalFilename.lastIndexOf("."));
                String objectName = UUID.randomUUID() + extension;
                filePath = aliOssUtil.upload(file.getBytes(), objectName);
            } else {
                // 使用本地存储
                filePath = localFileUtil.upload(file);
            }
            
            return Result.success(filePath);
        } catch (Exception e) {
            log.error("文件上传失败：{}", e.getMessage(), e);
            return Result.error("文件上传失败: " + e.getMessage());
        }
    }
}
