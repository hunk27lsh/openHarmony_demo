export interface Album {
  name: string;
  images: Resource[];
}

// 占位图可直接替换成 media 下的本地资源。数组顺序就是播放顺序，首张用作封面。
const sea = $r('app.media.sample_sea');
const dusk = $r('app.media.sample_dusk');
const forest = $r('app.media.sample_forest');
const moon = $r('app.media.sample_moon');
const sand = $r('app.media.sample_sand');
const snow = $r('app.media.sample_snow');
const mist = $r('app.media.sample_mist');

export const INITIAL_COUNT: number = 4;
export const ALBUMS: Album[] = [
  { name: '山海之间', images: [sea, dusk, forest, moon, sand, snow, mist] },
  { name: '暮色来信', images: [dusk, mist, sand, moon] },
  { name: '林间微光', images: [forest, sea] },
  { name: '一轮明月', images: [moon] },
  { name: '沙丘漫步', images: [sand, dusk, moon] },
  { name: '雪山之巅', images: [snow, forest, mist, dusk, sea] },
  { name: '雾中远行', images: [mist, forest, sea, dusk, snow, moon] },
  { name: '蓝色时刻', images: [sea, snow, moon] },
  { name: '追逐日落', images: [dusk, sand, sea, mist] },
  { name: '四季流转', images: [forest, sea, sand, snow, mist] }
];
