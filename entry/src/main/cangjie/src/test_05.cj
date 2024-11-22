/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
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
    func build() {
        Scroll() {
            Column {
                Button("测试").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick {
                        flag = true
                    }

                if (flag) {
                	Canvas(canvasContext1).width(300).height(300).onReady({
                        =>
                            draw1(0)
                    })

                    Canvas(canvasContext2).width(300).height(300).onReady({
                        =>

                            draw2(0)

                    })
                }

            }
        }
    }

    func draw1(i: Int64): Unit {
//        if (let Some(t) <- timer1) {
//        	t.cancel()
//        }
        AppLog.error("------------draw1-")
    	canvasContext1.clearRect(0.0, 0.0, 300.0, 300.0)
        canvasContext1.rect(0, 30, 50, 50)
        canvasContext1.fill()
        timer1 = Timer.once(Duration.millisecond * 500, {=> draw1((i+1))})
    }

    func draw2(i: Int64): Unit {
//        if (let Some(t) <- timer2) {
//        	t.cancel()
//        }
        AppLog.error("------------draw2-")
        canvasContext2.clearRect(0.0, 0.0, 300.0, 300.0)
        canvasContext2.rect(0, 50, 100, 100)
        canvasContext2.fill()
        timer2 = Timer.once(Duration.millisecond * 100, {=> draw2((i+1))})
    }
}
