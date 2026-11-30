; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class GyroSensorFactory extends JObject {
    static f_allBinaryGyroSensor := JNull

    static __New() {
        if (this.Prototype.__Class != "GyroSensorFactory")
            return
        GyroSensorFactory.f_allBinaryGyroSensor := AllBinaryOrientationSensor.f_NULL_ALLBINARY_ORIENTATION_SENSOR
    }

    initFields_GyroSensorFactory() {
    }

    jinit_GyroSensorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GyroSensorFactory()
        return this
    }
    static init_0() {
        GyroSensorFactory.f_allBinaryGyroSensor := NoGyroSensor().jinit_NoGyroSensor_0()
    }
    static getInstance_0() {
        return GyroSensorFactory.f_allBinaryGyroSensor
    }
}


