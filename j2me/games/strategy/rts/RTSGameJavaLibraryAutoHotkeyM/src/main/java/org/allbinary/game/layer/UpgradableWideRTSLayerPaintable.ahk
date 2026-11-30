; Generated Code Do Not Modify
; package org.allbinary.game.layer

class UpgradableWideRTSLayerPaintable extends RTSLayerCompositePaintable {
    f_cost := JNull

    initFields_UpgradableWideRTSLayerPaintable() {
        this.f_cost := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_UpgradableWideRTSLayerPaintable_1(l_upgradableRTSLayerHudPaintable) {
        this.jinit_RTSLayerCompositePaintable_1(l_upgradableRTSLayerHudPaintable)
        this.initFields_UpgradableWideRTSLayerPaintable()
        return this
    }
    update_1(l_rtsLayer) {
        super.update_1(l_rtsLayer)
        this.setCost_1(StringMaker().jinit_StringMaker_0().append_1(this.getUpgradeCost_0()).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.getDownGradeCost_0()).toString_0())
    }
    paint_1(l_graphics) {
        l_graphics.drawString_4(this.getCost_0(), this.f_upgradableRTSLayerHudPaintable.f_textX, this.f_upgradableRTSLayerHudPaintable.f_costY, 0)
    }
    setCost_1(l_cost) {
        this.f_cost := l_cost
    }
    getCost_0() {
        return this.f_cost
    }
}


