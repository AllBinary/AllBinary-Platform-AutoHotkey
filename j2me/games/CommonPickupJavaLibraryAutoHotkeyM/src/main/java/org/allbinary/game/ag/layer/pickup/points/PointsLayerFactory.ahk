; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.points

class PointsLayerFactory extends JObject {
    static jinterfaces := " AllBinaryLayerFactoryInterface "
    f_points := 0

    initFields_PointsLayerFactory() {
    }
    jinit_PointsLayerFactory_1(l_points) {
        this.jinit_JObject_0()
        this.initFields_PointsLayerFactory()
        this.f_points := l_points
        return this
    }
    getInstance_0() {
        return PointsLayer().jinit_PointsLayer_1(this.f_points)
    }
}


