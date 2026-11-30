; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.points

class PointsLayer extends AllBinaryLayer {
    f_points := 0

    initFields_PointsLayer() {
    }
    jinit_PointsLayer_1(l_points) {
        this.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), ViewPosition.getInstanceD_0())
        this.initFields_PointsLayer()
        this.f_points := l_points
        return this
    }
    paint_1(l_graphics) {
    }
    visit_1(l_scoreableInterface) {
        l_scoreableInterface.addPoints_1(this.f_points)
    }
}


