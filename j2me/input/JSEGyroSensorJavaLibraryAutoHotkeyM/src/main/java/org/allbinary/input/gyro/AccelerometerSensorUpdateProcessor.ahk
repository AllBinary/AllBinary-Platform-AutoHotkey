; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class AccelerometerSensorUpdateProcessor extends Processor {

    initFields_AccelerometerSensorUpdateProcessor() {
    }

    jinit_AccelerometerSensorUpdateProcessor_0() {
        this.jinit_Processor_0()
        this.initFields_AccelerometerSensorUpdateProcessor()
        return this
    }
    process_0() {
        l_sensorFeatureFactory := SensorFeatureFactory.getInstance_0()
        if (Features.getInstance_0().isFeature_1(l_sensorFeatureFactory.f_ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0())
        } else if (Features.getInstance_0().isFeature_1(l_sensorFeatureFactory.f_SIMULATED_ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0())
        } else if (Features.getInstance_0().isFeature_1(l_sensorFeatureFactory.f_NO_ORIENTATION)) {
            AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(NoCompleteMotionGestureInputEventListener.getInstance_0())
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Sensor Feature Not Set"))
        }
    }
}


