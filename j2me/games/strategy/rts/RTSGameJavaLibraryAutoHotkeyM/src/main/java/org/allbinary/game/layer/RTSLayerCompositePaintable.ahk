; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerCompositePaintable extends Paintable {
    f_upgradeCost := JNull
    f_downGradeCost := JNull
    f_UPGRADE := JNull
    f_DOWNGRADE := JNull
    f_upgradableRTSLayerHudPaintable := JNull

    initFields_RTSLayerCompositePaintable() {
        this.f_upgradeCost := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_downGradeCost := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_UPGRADE := "Up: $"
        this.f_DOWNGRADE := "Down: $-"
    }
    jinit_RTSLayerCompositePaintable_1(l_upgradableRTSLayerHudPaintable) {
        this.jinit_Paintable_0()
        this.initFields_RTSLayerCompositePaintable()
        this.f_upgradableRTSLayerHudPaintable := l_upgradableRTSLayerHudPaintable
        return this
    }
    update_1(l_rtsLayer) {
        if (l_rtsLayer.isUpgradeable_0()) {
            this.setUpgradeCost_1(StringMaker().jinit_StringMaker_0().append_1(this.f_UPGRADE).appendint_1(JR.d2i(l_rtsLayer.getUpgradeCost_0())).toString_0())
        } else {
            this.setUpgradeCost_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        }
        if (l_rtsLayer.isDowngradeable_0()) {
            this.setDownGradeCost_1(StringMaker().jinit_StringMaker_0().append_1(this.f_DOWNGRADE).appendint_1(l_rtsLayer.getDowngradeCost_0()).toString_0())
        } else {
            this.setDownGradeCost_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        }
    }
    paint_1(l_graphics) {
        l_graphics.drawString_4(this.getDownGradeCost_0(), this.f_upgradableRTSLayerHudPaintable.f_textX, this.f_upgradableRTSLayerHudPaintable.f_costY1, 0)
        l_graphics.drawString_4(this.getUpgradeCost_0(), this.f_upgradableRTSLayerHudPaintable.f_textX, this.f_upgradableRTSLayerHudPaintable.f_costY, 0)
    }
    setUpgradeCost_1(l_upgradeCost) {
        this.f_upgradeCost := l_upgradeCost
    }
    getUpgradeCost_0() {
        return this.f_upgradeCost
    }
    setDownGradeCost_1(l_downGradeCost) {
        this.f_downGradeCost := l_downGradeCost
    }
    getDownGradeCost_0() {
        return this.f_downGradeCost
    }
}


