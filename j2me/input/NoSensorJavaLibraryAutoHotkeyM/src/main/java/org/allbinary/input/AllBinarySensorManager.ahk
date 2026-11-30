; Generated Code Do Not Modify
; package org.allbinary.input

class AllBinarySensorManager extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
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
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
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
        try {
            GyroSensorFactory.init_0()
            AccelerometerSensorFactory.init_0()
        } catch Any as jcaughtN68876e {
            jcaughtN68876 := JR.caught(jcaughtN68876e)
            if (JR.instanceOf(jcaughtN68876, "Exception")) {
                l_e := jcaughtN68876
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN68876
            }
        }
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


