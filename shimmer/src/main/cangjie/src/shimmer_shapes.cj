/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package shimmer

/**
 * class Shape
 */
public enum ShimmerShapes {
	| LINEAR
    | RADIAL

    /**
     * Get the numerical value corresponding to the enumeration
     *
     * @return Int64 Corresponding numerical value
     */
    public func getInt(): Int64 {
    	match (this) {
    		case LINEAR => return 0
            case RADIAL => return 1
    	}
    }

    /**
     * Method "==" overlay
     *
     * @param right Another object to match
     *
     * @return Bool Is the current value the same as the input parameter value. True is the same, false is different
     */
    public operator func ==(right: ShimmerShapes): Bool {
    	if (this.getInt() == right.getInt()) {
            return true
    	} else {
            return false
    	}
    }
}