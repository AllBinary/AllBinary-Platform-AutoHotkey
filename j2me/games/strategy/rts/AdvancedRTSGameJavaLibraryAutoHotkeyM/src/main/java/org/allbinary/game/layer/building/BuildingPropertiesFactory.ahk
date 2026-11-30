; Generated Code Do Not Modify
; package org.allbinary.game.layer.building

class BuildingPropertiesFactory extends JObject {
    f_damageFloatersPaintableInterface := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BuildingPropertiesFactory")
            return
        BuildingPropertiesFactory.f_instance := BuildingPropertiesFactory().jinit_BuildingPropertiesFactory_0()
    }

    initFields_BuildingPropertiesFactory() {
        this.f_damageFloatersPaintableInterface := NullPaintable.getInstance_0()
    }

    jinit_BuildingPropertiesFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BuildingPropertiesFactory()
        return this
    }
    static getInstance_0() {
        return BuildingPropertiesFactory.f_instance
    }
    getEfficiencyPerLevel_1(l_buildingLayer) {
        return JR.i32(JR.idiv(10000, l_buildingLayer.getMaxLevel_0()) + Mod(10000, l_buildingLayer.getMaxLevel_0()))
    }
    getDamageFloaters_1(l_buildingLayer) {
        l_damageFloaters := DamageFloaters.getInstance_0()
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_DAMAGE_FLOATERS)) {
            l_damageFloaters := PtsDamageFloaters().jinit_PtsDamageFloaters_1(l_buildingLayer)
            this.f_damageFloatersPaintableInterface := l_damageFloaters
        } else {
            l_damageFloaters := DamageFloaters().jinit_DamageFloaters_0()
        }
        return l_damageFloaters
    }
    getHealthBar_1(l_buildingLayer) {
        l_healthBar := NullPaintable.getInstance_0()
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_HEALTH_BARS)) {
            l_healthBar := HealthBar().jinit_HealthBar_4(l_buildingLayer, l_buildingLayer.getHealthInterface_0(), HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(l_buildingLayer, BasicHudFactory.getInstance_0().f_BOTTOMLEFT), JR.i32(-(1)))
        }
        return l_healthBar
    }
    getHashtable_0() {
        return StdUtil.getInstance_0().createHashtable_0()
    }
    getTrackingEvent_1(l_buildingLayer) {
        return TrackingEvent().jinit_TrackingEvent_1(l_buildingLayer)
    }
}


