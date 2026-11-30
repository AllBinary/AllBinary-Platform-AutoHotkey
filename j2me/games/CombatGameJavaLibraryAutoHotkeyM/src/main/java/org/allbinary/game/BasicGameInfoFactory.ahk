; Generated Code Do Not Modify
; package org.allbinary.game

class BasicGameInfoFactory extends JObject {
    f_currentReleaseIndex := 0
    f_currentDestroyIndex := 0
    f_total := 0
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGameInfoFactory")
            return
        BasicGameInfoFactory.f_SINGLETON := BasicGameInfoFactory().jinit_BasicGameInfoFactory_0()
    }

    initFields_BasicGameInfoFactory() {
    }
    static getInstance_0() {
        return BasicGameInfoFactory.f_SINGLETON
    }
    jinit_BasicGameInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicGameInfoFactory()
        return this
    }
    init_1(l_total) {
        this.f_currentReleaseIndex := 0
        this.f_currentDestroyIndex := 0
        this.f_total := l_total
    }
    isPeaked_0() {
        if ((this.f_currentDestroyIndex >= this.f_total)) {
            return true
        } else {
            return false
        }
    }
    howManyLeft_0() {
        return JR.i32(this.f_total - this.f_currentDestroyIndex)
    }
}


