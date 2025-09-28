const express = require('express');
const router = express.Router();
const { Op } = require('sequelize');
const { createDisciplineModels, defineAssociations } = require('../models/discipline');

const sequelize = require('../db/database');
const disciplineModels = createDisciplineModels(sequelize);
defineAssociations(disciplineModels);
const { Subject, SubjectArticle, KnowledgePoint } = disciplineModels;
console.log('SubjectArticle模型:', SubjectArticle ? '已加载' : '未加载');


router.get('/subjects', async (req, res) => {
  try {
    const subjects = await Subject.findAll({
      where: { is_active: true },
      order: [['sort_order', 'ASC']],
      attributes: ['id', 'subject_code', 'subject_name', 'subject_icon', 'description', 'category']
    });

    res.json({
      code: 200,
      msg: '获取学科列表成功',
      data: subjects
    });
  } catch (error) {
    console.error('获取学科列表失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取学科列表失败'
    });
  }
});

router.get('/subjects/:id', async (req, res) => {
  try {
    const subject = await Subject.findByPk(req.params.id, {
      include: [{
        model: SubjectArticle,
        as: 'articles',
        where: { is_published: true },
        required: false,
        attributes: ['id']
      }],
      attributes: ['id', 'subject_name', 'subject_icon', 'description', 'category']
    });

    if (!subject) {
      return res.status(404).json({
        code: 404,
        msg: '学科不存在'
      });
    }

    const subjectData = subject.toJSON();
    subjectData.article_count = subjectData.articles ? subjectData.articles.length : 0;
    delete subjectData.articles;

    res.json({
      code: 200,
      msg: '获取学科详情成功',
      data: subjectData
    });
  } catch (error) {
    console.error('获取学科详情失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取学科详情失败'
    });
  }
});

router.get('/subjects/:id/articles', async (req, res) => {
  try {
    const { page = 1, limit = 10 } = req.query;
    
    const articles = await SubjectArticle.findAndCountAll({
      where: { 
        subject_id: req.params.id,
        is_published: true 
      },
      include: [{
        model: Subject,
        as: 'subject',
        attributes: ['subject_name', 'subject_icon']
      }],
      order: [['publish_time', 'DESC']],
      limit: parseInt(limit),
      offset: (parseInt(page) - 1) * parseInt(limit),
      attributes: ['id', 'title', 'cover_image', 'description', 'view_count', 'like_count', 'difficulty_level', 'publish_time']
    });

    res.json({
      code: 200,
      msg: '获取学科文章成功',
      data: {
        list: articles.rows,
        total: articles.count,
        page: parseInt(page),
        totalPages: Math.ceil(articles.count / parseInt(limit))
      }
    });
  } catch (error) {
    console.error('获取学科文章失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取学科文章失败'
    });
  }
});

router.get('/articles', async (req, res) => {
  try {
    const { subject_id, page = 1, limit = 10, difficulty, keyword } = req.query;
    
    const whereCondition = { is_published: true };
    
    if (subject_id) whereCondition.subject_id = subject_id;
    if (difficulty) whereCondition.difficulty_level = difficulty;
    if (keyword) {
      whereCondition[Op.or] = [
        { title: { [Op.like]: `%${keyword}%` } },
        { content: { [Op.like]: `%${keyword}%` } },
        { tags: { [Op.like]: `%${keyword}%` } }
      ];
    }

    const articles = await SubjectArticle.findAndCountAll({
      where: whereCondition,
      include: [{
        model: Subject,
        as: 'subject',
        attributes: ['subject_name', 'subject_icon']
      }],
      order: [['publish_time', 'DESC']],
      limit: parseInt(limit),
      offset: (parseInt(page) - 1) * parseInt(limit)
    });

    res.json({
      code: 200,
      msg: '获取文章列表成功',
      data: {
        list: articles.rows,
        total: articles.count,
        page: parseInt(page),
        totalPages: Math.ceil(articles.count / parseInt(limit))
      }
    });
  } catch (error) {
    console.error('获取文章列表失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取文章列表失败'
    });
  }
});

router.get('/articles/:id', async (req, res) => {
  try {
    const articleId = req.params.id;
    console.log(`[DEBUG] 查询文章详情，ID: ${articleId}`);
    
    // 模型存在性检查
    if (!SubjectArticle) {
      return res.status(500).json({
        code: 500,
        msg: '模型未正确初始化',
        debug: 'SubjectArticle模型为undefined'
      });
    }
    
    const article = await SubjectArticle.findOne({
      where: { 
        id: articleId,
        is_published: true 
      },
      include: [{
        model: Subject,
        as: 'subject',
        attributes: ['id', 'subject_name', 'subject_icon', 'description']
      }]
    });

    console.log(`[DEBUG] 查询结果:`, article ? `找到文章 - ${article.title}` : '文章不存在');

    if (!article) {
      return res.status(404).json({
        code: 404,
        msg: '文章不存在',
        debug: {
          requestedId: articleId
        }
      });
    }

    res.json({
      code: 200,
      msg: '获取文章成功',
      data: article
    });
  } catch (error) {
    console.error('获取文章详情失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取文章详情失败',
      error: error.message
    });
  }
});

router.get('/articles/related/:subjectId', async (req, res) => {
  try {
    const { subjectId } = req.params;
    const { exclude, limit = 3 } = req.query;
    
    const whereCondition = { 
      subject_id: subjectId,
      is_published: true 
    };
    
    if (exclude) {
      whereCondition.id = { [Op.ne]: exclude };
    }

    const articles = await SubjectArticle.findAll({
      where: whereCondition,
      include: [{
        model: Subject,
        as: 'subject',
        attributes: ['subject_name']
      }],
      order: [
        ['view_count', 'DESC'],
        ['like_count', 'DESC']
      ],
      limit: parseInt(limit),
      attributes: ['id', 'title', 'cover_image', 'view_count', 'subject_id']
    });

    res.json({
      code: 200,
      msg: '获取相关文章成功',
      data: articles
    });
  } catch (error) {
    console.error('获取相关文章失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取相关文章失败'
    });
  }
});

router.post('/articles/:id/view', async (req, res) => {
  try {
    const article = await SubjectArticle.findByPk(req.params.id);
    
    if (article) {
      article.view_count += 1;
      await article.save();
    }

    res.json({
      code: 200,
      msg: '更新阅读量成功'
    });
  } catch (error) {
    console.error('更新阅读量失败:', error);
    res.status(500).json({
      code: 500,
      msg: '更新阅读量失败'
    });
  }
});

router.post('/articles/:id/like', async (req, res) => {
  try {
    const article = await SubjectArticle.findByPk(req.params.id);
    
    if (!article) {
      return res.status(404).json({
        code: 404,
        msg: '文章不存在'
      });
    }

    article.like_count += 1;
    await article.save();

    res.json({
      code: 200,
      msg: '点赞成功',
      data: { like_count: article.like_count }
    });
  } catch (error) {
    console.error('点赞失败:', error);
    res.status(500).json({
      code: 500,
      msg: '点赞失败'
    });
  }
});

router.get('/knowledge-points/:subjectId', async (req, res) => {
  try {
    const points = await KnowledgePoint.findAll({
      where: { 
        subject_id: req.params.subjectId,
        level: 1
      },
      include: [{
        model: KnowledgePoint,
        as: 'children',
        attributes: ['id', 'point_name', 'point_content', 'is_important']
      }],
      order: [['sort_order', 'ASC']],
      attributes: ['id', 'point_name', 'point_content', 'is_important']
    });

    res.json({
      code: 200,
      msg: '获取知识点成功',
      data: points
    });
  } catch (error) {
    console.error('获取知识点失败:', error);
    res.status(500).json({
      code: 500,
      msg: '获取知识点失败'
    });
  }
});

module.exports = router;