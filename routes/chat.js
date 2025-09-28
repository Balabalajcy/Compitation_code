const axios = require("axios");
const router = require("express").Router();

router.post("/ai", async (req, res) => {
  try {
    //获取access_token
    const { messages } = req.body;
    const result1 = await axios.post(
      `https://aip.baidubce.com/oauth/2.0/token?grant_type=client_credentials&client_id=${process.env.BAIDU_API_KEY}&client_secret=${process.env.BAIDU_SECRET_KEY}`
    );
    const access_token = result1.data.access_token;
    const result2 = await axios.post(
      `https://aip.baidubce.com/rpc/2.0/ai_custom/v1/wenxinworkshop/chat/ernie-lite-8k?access_token=${access_token}`,
      {
        messages,
      }
    );
    //在这里把数据清洗成纯文本,没有任何html元素,没有任何js代码
    //清洗数据
    messages.forEach((item) => {
      item.content = item.content.replace(/<[^>]*>/g, "");
    });

    res.json({
      code: 200,
      data: result2.data.result,
    });
  } catch (error) {
    console.log(error);
  }
});
module.exports = router;
