; Generated Code Do Not Modify
; package org.allbinary.game.layer

class NullRTSLayer extends NullPathFindingLayer {
    static jinterfaces := " RTSPlayerLayerInterface "
    static f_NULL_RTS_LAYER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRTSLayer")
            return
        NullRTSLayer.f_NULL_RTS_LAYER := NullRTSLayer().jinit_NullRTSLayer_0()
    }

    initFields_NullRTSLayer() {
    }

    jinit_NullRTSLayer_0() {
        this.jinit_NullPathFindingLayer_0()
        this.initFields_NullRTSLayer()
        return this
    }
    getName_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    processInput_1(l_layerManager) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    initInputProcessors_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getGameNotificationHud_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCurrentScrollSelectionForm_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setCurrentScrollSelectionForm_1(l_currentScrollSelectionForm) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getBuildingScrollSelectionForm_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPlayerGameInput_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    onEvent_1(l_eventObject) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    onDestroyed_1(l_destroyedEvent) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    processTick_1(l_allBinaryLayerManager) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCapital_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getRTSFormInput_0() {
        return NullRTSFormInputFactory.getInstance_0()
    }
    add_1(l_sound) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPlayerOwnedRTSLayers_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    implmentsArtificialIntelligenceCompositeInterface_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


