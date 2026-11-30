; Generated Code Do Not Modify
; package org.allbinary.animation.text

class CustomTextAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_logUtil := JNull
    f_animationBehaviorFactory := JNull
    f_basicColor := JNull
    f_text := JNull
    f_initScaleHeight := 0
    f_dx := 0
    f_dy := 0
    f_font := JNull
    f_scaleProperties := JNull

    initFields_CustomTextAnimationFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicColor := BasicColorFactory.getInstance_0().f_BLACK
        this.f_dx := 0
        this.f_dy := 0
    }
    static createDXY_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehaviorFactory) {
        l_customTextAnimationFactory := CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3(l_text, l_fontSize, l_animationBehaviorFactory)
        l_customTextAnimationFactory.f_dx := l_dx
        l_customTextAnimationFactory.f_dy := l_dy
        return l_customTextAnimationFactory
    }
    jinit_CustomTextAnimationFactory_3(l_text, l_fontSize, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_CustomTextAnimationFactory()
        this.f_scaleProperties := ScaleProperties().jinit_ScaleProperties_0()
        this.f_text := l_text
        this.f_scaleProperties.f_scaleHeight := JR.i32(l_fontSize - (JR.idiv(l_fontSize, 4)))
        this.f_initScaleHeight := this.f_scaleProperties.f_scaleHeight
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        this.f_font := Font.getFont_3(Font.f_FACE_SYSTEM, Font.f_STYLE_PLAIN, this.f_initScaleHeight)
        return this
    }
    getInstance_1(l_instanceId) {
        l_customTextAnimation := JNull
        if (((this.f_dx != 0) || (this.f_dy != 0))) {
            l_customTextAnimation := AdjustCustomTextAnimation().jinit_AdjustCustomTextAnimation_5(this.f_text, this.f_scaleProperties.f_scaleHeight, this.f_dx, this.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            l_customTextAnimation := CustomTextAnimation().jinit_CustomTextAnimation_3(this.f_text, this.f_scaleProperties.f_scaleHeight, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
        l_customTextAnimation.setBasicColorP_1(this.f_basicColor)
        return l_customTextAnimation
    }
    setInitialScale_1(l_scaleProperties) {
    }
    getWidth_0() {
        return this.f_font.stringWidth_1(this.f_text)
    }
    getHeight_0() {
        return this.f_font.getHeight_0()
    }
}


