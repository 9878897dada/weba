# 使用OpenJDK 17作为基础镜像
FROM openjdk:17-jdk-slim

# 设置工作目录
WORKDIR /app

# 复制Maven构建文件
COPY pom.xml .
COPY src ./src

# 安装Maven
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*

# 构建应用
RUN mvn clean package -DskipTests

# 复制构建的JAR文件
RUN cp target/*.jar app.jar

# 创建uploads目录
RUN mkdir -p /app/uploads

# 暴露端口
EXPOSE 8099

# 启动应用
CMD ["java", "-jar", "app.jar"]

