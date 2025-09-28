const express = require("express");
const router = express.Router();
const Festival = require("../models/festival");
const Custom = require("../models/custom");
const Culture = require("../models/culture");
const Dialect = require("../models/dialect");

Festival.hasMany(Custom, {
  foreignKey: "festival_id",
  sourceKey: "festival_id",
});
Custom.belongsTo(Festival, {
  foreignKey: "festival_id",
  targetKey: "festival_id",
});

router.get("/", async (req, res) => {
  try {
    const festivals = await Festival.findAll({
      include: [
        {
          model: Custom,
          as: "customs",
        },
      ],
    });
    return res.json({
      code: 200,
      data: festivals,
      msg: "获取成功",
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});

//获取文化列表
router.get("/culture", async (req, res) => {
  try {
    const cultures = await Culture.findAll({});
    return res.json({
      code: 200,
      data: cultures,
      msg: "获取成功",
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});

//获取方言列表
router.get("/dialect", async (req, res) => {
  try {
    const dialects = await Dialect.findAll();
    return res.json({
      code: 200,
      data: dialects,
      msg: "获取成功",
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});


module.exports = router;
