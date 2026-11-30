; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoDomNodeView extends TransformInfoDomNode {
    static jinterfaces := " DomNodeInterface "

    initFields_TransformInfoDomNodeView() {
    }
    jinit_TransformInfoDomNodeView_2_TransformInfoInterface_String(l_transformInfoInterface, l_mapping) {
        this.jinit_TransformInfoDomNode_2(l_transformInfoInterface, l_mapping)
        this.initFields_TransformInfoDomNodeView()
        return this
    }
    jinit_TransformInfoDomNodeView_1_TransformInfoInterface(l_transformInfoInterface) {
        this.jinit_TransformInfoDomNode_1(l_transformInfoInterface)
        this.initFields_TransformInfoDomNodeView()
        return this
    }
    jinit_TransformInfoDomNodeView_2_String_String(l_name, l_mappedName) {
        this.jinit_TransformInfoDomNode_2(l_name, l_mappedName)
        this.initFields_TransformInfoDomNodeView()
        return this
    }
    jinit_TransformInfoDomNodeView_1_String(l_name) {
        this.jinit_TransformInfoDomNode_2(l_name, JNull)
        this.initFields_TransformInfoDomNodeView()
        return this
    }
    toXmlNode_1(l_document) {
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_subViewNode := l_document.createElement_1(l_transformInfoData.f_NAME)
        l_viewNameAttr := l_document.createAttribute_1(l_transformInfoData.f_NAME)
        l_viewNameAttr.setValue_1(this.getTransformInfoInterface_0().getName_0())
        l_componentNodeAttributes := l_subViewNode.getAttributes_0()
        l_componentNodeAttributes.setNamedItem_1(l_viewNameAttr)
        if ((this.getMappedName_0() != JNull)) {
            l_mappedNameAttr := l_document.createAttribute_1(l_transformInfoData.f_MAPPED)
            l_mappedNameAttr.setValue_1(this.getMappedName_0())
            l_componentNodeAttributes.setNamedItem_1(l_mappedNameAttr)
        }
        return l_subViewNode
    }
    jinit_TransformInfoDomNodeView_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.jinit_TransformInfoDomNodeView_2_String_String(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isStr(a2))
            return this.jinit_TransformInfoDomNodeView_2_TransformInfoInterface_String(a1, a2)
        return this.jinit_TransformInfoDomNodeView_2_String_String(a1, a2)
    }
    jinit_TransformInfoDomNodeView_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_TransformInfoDomNodeView_1_String(a1)
        if (JR.isA(a1, "TransformInfoInterface"))
            return this.jinit_TransformInfoDomNodeView_1_TransformInfoInterface(a1)
        return this.jinit_TransformInfoDomNodeView_1_String(a1)
    }
}


