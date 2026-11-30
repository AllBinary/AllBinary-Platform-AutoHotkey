; Generated Code Do Not Modify
; package org.allbinary.game.layer.building

class SimulatedBuildingPropertiesFactory extends BuildingPropertiesFactory {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "SimulatedBuildingPropertiesFactory")
            return
        SimulatedBuildingPropertiesFactory.f_instanceC := SimulatedBuildingPropertiesFactory().jinit_SimulatedBuildingPropertiesFactory_0()
    }

    initFields_SimulatedBuildingPropertiesFactory() {
    }

    jinit_SimulatedBuildingPropertiesFactory_0() {
        this.jinit_BuildingPropertiesFactory_0()
        this.initFields_SimulatedBuildingPropertiesFactory()
        return this
    }
    static getInstance_0() {
        return SimulatedBuildingPropertiesFactory.f_instanceC
    }
    getEfficiencyPerLevel_1(l_buildingLayer) {
        return 0
    }
    getDamageFloaters_1(l_buildingLayer) {
        l_damageFloaters := DamageFloaters.getInstance_0()
        this.f_damageFloatersPaintableInterface := l_damageFloaters
        return l_damageFloaters
    }
    getHealthBar_1(l_buildingLayer) {
        return NullPaintable.getInstance_0()
    }
    getHashtable_0() {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    getTrackingEvent_1(l_buildingLayer) {
        return TrackingEvent().jinit_TrackingEvent_1(TrackingEventHandler.getInstance_0())
    }
}


