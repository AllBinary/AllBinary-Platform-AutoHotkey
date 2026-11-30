; Generated Code Do Not Modify
; package javax.microedition.lcdui

class NullCanvas extends Canvas {
    static f_NULL_CANVAS := JNull

    static __New() {
        if (this.Prototype.__Class != "NullCanvas")
            return
        NullCanvas.f_NULL_CANVAS := NullCanvas().jinit_NullCanvas_0()
    }

    initFields_NullCanvas() {
    }
    jinit_NullCanvas_0() {
        this.jinit_Canvas_0()
        this.initFields_NullCanvas()
        return this
    }
    setFullScreenMode_1(l_mode) {
    }
    sizeChanged_2(l_w, l_h) {
    }
    getCommandStack_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isCommand_1(l_command) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    addCommand_1(l_command) {
    }
    removeCommand_1(l_command) {
    }
    removeAllCommands_0() {
    }
    setCommandListener_1(l_l) {
    }
    getCustomCommandListener_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isPaused_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    removePauseCommand_0() {
    }
    pause_0() {
    }
    unPause_0() {
    }
    process_0() {
    }
    paint_1(l_graphics) {
    }
    destroy_0() {
    }
    setPaused_1(l_isPaused) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    pointerDragged_2(l_x, l_y) {
    }
    pointerPressed_2(l_x, l_y) {
    }
    pointerReleased_2(l_x, l_y) {
    }
}


