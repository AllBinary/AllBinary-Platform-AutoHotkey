; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class GameDifficultyFactory extends JObject {
    f_level := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameDifficultyFactory")
            return
        GameDifficultyFactory.f_instance := GameDifficultyFactory().jinit_GameDifficultyFactory_0()
    }

    initFields_GameDifficultyFactory() {
        this.f_level := 0
    }

    jinit_GameDifficultyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameDifficultyFactory()
        return this
    }
    static getInstance_0() {
        return GameDifficultyFactory.f_instance
    }
    setLevel_1(l_level) {
        this.f_level := l_level
    }
    getLevel_0() {
        return this.f_level
    }
}


