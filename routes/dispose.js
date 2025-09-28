const express = require("express");
const router = express.Router();
const Dispose = require("../models/dispose");
const DisposeDetail = require("../models/dispose_detail");
const Days = require("../models/day");
const Attractions = require("../models/attraction");

DisposeDetail.hasMany(Days, { foreignKey: "dispose_detail_id" }); 
Days.hasMany(Attractions, { foreignKey: "day_id" });
Attractions.belongsTo(Days, { foreignKey: "day_id" ,targetKey:"day_id"});
Days.belongsTo(DisposeDetail, { foreignKey: "dispose_detail_id",targetKey:"dispose_detail_id" });

router.get("/", async (req, res) => {
  try {
    const dispose = await Dispose.findAll();
    res.json({
      code: 200,
      msg: "获取推荐行程成功",
      data: dispose,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      code: 500,
      message: "获取推荐行程失败: " + error.message,
    });
  }
});

//获取详情行程
router.get("/detail/:id", async (req, res) => {
  try {
    const dispose = await DisposeDetail.findByPk(req.params.id,{
      include:[
        {
          model:Days,
          include:[
            {
              model:Attractions
            }
          ]
        }
      ]
    });
    res.json({
      code: 200,
      msg: "获取详情行程成功",
      data: dispose,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      code: 500,
      message: "获取详情行程失败: " + error.message,
    });
  }
});



module.exports = router;
