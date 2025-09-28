const express = require("express");
const router = express.Router();
const ExamSchedule = require("../models/examModel");
const { Op } = require("sequelize");

// 获取考试安排
router.get("/schedule", async (req, res) => {
  try {
    const { studentId = '10001', range = 'all' } = req.query;
    
    let whereCondition = { student_id: studentId };
    let orderCondition = [['exam_time', 'ASC']];
    
    // 时间范围过滤
    const now = new Date();
    if (range === 'upcoming') {
      whereCondition.exam_time = { [Op.gte]: now };
    } else if (range === 'finished') {
      whereCondition.exam_time = { [Op.lt]: now };
    } else if (range === 'urgent') {
      const oneWeekLater = new Date(now.getTime() + 7 * 24 * 60 * 60 * 1000);
      whereCondition.exam_time = { 
        [Op.between]: [now, oneWeekLater] 
      };
    }
    
    const exams = await ExamSchedule.findAll({
      where: whereCondition,
      order: orderCondition
    });
    
    return res.json({
      code: 200,
      msg: "获取考试安排成功",
      data: exams,
    });
  } catch (error) {
    console.error('获取考试安排失败:', error);
    return res.status(500).json({
      code: 500,
      msg: "获取考试安排失败",
      message: error.message,
    });
  }
});

// 获取考试详情
router.get("/detail/:examId", async (req, res) => {
  try {
    const examId = req.params.examId;
    
    const examDetail = await ExamSchedule.findByPk(examId);
    
    if (!examDetail) {
      return res.status(404).json({
        code: 404,
        msg: "考试不存在",
      });
    }
    
    return res.json({
      code: 200,
      msg: "获取考试详情成功", 
      data: examDetail,
    });
  } catch (error) {
    console.error('获取考试详情失败:', error);
    return res.status(500).json({
      code: 500,
      msg: "获取考试详情失败",
      message: error.message,
    });
  }
});

// 获取紧急考试（未来7天内）
router.get("/urgent", async (req, res) => {
  try {
    const { studentId = '10001' } = req.query;
    const now = new Date();
    const oneWeekLater = new Date(now.getTime() + 7 * 24 * 60 * 60 * 1000);
    
    const urgentExams = await ExamSchedule.findAll({
      where: {
        student_id: studentId,
        exam_time: {
          [Op.between]: [now, oneWeekLater]
        }
      },
      order: [['exam_time', 'ASC']]
    });
    
    return res.json({
      code: 200,
      msg: "获取紧急考试成功",
      data: urgentExams,
    });
  } catch (error) {
    console.error('获取紧急考试失败:', error);
    return res.status(500).json({
      code: 500,
      msg: "获取紧急考试失败",
      message: error.message,
    });
  }
});

module.exports = router;