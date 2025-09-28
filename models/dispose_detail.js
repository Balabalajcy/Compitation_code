const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");
const Days = require("./day");


const DisposeDetail = sequelize.define(
  "dispose_details",
  {
    dispose_detail_id: {
      type: DataTypes.UUIDV4, //自动生成UUid
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "行程标题",
    },
    cover: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "封面图路径",
    },
    startDate: {
      type: DataTypes.DATEONLY,
      allowNull: false,
      comment: "开始日期",
    },
    endDate: {
      type: DataTypes.DATEONLY,
      allowNull: false,
      comment: "结束日期",
    },
    weather: {
      type: DataTypes.INTEGER,
      comment: "天气信息",
    },
    notes: {
      type: DataTypes.TEXT,
      comment: "注意事项",
    },
  },
  {
    timestamps: true,
  }
);


module.exports = DisposeDetail;
