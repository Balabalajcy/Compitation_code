const express = require("express");
const router = express.Router();
const Spots = require("../models/spot");
const SpotDetail = require("../models/spot_detail");
const Comment = require("../models/comment");
SpotDetail.hasMany(Comment,{
    foreignKey:"spot_detail_id"
})
Comment.belongsTo(SpotDetail,{
    foreignKey:"spot_detail_id"
})
//获取景点,判断是否有过滤,通过region过滤
router.get("/:region", async (req, res) => {
  try {
    const region = req.params.region;
    if(region==="all"){
        const spot = await Spots.findAll();
        return res.json({
            code:200,
            msg:"获取景点成功",
            data:spot
        })
    }
    const spot = await Spots.findAll({
      where: {
        region,
      }
    });
    return res.json({
        code:200,
        msg:"获取景点成功",
        data:spot
    })
  } catch (error) {
    console.log(error);
    res.status(500).json({
      code: 500,
      message: "获取景点失败: " + error.message,
    });
  }
});

//新增景点
router.post("/", async (req, res) => {
  try {
    const { cover, name, rating, comments, brief } = req.body;
    const spot = await Spots.create({
      cover,
      name,
      rating,
      comments,
      brief,
    });
    res.json({
      code: 200,
      msg: "新增景点成功",
      data: spot,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      code: 500,
      message: "新增景点失败: " + error.message,
    });
  }
});

router.get("/detail/:spot_detail_id",async (req,res)=>{
    try {
        const spot_detail_id = req.params.spot_detail_id;
		console.log('查询景点ID:', spot_detail_id);
        const spot = await SpotDetail.findOne({
            where:{
                spot_detail_id
            },
            include:[
                {
                    model:Comment,
                    as:"comments"
                }
            ]
        })
        res.json({
            code:200,
            msg:"获取详细景点成功",
            data:spot
        })
    } catch (error) {
        console.log(error);
        res.status(500).json({
            code: 500,
            message: "获取详细景点失败: " + error.message,
        })
    }
});

module.exports = router;
