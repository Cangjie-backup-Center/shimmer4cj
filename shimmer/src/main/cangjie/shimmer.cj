/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package shimmer

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

import std.math.max
import std.math.min
import std.time.Duration

/**
 * class shimmer controller
 */
@Observed
public class Shimmer {
    var direction: ShimmerDirections = ShimmerDirections.LEFT_TO_RIGHT
    var shape: ShimmerShapes = ShimmerShapes.LINEAR

    var colors: Array<Color> = Array<Color>([Color.BLACK, Color.WHITE, Color.WHITE, Color.BLACK])
    var positions: Array<Float64> = Array<Float64>([0.0, 0.4, 0.6, 1.0])

    var highlightColor: Color = Color.WHITE
    var backgroundColor: Color = Color.BLACK

    var fixedWidth: Float64 = 100.0
    var fixedHeight: Float64 = 0.0
    var widthRatio: Float64 = 1.0
    var heightRatio: Float64 = 1.0
    var intensity: Float64 = 0.0
    var dropOffset: Float64 = 0.5
    var tilt: Int64 = 90

    var alphaShimmer: Bool = true

    @Publish
    var repeatCount: Int64 = -1

    var repeatMode: PlayMode = PlayMode.Normal
    var animationDuration: Int64 = 2000
    var repeatDelay: Duration = Duration.millisecond * 500

    @Publish
    var mShowShimmer: Bool = true

    /**
     * Set motion direction
     *
     * @param direction Motion direction
     *
     * @return Shimmer Shimmer object
     */
    public func setDirection(direction: ShimmerDirections): Shimmer {
        this.direction = direction
        return this
    }

    /**
     * Set Shape
     *
     * @param shape Shimmer Shape
     *
     * @return Shimmer Shimmer object
     */
    public func setShape(shape: ShimmerShapes): Shimmer {
        this.shape = shape
        updateColors()
        updatePositions()
        return this
    }

    /**
     * Set width
     *
     * @param fixedWidth Shimmer width
     *
     * @return Shimmer Shimmer object
     *
     * @exception IllegalArgumentException Thrown when the input parameter is negative
     */
    public func setFixedWidth(fixedWidth: Float64): Shimmer {
        if (fixedWidth < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: fixedWidth cannot be negative")
        }
        this.fixedWidth = fixedWidth
        return this
    }

    /**
     * Set intensity. The range is from 0 to 1
     *
     * @param intensity Intensity value
     *
     * @return Shimmer Shimmer object
     *
     * @exception IllegalArgumentException Thrown when the input parameter is negative
     */
    public func setIntensity(intensity: Float64): Shimmer {
        if (intensity < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: intensity cannot be negative")
        }
        this.intensity = intensity
        updatePositions()
        return this
    }

    /**
     * Set the speed of the gradient. The range is from 0 to 1
     *
     * @param dropOffset Speed of the gradient
     *
     * @return Shimmer Shimmer object
     *
     * @exception IllegalArgumentException Thrown when the input parameter is negative
     */
    public func setDropOffset(dropOffset: Float64): Shimmer {
        if (dropOffset < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: dropOffset cannot be negative")
        }
        this.dropOffset = dropOffset
        updatePositions()
        return this
    }

    /**
     * Set the tilt angle. The range is from 0 to 360
     *
     * @param tilt Tilt angle
     *
     * @return Shimmer Shimmer object
     */
    public func setTilt(tilt: Int64): Shimmer {
        this.tilt = tilt
        return this
    }

    /**
     * Set highlight color and background color
     *
     * @param highlight  Highlight color
     * @param background  Background color
     *
     * @return Shimmer Shimmer object
     */
    public func setShimmerColor(highlight: Color, background: Color): Shimmer {
        highlightColor = highlight
        backgroundColor = background
        updateColors()
        updatePositions()
        return this
    }

    /**
     * Set play mode
     *
     * @param mode Play mode
     *
     * @return Shimmer Shimmer object
     */
    public func setRepeatMode(mode: PlayMode): Shimmer {
        this.repeatMode = mode;
        return this
    }

    /**
     * Set a time limit for full playback once
     *
     * @param millis Total time
     *
     * @return Shimmer Shimmer object
     *
     * @exception IllegalArgumentException Thrown when the input parameter is negative
     */
    public func setDuration(millis: Int64): Shimmer {
        if (millis <= 0) {
            throw IllegalArgumentException("[Shimmer Error]: millis cannot be negative or zero")
        }
        animationDuration = millis
        return this
    }

    /**
     * Set the number of repetitions. Negative numbers indicate continuous repetition
     *
     * @param repeatCount number of repetitions
     *
     * @return Shimmer Shimmer object
     */
    public func setRepeatCount(repeatCount: Int64): Shimmer {
        if (repeatCount < -1) {
        	this.repeatCount = -1
        } else {
            match (repeatMode) {
                case PlayMode.Reverse =>
                    if (direction.getInt() == 0 || direction.getInt() == 1) {
                        this.repeatCount = repeatCount + 1
                    } else {
                        this.repeatCount = repeatCount
                    }
                case _ =>
                    if (direction.getInt() == 2 || direction.getInt() == 3) {
                        this.repeatCount = repeatCount + 1
                    } else {
                        this.repeatCount = repeatCount
                    }
            }

        }
        return this
    }

    /**
     * Turn on or off display
     *
     * @param state Status Value.True opens, false closes
     *
     * @return Shimmer Shimmer object
     */
    public func showShimmer(state: Bool): Shimmer {
        this.mShowShimmer = state
        if (!state) {
        	resetData()
        }
        return this
    }

    /**
     * Get the current display status
     *
     * @return Bool The current display status. True opens, false closes
     */
    public func getShimmerState(): Bool {
        return mShowShimmer
    }

    private func updateColors() {
        if (shape == ShimmerShapes.RADIAL) {
        	colors[0] = highlightColor
            colors[1] = highlightColor
            colors[2] = backgroundColor
            colors[3] = backgroundColor
        } else {
            colors[0] = backgroundColor
            colors[1] = highlightColor
            colors[2] = highlightColor
            colors[3] = backgroundColor
        }
    }

    private func updatePositions() {
        if (shape == ShimmerShapes.RADIAL) {
        	positions[0] = 0.0
            positions[1] = min(intensity, 1.0)
            positions[2] = min(intensity + dropOffset, 1.0)
            positions[3] = 1.0
        } else {
            positions[0] = max((1.0 - intensity - dropOffset) / 2.0, 0.0)
            positions[1] = max((1.0 - intensity - 0.001) / 2.0, 0.0)
            positions[2] = min((1.0 + intensity + 0.001) / 2.0, 1.0)
            positions[3] = min((1.0 + intensity + dropOffset) / 2.0, 1.0)
        }
    }

    private func resetData(): Unit {
        direction = ShimmerDirections.LEFT_TO_RIGHT
        shape = ShimmerShapes.LINEAR

        colors = Array<Color>([Color.BLACK, Color.WHITE, Color.WHITE, Color.BLACK])
        positions = Array<Float64>([0.0, 0.4, 0.6, 1.0])
        highlightColor = Color.WHITE
        backgroundColor = Color.BLACK

        fixedWidth = 100.0
        fixedHeight = 0.0
        widthRatio = 1.0
        heightRatio = 1.0
        intensity = 0.0
        dropOffset = 0.5
        tilt = 90
        repeatCount = -1
        repeatMode = PlayMode.Normal

        animationDuration = 2000
        repeatDelay = Duration.millisecond * 50
    }

    private func setFixedHeight(fixedHeight: Float64): Shimmer {
        if (fixedHeight < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: fixedHeight cannot be negative")
        }
        this.fixedHeight = fixedHeight
        return this
    }

    private func setWidthRatio(widthRatio: Float64): Shimmer {
        if (widthRatio < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: widthRatio cannot be negative")
        }
        this.widthRatio = widthRatio
        return this
    }

    private func setHeightRatio(heightRatio: Float64): Shimmer {
        if (heightRatio < 0.0) {
            throw IllegalArgumentException("[Shimmer Error]: heightRatio cannot be negative")
        }
        this.heightRatio = heightRatio
        return this
    }

    public func setRepeatDelay(millis: Int64): Shimmer {
        if (millis < 0) {
            throw IllegalArgumentException("[Shimmer Error]: millis cannot be negative")
        }
        repeatDelay = Duration.millisecond * millis
        return this
    }

}
