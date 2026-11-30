; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class SensorFeatureFactory extends JObject {
    f_NO_ORIENTATION := JNull
    f_ORIENTATION_SENSORS := JNull
    f_SIMULATED_ORIENTATION_SENSORS := JNull
    f_YAW := JNull
    f_YAW_MINUS_RIGHT_PLUS_LEFT := JNull
    f_YAW_MINUS_LEFT_PLUS_RIGHT := JNull
    f_PITCH := JNull
    f_ROLL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SensorFeatureFactory")
            return
        SensorFeatureFactory.f_instance := SensorFeatureFactory().jinit_SensorFeatureFactory_0()
    }

    initFields_SensorFeatureFactory() {
        this.f_NO_ORIENTATION := SensorFeature().jinit_SensorFeature_1("No Orientation")
        this.f_ORIENTATION_SENSORS := SensorFeature().jinit_SensorFeature_1("Orientation Sensors")
        this.f_SIMULATED_ORIENTATION_SENSORS := SensorFeature().jinit_SensorFeature_1("Simulated Orientation Sensors")
        this.f_YAW := SensorFeature().jinit_SensorFeature_1("Yaw")
        this.f_YAW_MINUS_RIGHT_PLUS_LEFT := SensorFeature().jinit_SensorFeature_1("Yaw -Right +Left")
        this.f_YAW_MINUS_LEFT_PLUS_RIGHT := SensorFeature().jinit_SensorFeature_1("Yaw -Left +Right ")
        this.f_PITCH := SensorFeature().jinit_SensorFeature_1("Pitch")
        this.f_ROLL := SensorFeature().jinit_SensorFeature_1("Roll")
    }
    static getInstance_0() {
        return SensorFeatureFactory.f_instance
    }
    jinit_SensorFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SensorFeatureFactory()
        return this
    }
}


