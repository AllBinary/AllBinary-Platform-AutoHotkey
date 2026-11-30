; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class NoGyroSensor extends AllBinaryOrientationSensor {
    static jinterfaces := " AllBinarySensorListener "

    initFields_NoGyroSensor() {
    }
    jinit_NoGyroSensor_0() {
        this.jinit_AllBinaryOrientationSensor_0()
        this.initFields_NoGyroSensor()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    getOrientation_0() {
        return Orientation.f_NONE
    }
    onSensorChange_0() {
    }
}


