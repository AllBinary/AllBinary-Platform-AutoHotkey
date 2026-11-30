; Generated Code Do Not Modify
; package org.allbinary.game.multiplayer.layer

class MultiPlayerGameLayer extends CollidableDestroyableDamageableLayer {
    static jinterfaces := " MultiPlayerGameLayerInterface "

    initFields_MultiPlayerGameLayer() {
    }
    jinit_MultiPlayerGameLayer_5(l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition) {
        this.jinit_CollidableDestroyableDamageableLayer_4(l_groupInterface, l_name, l_layerInfo, l_viewPosition)
        this.initFields_MultiPlayerGameLayer()
        return this
    }
    getMultiplayerBehavior_0() {
        return MultiplayerBehavior.f_NULL_MULTIPLAYER_BEHAVIOR
    }
    setPingInfo_1(l_show) {
    }
    setFiring_1(l_firing) {
    }
    getFiring_0() {
        return 0
    }
}


