; Generated Code Do Not Modify
; package org.allbinary.game.input

class RTSGameLayerPositionFinder extends JObject {
    static jinterfaces := " LayerPositionFinderInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSGameLayerPositionFinder")
            return
        RTSGameLayerPositionFinder.f_instance := RTSGameLayerPositionFinder().jinit_RTSGameLayerPositionFinder_0()
    }

    initFields_RTSGameLayerPositionFinder() {
    }
    static getInstance_0() {
        return RTSGameLayerPositionFinder.f_instance
    }
    jinit_RTSGameLayerPositionFinder_0() {
        this.jinit_JObject_0()
        this.initFields_RTSGameLayerPositionFinder()
        return this
    }
    getLayerInterface_1(l_geographicMapCellPosition) {
        return DropCellPositionHistory.getInstance_0().getLayerInterface_1(l_geographicMapCellPosition)
    }
}


