; Generated Code Do Not Modify
; package org.allbinary.game.layer

class VehicleProperties extends JObject {
    f_velocityProperties := JNull
    f_vehicleFrictionProperties := JNull

    initFields_VehicleProperties() {
    }
    jinit_VehicleProperties_2(l_velocityProperties, l_vehicleFrictionProperties) {
        this.jinit_JObject_0()
        this.initFields_VehicleProperties()
        this.f_velocityProperties := l_velocityProperties
        this.f_vehicleFrictionProperties := l_vehicleFrictionProperties
        return this
    }
    getVehicleFrictionProperties_0() {
        return this.f_vehicleFrictionProperties
    }
    setVehicleFrictionProperties_1(l_vehicleFrictionProperties) {
        this.f_vehicleFrictionProperties := l_vehicleFrictionProperties
    }
    getVelocityProperties_0() {
        return this.f_velocityProperties
    }
}


