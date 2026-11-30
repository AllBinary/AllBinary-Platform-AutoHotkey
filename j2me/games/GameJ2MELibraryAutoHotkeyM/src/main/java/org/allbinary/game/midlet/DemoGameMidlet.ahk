; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class DemoGameMidlet extends GameMidlet {

    initFields_DemoGameMidlet() {
    }
    jinit_DemoGameMidlet_1(l_clientInformationFactory) {
        this.jinit_GameMidlet_1(l_clientInformationFactory)
        this.initFields_DemoGameMidlet()
        return this
    }
    isContinue_0() {
        l_hashtable := this.getStartStateHashtable_0()
        if (((l_hashtable != JNull) && (l_hashtable.size_0() > 0))) {
            return true
        } else {
            return false
        }
    }
    getHighestLevel_0() {
        return 1
    }
    createDemoGameCanvasRunnableInterface_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_NOT_IMPLEMENTED, this, this.f_commonStrings.f_CREATE)
        return NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE
    }
    createGameCanvasRunnable_1(l_allBinaryGameLayerManager) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createGameCanvasRunnableInterface_0() {
        return this.createGameCanvasRunnable_1(this.createGameLayerManager_0())
    }
    demoSetup_0() {
    }
    postDemoSetup_0() {
    }
    setDemo_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "setDemo")
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.start_0()
        PrimaryThreadPool.getInstance_0().runTask_1(DemoRunnable().jinit_DemoRunnable_1(this))
    }
    createGame_0() {
        l_CREATE_GAME := "createGame"
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, l_CREATE_GAME)
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.start_0()
        l_hashtable := this.getStartStateHashtable_0()
        this.setStartStateHashtable_1(StdUtil.getInstance_0().f_NULL_TABLE)
        PrimaryThreadPool.getInstance_0().runTask_1(CreateGameRunnable().jinit_CreateGameRunnable_2(this, l_hashtable))
        this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, l_CREATE_GAME)
    }
    isReady_0() {
        return true
    }
}


