; Generated Code Do Not Modify
; package org.allbinary.game.layer

class PlayerOwnedRTSLayers extends JObject {
    f_rtsLayerList := JNull

    initFields_PlayerOwnedRTSLayers() {
        this.f_rtsLayerList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_PlayerOwnedRTSLayers_0() {
        this.jinit_JObject_0()
        this.initFields_PlayerOwnedRTSLayers()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("All: ")
        l_stringBuffer.appendint_1(this.f_rtsLayerList.size_0())
        return l_stringBuffer.toString_0()
    }
}


