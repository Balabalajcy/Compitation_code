const express = require("express");
const router = express.Router();
const CourseSchedule = require("../models/courseModel");
const { Op } = require("sequelize");

// 根据周次获取课表
router.get("/schedule", async (req, res) => {
  try {
    const { week = 'current', studentId = '10001' } = req.query;
    
    let whereCondition = { student_id: studentId };
    
    // 周次过滤
    if (week === 'next') {
      whereCondition.week_range = { [Op.like]: '%2%' };
    } else if (week.startsWith('week')) {
      const weekNum = week.replace('week', '');
      whereCondition.week_range = { [Op.like]: `%${weekNum}%` };
    }
    
    const courses = await CourseSchedule.findAll({
      where: whereCondition,
      order: [
        ['day_of_week', 'ASC'],
        ['start_time', 'ASC']
      ]
    });
    
    return res.json({
      code: 200,
      msg: "获取课表成功",
      data: courses,
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      msg: "获取课表失败",
      message: "获取课表失败: " + error.message,
    });
  }
});

// 根据课程ID获取课程详情
router.get("/detail/:courseId", async (req, res) => {
  try {
    const courseId = req.params.courseId;
    
    const courseDetail = await CourseSchedule.findOne({
      where: {
        course_id: courseId,
      }
    });
    
    if (!courseDetail) {
      return res.status(404).json({
        code: 404,
        msg: "课程不存在",
      });
    }
    
    return res.json({
      code: 200,
      msg: "获取课程详情成功", 
      data: courseDetail,
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      msg: "获取课程详情失败",
      message: "获取课程详情失败: " + error.message,
    });
  }
});

// 获取今日课程
router.get("/today", async (req, res) => {
  try {
    const { studentId = '10001' } = req.query;
    const today = new Date().getDay();
    const dayOfWeek = today === 0 ? 7 : today; // 周日为7
    
    const todayCourses = await CourseSchedule.findAll({
      where: {
        student_id: studentId,
        day_of_week: dayOfWeek
      },
      order: [['start_time', 'ASC']]
    });
    
    return res.json({
      code: 200,
      msg: "获取今日课程成功",
      data: todayCourses,
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      msg: "获取今日课程失败",
      message: "获取今日课程失败: " + error.message,
    });
  }
});

// 创建新课程（管理用）
router.post("/create", async (req, res) => {
  try {
    const courseData = req.body;
    
    const newCourse = await CourseSchedule.create(courseData);
    
    return res.json({
      code: 200,
      msg: "创建课程成功",
      data: newCourse,
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      msg: "创建课程失败",
      message: "创建课程失败: " + error.message,
    });
  }
});

module.exports = router;