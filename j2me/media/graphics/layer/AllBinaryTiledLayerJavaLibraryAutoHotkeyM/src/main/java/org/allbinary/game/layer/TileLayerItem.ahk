; Generated Code Do Not Modify
; package org.allbinary.game.layer

class TileLayerItem extends ABCustomItem {
    static jinterfaces := " ABCustomItemInterface "
    f_tiledLayer := JNull

    initFields_TileLayerItem() {
    }
    jinit_TileLayerItem_6(l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_TileLayerItem()
        this.f_tiledLayer := l_tiledLayer
        return this
    }
    setOwner_1_Screen(l_owner) {
    }
    getMinimumWidth_0() {
        return this.f_tiledLayer.getWidth_0()
    }
    getMinimumHeight_0() {
        return this.f_tiledLayer.getHeight_0()
    }
    getMinContentHeight_0() {
        return this.f_tiledLayer.getHeight_0()
    }
    getMinContentWidth_0() {
        return this.f_tiledLayer.getWidth_0()
    }
    getPrefContentHeight_1(l_width) {
        return this.f_tiledLayer.getHeight_0()
    }
    getPrefContentWidth_1(l_height) {
        return this.f_tiledLayer.getWidth_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_tiledLayer.setPosition_3(l_x, l_y, this.f_tiledLayer.getZP_0())
        this.f_tiledLayer.paint_1(l_graphics)
    }
    paintUnselected_3(l_graphics, l_x, l_y) {
    }
    getLabel_0() {
        return super.getLabel_0()
    }
    setOwner_1_Displayable(a1) {
        return JR.superCall(ABCustomItem, this, "setOwner_1_Displayable", "setOwner_1", a1)
    }
    setOwner_1(a1) {
        if (JR.isA(a1, "Screen"))
            return this.setOwner_1_Screen(a1)
        if (JR.isA(a1, "Displayable"))
            return this.setOwner_1_Displayable(a1)
        return this.setOwner_1_Screen(a1)
    }
}


