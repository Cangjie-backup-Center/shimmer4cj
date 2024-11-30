/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.ability.*
import shimmer.*

import ohos.resource_manager.ResourceManager
import ohos.resource_manager.Direction
import ohos.image.ImageSource
import ohos.image.createImageSource
import ohos.image.ImageInfo

import std.sync.Timer
import std.sync.sleep
import std.time.Duration

import ohos.hilog.*

@Entry
@Component
class Test05 {
    @State
    var message: String = "Hello Cangjie"

    private var canvasSettings1: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var canvasContext1: CanvasRenderingContext2D = CanvasRenderingContext2D(this.canvasSettings1)

    private var canvasSettings2: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var canvasContext2: CanvasRenderingContext2D = CanvasRenderingContext2D(this.canvasSettings2)

    private var timer1: ?Timer = None
    private var timer2: ?Timer = None

    @State var flag = false

    @State
    var mShimmer01: Shimmer = Shimmer().showShimmer(false)

    @Builder
    func testComponent1() {
        Column() {
            Text(message).width(200).height(100)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    func build() {
        Scroll() {
            Column {

                Text("循环测试").fontSize(20).padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer01, content: testComponent1)
                }

                Button("测试LEFT_TO_RIGHT").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick { evt =>
                        mShimmer01.setDirection(ShimmerDirections.LEFT_TO_RIGHT)
                        mShimmer01.setRepeatMode(PlayMode.Reverse)
                        mShimmer01.setRepeatCount(3)
                        mShimmer01.setDuration(1000)
                        mShimmer01.showShimmer(true)
                    }

            }
        }
    }
}
