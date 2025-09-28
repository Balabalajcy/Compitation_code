const { DataTypes, STRING } = require("sequelize");
const sequelize = require("../db/database");
//攻略表
const Raiders = sequelize.define(
  "raiders",
  {
    raiderId: {
      type: DataTypes.UUIDV4, //自动生成UUid
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
    },
    cover: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略封面图路径",
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略标题",
    },
    summary: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "攻略简介",
    },
    tags: {
      type: DataTypes.JSON,
      allowNull: false,
      comment: "攻略标签",
    },
    label:{
        type:STRING,
        allowNull:false,
        comment:"攻略分类",
    },
    raiders_detail_id:{
        type:DataTypes.UUIDV4,
        allowNull:false,
        comment:"攻略详情id",
    }
  },
  {
    timestamps: true,
  }
);
module.exports=Raiders
