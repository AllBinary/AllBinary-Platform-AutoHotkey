; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerUtil extends JObject {
    f_logUtil := JNull
    f_groupCommonFactory := JNull
    f_MAX_RELOAD_TIME := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSLayerUtil")
            return
        RTSLayerUtil.f_instance := RTSLayerUtil().jinit_RTSLayerUtil_0()
    }

    initFields_RTSLayerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_groupCommonFactory := GroupCommonFactory.getInstance_0()
        this.f_MAX_RELOAD_TIME := JR.ldiv(JInteger.f_MAX_VALUE, 100000)
    }

    jinit_RTSLayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_RTSLayerUtil()
        return this
    }
    static getInstance_0() {
        return RTSLayerUtil.f_instance
    }
    createWeaponProperties_3(l_weaponProperties, l_currentLevel, l_lastLevel) {
        l_reloadTime := l_weaponProperties.getReloadTime_0()
        if ((l_lastLevel > l_currentLevel)) {
            l_reloadTime := (l_reloadTime + 50)
        } else if ((l_lastLevel < l_currentLevel)) {
            l_reloadTime := (l_reloadTime - 50)
        }
        l_newWeaponProperties := WeaponProperties().jinit_WeaponProperties_5(l_reloadTime, l_weaponProperties.getTargetingTime_0(), l_weaponProperties.getSpeed_0().getUnscaled_0(), JR.i32(JR.idiv(l_weaponProperties.getDamage_0(), l_lastLevel) * l_currentLevel), l_weaponProperties.getDissipation_0())
        return l_newWeaponProperties
    }
    downgrade_1(l_rtsLayer) {
        l_rtsLayer.setLevel_1(JR.i32(l_rtsLayer.getLevel_0() - 1))
        l_partInterfaceArray := l_rtsLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_partInterface := JNull
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_partInterface := l_partInterfaceArray[l_index + 1]
            l_partInterface.setWeaponProperties_1(this.createWeaponProperties_3(l_partInterface.getWeaponProperties_0(), l_rtsLayer.getLevel_0(), JR.i32(l_rtsLayer.getLevel_0() + 1)))
        }
        l_rtsLayer.select_0()
    }
    upgrade_1(l_rtsLayer) {
        l_rtsLayer.setLevel_1(JR.i32(l_rtsLayer.getLevel_0() + 1))
        l_partInterfaceArray := l_rtsLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_partInterface := JNull
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_partInterface := l_partInterfaceArray[l_index + 1]
            l_partInterface.setWeaponProperties_1(this.createWeaponProperties_3(l_partInterface.getWeaponProperties_0(), l_rtsLayer.getLevel_0(), JR.i32(l_rtsLayer.getLevel_0() - 1)))
        }
        l_rtsLayer.select_0()
    }
    getCostExponential_1(l_cost) {
        return (JR.ldiv((((l_cost * l_cost) * l_cost)), ((l_cost * 1000))))
    }
    getWeaponPropertiesCost_1(l_weaponProperties) {
        l_cost := ((JR.i32(l_weaponProperties.getDamage_0() + l_weaponProperties.getRange_0()) + (((JR.ldiv(this.f_MAX_RELOAD_TIME, l_weaponProperties.getReloadTime_0())) >> ((1) & 63)))))
        l_cost := this.getCostExponential_1(l_cost)
        return JR.i32(l_cost)
    }
    getCost_1(l_rtsLayer) {
        l_total := 0
        l_partInterfaceArray := l_rtsLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_partInterface := JNull
        l_weaponProperties := JNull
        l_index := JR.i32(l_size - 1)
        jforN82112 := true
        while ((jforN82112 ? (jforN82112 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_partInterface := l_partInterfaceArray[l_index + 1]
            l_weaponProperties := l_partInterface.getWeaponProperties_0()
            l_total := JR.i32(l_total + this.getWeaponPropertiesCost_1(l_weaponProperties))
        }
        return l_total
    }
    getDowngradeCost_1(l_rtsLayer) {
        l_partInterfaceArray := l_rtsLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_downgradeCost := 0
        l_partInterface := JNull
        l_weaponProperties := JNull
        l_downgradeWeaponCost := 0
        l_currentWeaponCost := 0
        l_index := JR.i32(l_size - 1)
        jforN82603 := true
        while ((jforN82603 ? (jforN82603 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_partInterface := l_partInterfaceArray[l_index + 1]
            l_weaponProperties := l_partInterface.getWeaponProperties_0()
            l_downgradeWeaponCost := this.getWeaponPropertiesCost_1(this.createWeaponProperties_3(l_weaponProperties, JR.i32(l_rtsLayer.getLevel_0() - 1), l_rtsLayer.getLevel_0()))
            l_currentWeaponCost := this.getWeaponPropertiesCost_1(l_weaponProperties)
            l_downgradeCost := JR.i32(l_downgradeCost + (JR.i32(l_currentWeaponCost - l_downgradeWeaponCost)))
        }
        l_downgradeCost := JR.idiv(JR.i32(l_downgradeCost * 9), 10)
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(l_downgradeCost).toString_0(), this, "getDowngradeCost")
        return l_downgradeCost
    }
    getUpgradeCost_1(l_rtsLayer) {
        l_upgradeCost := 0
        l_partInterfaceArray := l_rtsLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_partInterface := JNull
        l_weaponProperties := JNull
        l_upgradedWeaponCost := 0
        l_currentWeaponCost := 0
        l_index := JR.i32(l_size - 1)
        jforN83367 := true
        while ((jforN83367 ? (jforN83367 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_partInterface := l_partInterfaceArray[l_index + 1]
            l_weaponProperties := l_partInterface.getWeaponProperties_0()
            l_upgradedWeaponCost := this.getWeaponPropertiesCost_1(this.createWeaponProperties_3(l_weaponProperties, JR.i32(l_rtsLayer.getLevel_0() + 1), l_rtsLayer.getLevel_0()))
            l_currentWeaponCost := this.getWeaponPropertiesCost_1(l_weaponProperties)
            l_upgradeCost := JR.i32(l_upgradeCost + (JR.i32(l_upgradedWeaponCost - l_currentWeaponCost)))
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(l_upgradeCost).toString_0(), this, "getUpgradeCost")
        return l_upgradeCost
    }
    destroyAndClear_1(l_list) {
        l_rtsLayer := JNull
        l_index := JR.i32(l_list.size_0() - 1)
        jforN83887 := true
        while ((jforN83887 ? (jforN83887 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := l_list.get_1(l_index)
            l_rtsLayer.setDestroyed_1(true)
        }
        l_list.clear_0()
    }
    createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap) {
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_layerManager := FakeLayerManager().jinit_FakeLayerManager_1(GameInfo.f_NONE)
        l_layerManager.setGeographicMapInterface_1([l_baseRaceTrackGeographicMap])
        l_hashtable.put_2(AllBinaryGameLayerManager.f_ID, l_layerManager)
        l_hashtable.put_2(DirectionFactory.getInstance_0().f_NAME, DirectionFactory.getInstance_0().f_LEFT)
        l_hashtable.put_2(this.f_groupCommonFactory.f_ID, BasicGroupFactory.getInstance_0().f_NONE_ARRAY)
        return l_hashtable
    }
}


