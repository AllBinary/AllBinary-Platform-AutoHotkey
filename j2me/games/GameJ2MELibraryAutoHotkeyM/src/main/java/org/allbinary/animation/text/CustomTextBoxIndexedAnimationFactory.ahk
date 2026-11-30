; Generated Code Do Not Modify
; package org.allbinary.animation.text

class CustomTextBoxIndexedAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_logUtil := JNull
    f_scaleProperties := JNull
    f_maxLength := 0

    initFields_CustomTextBoxIndexedAnimationFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CustomTextBoxIndexedAnimationFactory_2(l_fontSize, l_maxLength) {
        this.jinit_JObject_0()
        this.initFields_CustomTextBoxIndexedAnimationFactory()
        this.f_scaleProperties := ScaleProperties().jinit_ScaleProperties_0()
        this.f_scaleProperties.f_scaleHeight := l_fontSize
        this.f_maxLength := l_maxLength
        return this
    }
    getInstance_1(l_instanceId) {
        l_abToGBUtil := ABToGBUtil.getInstance_0()
        l_abCanvas := l_abToGBUtil.f_abCanvas
        l_font := Font.getFont_3(Font.f_FACE_SYSTEM, Font.f_STYLE_PLAIN, this.f_scaleProperties.f_scaleHeight)
        l_customTextBox := CustomTextBox2().jinit_CustomTextBox2_8(l_abCanvas.getCustomCommandListener_0(), StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING, this.f_maxLength, TextField.f_ANY, l_font, l_abCanvas.getLayerManager_0().getBackgroundBasicColor_0(), l_abCanvas.getLayerManager_0().getForegroundBasicColor_0())
        return CustomTextBoxIndexedAnimation().jinit_CustomTextBoxIndexedAnimation_1(l_customTextBox)
    }
    setInitialScale_1(l_scaleProperties) {
        l_fontSize := this.f_scaleProperties.f_scaleHeight
        this.f_scaleProperties := l_scaleProperties
        if ((this.f_scaleProperties.f_scaleHeight < 6)) {
            this.f_scaleProperties.f_scaleHeight := l_fontSize
        }
    }
}


