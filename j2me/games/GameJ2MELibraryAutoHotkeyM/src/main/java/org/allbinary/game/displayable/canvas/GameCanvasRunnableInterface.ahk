; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasRunnableInterface extends JObject {
    static jinterfaces := " RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface "

    jinit_GameCanvasRunnableInterface_0() {
        return this
    }
    getTitle_0() {
        throw JR.abstractMethod("getTitle")
    }
    isInitialized_0() {
        throw JR.abstractMethod("isInitialized")
    }
    isPaused_0() {
        throw JR.abstractMethod("isPaused")
    }
    unPause_0() {
        throw JR.abstractMethod("unPause")
    }
    pause_0() {
        throw JR.abstractMethod("pause")
    }
    isHighScoreSubmitted_0() {
        throw JR.abstractMethod("isHighScoreSubmitted")
    }
    setHighScoreSubmitted_1(l_highScoreSubmitted) {
        throw JR.abstractMethod("setHighScoreSubmitted")
    }
    processGameOver_0() {
        throw JR.abstractMethod("processGameOver")
    }
    isGameOver_0() {
        throw JR.abstractMethod("isGameOver")
    }
    initCommands_1(l_cmdListener) {
        throw JR.abstractMethod("initCommands")
    }
    getCurrentStateHashtable_0() {
        throw JR.abstractMethod("getCurrentStateHashtable")
    }
    getLoadStateHashtable_0() {
        throw JR.abstractMethod("getLoadStateHashtable")
    }
    setLoadStateHashtable_1(l_hashtable) {
        throw JR.abstractMethod("setLoadStateHashtable")
    }
    getType_0() {
        throw JR.abstractMethod("getType")
    }
}


