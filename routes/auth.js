const router = require("express").Router();
const Users = require("../models/users");
const jwt = require("jsonwebtoken");
require("dotenv").config();
//登录
router.post("/login", async (req, res) => {
  try {
    const { username, password } = req.body;
    const user = await Users.findOne({
      where: {
        username,
      },
    });
    if (!user) {
      res.json({
        code: 2001,
        msg: "用户不存在",
      });
    }
    if (user.password !== password) {
      res.json({
        code: 2002,
        msg: "密码错误",
      });
    }
    //登录成功,返回token
    const token = jwt.sign({ userId: user.userId }, process.env.JWT_SECRET, {
      expiresIn: 60 * 60 * 24,
    });
    res.json({
      code: 200,
      msg: "登录成功",
      token: token,
      userInfo: {
        username: user.username,
        avatar: user.avatar,
        userId: user.userId,
      },
    });
  } catch (error) {
    res.status(500).json({
      code: 500,
      message: "登录失败: " + error.message,
    });
  }
});
//注册
router.post("/register", async (req, res) => {
  try {
    const { username, password, email } = req.body;
    const user = await Users.findOne({
      where: {
        email,
      },
    });

    if (user) {
      return res.json({
        code: 2001,
        msg: "用户已存在",
      });
    }
    const newUser = await Users.create({
      username,
      password,
      email,
      avatar: "/default_avatar.jpg",
    });
    return res.json({
      code: 200,
      msg: "注册成功",
    });
  } catch (error) {
    console.log(error);
    return res.status(500).json({
      code: 500,
      message: "注册失败: " + error.message,
    });
  }
});

//检查token是否过期
router.get("/checkToken", (req, res) => {
  const token = req.header("Authorization")?.replace("Bearer ", "");
  if (!token) {
    return res.json({
      code: 2001,
      msg: "未登录",
    });
  }
  jwt.verify(token, process.env.JWT_SECRET, (err, decoded) => {
    if (err) {
      return res.json({
        code: 2002,
        msg: "token过期",
      });
    }
    //token有效,返回用户信息
    res.json({
      code: 200,
      msg: "token有效",
    });
  });
});
module.exports = router;
