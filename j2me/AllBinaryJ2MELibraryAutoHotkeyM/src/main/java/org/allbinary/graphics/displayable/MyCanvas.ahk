; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable

class MyCanvas extends Canvas {
    static jinterfaces := " DisplayableInterface MyCommandInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_canvasStrings := JNull
    f_stringUtil := JNull
    f_displayInfo := JNull
    f_name := JNull
    f_childNameList := JNull
    f_commandStack := JNull
    f_commandListener := JNull
    f_paused := false
    f_touchME := JNull

    initFields_MyCanvas() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_commandListener := NullCommandListener.f_NULL_COMMAND_LISTENER
        this.f_touchME := TouchJ2ME().jinit_TouchJ2ME_0()
    }
    jinit_MyCanvas_2(l_name, l_childNameList) {
        this.jinit_Canvas_0()
        this.initFields_MyCanvas()
        this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_displayInfo.update_2(this, this.f_canvasStrings.f_CONSTRUCTOR)
        this.f_name := l_name
        this.f_childNameList := l_childNameList
        this.f_commandStack := StdUtil.getInstance_0().createStack_0()
        return this
    }
    getWidth_0() {
        return super.getWidth_0()
    }
    getHeight_0() {
        return super.getHeight_0()
    }
    setFullScreenMode_1(l_mode) {
        super.setFullScreenMode_1(l_mode)
        this.f_displayInfo.update_2(this, this.f_canvasStrings.f_SET_FULL_SCREEN_MODE)
    }
    sizeChanged_2(l_w, l_h) {
        this.f_displayInfo.update_2(this, this.f_canvasStrings.f_SIZE_CHANGED)
    }
    getCommandStack_0() {
        return this.f_commandStack
    }
    isCommand_1(l_command) {
        return this.f_commandStack.contains_1(l_command)
    }
    addCommand_1(l_command) {
        if ((!this.f_commandStack.contains_1(l_command))) {
            this.f_commandStack.push_1(l_command)
            super.addCommand_1(l_command)
        }
    }
    removeCommand_1(l_command) {
        this.f_commandStack.removeElement_1(l_command)
        super.removeCommand_1(l_command)
    }
    removeAllCommands_0() {
        l_size := this.f_commandStack.size_0()
        l_index := 0
        jforN80609 := true
        while ((jforN80609 ? (jforN80609 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            super.removeCommand_1(this.f_commandStack.pop_0())
        }
    }
    setCommandListener_1(l_l) {
        super.setCommandListener_1(l_l)
        this.f_commandListener := l_l
    }
    getCustomCommandListener_0() {
        return this.f_commandListener
    }
    isPaused_0() {
        return this.f_paused
    }
    removePauseCommand_0() {
        this.removeCommand_1(MyCommandsFactory.getInstance_0().f_PAUSE_COMMAND)
    }
    pause_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_canvasStrings.f_PAUSE)
        this.removePauseCommand_0()
        this.addCommand_1(MyCommandsFactory.getInstance_0().f_RESUME_COMMAND)
        this.setPaused_1(true)
    }
    unPause_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_canvasStrings.f_UN_PAUSE)
        this.removeCommand_1(MyCommandsFactory.getInstance_0().f_RESUME_COMMAND)
        this.addCommand_1(MyCommandsFactory.getInstance_0().f_PAUSE_COMMAND)
        this.setPaused_1(false)
    }
    process_0() {
        this.f_displayInfo.process_0()
    }
    paint_1(l_graphics) {
    }
    draw_1_Graphics(l_graphics) {
    }
    hasChild_1(l_displayable) {
        return this.f_childNameList.contains_1(l_displayable.f_name)
    }
    destroy_0() {
        this.f_logUtil.putF_3("Destroyed MyCanvas", this, "destroy")
    }
    setPaused_1(l_isPaused) {
        this.f_paused := l_isPaused
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
    }
    keyRepeatedByDevice_2(l_keyCode, l_deviceId) {
    }
    keyReleasedByDevice_2(l_keyCode, l_deviceId) {
    }
    pointerDragged_2(l_x, l_y) {
        this.f_touchME.pointerDragged_2(l_x, l_y)
    }
    pointerPressed_2(l_x, l_y) {
        this.f_touchME.pointerPressed_2(l_x, l_y)
    }
    pointerReleased_2(l_x, l_y) {
        this.f_touchME.pointerReleased_2(l_x, l_y)
    }
    nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) {
    }
    draw_1_GL(a1) {
        return JR.superCall(Canvas, this, "draw_1", "draw_1", a1)
    }
    draw_1(a1) {
        if (JR.isA(a1, "Graphics"))
            return this.draw_1_Graphics(a1)
        return this.draw_1_GL(a1)
    }
}


