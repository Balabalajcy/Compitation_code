const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");

const Spots = sequelize.define(
  "spots",
  {
    spotId: {
      type: DataTypes.UUIDV4,
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
      comment: "景点ID",
    },
    cover: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "景点封面图路径",
    },
    name: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "景点名称",
    },
    rating: {
      type: DataTypes.FLOAT,
      defaultValue: 0,
      comment: "评分",
    },
    comments: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: "评论数",
    },
    brief: {
      type: DataTypes.STRING,
      allowNull: false,
      comment: "景点简介",
    },
    region: {
      type: DataTypes.ENUM("north", "central", "east", "south", "west"),
      allowNull: false,
      comment: "所在区域",
    },
    spot_detail_id:{
      type: DataTypes.UUIDV4,
      allowNull: false,
      comment: "景点详情ID",
    }
  },
  {
    timestamps: true,
    tableName: "spots",
  }
);

module.exports = Spots;
