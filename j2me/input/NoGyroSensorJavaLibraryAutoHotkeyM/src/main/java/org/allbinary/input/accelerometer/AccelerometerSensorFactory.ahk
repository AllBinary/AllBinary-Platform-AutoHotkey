; Generated Code Do Not Modify
; package org.allbinary.input.accelerometer

class AccelerometerSensorFactory extends JObject {
    static f_allBinaryAccelerometerSensor := JNull

    static __New() {
        if (this.Prototype.__Class != "AccelerometerSensorFactory")
            return
        AccelerometerSensorFactory.f_allBinaryAccelerometerSensor := AllBinaryOrientationSensor.f_NULL_ALLBINARY_ORIENTATION_SENSOR
    }

    initFields_AccelerometerSensorFactory() {
    }

    jinit_AccelerometerSensorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AccelerometerSensorFactory()
        return this
    }
    static init_0() {
        l_features := Features.getInstance_0()
        l_sensorFeatureFactory := SensorFeatureFactory.getInstance_0()
        if (l_features.isFeature_1(l_sensorFeatureFactory.f_ORIENTATION_SENSORS)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Orientation Sensors"))
        } else if (l_features.isFeature_1(l_sensorFeatureFactory.f_SIMULATED_ORIENTATION_SENSORS)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Simulation Sensors"))
        } else if (l_features.isFeature_1(l_sensorFeatureFactory.f_NO_ORIENTATION)) {
            AccelerometerSensorFactory.f_allBinaryAccelerometerSensor := NoAccelerometerSensor().jinit_NoAccelerometerSensor_0()
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Such SensorFeature"))
        }
    }
    static getInstance_0() {
        return AccelerometerSensorFactory.f_allBinaryAccelerometerSensor
    }
}


