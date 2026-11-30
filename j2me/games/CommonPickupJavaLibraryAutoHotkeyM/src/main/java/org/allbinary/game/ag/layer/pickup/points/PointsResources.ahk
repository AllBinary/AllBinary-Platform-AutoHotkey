; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.points

class PointsResources extends JObject {
    f_RESOURCE := JNull
    f_RESOURCE_2 := JNull
    f_RESOURCE_3 := JNull
    f_RESOURCE_4 := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PointsResources")
            return
        PointsResources.f_SINGLETON := PointsResources().jinit_PointsResources_0()
    }

    initFields_PointsResources() {
        this.f_RESOURCE := "points_drop_20_by_20.png"
        this.f_RESOURCE_2 := "points_2_drop_20_by_20.png"
        this.f_RESOURCE_3 := "points_3_drop_20_by_20.png"
        this.f_RESOURCE_4 := "points_4_drop_20_by_20.png"
    }
    jinit_PointsResources_0() {
        this.jinit_JObject_0()
        this.initFields_PointsResources()
        return this
    }
    static getInstance_0() {
        return PointsResources.f_SINGLETON
    }
}


