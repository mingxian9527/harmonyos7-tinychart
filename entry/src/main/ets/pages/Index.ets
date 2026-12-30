// TinyChart：HarmonyOS 7 三方图表库使用与封装演示 · 离线数据 示例
// 纯 ArkUI 单页，离线运行，所有数值和状态均为演示数据。

interface MetricItem {
  label: string;
  value: string;
  hint: string;
}

const ITEMS: MetricItem[] = [
  { label: '数据点', value: '24 个', hint: '已载入' },
  { label: '绘制耗时', value: '6ms', hint: '流畅' },
  { label: '包体增量', value: '38KB', hint: '可控' },
  { label: '重绘次数', value: '1 次', hint: '精准' }
];

const BG: string = '#151019';
const CARD: string = '#281B29';
const ACCENT: string = '#FF6B9A';
const INK: string = '#FFF3F8';
const MUTED: string = '#93A0B5';

@Entry
@Component
struct Index {
  @State selected: number = 0;
  @State running: boolean = false;
  @State runs: number = 0;
  @State note: string = '点一张卡片切换观察对象，再点下方按钮跑一次演示';

  private runOnce(): void {
    this.runs = this.runs + 1;
    this.running = true;
    const item: MetricItem = ITEMS[this.selected];
    this.note = '第 1 次刷新完成：折线已重绘，峰值落在第 17 个采样点'.replace('第 1', '第 ' + this.runs.toString());
    this.getUIContext().animateTo({ duration: 240, curve: Curve.EaseOut }, () => {
      this.note = this.note;
    });
  }

  private selectItem(index: number): void {
    this.selected = index;
    const item: MetricItem = ITEMS[index];
    this.note = '当前观察：' + item.label + ' ' + item.value + '（' + item.hint + '）';
  }

  @Builder
  HeaderBlock() {
    Column({ space: 8 }) {
      Text('TINY CHART / 小图表试验台')
        .fontSize(12)
        .fontWeight(FontWeight.Bold)
        .fontColor(ACCENT)
        .letterSpacing(2)
        .width('100%')
      Text('把 24 个采样点交给一张轻量折线图')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .lineHeight(38)
        .width('100%')
      Text('三方图表库使用与封装演示 · 离线数据')
        .fontSize(14)
        .fontColor(MUTED)
        .width('100%')
    }
    .width('100%')
  }

  @Builder
  StatusStrip() {
    Row({ space: 8 }) {
      Row({ space: 6 }) {
        Circle({ width: 8, height: 8 }).fill(ACCENT)
        Text(this.running ? '状态：已运行' : '状态：待机')
          .fontSize(12).fontColor(INK).fontWeight(FontWeight.Medium)
      }
      .padding({ left: 12, right: 12, top: 8, bottom: 8 })
      .backgroundColor(CARD)
      .borderRadius(18)

      Text('已跑 ' + this.runs.toString() + ' 次')
        .fontSize(12).fontColor(MUTED)
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .backgroundColor(CARD)
        .borderRadius(18)

      Blank()
      Text('DEMO')
        .fontSize(11).fontColor(ACCENT).fontWeight(FontWeight.Bold)
        .padding({ left: 10, right: 10, top: 8, bottom: 8 })
        .border({ width: 1, color: ACCENT })
        .borderRadius(14)
    }
    .width('100%')
  }

  @Builder
  StageCard() {
    Column({ space: 14 }) {
      Row() {
        Column({ space: 4 }) {
          Text('当前观察')
            .fontSize(11).fontColor(MUTED)
          Text(ITEMS[this.selected].label)
            .fontSize(22).fontWeight(FontWeight.Bold).fontColor(INK)
        }
        .alignItems(HorizontalAlign.Start)
        Blank()
        Column({ space: 4 }) {
          Text(ITEMS[this.selected].value)
            .fontSize(34).fontWeight(FontWeight.Bold).fontColor(ACCENT)
          Text(ITEMS[this.selected].hint)
            .fontSize(12).fontColor(MUTED)
        }
        .alignItems(HorizontalAlign.End)
      }
      .width('100%')

      Row({ space: 8 }) {
        ForEach(ITEMS, (item: MetricItem, index: number) => {
          Column({ space: 6 }) {
            Row()
              .width('100%')
              .height(8)
              .backgroundColor(index === this.selected ? ACCENT : '#2B3444')
              .borderRadius(4)
            Text(item.label)
              .fontSize(11)
              .fontColor(index === this.selected ? INK : MUTED)
              .maxLines(1)
          }
          .layoutWeight(1)
          .onClick(() => this.selectItem(index))
        }, (item: MetricItem) => item.label)
      }
      .width('100%')

      Text(this.note)
        .fontSize(13)
        .fontColor(INK)
        .lineHeight(20)
        .width('100%')
        .padding(14)
        .backgroundColor('#0B0F17')
        .borderRadius(12)

      Button(this.running ? '刷新一次折线数据 · 再来一次' : '刷新一次折线数据')
        .width('100%')
        .height(48)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#0A0D13')
        .backgroundColor(ACCENT)
        .borderRadius(14)
        .onClick(() => this.runOnce())
    }
    .width('100%')
    .padding(18)
    .backgroundColor(CARD)
    .borderRadius(22)
    .border({ width: 1, color: '#263247' })
  }

  @Builder
  MetricsGrid() {
    Grid() {
      ForEach(ITEMS, (item: MetricItem, index: number) => {
        GridItem() {
          Column({ space: 6 }) {
            Text(item.label)
              .fontSize(12).fontColor(MUTED)
            Text(item.value)
              .fontSize(24).fontWeight(FontWeight.Bold).fontColor(INK)
            Text(item.hint)
              .fontSize(11).fontColor(index === this.selected ? ACCENT : MUTED)
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')
          .padding(14)
          .backgroundColor(index === this.selected ? '#202C3E' : '#141C29')
          .borderRadius(16)
          .border({ width: 1, color: index === this.selected ? ACCENT : '#233044' })
          .onClick(() => this.selectItem(index))
        }
      }, (item: MetricItem) => item.label)
    }
    .columnsTemplate('1fr 1fr')
    .rowsGap(10)
    .columnsGap(10)
    .height(184)
    .width('100%')
  }

  @Builder
  CheckList() {
    Column({ space: 10 }) {
      Text('落地前的三条检查')
        .fontSize(14).fontWeight(FontWeight.Bold).fontColor(INK)
        .width('100%')
      ForEach(['图表库只负责画，不混业务请求', '数据更新合并到下一帧再重绘', '坐标轴范围由业务侧先算好'], (line: string, index: number) => {
        Row({ space: 10 }) {
          Text('0' + (index + 1).toString())
            .fontSize(11).fontWeight(FontWeight.Bold).fontColor(ACCENT)
            .width(24)
          Text(line)
            .fontSize(13).fontColor(MUTED).lineHeight(20).layoutWeight(1)
        }
        .width('100%')
        .alignItems(VerticalAlign.Top)
      }, (line: string) => line)
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#101722')
    .borderRadius(18)
  }

  build() {
    Column() {
      Scroll() {
        Column({ space: 16 }) {
          this.HeaderBlock()
          this.StatusStrip()
          this.StageCard()
          this.MetricsGrid()
          this.CheckList()
          Text('示例项目 · 仅用于展示交互与布局，真实接口接入以官方文档为准')
            .fontSize(11).fontColor('#5E6B7E').width('100%').textAlign(TextAlign.Center)
            .padding({ bottom: 18 })
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 34, bottom: 12 })
      }
      .scrollBar(BarState.Off)
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor(BG)
  }
}
