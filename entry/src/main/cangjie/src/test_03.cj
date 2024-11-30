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

@Entry
@Component
class Test03 {
    @State
    var message: String = "Hello Cangjie"
    @State
    var mShimmer1: Shimmer = Shimmer().setDirection(ShimmerDirections.LEFT_TO_RIGHT).setRepeatMode(PlayMode.Normal).setTilt(50)
    @State
    var mShimmer2: Shimmer = Shimmer().setDirection(ShimmerDirections.RIGHT_TO_LEFT).setRepeatMode(PlayMode.Normal).setTilt(50)
    @State
    var mShimmer3: Shimmer = Shimmer().setDirection(ShimmerDirections.LEFT_TO_RIGHT).setRepeatMode(PlayMode.Reverse).setTilt(250)
    @State
    var mShimmer4: Shimmer = Shimmer().setDirection(ShimmerDirections.RIGHT_TO_LEFT).setRepeatMode(PlayMode.Reverse).setTilt(250)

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
            Column {
                Text("从左到右循环: 倾斜50").fontSize(20).padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer1, content: testComponent1)
                }

                Text("从右到左循环：倾斜50").fontSize(20).padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer2, content: testComponent2)
                }

                Text("从左到右折返：倾斜250").fontSize(20).padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer3, content: testComponent3)
                }

                Text("从右到左折返：倾斜250").fontSize(20).padding(5).margin(5)

                Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                    ShimmerElement(mShimmer: mShimmer4, content: testComponent4)
                }
            }
        }
    }
}
