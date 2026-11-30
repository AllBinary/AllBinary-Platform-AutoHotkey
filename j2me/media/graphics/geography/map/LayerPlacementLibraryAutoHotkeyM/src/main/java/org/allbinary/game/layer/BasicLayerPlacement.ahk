; Generated Code Do Not Modify
; package org.allbinary.game.layer

class BasicLayerPlacement extends JObject {
    f_layerType := JNull
    f_width := 0
    f_height := 0

    initFields_BasicLayerPlacement() {
    }
    jinit_BasicLayerPlacement_3(l_layerType, l_width, l_height) {
        this.jinit_JObject_0()
        this.initFields_BasicLayerPlacement()
        this.f_layerType := l_layerType
        this.f_width := l_width
        this.f_height := l_height
        return this
    }
    getWidth_0() {
        return this.f_width
    }
    getHeight_0() {
        return this.f_height
    }
    getLayerType_0() {
        return this.f_layerType
    }
    setLayerType_1(l_layerType) {
        this.f_layerType := l_layerType
    }
}


