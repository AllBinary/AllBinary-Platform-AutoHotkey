; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalResourceInfoHudPaintableSingleton extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GeologicalResourceInfoHudPaintableSingleton")
            return
        GeologicalResourceInfoHudPaintableSingleton.f_instance := GeologicalResourceInfoHudPaintable().jinit_GeologicalResourceInfoHudPaintable_0()
    }

    initFields_GeologicalResourceInfoHudPaintableSingleton() {
    }

    jinit_GeologicalResourceInfoHudPaintableSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_GeologicalResourceInfoHudPaintableSingleton()
        return this
    }
    static getInstance_0() {
        return GeologicalResourceInfoHudPaintableSingleton.f_instance
    }
}


