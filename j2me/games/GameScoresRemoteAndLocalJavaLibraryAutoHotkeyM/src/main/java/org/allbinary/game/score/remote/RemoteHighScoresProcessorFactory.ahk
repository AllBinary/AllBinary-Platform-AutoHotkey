; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScoresProcessorFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteHighScoresProcessorFactory")
            return
        RemoteHighScoresProcessorFactory.f_SINGLETON := RemoteHighScoresProcessor().jinit_RemoteHighScoresProcessor_0()
    }

    initFields_RemoteHighScoresProcessorFactory() {
    }

    jinit_RemoteHighScoresProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteHighScoresProcessorFactory()
        return this
    }
    static getInstance_0() {
        return RemoteHighScoresProcessorFactory.f_SINGLETON
    }
}


