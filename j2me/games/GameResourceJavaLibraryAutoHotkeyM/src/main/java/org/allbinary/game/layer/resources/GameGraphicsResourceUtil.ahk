; Generated Code Do Not Modify
; package org.allbinary.game.layer.resources

class GameGraphicsResourceUtil extends JObject {
    f_logUtil := JNull
    f_SPRITE := JNull
    f_QUARTER := JNull
    f_name := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameGraphicsResourceUtil")
            return
        GameGraphicsResourceUtil.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameGraphicsResourceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_SPRITE := "_sprite"
        this.f_QUARTER := "_quarter"
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    static getInstance_0() {
        if ((JR.eq(GameGraphicsResourceUtil.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameGraphicsResourceUtil.f_instance := GameGraphicsResourceUtil().jinit_GameGraphicsResourceUtil_0()
        }
        return GameGraphicsResourceUtil.f_instance
    }
    jinit_GameGraphicsResourceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameGraphicsResourceUtil()
        try {
            this.f_name := this.getString_0()
        } catch Any as jcaughtN69076e {
            jcaughtN69076 := JR.caught(jcaughtN69076e)
            if (JR.instanceOf(jcaughtN69076, "Exception")) {
                l_e := jcaughtN69076
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN69076
            }
        }
        return this
    }
    getString_0() {
        l_graphicsFeatureFactory := GraphicsFeatureFactory.getInstance_0()
        l_graphicsFeature := l_graphicsFeatureFactory.f_NONE
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_TO_ARRAY_GRAPHICS)) {
            l_graphicsFeature := l_graphicsFeatureFactory.f_IMAGE_TO_ARRAY_GRAPHICS
        } else if (l_features.isFeature_1(l_graphicsFeatureFactory.f_SPRITE_FULL_GRAPHICS)) {
            l_graphicsFeature := l_graphicsFeatureFactory.f_SPRITE_FULL_GRAPHICS
        } else if (l_features.isFeature_1(l_graphicsFeatureFactory.f_SPRITE_QUARTER_ROTATION_GRAPHICS)) {
            l_graphicsFeature := l_graphicsFeatureFactory.f_SPRITE_QUARTER_ROTATION_GRAPHICS
        } else if (l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_ROTATION_ON_THE_FLY)) {
            l_graphicsFeature := l_graphicsFeatureFactory.f_IMAGE_ROTATION_ON_THE_FLY
        }
        return this.getStringForFeature_1(l_graphicsFeature)
    }
    getStringForFeature_1(l_graphicsFeature) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_graphicsFeatureFactory := GraphicsFeatureFactory.getInstance_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(l_graphicsFeatureFactory.f_VECTOR_GRAPHICS)) {
        } else if (l_features.isFeature_1(l_graphicsFeatureFactory.f_IMAGE_GRAPHICS)) {
            if (((JR.eq(l_graphicsFeature, l_graphicsFeatureFactory.f_IMAGE_TO_ARRAY_GRAPHICS)) || (JR.eq(l_graphicsFeature, l_graphicsFeatureFactory.f_IMAGE_ROTATION_ON_THE_FLY)))) {
            } else if ((JR.eq(l_graphicsFeature, l_graphicsFeatureFactory.f_SPRITE_FULL_GRAPHICS))) {
                l_stringBuffer.append_1(this.f_SPRITE)
            } else if ((JR.eq(l_graphicsFeature, l_graphicsFeatureFactory.f_SPRITE_QUARTER_ROTATION_GRAPHICS))) {
                l_stringBuffer.append_1(this.f_QUARTER)
                l_stringBuffer.append_1(this.f_SPRITE)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("None/Unknown Sub Image Resource Type Specified"))
            }
        } else if (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            l_stringBuffer.append_1(CanvasStrings.getInstance_0().f_OBJ_MODEL)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("None/Unknown Main Image Resource Type Specified"))
        }
        return l_stringBuffer.toString_0()
    }
    getName_0() {
        return this.f_name
    }
}


