/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import shimmer.*

@Entry
@Component
class MyView {
    @State
    var message: String = "Hello Cangjie"
    @State
    var mShimmer: Shimmer = Shimmer().showShimmer(false)

    var testColor1: Color = Color(0, 191, 255, alpha: 0.2)
    var testColor2: Color = Color(255, 193, 193, alpha: 1.0)

    @Builder
    func testComponent() {
        Column() {
            Text(message).width(200).height(200)
        }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }

    func build() {
        Scroll() {
            Column {
                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer, content: testComponent)
                }

                Text("测试").fontSize(20).padding(5).margin(5)

                Divider().padding(5).margin(5)

                Column() {
                    Button("从左到右-长方形闪光").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.LEFT_TO_RIGHT).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.LINEAR).setRepeatMode(PlayMode.Normal)
                                    .setTilt(90)
                                    .showShimmer(true)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                    Button("从上到下-长方形闪光").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.TOP_TO_BOTTOM).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.LINEAR).setRepeatMode(PlayMode.Normal)
                                    .showShimmer(true)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                    Button("左上到右下-倾斜长方形闪光").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.LEFT_TO_RIGHT).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.LINEAR).setRepeatMode(PlayMode.Normal)
                                    .setTilt(50)
                                    .showShimmer(true)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                    Button("从上到下到上循环-长方形闪光").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.TOP_TO_BOTTOM).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.LINEAR).setRepeatMode(PlayMode.Reverse)
                                    .showShimmer(true)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                    Button("从左到右-圆形闪光").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.LEFT_TO_RIGHT).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.RADIAL).setRepeatMode(PlayMode.Normal)
                                    .showShimmer(true)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                    Button("修改闪光的颜色为当前文字和按钮颜色").onClick {
                        evt =>
                            mShimmer.setDirection(ShimmerDirections.LEFT_TO_RIGHT).setFixedWidth(50.0)
                                    .setShape(ShimmerShapes.LINEAR).setRepeatMode(PlayMode.Normal)
                                    .setShimmerColor(testColor2, testColor1)
                                    .showShimmer(true)
                    }.fontSize(18).width(90.percent).height(40).padding(5).margin(5).fontColor(testColor2).backgroundColor(testColor1)

                    Button("关闭闪光效果").onClick {
                        evt =>
                            mShimmer.showShimmer(false)
                    }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
                }
            }
        }
    }
}
