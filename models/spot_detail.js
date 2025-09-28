const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");


const SpotDetail = sequelize.define(
  "spot_details",
  {
    spot_detail_id: {
      type: DataTypes.UUIDV4,
      primaryKey: true,
      defaultValue: DataTypes.UUIDV4,
      allowNull: false,
      comment: "景点详情ID",
    },
    title:{
        type:DataTypes.STRING,
        allowNull:false,
        comment:"景点详情标题"
    },
    images:{
        type:DataTypes.JSON,
        allowNull:false,
        comment:"景点详情图片"
    },
    address:{
        type:DataTypes.STRING,
        allowNull:false,
        comment:"景点详情地址"
    },
    content:{
        type:DataTypes.TEXT,
        allowNull:false,
        comment:"景点详情内容"
    },
    openTime:{
        type:DataTypes.STRING,
        allowNull:false,
        comment:"景点详情开放时间"
    }
  },
  {
    timestamps: true,
  }
);

module.exports=SpotDetail
