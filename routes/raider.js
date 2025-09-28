const express = require("express");
const router = express.Router();
const Raiders = require("../models/raider");
const RaidersDetail = require("../models/raider_detail");

//根据攻略分类获取不同的攻略列表
router.get("/", async (req, res) => {
  try {
    const raiders = await Raiders.findAll({where:{
      label:req.query.label,
    }});
    return res.json({
      code: 200,
      msg: "获取攻略列表成功",
      data:raiders,
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      msg: "获取攻略列表失败",
      message: "获取攻略列表失败: " + error.message,
    });
  }
});

//根据攻略id获取详情攻略
router.get("/detail/:raiderId",async(req,res)=>{
    try {
        const raiderId=req.params.raiderId;
        const raiderDetail=await RaidersDetail.findOne({
            where:{
                raiders_detail_id:raiderId,
            }
        })
        if(!raiderDetail){
            return res.status(404).json({
                code:404,
                msg:"攻略不存在",
            })
        }
        return res.json({
            code:200,
            msg:"获取攻略详情成功", 
            data:raiderDetail,
        })
    } catch (error) {
        console.log(error);
        return res.status(500).json({
            code:500,
            msg:"获取攻略详情失败",
            message:"获取攻略详情失败: "+error.message,
        })
    }
}
)
module.exports = router;
