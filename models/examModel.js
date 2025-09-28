const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");


const ExamSchedule = sequelize.define(
  'exam_schedule', {
  id: { type: DataTypes.INTEGER, primaryKey: true ,autoIncrement: true,field: 'id'},
  exam_name: { type: DataTypes.STRING ,allowNull: false},
  exam_time: { type: DataTypes.DATE ,allowNull: false}, // 考试时间
  exam_location: { type: DataTypes.STRING ,allowNull: false},
  exam_type: { type: DataTypes.STRING ,allowNull: false}, // 期中/期末/测验
  teacher: { type: DataTypes.STRING ,allowNull: false},
  student_id: { type: DataTypes.STRING ,defaultValue: '10001'},
  duration: { type: DataTypes.INTEGER,  defaultValue: 120},// 考试时长（分钟） {
  notes: { type: DataTypes.TEXT}// 考试备注
  },
  {  tableName: 'exam_schedules',  timestamps: true,createdAt: 'created_at',   updatedAt: 'updated_at'}, // 映射更新时间字段,映射创建时间字段
);

//模型同步测试
ExamSchedule.sync().then(() => {
  console.log('ExamSchedule model synced');
}).catch(error => {
  console.error('ExamSchedule sync error:', error);
});

module.exports = ExamSchedule;