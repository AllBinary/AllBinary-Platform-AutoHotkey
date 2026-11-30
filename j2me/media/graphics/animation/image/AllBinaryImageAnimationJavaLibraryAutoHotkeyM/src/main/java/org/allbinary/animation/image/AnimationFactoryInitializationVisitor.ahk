; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AnimationFactoryInitializationVisitor extends JObject {
    f_width := 0
    f_height := 0
    f_dx := 0
    f_dy := 0
    f_originalDx := 0
    f_originalDy := 0

    initFields_AnimationFactoryInitializationVisitor() {
    }

    jinit_AnimationFactoryInitializationVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationFactoryInitializationVisitor()
        return this
    }
    visit_0() {
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(PositionStrings.getInstance_0().f_DX_LABEL).appendfloat_1(JR.f32(this.f_dx))
        l_stringBuffer.append_1(PositionStrings.getInstance_0().f_DY_LABEL).appendfloat_1(JR.f32(this.f_dy))
        l_stringBuffer.append_1(l_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.f_width)
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.f_height)
        return l_stringBuffer.toString_0()
    }
}


