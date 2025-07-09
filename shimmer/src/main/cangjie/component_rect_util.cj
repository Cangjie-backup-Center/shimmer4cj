/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package shimmer

import ohos.display.getDefaultDisplaySync
import ohos.component.getInspectorByKey
import std.collection.HashMap
import std.convert.*
import stdx.encoding.json.JsonValue

class ComponentRectUtils {
    var rect_left: Float64 = 0.0
    var rect_top: Float64 = 0.0
    var rect_right: Float64 = 0.0
    var rect_bottom: Float64 = 0.0

    private func getComponentRect(key: String): Unit {
        let strJson = getInspectorByKey(key)
        let obj = JsonValue.fromStr(strJson).asObject()
        let fields = obj.getFields()
        let children = fields.get("$rect").getOrThrow().toString()
        let strArr = children.split(",")
        rect_left = Float64.parse(strArr[0][2..])
        var temp = strArr[1]
        rect_top = Float64.parse(temp[..temp.size - 1])
        temp = strArr[2]
        rect_right = Float64.parse(temp[1..])
        temp = strArr[3]
        rect_bottom = Float64.parse(temp[0..temp.size - 2])
    }

    private func px2vp(px: Float64): Float64 {
        return px / Float64(getDefaultDisplaySync().densityPixels)
    }

    func getRectWidth(id: String) {
        getComponentRect(id)
        return px2vp(rect_right - rect_left)
    }

    func getRectHeight(id: String) {
        getComponentRect(id)
        return px2vp(rect_bottom - rect_top)
    }

}
