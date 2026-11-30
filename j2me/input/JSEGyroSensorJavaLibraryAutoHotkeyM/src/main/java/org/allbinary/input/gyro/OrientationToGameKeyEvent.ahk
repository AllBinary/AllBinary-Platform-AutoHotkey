; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class OrientationToGameKeyEvent extends JObject {
    f_allBinaryGyroSensor := JNull
    f_MIN := 0

    initFields_OrientationToGameKeyEvent() {
        this.f_MIN := 15
    }
    jinit_OrientationToGameKeyEvent_0() {
        this.jinit_JObject_0()
        this.initFields_OrientationToGameKeyEvent()
        if (Features.getInstance_0().isFeature_1(SensorFeatureFactory.getInstance_0().f_NO_ORIENTATION)) {
            this.f_allBinaryGyroSensor := NoGyroSensor().jinit_NoGyroSensor_0()
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Such Feature"))
        }
        return this
    }
    setAllBinaryGyroSensor_1(l_allBinaryGyroSensor) {
        this.f_allBinaryGyroSensor := l_allBinaryGyroSensor
    }
    getAllBinaryGyroSensor_0() {
        return this.f_allBinaryGyroSensor
    }
    process_0() {
    }
    updateGameKeyEvents_4(l_orientation, l_yaw, l_pitch, l_roll) {
    }
}


