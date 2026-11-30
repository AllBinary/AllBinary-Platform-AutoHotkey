; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoInterfaceView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_transformInfoInterface := JNull

    initFields_TransformInfoInterfaceView() {
    }
    jinit_TransformInfoInterfaceView_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoInterfaceView()
        this.f_transformInfoInterface := l_transformInfoInterface
        return this
    }
    toXmlNode_1(l_document) {
        return ModDomHelper.createNameValueNodes_3(l_document, TransformInfoData.getInstance_0().f_NAME, this.f_transformInfoInterface.toHashMap_0())
    }
}


