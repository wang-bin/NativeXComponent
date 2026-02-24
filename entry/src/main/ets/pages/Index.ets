import testNapi from 'libentry.so';
import XComponentContext from './XComponentContext';
import { router } from '@kit.ArkUI';
// import { NodePlayer, NodePlayerController } from '@nodemedia/nodemediaclient';

const DOMAIN = 0x0000;

/*
@Entry
@Component
struct VideoViewPage {
  // @State src: string = 'rtmp://192.168.0.2/live/bbb';
  // @State src: string = 'rtsp://admin:admin@192.168.0.2/Streaming/Channels/101';
  @State src: string = 'https://ks3-cn-beijing.ksyun.com/ksplayer/h265/outside_demo/v1.1.3/720P2M30fpsh265-wasmtest.flv';
  private license: string = '';
  private controller: NodePlayerController = new NodePlayerController();
  build() {
    Column() {
      Button("Back").onClick(() => {
        router.back()
      })
      NodePlayer({
        license: this.license,
        src: this.src,
        scaleMode: 1,
        bufferTime: 1000,
        controller: this.controller,
        onEvent: (code: number, msg: string) => {
          console.info('NodePlayer on event, code:' + code, 'message:' + msg);
        }
      })
        .width('100%')
        .height('40%')
      TextInput({ text: this.src })
        .onChange((v)=>{
          this.src = v;
        })
        .padding('10')
      Row() {
        Button("开始播放")
          .onClick(() => {
            this.controller.start()
          })
        Button("停止播放")
          .onClick(() => {
            this.controller.stop()
          })
      }
    }
    .padding('10')
  }
}*/

@Entry
@Component
struct Index {
  @State currentStatus: string = 'init';
  private xComponentContext: XComponentContext | undefined = undefined;
  build() {
    Row() {
      Column() {
        Column({ space: 10 }) {
          XComponent({
            id: 'xcomponentId',
            type: XComponentType.SURFACE,
            libraryname: 'entry'
          })
            .onLoad((xComponentContext) => {
              this.xComponentContext = xComponentContext as XComponentContext;
              this.currentStatus = 'index';
            })
            .onDestroy(() => {
              console.info('onDestroy');
            })
            .id('xcomponent')

          Text(this.currentStatus)
            .fontSize('24fp')
            .fontWeight(500)
        }
        .onClick(() => {
          let hasChangeColor: boolean = false;
          if (this.xComponentContext && this.xComponentContext.getStatusX()) {
            hasChangeColor = this.xComponentContext.getStatusX().hasChangeColor;
          }
          if (hasChangeColor) {
            this.currentStatus = 'change color';
          }
        })
        .margin({
          top: 27,
          left: 12,
          right: 12
        })
        .height('40%')
        .width('90%')

        // XComponent({
        //   id: 'xcomponentId1',
        //   type: XComponentType.TEXTURE,
        //   libraryname: 'entry'
        // }) .onLoad((xComponentContext) => {
        //   }) .onDestroy(() => {
        //     console.info('onDestroy');
        //   }) .id('xcomponent1') .width(100).height(100)
        Row() {
          Button('Draw Star')
            .fontSize('16fp')
            .fontWeight(500)
            .margin({ bottom: 24 })
            .onClick(() => {
              if (this.xComponentContext) {
                this.xComponentContext.drawPatternX();
                let hasDraw: boolean = false;
                if (this.xComponentContext.getStatusX()) {
                  hasDraw = this.xComponentContext.getStatusX().hasDraw;
                }
                if (hasDraw) {
                  this.currentStatus = 'draw star';
                }
              }
            })
            .width('53.6%')
            .height(40)
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .alignItems(VerticalAlign.Bottom)
        .layoutWeight(1)
      }
      .width('100%')
    }
    .height('100%')
  }
}
