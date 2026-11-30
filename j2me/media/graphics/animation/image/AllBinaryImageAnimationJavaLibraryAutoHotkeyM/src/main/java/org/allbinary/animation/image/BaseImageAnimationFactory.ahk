; Generated Code Do Not Modify
; package org.allbinary.animation.image

class BaseImageAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_animationFactoryImageScaleUtil := JNull
    f_image := JNull
    f_animationBehaviorFactory := JNull
    f_sequenceArray := JNull
    f_animationFactoryInitializationVisitor := JNull
    f_scaleProperties := JNull

    initFields_BaseImageAnimationFactory() {
        this.f_animationFactoryImageScaleUtil := AnimationFactoryImageScaleUtil.getInstance_0()
        this.f_scaleProperties := ScaleProperties.f_instance
    }
    static createFactoryBase_5(l_image, l_sequenceArray, l_width, l_height, l_animationBehaviorFactory) {
        return BaseImageAnimationFactory().jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, 0, 0, l_animationBehaviorFactory)
    }
    jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_BaseImageAnimationFactory()
        this.f_animationFactoryInitializationVisitor := AnimationFactoryInitializationVisitor().jinit_AnimationFactoryInitializationVisitor_0()
        this.f_image := l_image
        this.f_animationFactoryInitializationVisitor.f_width := l_width
        this.f_animationFactoryInitializationVisitor.f_height := l_height
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        this.f_sequenceArray := l_sequenceArray
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
        return this
    }
    getInstance_1(l_instanceId) {
        return NullAnimationFactory.getFactoryInstance_0().getInstance_1(l_instanceId)
    }
    getImage_0() {
        return this.f_image
    }
    getSequenceArray_0() {
        return this.f_sequenceArray
    }
    setInitialScale_1(l_scaleProperties) {
        this.f_scaleProperties := l_scaleProperties
        if (this.f_scaleProperties.f_shouldScale) {
            this.f_scaleProperties.f_scaleWidth := JR.d2i((JR.f32(JR.f32(this.f_animationFactoryInitializationVisitor.f_width) * this.f_scaleProperties.f_scaleX)))
            this.f_scaleProperties.f_scaleHeight := JR.d2i((JR.f32(JR.f32(this.f_animationFactoryInitializationVisitor.f_height) * this.f_scaleProperties.f_scaleY)))
        } else {
        }
    }
    getAnimationFactoryInitializationVisitorP_0() {
        return this.f_animationFactoryInitializationVisitor
    }
    getScalePropertiesP_0() {
        return this.f_scaleProperties
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.f_image.getHeight_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_animationFactoryInitializationVisitor.toString_0())
        return l_stringBuffer.toString_0()
    }
}


