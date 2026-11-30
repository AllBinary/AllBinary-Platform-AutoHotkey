; Generated Code Do Not Modify
; package org.allbinary.game.layer

class PathAnimation extends Animation {
    f_logUtil := JNull
    f_linePathAnimation := JNull
    f_pathFindingLayer := JNull
    f_allBinaryGameLayerManagerP := JNull
    f_startColor := JNull
    f_middleColor := JNull
    f_endColor := JNull

    initFields_PathAnimation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager.getNullInstance_0()
        this.f_startColor := BasicColorFactory.getInstance_0().f_RED
        this.f_middleColor := BasicColorFactory.getInstance_0().f_BLUE
        this.f_endColor := BasicColorFactory.getInstance_0().f_GREEN
    }
    jinit_PathAnimation_2(l_pathFindingLayer, l_linePathAnimation) {
        this.jinit_Animation_0()
        this.initFields_PathAnimation()
        this.f_pathFindingLayer := l_pathFindingLayer
        this.f_linePathAnimation := l_linePathAnimation
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        this.f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        try {
            l_waypointBehaviorBase := this.f_pathFindingLayer.getWaypointBehavior_0()
            if ((l_waypointBehaviorBase != JNull)) {
                l_geographicMapCellHistory := l_waypointBehaviorBase.getCurrentGeographicMapCellHistory_0()
                l_list := l_geographicMapCellHistory.getTracked_0()
                l_size := l_list.size_0()
                if ((l_size > 0)) {
                    l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
                    l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
                    l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
                    l_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    l_nextPoint := JNull
                    l_point := JNull
                    l_start := JR.i32(l_size - 2)
                    l_index := 0
                    jforN76930 := true
                    while ((jforN76930 ? (jforN76930 := false, true) : (l_index++, true)) && ((l_index < JR.i32(l_size - 1)))) {
                        if ((l_index == l_start)) {
                            this.setBasicColorP_1(this.f_startColor)
                            this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
                        } else if (l_geographicMapCellHistory.isVisited_1(l_geographicMapCellPosition)) {
                            this.setBasicColorP_1(this.f_endColor)
                            this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
                        } else {
                            this.setBasicColorP_1(this.f_middleColor)
                            this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
                        }
                        l_geographicMapCellPosition := l_list.get_1(l_index)
                        l_point := l_geographicMapCellPosition.getMidPoint_0()
                        l_geographicMapCellPosition := l_list.get_1(JR.i32(l_index + 1))
                        l_nextPoint := l_geographicMapCellPosition.getMidPoint_0()
                        this.f_linePathAnimation.paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer)
                    }
                }
            }
        } catch Any as jcaughtN76360e {
            jcaughtN76360 := JR.caught(jcaughtN76360e)
            if (JR.instanceOf(jcaughtN76360, "Exception")) {
                l_e := jcaughtN76360
            this.f_logUtil.putF_3("Cleared Target", this, CanvasStrings.getInstance_0().f_PAINT)
            } else {
                throw jcaughtN76360
            }
        }
    }
}


