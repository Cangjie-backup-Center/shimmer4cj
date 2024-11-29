/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package shimmer

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.ui_test.*
import ohos.system_date_time.*
import ohos.concurrency.launch
import std.math.sin
import std.math.cos
import std.math.tan
import std.math.abs
import std.math.min
import std.math.max
import std.math.MathExtension
import std.sync.Timer
import std.sync.sleep
import std.time.Duration
import std.regex.Regex

import ohos.hilog.*

/**
 * class shimmer component
 */
@Component
public class ShimmerElement {
    private let TILT_PARAM: Float64 = 50.0
    private let TILT_COEFFICIENT: Float64 = 0.5

    private var canvasSettings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var canvasContext: CanvasRenderingContext2D = CanvasRenderingContext2D(this.canvasSettings)

    private var ids: String = ""
    private var isFlag: Bool = false

    private var timer: ?Timer = None
    private var drawEnd: Bool = false

    private var moveDelay: Duration = Duration.millisecond * 40
    private var coordinates: Array<Float64> = Array<Float64>([0.0, 0.0, 0.0, 0.0])

    private var gradientBase: Float64 = 0.0
    private var canvasGradient: CanvasGradient = canvasContext.createLinearGradient(gradientBase, 0.0, -50.0, 50.0)

    private var hasTitl: Bool = false

    @BuilderParam
    var content: () -> Unit
    @State
    var gradientValue: Float64 = 0.0

    @State
    var mWidth: Float64 = 0.0
    @State
    var mHeight: Float64 = 0.0

    @State @Watch[shimmerChange] var mShimmer: Shimmer = Shimmer()

    protected override func aboutToAppear(): Unit {
        ids = generateID()
    }

    protected override func aboutToDisappear(): Unit {
        if (let Some(t) <- timer) {
            t.cancel()
            timer = None
        }
        canvasGradient.release()
    }

    func generateID(): String {
        let currentTime = SystemDateTime.getCurrentTime(isNano: true)
        return "id_${currentTime}"
    }

    func build() {
        Stack() {
            Stack() {
                content()
            }.id(ids).onAreaChange(
                {
                    oldValue, newValue =>
                    var rectUtil = ComponentRectUtils()
                    mWidth = rectUtil.getRectWidth(ids)
                    mHeight = rectUtil.getRectHeight(ids)
                }
            )

            if (mShimmer.mShowShimmer) {
                Canvas(canvasContext).width(mWidth).height(mHeight).onReady(
                    {
                        =>
                        gradientBase = -mShimmer.fixedWidth
                        gradientValue = gradientBase
                        repeatControl()
                    }
                )
            }
        }
    }

    func shimmerChange() {
        Hilog.error(0x0000,"shimmerChange","--------------shimmerChange")
    }

    private func repeatControl(): Unit {
        match (mShimmer.repeatCount) {
        	case -1 => // 次数设置为-1时表示一直循环
                drawEnd = false
                repeatDraw()
            case 0 => // 次数设置为0表示不播放
                drawEnd = false
            case _ => // 其他正整数
                if (drawEnd) {
                	// 如果本轮已经播放完次数就减一
                    mShimmer.repeatCount -= 1
                    // 增加一个延迟
                    sleep(mShimmer.repeatDelay)
                }
                drawEnd = false
                repeatDraw() // 继续触发播放
        }
    }

    private func repeatDraw(): Unit {
        if (!mShimmer.mShowShimmer) {
            if (let Some(t) <- timer) {
            	t.cancel()
                timer = None
            }
            return
        }

        launch {
            canvasContext.clearRect(0.0, 0.0, mWidth, mHeight)
            canvasGradient.release()

            if (mShimmer.shape == ShimmerShapes.LINEAR) {
                hasTitl = titlConfirm()
                match (mShimmer.direction) {
                    case ShimmerDirections.LEFT_TO_RIGHT => createDirectionLeftToRight()
                    case ShimmerDirections.TOP_TO_BOTTOM => createDirectionTopToBottom()
                    case ShimmerDirections.RIGHT_TO_LEFT => createDirectionRightToLeft()
                    case ShimmerDirections.BOTTOM_TO_TOP => createDirectionBottomToTop()
                }
            } else {
                canvasGradient = canvasContext.createRadialGradient(gradientValue, (mHeight / 2.0), 0.0, gradientValue,
                    (mHeight / 2.0), (mHeight / 2.0))
            }

            canvasGradient.addColorStop(mShimmer.positions[0], mShimmer.colors[0])
            canvasGradient.addColorStop(mShimmer.positions[1], mShimmer.colors[1])
            canvasGradient.addColorStop(mShimmer.positions[2], mShimmer.colors[2])
            canvasGradient.addColorStop(mShimmer.positions[3], mShimmer.colors[3])

            canvasContext.fillStyle(canvasGradient)
            canvasContext.fillRect(0.0, 0.0, mWidth, mHeight)

            if (mShimmer.shape == ShimmerShapes.LINEAR) {
                match (mShimmer.direction) {
                    case ShimmerDirections.TOP_TO_BOTTOM => if (mShimmer.repeatMode.getValue() ==
                        PlayMode.Reverse.getValue()) {
                        linearShapeReverseModeTopToBottom()
                    } else {
                        linearShapeOtherModeTopToBottom()
                    }

                    case ShimmerDirections.RIGHT_TO_LEFT => if (mShimmer.repeatMode.getValue() ==
                        PlayMode.Reverse.getValue()) {
                        linearShapeReverseModeRightToLeft()
                    } else {
                        linearShapeOtherModeRightToLeft()
                    }

                    case ShimmerDirections.BOTTOM_TO_TOP => if (mShimmer.repeatMode.getValue() ==
                        PlayMode.Reverse.getValue()) {
                        linearShapeReverseModeBottomToTop()
                    } else {
                        linearShapeOtherModeBottomToTop()
                    }
                    case _ => if (mShimmer.repeatMode.getValue() == PlayMode.Reverse.getValue()) {
                        linearShapeReverseModeDefault()
                    } else {
                        linearShapeOtherModeDefault()
                    }
                }
            } else {
                if (mShimmer.repeatMode.getValue() == PlayMode.Reverse.getValue()) {
                    otherShapeReverseMode()
                } else {
                    otherShapeOtherMode()
                }
            }
        }

        timer = Timer.once(moveDelay, {=> repeatControl()})
    }

    private func titlConfirm(): Bool {
        var titlRange = min(360, max(mShimmer.tilt, 0))
        match (titlRange) {
            case 0 => return true
            case 90 => return false
            case 180 => return true
            case 270 => return false
            case 360 => return true
            case _ => return false
        }
    }

    private func createDirectionLeftToRight() {
        if (hasTitl) {
            var x1: Float64 = gradientValue + mShimmer.fixedWidth
            canvasGradient = canvasContext.createLinearGradient(gradientValue, 0.0, x1, 0.0)
        } else {
            var y0: Float64 = gradientValue * tanTilt()
            var x1: Float64 = gradientValue + (mShimmer.fixedWidth * cosTilt())
            var y1: Float64 = (gradientValue + (mShimmer.fixedWidth * cosTilt())) * tanTilt()
            canvasGradient = canvasContext.createLinearGradient(gradientValue, y0, x1, y1)
        }
    }

    private func createDirectionRightToLeft() {
        if (hasTitl) {
            var x1: Float64 = gradientValue - mShimmer.fixedWidth
            canvasGradient = canvasContext.createLinearGradient(gradientValue, 0.0, x1, 0.0)
        } else {
            var y0: Float64 = gradientValue * tanTilt()
            var x1: Float64 = gradientValue - (mShimmer.fixedWidth * cosTilt())
            var y1: Float64 = (gradientValue - (mShimmer.fixedWidth * cosTilt())) * tanTilt()
            canvasGradient = canvasContext.createLinearGradient(gradientValue, y0, x1, y1)
        }
    }

    private func createDirectionTopToBottom() {
        canvasGradient = canvasContext.createLinearGradient(0.0, gradientValue, 0.0,
            (gradientValue + mShimmer.fixedWidth))
    }

    private func createDirectionBottomToTop() {
        canvasGradient = canvasContext.createLinearGradient(0.0, gradientValue, 0.0,
            (gradientValue - mShimmer.fixedWidth))
    }

    private func linearShapeReverseModeDefault() {
        if (gradientValue > (mWidth - gradientBase)) {
            gradientValue = gradientValueSubtraction(mWidth)
            isFlag = true
        } else {
            if (gradientValue <= gradientBase) {
                isFlag = false
                drawEnd = true
            }
            if (isFlag) {
                gradientValue = gradientValueSubtraction(mWidth)
            } else {
                gradientValue = gradientValueAddition(mWidth)
            }
        }
    }

    private func linearShapeReverseModeRightToLeft() {
        if (gradientValue == gradientBase) {
            gradientValue = mWidth - gradientBase
            isFlag = true
        } else {
            if (gradientValue > (mWidth - gradientBase)) {
                isFlag = true
                drawEnd = true
            }
            if (isFlag) {
                gradientValue = gradientValueSubtraction(mWidth)
                if (gradientValue <= gradientBase) {
                    gradientValue = gradientBase - 0.1
                    isFlag = false
                }
            } else {
                gradientValue = gradientValueAddition(mWidth)
            }
        }
    }

    private func linearShapeReverseModeTopToBottom() {
        if (gradientValue > (mHeight - gradientBase)) {
            gradientValue = gradientValueSubtraction(mHeight)
            isFlag = true
        } else {
            if (gradientValue <= gradientBase) {
                isFlag = false
                drawEnd = true
            }
            if (isFlag) {
                gradientValue = gradientValueSubtraction(mHeight)
            } else {
                gradientValue = gradientValueAddition(mHeight)
            }
        }
    }

    private func linearShapeReverseModeBottomToTop() {
        if (gradientValue == gradientBase) {
            gradientValue = mHeight - gradientBase
            isFlag = true
        } else {
            if (gradientValue > (mWidth - gradientBase)) {
                isFlag = true
                drawEnd = true
            }
            if (isFlag) {
                gradientValue = gradientValueSubtraction(mHeight)
                if (gradientValue <= gradientBase) {
                    gradientValue = gradientBase - 0.1
                    isFlag = false
                }
            } else {
                gradientValue = gradientValueAddition(mHeight)
            }
        }
    }

    private func linearShapeOtherModeDefault() {
        if (gradientValue > (mWidth - gradientBase)) {
            gradientValue = gradientBase
            drawEnd = true
        } else {
            gradientValue = gradientValueAddition(mWidth)
        }
    }

    private func linearShapeOtherModeRightToLeft() {
        if (gradientValue <= gradientBase) {
            gradientValue = mWidth - gradientBase
            drawEnd = true
        } else {
            gradientValue = gradientValueSubtraction(mWidth)
        }
    }

    private func linearShapeOtherModeTopToBottom() {
        if (gradientValue > (mHeight - gradientBase)) {
            gradientValue = gradientBase
            drawEnd = true
        } else {
            gradientValue = gradientValueAddition(mHeight)
        }
    }

    private func linearShapeOtherModeBottomToTop() {
        if (gradientValue <= gradientBase) {
            gradientValue = mHeight - gradientBase
            drawEnd = true
        } else {
            gradientValue = gradientValueSubtraction(mHeight)
        }
    }

    private func otherShapeReverseMode() {
        if (gradientValue > (mWidth - gradientBase)) {
            gradientValue = gradientValueSubtraction(mWidth)
            isFlag = true
        } else {
            if (gradientValue <= gradientBase) {
                isFlag = false
            }
            if (isFlag) {
                gradientValue = gradientValueSubtraction(mWidth)
            } else {
                gradientValue = gradientValueAddition(mWidth)
            }
        }
    }

    private func otherShapeOtherMode() {
        if (gradientValue > (mWidth - gradientBase)) {
            gradientValue = gradientBase
        } else {
            gradientValue = gradientValueAddition(mWidth)
        }
    }

    private func gradientValueSubtraction(widthOrHeight: Float64): Float64 {
        var titlSin: Float64 = sinTilt()
        if (titlSin == 0.0) {
            var tmp = (widthOrHeight / Float64(mShimmer.animationDuration) * TILT_PARAM * TILT_COEFFICIENT)
            moveDelay = Duration.millisecond * (Float64(mShimmer.animationDuration) / widthOrHeight * tmp)
            gradientValue - tmp
        } else {
            var tmp = (widthOrHeight / Float64(mShimmer.animationDuration) * TILT_PARAM * abs(titlSin))
            moveDelay = Duration.millisecond * (Float64(mShimmer.animationDuration) / widthOrHeight * tmp)
            gradientValue - tmp
        }
    }

    private func gradientValueAddition(widthOrHeight: Float64): Float64 {
        var titlSin: Float64 = sinTilt()
        if (titlSin == 0.0) {
            var tmp = (widthOrHeight / Float64(mShimmer.animationDuration) * TILT_PARAM * TILT_COEFFICIENT)
            moveDelay = Duration.millisecond * (Float64(mShimmer.animationDuration) / widthOrHeight * tmp)
            gradientValue + tmp
        } else {
            var tmp = (widthOrHeight / Float64(mShimmer.animationDuration) * TILT_PARAM * abs(titlSin))
            moveDelay = Duration.millisecond * (Float64(mShimmer.animationDuration) / widthOrHeight * tmp)
            gradientValue + tmp
        }
    }

    private func setMoveDelay(widthOrHeight: Float64): Unit {
        var titlSin: Float64 = sinTilt()
        if (titlSin == 0.0) {
            moveDelay = Duration.millisecond * Float64(mShimmer.animationDuration) / (TILT_PARAM * TILT_COEFFICIENT)
        } else {
            moveDelay = Duration.millisecond * Float64(mShimmer.animationDuration) / (TILT_PARAM * abs(titlSin))
        }
    }

    private func sinTilt(): Float64 {
        return sin(Float64(mShimmer.tilt))
    }

    private func cosTilt(): Float64 {
        return cos((Float64(90 - mShimmer.tilt) * Float64.PI) / 180.0)
    }

    private func tanTilt(): Float64 {
        return tan((Float64(90 - mShimmer.tilt) * Float64.PI) / 180.0)
    }

    private func coordinatesOffset(startValue: Float64, endValue: Float64, percentValue: Float64): Float64 {
        return startValue + (endValue - startValue) * percentValue
    }
}

