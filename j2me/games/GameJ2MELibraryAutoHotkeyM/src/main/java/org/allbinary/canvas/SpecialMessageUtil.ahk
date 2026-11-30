; Generated Code Do Not Modify
; package org.allbinary.canvas

class SpecialMessageUtil extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "SpecialMessageUtil")
            return
        SpecialMessageUtil.f_SINGLETON := SpecialMessageUtil().jinit_SpecialMessageUtil_0()
    }

    initFields_SpecialMessageUtil() {
    }

    jinit_SpecialMessageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_SpecialMessageUtil()
        return this
    }
    static getInstance_0() {
        return SpecialMessageUtil.f_SINGLETON
    }
    get_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(Memory.getInfo_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(GameStatisticsFactory.getInstance_0().toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(" Option: ")
        if (Features.getInstance_0().isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL_AUTO_SELECT)) {
            l_stringBuffer.append_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL_AUTO_SELECT.getName_0())
        } else {
            l_stringBuffer.append_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL_MINIMUM.getName_0())
        }
        return l_stringBuffer.toString_0()
    }
}


