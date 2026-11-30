; Generated Code Do Not Modify
; package org.allbinary.game.combat.canvas

class CombatGameCanvas extends AllBinaryGameCanvas {
    static f_basicLayerProcessor := JNull

    static __New() {
        if (this.Prototype.__Class != "CombatGameCanvas")
            return
        CombatGameCanvas.f_basicLayerProcessor := JR.newArray(0, JNull)
    }

    initFields_CombatGameCanvas() {
    }
    jinit_CombatGameCanvas_5(l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered) {
        this.jinit_AllBinaryGameCanvas_5(l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered)
        this.initFields_CombatGameCanvas()
        return this
    }
    CombatGameCanvas_init_0() {
        DestroyEventCircularStaticPool.getInstance_0().init_1(this)
        ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Destroy Events")
    }
    initApp_1(l_abeClientInformation) {
        this.CombatGameCanvas_init_0()
        super.initApp_1(l_abeClientInformation)
    }
    initConfigurablePortion_1(l_portion) {
        DestroyedLayerProcessor.init_0()
        ProgressCanvasFactory.getInstance_0().addNormalPortion_2(l_portion, "Basic Processors")
        l_features := Features.getInstance_0()
        l_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        if ((l_features.isFeature_1(l_gameFeatureFactory.f_DROPPED_ITEMS) && l_features.isFeature_1(l_gameFeatureFactory.f_DROPPED_ITEMS_FROM_DEATH))) {
            CombatGameCanvas.f_basicLayerProcessor := JR.newArray(2, JNull)
            CombatGameCanvas.f_basicLayerProcessor[1] := DestroyedLayerProcessor.getInstance_0()
            CombatGameCanvas.f_basicLayerProcessor[2] := DropLayerProcessor.getInstance_0()
        } else {
            CombatGameCanvas.f_basicLayerProcessor := JR.newArray(1, JNull)
            CombatGameCanvas.f_basicLayerProcessor[1] := DestroyedLayerProcessor.getInstance_0()
        }
    }
    processPlayingGame_0() {
        super.processPlayingGame_0()
        l_index := CombatGameCanvas.f_basicLayerProcessor.Length
        while ((((--l_index) >= 0))) {
            CombatGameCanvas.f_basicLayerProcessor[l_index + 1].process_1(this.f_gameLayerManager)
        }
    }
    cleanupGame_0() {
        super.cleanupGame_0()
        l_index := CombatGameCanvas.f_basicLayerProcessor.Length
        while ((((--l_index) >= 0))) {
            CombatGameCanvas.f_basicLayerProcessor[l_index + 1].getList_0().clear_0()
        }
        GroupLayerManagerListener.getInstance_0().clear_0()
        GroupLayerManagerListener.getInstance_0().log_0()
        DestroyedEventHandler.getInstance_0().removeAllListeners_0()
        this.cleanupManager_0()
    }
    cleanupManager_0() {
        this.f_gameLayerManager.cleanup_0()
    }
}


