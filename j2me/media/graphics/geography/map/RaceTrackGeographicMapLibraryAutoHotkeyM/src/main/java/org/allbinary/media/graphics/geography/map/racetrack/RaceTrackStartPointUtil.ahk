; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackStartPointUtil extends JObject {

    initFields_RaceTrackStartPointUtil() {
    }

    jinit_RaceTrackStartPointUtil_0() {
        this.jinit_JObject_0()
        this.initFields_RaceTrackStartPointUtil()
        return this
    }
    static get_3(l_geographicMapInterface, l_pathFindingInfo, l_index) {
        l_list := l_pathFindingInfo.getStartPathFindingNodeList_0()
        l_startPathFindingNode := l_list.get_1(l_index)
        l_geographicMapCellPosition := l_startPathFindingNode.f_geographicMapCellPosition
        l_point := l_geographicMapCellPosition.getPoint_0()
        return PointFactory.getInstance_0().createXY_2(l_point.getX_0(), JR.i32(l_point.getY_0() + l_geographicMapInterface.getAllBinaryTiledLayer_0().getHalfCellHeight_0()))
    }
}


