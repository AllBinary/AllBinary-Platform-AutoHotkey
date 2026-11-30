; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class SingleSensorGameUpdateProcessor extends SensorGameUpdateProcessor {
    f_accelerometerSensorUpdateProcessor := JNull
    f_gyroSensorUpdateProcessor := JNull

    initFields_SingleSensorGameUpdateProcessor() {
        this.f_accelerometerSensorUpdateProcessor := AccelerometerSensorUpdateProcessor().jinit_AccelerometerSensorUpdateProcessor_0()
        this.f_gyroSensorUpdateProcessor := GyroSensorUpdateProcessor().jinit_GyroSensorUpdateProcessor_0()
    }

    jinit_SingleSensorGameUpdateProcessor_0() {
        this.jinit_SensorGameUpdateProcessor_0()
        this.initFields_SingleSensorGameUpdateProcessor()
        return this
    }
    process_1(l_anyType) {
        this.setNoSensors_0()
    }
    sendNotifications_1(l_anyType) {
    }
}


