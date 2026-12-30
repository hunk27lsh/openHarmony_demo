import { Game } from '../models/Game';

/** 展厅全部游戏，共 16 条，顺序固定。 */
export const GAMES: Game[] = [
  {
    id: 'mist-harbor',
    title: '雾港回声',
    tagline: '在潮声里拼回一座失语的港口',
    studio: '雾灯社',
    cover: $r('app.media.game_mist_harbor'),
    coverRatio: 1.3333
  },
  {
    id: 'star-courier',
    title: '星轨邮差',
    tagline: '把未寄出的信送往每一颗小行星',
    studio: '纸飞机工作室',
    cover: $r('app.media.game_star_courier'),
    coverRatio: 0.8
  },
  {
    id: 'paper-wanderer',
    title: '纸页旅人',
    tagline: '折一架纸飞机，穿过三本旧书',
    studio: '折角小组',
    cover: $r('app.media.game_paper_wanderer'),
    coverRatio: 1.0
  },
  {
    id: 'ember-garden',
    title: '余烬庭院',
    tagline: '给最后一座温室点亮苔藓灯',
    studio: '赤松小队',
    cover: $r('app.media.game_ember_garden'),
    coverRatio: 1.0
  },
  {
    id: 'float-radio',
    title: '浮岛电台',
    tagline: '调准频率，收听岛屿之间的天气',
    studio: '云层磁带',
    cover: $r('app.media.game_float_radio'),
    coverRatio: 0.8
  },
  {
    id: 'moon-garden',
    title: '月背花园',
    tagline: '在永夜背面照料会发光的植物',
    studio: '月光标本',
    cover: $r('app.media.game_moon_garden'),
    coverRatio: 1.3333
  },
  {
    id: 'night-train',
    title: '夜班列车',
    tagline: '末班车只停靠还没道过晚安的人',
    studio: '长夜列车组',
    cover: $r('app.media.game_night_train'),
    coverRatio: 1.0
  },
  {
    id: 'tide-puzzle',
    title: '潮汐拼图',
    tagline: '用潮汐留下的碎片复原海岸线',
    studio: '蓝色拼图',
    cover: $r('app.media.game_tide_puzzle'),
    coverRatio: 0.8
  },
  {
    id: 'paper-galaxy',
    title: '纸上星河',
    tagline: '在折痕之间远航',
    studio: '纸星社',
    cover: $r('app.media.game_paper_galaxy'),
    coverRatio: 1.3333
  },
  {
    id: 'wind-archive',
    title: '风铃档案馆',
    tagline: '收集每一阵路过的风',
    studio: '北窗工作室',
    cover: $r('app.media.game_wind_archive'),
    coverRatio: 1.0
  },
  {
    id: 'rain-before',
    title: '雨停之前',
    tagline: '为小城撑起一把会走路的伞',
    studio: '雨靴小组',
    cover: $r('app.media.game_rain_before'),
    coverRatio: 0.8
  },
  {
    id: 'cloud-canteen',
    title: '云端食堂',
    tagline: '给漂浮在云上的路人做一碗热汤',
    studio: '白碗工作室',
    cover: $r('app.media.game_cloud_canteen'),
    coverRatio: 1.3333
  },
  {
    id: 'glimmer-clock',
    title: '微光时钟',
    tagline: '用一盏灯校准黄昏慢下来的时间',
    studio: '黄昏分针',
    cover: $r('app.media.game_glimmer_clock'),
    coverRatio: 1.0
  },
  {
    id: 'snow-post',
    title: '雪线邮局',
    tagline: '在雪落下来前，把回信送到山下',
    studio: '雪线小组',
    cover: $r('app.media.game_snow_post'),
    coverRatio: 0.8
  },
  {
    id: 'noon-forest',
    title: '午睡森林',
    tagline: '陪睡不着的树读一首很长的诗',
    studio: '青苔卡片',
    cover: $r('app.media.game_noon_forest'),
    coverRatio: 1.3333
  },
  {
    id: 'seventh-pier',
    title: '第七码头',
    tagline: '数过七盏航标，就能找到回家的船',
    studio: '海风信封',
    cover: $r('app.media.game_seventh_pier'),
    coverRatio: 1.0
  }
];

/** 编辑精选：展厅横幅主游戏。 */
export const FEATURED_GAME: Game = GAMES[0];

/** 本周精选横条展示的前 6 款游戏。 */
export const FEATURED_GAMES: Game[] = GAMES.slice(0, 6);