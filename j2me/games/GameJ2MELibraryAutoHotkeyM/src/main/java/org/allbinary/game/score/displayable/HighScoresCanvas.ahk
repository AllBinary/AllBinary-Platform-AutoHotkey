; Generated Code Do Not Modify
; package org.allbinary.game.score.displayable

class HighScoresCanvas extends GameCommandCanvas {
    static jinterfaces := " HighScoresResultsListener "
    f_paintable := JNull
    f_highScoreCommandsFactory := JNull
    f_waitPaintable := JNull
    f_highScoresPaintable := JNull
    f_highScoresFactoryInterface := JNull
    f_colorFillPaintable := JNull
    f_highScoresHelper := JNull
    f_gameInfo := JNull
    f_highScoresCanvasInputProcessor := JNull
    f_currentCommand := JNull
    f_hasPainted := false
    static f_NAME := "HighScoresCanvas"

    initFields_HighScoresCanvas() {
        this.f_paintable := NullPaintable.getInstance_0()
        this.f_highScoreCommandsFactory := HighScoreCommandsFactory.getInstance_0()
        this.f_waitPaintable := SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.f_commonStrings.f_PLEASE_WAIT_FOR_SERVER, BasicColorFactory.getInstance_0().f_WHITE)
        this.f_highScoresHelper := HighScoresHelperBase().jinit_HighScoresHelperBase_0()
        this.f_currentCommand := this.f_highScoreCommandsFactory.f_HIGH_SCORE_COMMANDS[1]
        this.f_hasPainted := false
    }
    jinit_HighScoresCanvas_6(l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessorFactoryInterface) {
        this.jinit_GameCommandCanvas_4(l_commandListener, HighScoresCanvas.f_NAME, l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.initFields_HighScoresCanvas()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_highScoresPaintable := l_paintable
        this.f_highScoresFactoryInterface := l_highScoresFactoryInterface
        this.f_highScoresCanvasInputProcessor := l_highScoresCanvasInputProcessorFactoryInterface.getInstance_1(this)
        this.f_gameInfo := l_gameInfo
        this.f_waitPaintable.setBasicColorP_1(l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.getHighScoresPaintable_0().setBasicColorP_1(l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.f_colorFillPaintable := ColorFillPaintableFactory.getInstance_0().getInstance_2(l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), false)
        if ((this.f_highScoresHelper.getHighScoresArray_0().Length == NoHighScoresFactory.getInstance_0().f_NO_HIGH_SCORES.Length)) {
            this.setPaintable_1(this.f_waitPaintable)
        } else {
            this.f_logUtil.putF_3("Show HighScores that are already loaded", this, this.f_commonStrings.f_CONSTRUCTOR)
            this.updateCommand_1(this.f_currentCommand)
            this.setPaintable_1(this.getHighScoresPaintable_0())
        }
        SecondaryThreadPool.getInstance_0().runTask_1(HighScoreRunnable().jinit_HighScoreRunnable_1(this))
        return this
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener_1(l_cmdListener)
    }
    open_0() {
        super.open_0()
        this.f_highScoresCanvasInputProcessor.open_0()
    }
    close_0() {
        super.close_0()
        this.f_highScoresCanvasInputProcessor.close_0()
    }
    paint_1(l_graphics) {
        this.f_colorFillPaintable.paint_1(l_graphics)
        this.f_paintable.paint_1(l_graphics)
        if ((!JR.eq(this.f_waitPaintable, this.f_paintable))) {
            this.f_highScoresCanvasInputProcessor.paint_1(l_graphics)
        }
        super.paint_1(l_graphics)
        this.f_hasPainted := true
    }
    executeUpdate_0() {
        try {
            this.f_highScoresFactoryInterface.fetchHighScores_2(this.getGameInfo_0(), this)
        } catch Any as jcaughtN85937e {
            jcaughtN85937 := JR.caught(jcaughtN85937e)
            if (JR.instanceOf(jcaughtN85937, "Exception")) {
                l_e := jcaughtN85937
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN85937
            }
        }
    }
    getHighScoresPaintable_0() {
        return this.f_highScoresPaintable
    }
    setHighScoresArray_1(l_highScoresArray) {
        try {
            if ((l_highScoresArray != JNull)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).appendint_1(l_highScoresArray.Length).toString_0(), this, "setHighScoresArray")
            } else {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "setHighScoresArray")
            }
            this.f_highScoresHelper.setHighScoresArray_1(l_highScoresArray)
            this.updateCommand_1(this.f_currentCommand)
            this.setPaintable_1(this.getHighScoresPaintable_0())
        } catch Any as jcaughtN86166e {
            jcaughtN86166 := JR.caught(jcaughtN86166e)
            if (JR.instanceOf(jcaughtN86166, "Exception")) {
                l_e := jcaughtN86166
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN86166
            }
        }
    }
    updateCommand_1(l_command) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(this.f_stringUtil.toString_1(l_command)).toString_0(), this, this.f_commonStrings.f_UPDATE)
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        if (this.f_highScoreCommandsFactory.isHighScoreCommand_1(l_command)) {
            l_index := this.f_highScoreCommandsFactory.getIndex_1(l_command)
            l_nextIndex := JR.i32(l_index + 1)
            l_highScoresArray := this.f_highScoresHelper.getHighScoresArray_0()
            if ((l_nextIndex >= l_highScoresArray.Length)) {
                l_nextIndex := 0
            }
            if ((l_highScoresArray.Length > 0)) {
                this.getHighScoresPaintable_0().setHighScores_1(l_highScoresArray[l_index + 1])
            } else {
                this.getHighScoresPaintable_0().setHighScores_1(NullHighScoresSingletonFactory.getInstance_0())
            }
            if ((l_index != l_nextIndex)) {
                this.removeAllCommands_0()
                this.addCommand_1(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS)
                this.addCommand_1(this.f_highScoreCommandsFactory.f_HIGH_SCORE_COMMANDS[l_nextIndex + 1])
            }
        }
        this.f_currentCommand := l_command
        this.close_0()
        super.initMenu_0()
        this.open_0()
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    getGameInfo_0() {
        return this.f_gameInfo
    }
    setPaintable_1(l_paintable) {
        this.f_paintable := l_paintable
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
}


