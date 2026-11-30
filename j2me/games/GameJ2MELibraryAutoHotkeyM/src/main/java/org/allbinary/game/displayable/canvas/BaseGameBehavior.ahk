; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BaseGameBehavior extends DemoGameBehavior {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "BaseGameBehavior")
            return
        BaseGameBehavior.f_instanceC := BaseGameBehavior().jinit_BaseGameBehavior_0()
    }

    initFields_BaseGameBehavior() {
    }

    jinit_BaseGameBehavior_0() {
        this.jinit_DemoGameBehavior_0()
        this.initFields_BaseGameBehavior()
        return this
    }
    static getInstance_0() {
        return BaseGameBehavior.f_instanceC
    }
    init_0() {
        l_gameAdState := GameAdStateFactory.getInstance_0().getCurrentInstance_0()
        l_gameAdState.playingAdState_0()
    }
    pause_1(l_allBinaryGameCanvas) {
        l_features := Features.getInstance_0()
        if (l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL_AS_GAME_THREAD)) {
            l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
            l_currentDisplayableFactory.setRunnable_1(l_allBinaryGameCanvas.f_gamePauseRunnable)
        }
    }
    unPause_1(l_allBinaryGameCanvas) {
        if (Features.getInstance_0().isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL_AS_GAME_THREAD)) {
            l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
            l_currentDisplayableFactory.setRunnable_1(l_allBinaryGameCanvas.f_gameRunnable)
            l_currentDisplayableFactory.setDisplayable_1(l_allBinaryGameCanvas)
        }
    }
    updateTouch_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.updateTouch2_0()
    }
    updateScreenButtonPaintable_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.updateScreenButtonPaintable2_0()
    }
    setGameState_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.updateGameState_0()
    }
    removeAllGameKeyInputListeners_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.removeAllGameKeyInputListeners2_0()
    }
    updateEndGameProcessor_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.updateEndGameProcessor2_0()
    }
    buildGame_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.buildGame2_0()
    }
    run_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.run2_0()
    }
    setHighScore_6(l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast) {
        l_allBinaryGameCanvas.setHighScore2_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast)
    }
}


