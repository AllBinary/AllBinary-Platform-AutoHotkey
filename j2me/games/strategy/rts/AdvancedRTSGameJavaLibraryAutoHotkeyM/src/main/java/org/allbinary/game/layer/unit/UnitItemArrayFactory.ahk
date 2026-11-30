; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitItemArrayFactory extends JObject {
    static jinterfaces := " ItemArraySingletonFactoryInterface "
    f_commonSeps := JNull
    f_basicColor := JNull
    f_resources := JNull
    static f_ITEMS := JNull

    static __New() {
        if (this.Prototype.__Class != "UnitItemArrayFactory")
            return
        UnitItemArrayFactory.f_ITEMS := CustomItemUtil.getInstance_0().f_CUSTOM_ITEM_ARRAY
    }

    initFields_UnitItemArrayFactory() {
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_UnitItemArrayFactory_1(l_resources) {
        this.jinit_JObject_0()
        this.initFields_UnitItemArrayFactory()
        this.f_resources := l_resources
        return this
    }
    createFlagItem_2(l_flagResources, l_layerInterfaceFactoryInterface) {
        l_name := l_flagResources.f_NAME
        l_index := l_name.indexOf_1(this.f_commonSeps.f_SPACE)
        if ((l_index >= 0)) {
            l_name := l_name.substring_1(l_index)
        }
        return this.createNamedFlagItem_3(l_flagResources, l_name, l_layerInterfaceFactoryInterface)
    }
    createNamedFlagItem_3(l_flagResources, l_name, l_layerInterfaceFactoryInterface) {
        l_IMAGE_CACHE := GameFeatureImageCacheFactory.getInstance_0()
        l_image := l_IMAGE_CACHE.getWithKey_1(l_flagResources.f_RESOURCE_ICON)
        l_item := LayerInterfaceFactoryImageItem().jinit_LayerInterfaceFactoryImageItem_7(l_name, l_image, LcduiImageItem.f_LAYOUT_DEFAULT, l_flagResources.f_NAME, this.f_basicColor, [RTSLayerTextAnimation().jinit_RTSLayerTextAnimation_2(RTSGameStrings.getInstance_0().f_DRAGGABLE, l_image)], l_layerInterfaceFactoryInterface)
        return l_item
    }
    getItems_0() {
        return UnitItemArrayFactory.f_ITEMS
    }
    getResources_0() {
        return this.f_resources
    }
    indexOf_1(l_basicGameResources) {
        l_index := JR.i32(this.f_resources.Length - 1)
        jforN78798 := true
        while ((jforN78798 ? (jforN78798 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((JR.eq(this.f_resources[l_index + 1], l_basicGameResources))) {
                return l_index
            }
        }
        return JR.i32(-(1))
    }
}


