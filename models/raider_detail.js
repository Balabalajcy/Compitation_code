const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

//攻略详情表
const RaidersDetail = sequelize.define(
  "raiders_detail",
  {
    raiders_detail_id: {
      type: DataTypes.UUIDV4, //自动生成UUid
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
    },
    cover: {
      type: DataTypes.JSON,
      allowNull: false,
      comment: "攻略封面图路径数组",
    },

    title: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略标题",
    },
    summary: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略摘要",
    },
    tags: {
      type: DataTypes.JSON,
      allowNull: false,
      comment: "攻略标签",
    },
    label: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略分类",
    },
    content: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略内容",
    },
    bestSeason: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "最佳游玩时间",
    },
    budget: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "费用预算",
    },
    days: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "天数",
    },
  },
  {
    timestamps: true,
  }
);
module.exports = RaidersDetail;
