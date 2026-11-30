; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class OrientationData extends JObject {
    f_ORIENTATION_SENSOR_INPUT := JNull
    f_ORIENTATION_TYPE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "OrientationData")
            return
        OrientationData.f_SINGLETON := OrientationData().jinit_OrientationData_0()
    }

    initFields_OrientationData() {
        this.f_ORIENTATION_SENSOR_INPUT := "Orientation Sensor Input"
        this.f_ORIENTATION_TYPE := "Orientation Type"
    }
    jinit_OrientationData_0() {
        this.jinit_JObject_0()
        this.initFields_OrientationData()
        return this
    }
    static getInstance_0() {
        return OrientationData.f_SINGLETON
    }
}


