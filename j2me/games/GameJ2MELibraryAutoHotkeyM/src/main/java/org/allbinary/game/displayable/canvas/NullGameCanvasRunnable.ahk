; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class NullGameCanvasRunnable extends JObject {
    static jinterfaces := " GameCanvasRunnableInterface "
    f_gameStateFactory := JNull
    static f_NULL_GAME_CANVAS_RUNNABLE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullGameCanvasRunnable")
            return
        NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE := NullGameCanvasRunnable().jinit_NullGameCanvasRunnable_0()
    }

    initFields_NullGameCanvasRunnable() {
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
    }

    jinit_NullGameCanvasRunnable_0() {
        this.jinit_JObject_0()
        this.initFields_NullGameCanvasRunnable()
        return this
    }
    getTitle_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    isInitialized_0() {
        return false
    }
    isPaused_0() {
        return false
    }
    unPause_0() {
    }
    pause_0() {
    }
    isHighScoreSubmitted_0() {
        return false
    }
    setHighScoreSubmitted_1(l_highScoreSubmitted) {
    }
    processGameOver_0() {
    }
    isGameOver_0() {
        return false
    }
    initCommands_1(l_cmdListener) {
    }
    getCurrentStateHashtable_0() {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    getLoadStateHashtable_0() {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    setLoadStateHashtable_1(l_hashtable) {
    }
    getType_0() {
        return JR.i32(-(1))
    }
    setGameState_1(l_gameState) {
    }
    getGameState_0() {
        return this.f_gameStateFactory.f_NO_GAME_STATE
    }
    itemStateChanged_1(l_item) {
    }
    paint_1(l_graphics) {
    }
    paintThreed_1(l_graphics) {
    }
    isRunning_0() {
        return false
    }
    setRunning_1(l_isRunning) {
    }
    setThread_1(l_thread) {
    }
    run_0() {
    }
}


