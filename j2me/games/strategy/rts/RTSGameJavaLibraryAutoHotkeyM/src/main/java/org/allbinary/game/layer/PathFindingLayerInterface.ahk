; Generated Code Do Not Modify
; package org.allbinary.game.layer

class PathFindingLayerInterface extends JObject {
    static jinterfaces := " WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface "

    jinit_PathFindingLayerInterface_0() {
        return this
    }
    getEndGeographicMapCellPositionList_0() {
        throw JR.abstractMethod("getEndGeographicMapCellPositionList")
    }
    shouldHandleStartSameAsEnd_0() {
        throw JR.abstractMethod("shouldHandleStartSameAsEnd")
    }
    getGeographicMapCellPositionArea_0() {
        throw JR.abstractMethod("getGeographicMapCellPositionArea")
    }
    getHudPaintable_0() {
        throw JR.abstractMethod("getHudPaintable")
    }
    handleCost_1(l_ownerLayer) {
        throw JR.abstractMethod("handleCost")
    }
    getParentLayer_0() {
        throw JR.abstractMethod("getParentLayer")
    }
    getRTSLayer2LogHelper_0() {
        throw JR.abstractMethod("getRTSLayer2LogHelper")
    }
    setTarget_1(l_targetGameLayer) {
        throw JR.abstractMethod("setTarget")
    }
}


