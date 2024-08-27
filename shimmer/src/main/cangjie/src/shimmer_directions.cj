/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package shimmer

/**
 * class Direction
 */
public enum ShimmerDirections {
	| LEFT_TO_RIGHT
    | TOP_TO_BOTTOM
    | RIGHT_TO_LEFT
    | BOTTOM_TO_TOP

    /**
     * Get the numerical value corresponding to the enumeration
     *
     * @return Int64 Corresponding numerical value
     */
    public func getInt(): Int64 {
    	match (this) {
    		case LEFT_TO_RIGHT => return 0
            case TOP_TO_BOTTOM => return 1
            case RIGHT_TO_LEFT => return 2
            case BOTTOM_TO_TOP => return 3
    	}
    }

    /**
     * Method "==" overlay
     *
     * @param right Another object to match
     *
     * @return Bool Is the current value the same as the input parameter value. True is the same, false is different
     */
    public operator func ==(right: ShimmerDirections): Bool {
    	if (this.getInt() == right.getInt()) {
            return true
    	} else {
            return false
    	}
    }
}