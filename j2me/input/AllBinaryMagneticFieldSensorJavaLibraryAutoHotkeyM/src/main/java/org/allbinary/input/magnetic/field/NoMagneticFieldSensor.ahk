; Generated Code Do Not Modify
; package org.allbinary.input.magnetic.field

class NoMagneticFieldSensor extends AllBinaryMagneticFieldSensor {
    static jinterfaces := " AllBinarySensorListener "

    initFields_NoMagneticFieldSensor() {
    }

    jinit_NoMagneticFieldSensor_0() {
        this.jinit_AllBinaryMagneticFieldSensor_0()
        this.initFields_NoMagneticFieldSensor()
        return this
    }
    getOrientation_0() {
        return Orientation.f_NONE
    }
    onSensorChange_0() {
    }
}


