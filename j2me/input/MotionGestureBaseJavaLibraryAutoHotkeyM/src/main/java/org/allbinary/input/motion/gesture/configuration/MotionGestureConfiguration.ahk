; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.configuration

class MotionGestureConfiguration extends JObject {
    f_diagonalMotionGestureAllowed := false
    f_diagonalTolerance := 0
    f_minimumMotionGesture := 0
    f_button := JNull
    f_color := JNull
    f_executingActions := false
    f_mouseButtonMask := 0
    f_activeCommands := JNull

    initFields_MotionGestureConfiguration() {
        this.f_diagonalMotionGestureAllowed := true
        this.f_diagonalTolerance := 7
        this.f_minimumMotionGesture := 9
        this.f_button := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_color := BasicColorFactory.getInstance_0().f_BLUE
        this.f_executingActions := true
        this.f_mouseButtonMask := 0
        this.f_activeCommands := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_MotionGestureConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_MotionGestureConfiguration()
        return this
    }
    addMotionGestureAction_2(l_list, l_commandAction) {
        this.f_activeCommands.add_1(MotionGestureToMotionGestureActionAssociation().jinit_MotionGestureToMotionGestureActionAssociation_2(l_list, l_commandAction))
    }
    clearMotionGestureAction_0() {
        this.f_activeCommands.clear_0()
    }
    getAssociateCommandActionsList_0() {
        return this.f_activeCommands
    }
    isDiagonalMotionGestureAllowed_0() {
        return this.f_diagonalMotionGestureAllowed
    }
    isExecutingActionsAllowed_0() {
        return this.f_executingActions
    }
    setExecutingActionsAllowed_1(l_executingActionAllowed) {
        this.f_executingActions := l_executingActionAllowed
    }
    setDiagonalMotionGestureAllowed_1(l_diagonalMotionGestureAllowed) {
        this.f_diagonalMotionGestureAllowed := l_diagonalMotionGestureAllowed
    }
    getDiagonalTolerance_0() {
        return this.f_diagonalTolerance
    }
    setDiagonalTolerance_1(l_diagonalTolerance) {
        this.f_diagonalTolerance := l_diagonalTolerance
    }
    getMinimumMotionGesture_0() {
        return this.f_minimumMotionGesture
    }
    setMinimumMotionGesture_1(l_minimumMotionGesture) {
        this.f_minimumMotionGesture := l_minimumMotionGesture
    }
    getButton_0() {
        return this.f_button
    }
    setButton_1(l_button) {
        this.f_button := l_button
    }
    getColor_0() {
        return this.f_color
    }
    setColor_1(l_color) {
        this.f_color := l_color
    }
    getMouseButtonMask_0() {
        return this.f_mouseButtonMask
    }
    setMouseButtonMask_1(l_mouseButtonMask) {
        this.f_mouseButtonMask := l_mouseButtonMask
    }
}


