; Generated Code Do Not Modify
; package org.allbinary.input

class AllBinarySensorManager extends JObject {
    f_ORIENTATION_SENSOR_INPUT := JNull
    f_ORIENTATION_TYPE := JNull
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinarySensorManager")
            return
        AllBinarySensorManager.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_AllBinarySensorManager() {
        this.f_ORIENTATION_SENSOR_INPUT := "Orientation Sensor Input"
        this.f_ORIENTATION_TYPE := "Orientation Type"
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        if ((JR.eq(AllBinarySensorManager.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AllBinarySensorManager.f_instance := AllBinarySensorManager().jinit_AllBinarySensorManager_0()
        }
        return AllBinarySensorManager.f_instance
    }
    jinit_AllBinarySensorManager_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinarySensorManager()
        return this
    }
    init_0() {
    }
    getSensorNamesList_0() {
        return this.f_list
    }
    shutdown_0() {
    }
}


