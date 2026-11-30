; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScoresSubmissionProcessorFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteHighScoresSubmissionProcessorFactory")
            return
        RemoteHighScoresSubmissionProcessorFactory.f_SINGLETON := RemoteHighScoresSubmissionProcessor().jinit_RemoteHighScoresSubmissionProcessor_0()
    }

    initFields_RemoteHighScoresSubmissionProcessorFactory() {
    }

    jinit_RemoteHighScoresSubmissionProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteHighScoresSubmissionProcessorFactory()
        return this
    }
    static getInstance_0() {
        return RemoteHighScoresSubmissionProcessorFactory.f_SINGLETON
    }
}


