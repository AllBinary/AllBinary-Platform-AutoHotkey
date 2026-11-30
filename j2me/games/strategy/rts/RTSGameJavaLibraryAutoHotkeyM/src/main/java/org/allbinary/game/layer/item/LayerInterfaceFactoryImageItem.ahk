; Generated Code Do Not Modify
; package org.allbinary.game.layer.item

class LayerInterfaceFactoryImageItem extends ABCustomImageItem {
    f_animationArray := JNull
    f_layerInterfaceFactoryInterface := JNull

    initFields_LayerInterfaceFactoryImageItem() {
    }
    jinit_LayerInterfaceFactoryImageItem_7(l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface) {
        this.jinit_ABCustomImageItem_6(l_label, l_img, l_layout, l_altText, l_basicColor, 0)
        this.initFields_LayerInterfaceFactoryImageItem()
        this.f_animationArray := l_animationArray
        this.f_layerInterfaceFactoryInterface := l_layerInterfaceFactoryInterface
        return this
    }
    getLayerInterfaceFactoryInterface_0() {
        return this.f_layerInterfaceFactoryInterface
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, l_x, l_y)
        l_index := this.f_animationArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationArray[l_index + 1].paintXY_3(l_graphics, l_x, l_y)
        }
    }
}


