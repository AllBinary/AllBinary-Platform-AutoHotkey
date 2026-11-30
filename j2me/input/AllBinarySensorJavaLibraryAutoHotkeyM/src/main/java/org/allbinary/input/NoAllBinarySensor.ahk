; Generated Code Do Not Modify
; package org.allbinary.input

class NoAllBinarySensor extends AllBinarySensor {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoAllBinarySensor")
            return
        NoAllBinarySensor.f_instance := NoAllBinarySensor().jinit_NoAllBinarySensor_0()
    }

    initFields_NoAllBinarySensor() {
    }
    static getInstance_0() {
        return NoAllBinarySensor.f_instance
    }
    jinit_NoAllBinarySensor_0() {
        this.jinit_AllBinarySensor_0()
        this.initFields_NoAllBinarySensor()
        return this
    }
}


