const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

const Comment = sequelize.define(
  "comments",
  {
    commentId: {
      type: DataTypes.UUIDV4,
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
      comment: "评论ID",
    },
    rating: {
      type: DataTypes.FLOAT,
      allowNull: false,
      comment: "评论评分",
    },
    content: {
      type: DataTypes.TEXT,
      allowNull: false,
      comment: "评论内容",
    },
    date: {
      type: DataTypes.DATE,
      allowNull: false,
      comment: "评论时间",
    },
    spot_detail_id: {
      type: DataTypes.UUIDV4,
      allowNull: false,
      comment: "景点详情ID",
    },
  },
  {
    timestamps: true,
  }
);
module.exports=Comment