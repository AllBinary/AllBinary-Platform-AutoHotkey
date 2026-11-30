; Generated Code Do Not Modify
; package views.compound

class CompoundTransform extends AbTransformer {
    f_logUtil := JNull
    f_abeClientInformation := JNull

    initFields_CompoundTransform() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_CompoundTransform_1(l_transformInfoInterface) {
        this.jinit_AbTransformer_1(l_transformInfoInterface)
        this.initFields_CompoundTransform()
        this.setURIResolver_1(StoreUriResolver().jinit_StoreUriResolver_2(this.getTransformInfoInterface_0(), this.getURIResolver_0()))
        l_objectConfig := CompoundContextTransformInfoObjectConfig().jinit_CompoundContextTransformInfoObjectConfig_3(this.f_abeClientInformation, this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("`nObjectConfig: `n" . l_objectConfig.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        l_templateInputStream := l_objectConfig.createInputStream_0()
        this.setInputStream_1(l_templateInputStream)
        return this
    }
}


