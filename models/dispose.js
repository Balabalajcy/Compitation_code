const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

//推荐行程表
const Dispose = sequelize.define(
  "dispose",
  {
    disposeId: {
      type: DataTypes.UUIDV4, //自动生成UUid
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
    },
    cover: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "行程封面图路径",
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "行程标题",
    },
    days: {
      type: DataTypes.INTEGER,
      allowNull: false,
      comment: "行程天数",
    },
    views: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: "浏览次数",
    },
    dispose_detail_id: {
      type: DataTypes.UUIDV4,
      allowNull: false,
    },
  },
  {
    timestamps: true,
  }
);
module.exports = Dispose;
