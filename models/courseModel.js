const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

// 课程表模型
const CourseSchedule = sequelize.define(
  "course_schedule",
  {
    course_id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true,
      allowNull: false,
      comment: "课程ID"
    },
    course_name: {
      type: DataTypes.STRING(100),
      allowNull: false,
      comment: "课程名称"
    },
    course_type: {
      type: DataTypes.STRING(20),
      defaultValue: "必修",
      comment: "课程类型"
    },
    teacher: {
      type: DataTypes.STRING(50),
      defaultValue: "",
      comment: "授课教师"
    },
    location: {
      type: DataTypes.STRING(100),
      defaultValue: "",
      comment: "上课地点"
    },
    day_of_week: {
      type: DataTypes.INTEGER,
      defaultValue: 1,
      comment: "星期几：1-7"
    },
    start_time: {
      type: DataTypes.TIME,
      allowNull: true,
      comment: "开始时间"
    },
    end_time: {
      type: DataTypes.TIME,
      allowNull: true,
      comment: "结束时间"
    },
    course_date: {
      type: DataTypes.DATE,
      allowNull: true,
      comment: "具体日期"
    },
    week_range: {
      type: DataTypes.STRING(50),
      defaultValue: "1-16",
      comment: "周次范围"
    },
    credit: {
      type: DataTypes.FLOAT,
      defaultValue: 0,
      comment: "学分"
    },
    student_id: {
      type: DataTypes.STRING(20),
      defaultValue: "10001",
      comment: "学生ID"
    }
  },
  {
    timestamps: true,
    createdAt: 'created_time',
    updatedAt: 'updated_time',
    tableName: 'course_schedule'
  }
);

module.exports = CourseSchedule;