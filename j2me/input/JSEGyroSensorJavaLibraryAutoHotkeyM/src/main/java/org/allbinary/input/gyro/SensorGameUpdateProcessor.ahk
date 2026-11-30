; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class SensorGameUpdateProcessor extends JObject {
    f_inputSensor := JNull

    initFields_SensorGameUpdateProcessor() {
    }

    jinit_SensorGameUpdateProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_SensorGameUpdateProcessor()
        return this
    }
    setInputSensor_1(l_inputSensor) {
        this.f_inputSensor := l_inputSensor
    }
    getInputSensor_0() {
        return this.f_inputSensor
    }
    process_1(l_anyType) {
    }
    sendNotifications_1(l_anyType) {
    }
    isAnySensor_0() {
        if ((JR.eq(this.f_inputSensor, NoAllBinarySensor.getInstance_0()))) {
            return false
        } else {
            return true
        }
    }
    setNoSensors_0() {
        GyroSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(NoCompleteMotionGestureInputEventListener.getInstance_0())
        AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(NoCompleteMotionGestureInputEventListener.getInstance_0())
        this.setInputSensor_1(NoAllBinarySensor.getInstance_0())
    }
}


