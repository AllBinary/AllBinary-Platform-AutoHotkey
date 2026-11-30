; Generated Code Do Not Modify
; package org.allbinary.game.layer

class GeographicMapCellPositionArea extends GeographicMapCellPositionAreaBase {
    f_cellPositionsUtil := JNull
    f_layerCoveringCellPositionsUtil := JNull
    f_reusableOccupyingGeographicMapCellPositionList := JNull
    f_reusableSurroundingGeographicMapCellPositionList := JNull
    f_surroundingCircularIndexUtil := JNull
    f_layerInterface := JNull
    f_LIST := JNull
    f_occupyingGeographicMapCellPositionList := JNull
    f_surroundingGeographicMapCellPositionList := JNull

    initFields_GeographicMapCellPositionArea() {
        this.f_cellPositionsUtil := CellPositionsUtil.getInstance_0()
        this.f_layerCoveringCellPositionsUtil := LayerCoveringCellPositionsUtil.getInstance_0()
        this.f_reusableOccupyingGeographicMapCellPositionList := BasicArrayListS().jinit_BasicArrayListS_1(4)
        this.f_reusableSurroundingGeographicMapCellPositionList := BasicArrayListS().jinit_BasicArrayListS_1(12)
        this.f_surroundingCircularIndexUtil := CircularIndexUtil.createInstance_1(0)
        this.f_LIST := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_occupyingGeographicMapCellPositionList := this.f_LIST
        this.f_surroundingGeographicMapCellPositionList := this.f_LIST
    }
    jinit_GeographicMapCellPositionArea_1(l_layerInterface) {
        this.jinit_GeographicMapCellPositionAreaBase_0()
        this.initFields_GeographicMapCellPositionArea()
        this.f_layerInterface := l_layerInterface
        return this
    }
    update_1(l_geographicMapInterface) {
        this.f_occupyingGeographicMapCellPositionList := this.f_layerCoveringCellPositionsUtil.getAllXY_5(l_geographicMapInterface, this.f_layerInterface, this.f_layerInterface.getXP_0(), this.f_layerInterface.getYP_0(), this.f_reusableOccupyingGeographicMapCellPositionList)
        this.f_surroundingGeographicMapCellPositionList := this.f_cellPositionsUtil.getAllSurrounding_3(l_geographicMapInterface, this.f_occupyingGeographicMapCellPositionList, this.f_reusableSurroundingGeographicMapCellPositionList)
        this.f_surroundingCircularIndexUtil.setSize_1(this.f_surroundingGeographicMapCellPositionList.size_0())
    }
    getOccupyingGeographicMapCellPositionList_0() {
        return this.f_occupyingGeographicMapCellPositionList
    }
    getSurroundingGeographicMapCellPositionList_0() {
        return this.f_surroundingGeographicMapCellPositionList
    }
    getNextSurroundingGeographicMapCellPosition_0() {
        l_geographicMapCellPosition := this.f_surroundingGeographicMapCellPositionList.get_1(this.f_surroundingCircularIndexUtil.getIndex_0())
        this.f_surroundingCircularIndexUtil.next_0()
        return l_geographicMapCellPosition
    }
}


