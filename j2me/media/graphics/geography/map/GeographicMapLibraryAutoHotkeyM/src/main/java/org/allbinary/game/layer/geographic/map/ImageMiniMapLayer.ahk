; Generated Code Do Not Modify
; package org.allbinary.game.layer.geographic.map

class ImageMiniMapLayer extends MiniMapLayer {
    f_image := JNull
    f_anchor := 0

    initFields_ImageMiniMapLayer() {
        this.f_image := NullImage.f_NULL_IMAGE
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_ImageMiniMapLayer_2(l_geographicMapInterface, l_viewPosition) {
        this.jinit_MiniMapLayer_2(l_geographicMapInterface, l_viewPosition)
        this.initFields_ImageMiniMapLayer()
        return this
    }
    init_0() {
        l_aWidth := this.f_allBinaryTiledLayer.getWidth_0()
        l_aHeight := this.f_allBinaryTiledLayer.getHeight_0()
        this.f_image := PaintableToImageUtil.getImage_3(this.f_allBinaryTiledLayer, l_aWidth, l_aHeight)
    }
    paint_1(l_graphics) {
        l_graphics.drawImage_4(this.f_image, this.f_x, this.f_y, this.f_anchor)
        this.paintDots_1(l_graphics)
    }
}


