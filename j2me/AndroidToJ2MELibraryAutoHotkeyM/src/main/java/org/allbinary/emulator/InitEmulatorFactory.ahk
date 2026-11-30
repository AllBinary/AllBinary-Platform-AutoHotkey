; Generated Code Do Not Modify
; package org.allbinary.emulator

class InitEmulatorFactory extends JObject {
    f_initEmulator := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InitEmulatorFactory")
            return
        InitEmulatorFactory.f_instance := InitEmulatorFactory().jinit_InitEmulatorFactory_0()
    }

    initFields_InitEmulatorFactory() {
        this.f_initEmulator := false
    }

    jinit_InitEmulatorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InitEmulatorFactory()
        return this
    }
    static getInstance_0() {
        return InitEmulatorFactory.f_instance
    }
    setInitEmulator_1(l_initEmulator) {
        this.f_initEmulator := l_initEmulator
    }
    isInitEmulator_0() {
        return this.f_initEmulator
    }
}


