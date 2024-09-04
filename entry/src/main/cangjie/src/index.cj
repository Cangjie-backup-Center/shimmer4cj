/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

import ohos.router.*

@Entry
@Component
class MyView {
    func build() {
        Row {
            Column {
                Text("Shimmer测试").width(100.percent).align(Alignment.Center).fontSize(25)

                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)

                Button("左右运行").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick {
                        Router.push(url: "Test01")
                    }

                Button("上下运行").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick {
                        Router.push(url: "Test02")
                    }

                Button("倾斜方向运行").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick {
                        Router.push(url: "Test03")
                    }

                Button("其他测试").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
                    .onClick {
                        Router.push(url: "Test04")
                    }

//                Button("其他测试").height(40).fontColor(0xFFFFFF).backgroundColor(0xFF0000)
//                    .margin(top: 5, bottom: 5).align(Alignment.Center).fontSize(16)
//                    .onClick {
//                        Router.push(url: "Test05")
//                    }

            }.width(100.percent)
        }.height(100.percent)
    }
}
