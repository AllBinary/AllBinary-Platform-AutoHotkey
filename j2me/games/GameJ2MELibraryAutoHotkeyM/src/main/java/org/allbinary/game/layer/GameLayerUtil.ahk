; Generated Code Do Not Modify
; package org.allbinary.game.layer

class GameLayerUtil extends JObject {

    initFields_GameLayerUtil() {
    }
    jinit_GameLayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameLayerUtil()
        return this
    }
    static isOnScreen_1(l_layer) {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_viewPosition := l_layer.getViewPosition_0()
        return GameLayerUtil.isInside_8(l_viewPosition.getX_0(), l_viewPosition.getY_0(), l_viewPosition.getX2_0(), l_viewPosition.getY2_0(), 0, 0, l_displayInfo.getLastWidth_0(), l_displayInfo.getLastHeight_0())
    }
    static isInside_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) {
        if (((((l_rectX1 > l_rect2X1) && (l_rectX2 < l_rect2X2)) && (l_rectY1 > l_rect2Y1)) && (l_rectY2 < l_rect2Y2))) {
            return true
        } else {
            return false
        }
    }
}


