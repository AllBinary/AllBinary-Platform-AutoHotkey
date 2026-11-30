; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer

class StoreCustomizerComponentUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreCustomizerComponentUtil")
            return
        StoreCustomizerComponentUtil.f_instance := StoreCustomizerComponentUtil().jinit_StoreCustomizerComponentUtil_0()
    }

    initFields_StoreCustomizerComponentUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StoreCustomizerComponentUtil.f_instance
    }
    jinit_StoreCustomizerComponentUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StoreCustomizerComponentUtil()
        return this
    }
    generate_2(l_abeClientInformation, l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Generating Modified Views For: " . l_transformInfoInterface.getName_0()), this, "generateModifiedViews()")
        }
        l_customizerUtil := CustomizerUtil.getInstance_0()
        l_allCustomizedViews := l_customizerUtil.getTransformInfoObjectConfigGroupComponentNodes_1(l_transformInfoInterface)
        l_size := l_allCustomizedViews.size_0()
        l_index := 0
        jforN70563 := true
        while ((jforN70563 ? (jforN70563 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextTransformInfoInterface := l_allCustomizedViews.get_1(l_index)
            l_allViewsToBeModified := l_customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize_2(l_transformInfoInterface, l_nextTransformInfoInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("View or component that was modified by a Customizer: " . l_nextTransformInfoInterface.getName_0()), this, "generateModifiedViews()")
            }
            this.generate_3(l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModified)
        }
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    generate_3(l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModifiedVector) {
        l_customizerUtil := CustomizerUtil.getInstance_0()
        l_size := l_allViewsToBeModifiedVector.size_0()
        l_index := 0
        jforN71141 := true
        while ((jforN71141 ? (jforN71141 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextTransformInfoInterface := l_allViewsToBeModifiedVector.get_1(l_index)
            l_specifiedTransformInfoInterface := l_customizerUtil.getTransformInfoInterfaceToCustomize_2(l_transformInfoInterface, l_nextTransformInfoInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Retrieved: " . l_specifiedTransformInfoInterface.getName_0()), this, "generateModifiedViews()")
            }
            TransformGeneratorUtil.getInstance_0().generate_3(l_abeClientInformation, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface)
        }
    }
}


