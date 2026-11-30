; Generated Code Do Not Modify
; package org.allbinary.game.resource

class FeaturedResourceFactory extends JObject {
    f_logUtil := JNull
    f_list := JNull
    f_commonStrings := JNull
    f_ANIMATION_FEATURES := JNull
    f_IMAGE_LABEL := JNull
    f_IMAGE_GRAPHICS_ARRAY := JNull
    f_IMAGE_GRAPHICS_ROTATION := JNull
    f_SPRITE_QUARTER := JNull
    f_SPRITE_FULL := JNull
    f_IS_LOADING_LEVEL_LABEL := JNull
    f_IS_FEATURE := JNull
    f_GAME_FEATURE_CONTROLLED := JNull

    initFields_FeaturedResourceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_ANIMATION_FEATURES := "Animation Features: Vector: "
        this.f_IMAGE_LABEL := " Image: "
        this.f_IMAGE_GRAPHICS_ARRAY := "Image Array: "
        this.f_IMAGE_GRAPHICS_ROTATION := "Image Rotate: "
        this.f_SPRITE_QUARTER := " Sprite Quarter: "
        this.f_SPRITE_FULL := " Sprite Full: "
        this.f_IS_LOADING_LEVEL_LABEL := " isLoadingLevel "
        this.f_IS_FEATURE := " isFeature: "
        this.f_GAME_FEATURE_CONTROLLED := "GameFeatureControlledInterface: "
    }
    jinit_FeaturedResourceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FeaturedResourceFactory()
        return this
    }
    init_1(l_level) {
        l_size := this.f_list.size_0()
        l_index := 0
        jforN68991 := true
        while ((jforN68991 ? (jforN68991 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_featureInterface := this.f_list.f_objectArray[l_index + 1]
            l_isLoadingLevel := l_featureInterface.isLoadingLevel_1(l_level)
            l_isFeature := l_featureInterface.isFeature_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_GAME_FEATURE_CONTROLLED).append_1(l_featureInterface.toString_0()).append_1(this.f_IS_LOADING_LEVEL_LABEL).append_1(ResourceLoadingLevelFactory.getInstance_0().getLevelString_1(l_level)).append_1(CommonSeps.getInstance_0().f_COLON_SEP).appendboolean_1(l_isLoadingLevel).append_1(this.f_IS_FEATURE).appendboolean_1(l_isFeature).toString_0(), this, this.f_commonStrings.f_INIT)
            if ((l_isLoadingLevel && l_isFeature)) {
                l_featureInterface.init_1(l_level)
            }
        }
        l_features := Features.getInstance_0()
        l_graphicsFeatureFactory := GraphicsFeatureFactory.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_ANIMATION_FEATURES)
        l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_VECTOR_GRAPHICS))
        l_stringBuffer.append_1(this.f_IMAGE_LABEL)
        l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_GRAPHICS))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_INIT)
        if (l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_GRAPHICS)) {
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(this.f_IMAGE_GRAPHICS_ARRAY)
            l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_TO_ARRAY_GRAPHICS))
            l_stringBuffer.append_1(this.f_IMAGE_GRAPHICS_ROTATION)
            l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_TO_ARRAY_GRAPHICS))
            l_stringBuffer.append_1(this.f_SPRITE_QUARTER)
            l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_SPRITE_QUARTER_ROTATION_GRAPHICS))
            l_stringBuffer.append_1(this.f_SPRITE_FULL)
            l_stringBuffer.appendboolean_1(l_features.isFeature_1(l_graphicsFeatureFactory.f_SPRITE_FULL_GRAPHICS))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_INIT)
        }
    }
    clear_0() {
        this.f_list.clear_0()
    }
    add_1(l_featureInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_featureInterface)).toString_0(), this, this.f_commonStrings.f_ADD)
        this.f_list.add_1(l_featureInterface)
    }
    getList_0() {
        return this.f_list
    }
}


