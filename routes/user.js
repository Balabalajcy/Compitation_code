const express = require('express');
const router = express.Router();
const upload = require('../utils/upload');
const { processAvatar } = require('../utils/imageProcessor');
const auth = require('../middleware/auth');
const Users = require('../models/users');
//头像的上传
router.post('/avatar', 
  upload.single('avatar'),auth, 
  async (req, res) => {
    
    try {
      // 1. 验证用户身份 (JWT中间件已处理)
      const userId = req.body.userId;
      const avatarUrl = `/avatars/${req.file.filename}`;
      // 4. 更新数据库 (示例)
      const user=await Users.findOne({where:{userId}})
      if(!user){
        return res.status(200).json({ code: 2004, message: '用户不存在' });
      }
      user.avatar=avatarUrl;
      await user.save();
      res.status(200).json({
        code: 200,
        url: avatarUrl,
        message: '头像更新成功'
      });
    } catch (err) {
      console.log(err)
      res.status(500).json({ code: 500, error: err.message });
    }
  }
);

module.exports=router