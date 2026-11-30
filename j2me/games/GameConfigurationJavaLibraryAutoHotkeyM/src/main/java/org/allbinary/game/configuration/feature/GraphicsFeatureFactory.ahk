; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GraphicsFeatureFactory extends JObject {
    f_NONE := JNull
    f_TRANSPARENT_IMAGE_CREATION := JNull
    f_IMAGE_GRAPHICS := JNull
    f_IMAGE_ROTATION_ON_THE_FLY := JNull
    f_IMAGE_TO_ARRAY_GRAPHICS := JNull
    f_SPRITE_QUARTER_ROTATION_GRAPHICS := JNull
    f_SPRITE_FULL_GRAPHICS := JNull
    f_VECTOR_GRAPHICS := JNull
    f_VECTOR_TO_IMAGE_GRAPHICS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GraphicsFeatureFactory")
            return
        GraphicsFeatureFactory.f_instance := GraphicsFeatureFactory().jinit_GraphicsFeatureFactory_0()
    }

    initFields_GraphicsFeatureFactory() {
        this.f_NONE := GraphicsFeature().jinit_GraphicsFeature_1(StringUtil.getInstance_0().f_NULL_STRING)
        this.f_TRANSPARENT_IMAGE_CREATION := GraphicsFeature().jinit_GraphicsFeature_1("Transparent Image Creation")
        this.f_IMAGE_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("Image Graphics")
        this.f_IMAGE_ROTATION_ON_THE_FLY := GraphicsFeature().jinit_GraphicsFeature_1("Image Rotated On The Fly")
        this.f_IMAGE_TO_ARRAY_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("Image To Array Graphics")
        this.f_SPRITE_QUARTER_ROTATION_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("Sprite Quarter Rotation Graphics")
        this.f_SPRITE_FULL_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("Sprite Full Rotation Graphics")
        this.f_VECTOR_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("BasicArrayList Graphics")
        this.f_VECTOR_TO_IMAGE_GRAPHICS := GraphicsFeature().jinit_GraphicsFeature_1("BasicArrayList To Image Graphics")
    }
    static getInstance_0() {
        return GraphicsFeatureFactory.f_instance
    }
    jinit_GraphicsFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GraphicsFeatureFactory()
        return this
    }
}


