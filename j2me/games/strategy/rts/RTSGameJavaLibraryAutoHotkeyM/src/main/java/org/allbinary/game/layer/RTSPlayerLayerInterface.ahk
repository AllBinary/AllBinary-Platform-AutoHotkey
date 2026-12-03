; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSPlayerLayerInterface extends JObject {
    static jinterfaces := " GameNotificationHudCompositeInterface BuildMenuCompositeInterface PlayerGameInputCompositeInterface DestroyedEventListenerInterface TickableInterface PathFindingLayerInterface "

    jinit_RTSPlayerLayerInterface_0() {
        return this
    }
    getCapital_0() {
        throw JR.abstractMethod("getCapital")
    }
    getRTSFormInput_0() {
        throw JR.abstractMethod("getRTSFormInput")
    }
    add_1(l_sound) {
        throw JR.abstractMethod("add")
    }
    getPlayerOwnedRTSLayers_0() {
        throw JR.abstractMethod("getPlayerOwnedRTSLayers")
    }
    implmentsArtificialIntelligenceCompositeInterface_0() {
        throw JR.abstractMethod("implmentsArtificialIntelligenceCompositeInterface")
    }
}


