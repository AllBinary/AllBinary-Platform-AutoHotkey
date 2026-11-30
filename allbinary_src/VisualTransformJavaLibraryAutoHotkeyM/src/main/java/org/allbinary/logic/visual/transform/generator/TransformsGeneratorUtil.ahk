; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.generator

class TransformsGeneratorUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformsGeneratorUtil")
            return
        TransformsGeneratorUtil.f_instance := TransformsGeneratorUtil().jinit_TransformsGeneratorUtil_0()
    }

    initFields_TransformsGeneratorUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformsGeneratorUtil.f_instance
    }
    jinit_TransformsGeneratorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TransformsGeneratorUtil()
        return this
    }
    generateComponentsFromObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_group) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Started Group: " . l_group), this, "generateComponentsFromObjectConfig(2)")
        }
        l_transformInfoObjectConfigInterface := l_transformInfoInterface.getObjectConfigInterface_0()
        l_result := this.generateComponentsFromObjectConfig_4(l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("End Group: " . l_group), this, "generateComponentsFromObjectConfig(2)")
        }
        return l_result
    }
    generateComponentsFromObjectConfig_4(l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Started Group: " . l_group), this, "generateComponentsFromObjectConfig()")
        }
        l_transformInfoObjectConfigComponentVector := l_transformInfoObjectConfigInterface.getTransformsGroup_1(l_group)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Processing ")
            l_stringBuffer.appendint_1(l_transformInfoObjectConfigComponentVector.size_0())
            l_stringBuffer.append_1(" Components Group: ")
            l_stringBuffer.append_1(l_group)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "generateComponentsFromObjectConfig()")
        }
        if ((l_transformInfoObjectConfigComponentVector.size_0() < 1)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Pages Generated For Template."))
        }
        l_size := l_transformInfoObjectConfigComponentVector.size_0()
        l_index := 0
        jforN70649 := true
        while ((jforN70649 ? (jforN70649 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_transformInfoObjectConfigComponent := l_transformInfoObjectConfigComponentVector.get_1(l_index)
            TransformGeneratorUtil.getInstance_0().generate_3(l_abeClientInformation, l_transformInfoObjectConfigComponent, l_transformInfoInterface)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Done Group: " . l_group), this, "generateComponentsFromObjectConfig()")
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("<!-- Generated all template views successfully for View: ")
        l_stringBuffer.append_1(l_transformInfoInterface.getName_0())
        l_stringBuffer.append_1("-->")
        return l_stringBuffer.toString_0()
    }
}


