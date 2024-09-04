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

@Entry
@Component
class Test04 {
    @State
    var message: String = "Hello Cangjie"
    @State
    var mShimmer01: Shimmer = Shimmer()
    @State
    var mShimmer02: Shimmer = Shimmer()
    @State
    var mShimmer03: Shimmer = Shimmer()
    @State
    var mShimmer04: Shimmer = Shimmer()

    var highColor1: Color = Color(0, 191, 255, alpha: 1.0)
    var backColor1: Color = Color(255, 193, 193, alpha: 1.0)

    var highColor2: Color = Color(160, 32, 240, alpha: 0.8)
    var backColor2: Color = Color(255, 236, 139, alpha: 0.2)

    @Builder
    func testComponent1() {
        Column() {
            Text(message).width(200).height(100)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    @Builder
    func testComponent2() {
        Column() {
            Text(message).width(200).height(100)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    @Builder
    func testComponent3() {
        Column() {
            Text(message).width(200).height(100)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    @Builder
    func testComponent4() {
        Column() {
            Text(message).width(200).height(100)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    func build() {
        Scroll() {
            Column() {
                Text("开启和关闭测试").fontSize(20).padding(5).margin(5)
                Divider().padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer01, content: testComponent1)
                }

                Button("关闭闪光效果").onClick {
                    evt => mShimmer01.showShimmer(false)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
                Button("开启闪光效果").onClick {
                    evt => mShimmer01.showShimmer(true)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                Text("    ").fontSize(20).padding(5).margin(5)
                Text("圆形闪光测试").fontSize(20).padding(5).margin(5)
                Divider().padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer02, content: testComponent2)
                }

                Button("从左到右-圆形闪光").onClick {
                    evt => mShimmer02.setDirection(ShimmerDirections.LEFT_TO_RIGHT).setFixedWidth(50.0).setShape(
                        ShimmerShapes.RADIAL).setRepeatMode(PlayMode.Normal).showShimmer(true)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                Text("    ").fontSize(20).padding(5).margin(5)
                Text("颜色修改测试：高光颜色为文字颜色 背景颜色为按钮背景色").fontSize(20).padding(5).margin(5)
                Divider().padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer03, content: testComponent3)
                }

                Button("修改闪光的颜色1").onClick {
                    evt => mShimmer03.setShimmerColor(highColor1, backColor1)
                }.fontSize(18).width(90.percent).height(40).padding(5).margin(5).fontColor(highColor1).backgroundColor(
                    backColor1)

                Button("修改闪光的颜色2").onClick {
                    evt => mShimmer03.setShimmerColor(highColor2, backColor2)
                }.fontSize(18).width(90.percent).height(40).padding(5).margin(5).fontColor(highColor2).backgroundColor(
                    backColor2)

                Text("    ").fontSize(20).padding(5).margin(5)
                Text("渐变调整测试：强度值越大白色部分越大 下降速度值越大渐变过度越快").fontSize(20).padding(5).margin(5)
                Divider().padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer04, content: testComponent4)
                }

                Button("intensity：0.1 dropOffset：0.5").onClick {
                    evt => mShimmer04.setIntensity(0.1).setDropOffset(0.5)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
                Button("intensity：0.9 dropOffset：0.5").onClick {
                    evt => mShimmer04.setIntensity(0.9).setDropOffset(0.5)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                Button("dropOffset：0.1 intensity：0.0").onClick {
                    evt => mShimmer04.setIntensity(0.0).setDropOffset(0.1)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
                Button("dropOffset：0.9 intensity：0.0").onClick {
                    evt => mShimmer04.setIntensity(0.0).setDropOffset(0.9)
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
            }
        }
    }
}
