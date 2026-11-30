; Generated Code Do Not Modify
; package org.allbinary.game.layer

class PlayerGameInputGameLayer extends AllBinaryGameLayer {
    static jinterfaces := " PlayerGameInputCompositeInterface "
    f_playerGameInput := JNull

    initFields_PlayerGameInputGameLayer() {
    }
    jinit_PlayerGameInputGameLayer_1(l_playerInputId) {
        this.jinit_AllBinaryGameLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), StaticViewPosition().jinit_StaticViewPosition_3(0, 0, 0))
        this.initFields_PlayerGameInputGameLayer()
        this.f_playerGameInput := PlayerGameInput().jinit_PlayerGameInput_3(this.getGameKeyEventList_0(), BasicArrayListD().jinit_BasicArrayListD_0(), l_playerInputId)
        l_canvasStrings := CanvasStrings.getInstance_0()
        this.f_logUtil.putF_3("Danger Danger Danger: Should Not Be Called Except For Testing Input", this, l_canvasStrings.f_PAINT)
        return this
    }
    getPlayerGameInput_0() {
        return this.f_playerGameInput
    }
    initInputProcessors_0() {
    }
    processInput_1(l_myManager) {
    }
    paint_1(l_graphics) {
    }
}


