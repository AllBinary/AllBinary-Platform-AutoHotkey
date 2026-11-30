; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class AdvancedRTSGameLayerPositionFinder extends JObject {
    static jinterfaces := " LayerPositionFinderInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvancedRTSGameLayerPositionFinder")
            return
        AdvancedRTSGameLayerPositionFinder.f_instance := AdvancedRTSGameLayerPositionFinder().jinit_AdvancedRTSGameLayerPositionFinder_0()
    }

    initFields_AdvancedRTSGameLayerPositionFinder() {
    }
    static getInstance_0() {
        return AdvancedRTSGameLayerPositionFinder.f_instance
    }
    jinit_AdvancedRTSGameLayerPositionFinder_0() {
        this.jinit_JObject_0()
        this.initFields_AdvancedRTSGameLayerPositionFinder()
        return this
    }
    getLayerInterface_1(l_geographicMapCellPosition) {
        l_layerInterface := DropCellPositionHistory.getInstance_0().getLayerInterface_1(l_geographicMapCellPosition)
        if ((JR.eq(l_layerInterface, AllBinaryLayer.f_NULL_ALLBINARY_LAYER))) {
            l_layerInterface := WaypointCellPositionHistory.getInstance_0().getLayerInterface_1(l_geographicMapCellPosition)
        }
        return l_layerInterface
    }
}


