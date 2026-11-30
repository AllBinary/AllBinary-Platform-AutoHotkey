; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AdvancedPlayerOwnedRTSLayers extends PlayerOwnedRTSLayers {
    f_unitsList := JNull
    f_waypointsList := JNull
    f_buildingList := JNull
    f_baseList := JNull
    f_garrisonList := JNull
    f_houseList := JNull
    f_labList := JNull
    f_factoryList := JNull

    initFields_AdvancedPlayerOwnedRTSLayers() {
        this.f_unitsList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_waypointsList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_buildingList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_baseList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_garrisonList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_houseList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_labList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_factoryList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_AdvancedPlayerOwnedRTSLayers_0() {
        this.jinit_PlayerOwnedRTSLayers_0()
        this.initFields_AdvancedPlayerOwnedRTSLayers()
        return this
    }
    addUnit_1(l_rtsLayer) {
        this.f_unitsList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addWaypoint_1(l_rtsLayer) {
        this.f_waypointsList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addBase_1(l_rtsLayer) {
        this.f_baseList.add_1(l_rtsLayer)
        this.f_buildingList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addGarrison_1(l_rtsLayer) {
        this.f_garrisonList.add_1(l_rtsLayer)
        this.f_buildingList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addHouse_1(l_rtsLayer) {
        this.f_houseList.add_1(l_rtsLayer)
        this.f_buildingList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addLab_1(l_rtsLayer) {
        this.f_labList.add_1(l_rtsLayer)
        this.f_buildingList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    addFactory_1(l_rtsLayer) {
        this.f_factoryList.add_1(l_rtsLayer)
        this.f_buildingList.add_1(l_rtsLayer)
        this.f_rtsLayerList.add_1(l_rtsLayer)
    }
    removeUnit_1(l_gameLayer) {
        this.f_unitsList.remove_1(l_gameLayer)
        this.f_rtsLayerList.remove_1(l_gameLayer)
    }
    removeWaypoint_1(l_gameLayer) {
        this.f_waypointsList.remove_1(l_gameLayer)
        this.f_rtsLayerList.remove_1(l_gameLayer)
    }
    getUnitsList_0() {
        return this.f_unitsList
    }
    getWaypointsList_0() {
        return this.f_waypointsList
    }
    getBaseList_0() {
        return this.f_baseList
    }
    getGarrisonList_0() {
        return this.f_garrisonList
    }
    getHouseList_0() {
        return this.f_houseList
    }
    getLabList_0() {
        return this.f_labList
    }
    getFactoryList_0() {
        return this.f_factoryList
    }
    getTotalBuildings_0() {
        return JR.i32(JR.i32(JR.i32(JR.i32(this.f_baseList.size_0() + this.f_garrisonList.size_0()) + this.f_houseList.size_0()) + this.f_labList.size_0()) + this.f_factoryList.size_0())
    }
    removeBuilding_1(l_layerInterface) {
        this.f_buildingList.add_1(l_layerInterface)
        if (this.getBaseList_0().remove_1(l_layerInterface)) {
            this.f_rtsLayerList.remove_1(l_layerInterface)
        } else if (this.getFactoryList_0().remove_1(l_layerInterface)) {
            this.f_rtsLayerList.remove_1(l_layerInterface)
        } else if (this.getGarrisonList_0().remove_1(l_layerInterface)) {
            this.f_rtsLayerList.remove_1(l_layerInterface)
        } else if (this.getLabList_0().remove_1(l_layerInterface)) {
            this.f_rtsLayerList.remove_1(l_layerInterface)
        } else if (this.getHouseList_0().remove_1(l_layerInterface)) {
            this.f_rtsLayerList.remove_1(l_layerInterface)
        }
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(" Bases: ")
        l_stringBuffer.appendint_1(this.getBaseList_0().size_0())
        l_stringBuffer.append_1(" Factory: ")
        l_stringBuffer.appendint_1(this.getFactoryList_0().size_0())
        l_stringBuffer.append_1(" Garrison: ")
        l_stringBuffer.appendint_1(this.getGarrisonList_0().size_0())
        l_stringBuffer.append_1(" Labs: ")
        l_stringBuffer.appendint_1(this.getLabList_0().size_0())
        l_stringBuffer.append_1(" Houses: ")
        l_stringBuffer.appendint_1(this.getHouseList_0().size_0())
        l_stringBuffer.append_1(" Waypoints: ")
        l_stringBuffer.appendint_1(this.getWaypointsList_0().size_0())
        l_stringBuffer.append_1(" Units: ")
        l_stringBuffer.appendint_1(this.getUnitsList_0().size_0())
        return l_stringBuffer.toString_0()
    }
    getBuildingList_0() {
        return this.f_buildingList
    }
}


