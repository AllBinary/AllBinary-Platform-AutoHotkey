; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class AnalogControllerConfigurationFactory extends JObject {
    f_SCALE_FACTOR := 0
    f_SCALE_VALUE := 0
    f_available := false
    f_analogControllerConfigurationEvent := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnalogControllerConfigurationFactory")
            return
        AnalogControllerConfigurationFactory.f_instance := AnalogControllerConfigurationFactory().jinit_AnalogControllerConfigurationFactory_0()
    }

    initFields_AnalogControllerConfigurationFactory() {
        this.f_SCALE_FACTOR := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_FACTOR
        this.f_SCALE_VALUE := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_VALUE
        this.f_analogControllerConfigurationEvent := AnalogControllerConfigurationEvent().jinit_AnalogControllerConfigurationEvent_1(this)
    }
    static getInstance_0() {
        return AnalogControllerConfigurationFactory.f_instance
    }
    jinit_AnalogControllerConfigurationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AnalogControllerConfigurationFactory()
        return this
    }
    isAvailable_0() {
        return this.f_available
    }
    setAvailable_1(l_available) {
        this.f_available := l_available
        AnalogControllerConfigurationEventHandler.getInstance_0().fireEvent_1(this.f_analogControllerConfigurationEvent)
    }
}


