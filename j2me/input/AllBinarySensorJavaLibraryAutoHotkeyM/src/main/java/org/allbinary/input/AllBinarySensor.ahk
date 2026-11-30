; Generated Code Do Not Modify
; package org.allbinary.input

class AllBinarySensor extends JObject {
    static jinterfaces := " AllBinarySensorListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_NULL_ALLBINARY_SENSOR := JNull
    static f_max := 100

    static __New() {
        if (this.Prototype.__Class != "AllBinarySensor")
            return
        AllBinarySensor.f_NULL_ALLBINARY_SENSOR := AllBinarySensor().jinit_AllBinarySensor_0()
    }

    initFields_AllBinarySensor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AllBinarySensor_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinarySensor()
        return this
    }
    init_0() {
    }
    update_0() {
    }
    static setMax_1(l_max) {
        AllBinarySensor.f_max := l_max
    }
    static getMax_0() {
        return AllBinarySensor.f_max
    }
    getId_0() {
        return AllBinarySensor.getMax_0()
    }
    shutdown_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "shutdown")
    }
    onSensorChange_0() {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
}


