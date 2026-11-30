; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LayerCaptionResources extends JObject {
    f_RESOURCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerCaptionResources")
            return
        LayerCaptionResources.f_instance := LayerCaptionResources().jinit_LayerCaptionResources_0()
    }

    initFields_LayerCaptionResources() {
        this.f_RESOURCE := "/unit_message_bubbled_box.png"
    }
    static getInstance_0() {
        return LayerCaptionResources.f_instance
    }
    jinit_LayerCaptionResources_0() {
        this.jinit_JObject_0()
        this.initFields_LayerCaptionResources()
        return this
    }
}


