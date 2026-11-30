; Generated Code Do Not Modify
; package org.allbinary.input.accelerometer

class NoAccelerometerSensor extends AllBinaryOrientationSensor {

    initFields_NoAccelerometerSensor() {
    }
    jinit_NoAccelerometerSensor_0() {
        this.jinit_AllBinaryOrientationSensor_0()
        this.initFields_NoAccelerometerSensor()
        return this
    }
    getOrientation_0() {
        return Orientation.f_NONE
    }
    onSensorChange_0() {
    }
}


