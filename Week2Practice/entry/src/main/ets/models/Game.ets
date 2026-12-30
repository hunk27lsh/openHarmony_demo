/**
 * 游戏数据模型：展厅卡片、精选横幅与精选横条共用的数据结构。
 */
export interface Game {
  id: string;
  title: string;
  tagline: string;
  studio: string;
  cover: Resource;
  /** 封面宽高比（宽/高），用于 Image.aspectRatio 保持封面比例。 */
  coverRatio: number;
}