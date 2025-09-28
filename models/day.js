// 行程天数模型
const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

const Days = sequelize.define(
  "days",
  {
    day_id: {
      type: DataTypes.UUIDV4, //自动生成UUid
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
    },
    dispose_detail_id: {
      type: DataTypes.UUIDV4,
      allowNull: false,
    },
    date: {
      type: DataTypes.DATEONLY,
      allowNull: false,
    },
    activity: {
      type: DataTypes.TEXT,
      comment: "活动安排",
    },
  },
  {
    timestamps: true,
  }
);


module.exports = Days;
