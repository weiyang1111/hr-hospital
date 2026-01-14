#!/bin/sh
JAR_NAME="hr-hospital.jar"


echo "检测存在的应用进程:$JAR_NAME"
ID=`ps -ef | grep "$JAR_NAME" | grep -v "$0" | grep -v "grep" | awk '{print $2}'`
for id in $ID
do
kill -9 $id
echo "killed $id"
done

echo "启动: $JAR_NAME"
nohup java -jar -Xms2048m -Xmx2048m -Dspring.profiles.active=dev $JAR_NAME  >/dev/null 2>&1 &
echo "正在启动应用"
sleep 3
tail -f logs/all.log

