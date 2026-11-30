; Generated Code Do Not Modify
; package org.allbinary.graphics

class Anchor extends JObject {
    static f_TOP_LEFT := 0

    static __New() {
        if (this.Prototype.__Class != "Anchor")
            return
        Anchor.f_TOP_LEFT := (Graphics.f_TOP & Graphics.f_LEFT)
    }

    initFields_Anchor() {
    }

    jinit_Anchor_0() {
        this.jinit_JObject_0()
        this.initFields_Anchor()
        return this
    }
}


