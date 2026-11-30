; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoGameBehavior extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DemoGameBehavior")
            return
        DemoGameBehavior.f_instance := DemoGameBehavior().jinit_DemoGameBehavior_0()
    }

    initFields_DemoGameBehavior() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_DemoGameBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_DemoGameBehavior()
        return this
    }
    static getInstance_0() {
        return DemoGameBehavior.f_instance
    }
    init_0() {
    }
    pause_1(l_allBinaryGameCanvas) {
    }
    unPause_1(l_allBinaryGameCanvas) {
    }
    updateTouch_1(l_allBinaryGameCanvas) {
    }
    updateScreenButtonPaintable_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.setTouchPaintableP_1(NullPaintable.getInstance_0())
    }
    setGameState_1(l_allBinaryGameCanvas) {
    }
    removeAllGameKeyInputListeners_1(l_allBinaryGameCanvas) {
    }
    updateEndGameProcessor_1(l_allBinaryGameCanvas) {
    }
    buildGame_1(l_allBinaryGameCanvas) {
    }
    run_1(l_allBinaryGameCanvas) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(GameTypeFactory.getInstance_0().f_BOT.toString_0(), this, l_commonStrings.f_RUN)
    }
    setHighScore_6(l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast) {
    }
}


