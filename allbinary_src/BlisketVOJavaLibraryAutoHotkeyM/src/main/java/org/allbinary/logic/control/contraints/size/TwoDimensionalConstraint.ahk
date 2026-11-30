; Generated Code Do Not Modify
; package org.allbinary.logic.control.contraints.size

class TwoDimensionalConstraint extends JObject {
    static jinterfaces := " TwoDimensionalConstraintInterface "
    f_widthSizeConstraintInterface := JNull
    f_heightSizeConstraintInterface := JNull

    initFields_TwoDimensionalConstraint() {
    }
    jinit_TwoDimensionalConstraint_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_TwoDimensionalConstraint()
        return this
    }
    getHeight_0() {
        return this.f_heightSizeConstraintInterface
    }
    getWidth_0() {
        return this.f_widthSizeConstraintInterface
    }
    setHeight_1(l_heightSizeConstraintInterface) {
        this.f_heightSizeConstraintInterface := l_heightSizeConstraintInterface
    }
    setWidth_1(l_widthSizeConstraintInterface) {
        this.f_widthSizeConstraintInterface := l_widthSizeConstraintInterface
    }
}


