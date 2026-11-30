; Generated Code Do Not Modify
; package org.allbinary

class PostGameCommandFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PostGameCommandFactory")
            return
        PostGameCommandFactory.f_instance := PostGameCommandFactory().jinit_PostGameCommandFactory_0()
    }

    initFields_PostGameCommandFactory() {
    }

    jinit_PostGameCommandFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PostGameCommandFactory()
        return this
    }
    static getInstance_0() {
        return PostGameCommandFactory.f_instance
    }
    addCommands_1(l_canvas) {
        MultiPlayerGameFeatureFactory.getInstance_0().addCommands_1(l_canvas)
    }
}


