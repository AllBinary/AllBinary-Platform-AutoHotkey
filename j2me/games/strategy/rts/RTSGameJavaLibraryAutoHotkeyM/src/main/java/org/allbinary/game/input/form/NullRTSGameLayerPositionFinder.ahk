; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class NullRTSGameLayerPositionFinder extends JObject {
    static jinterfaces := " LayerPositionFinderInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRTSGameLayerPositionFinder")
            return
        NullRTSGameLayerPositionFinder.f_instance := NullRTSGameLayerPositionFinder().jinit_NullRTSGameLayerPositionFinder_0()
    }

    initFields_NullRTSGameLayerPositionFinder() {
    }
    static getInstance_0() {
        return NullRTSGameLayerPositionFinder.f_instance
    }
    jinit_NullRTSGameLayerPositionFinder_0() {
        this.jinit_JObject_0()
        this.initFields_NullRTSGameLayerPositionFinder()
        return this
    }
    getLayerInterface_1(l_geographicMapCellPosition) {
        l_layerInterface := DropCellPositionHistory.getInstance_0().getLayerInterface_1(l_geographicMapCellPosition)
        return l_layerInterface
    }
}


