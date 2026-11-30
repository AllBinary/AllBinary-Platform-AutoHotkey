; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.dom

class TransformInfoPropertiesDocument extends JObject {
    f_logUtil := JNull
    f_document := JNull

    initFields_TransformInfoPropertiesDocument() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoPropertiesDocument_1(l_filePath) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoPropertiesDocument()
        l_xmlFile := AbFile.createAbFile_1(l_filePath)
        this.f_document := DomDocumentFileHelper.createDocument_1(l_xmlFile)
        return this
    }
    toTransformInfoPropertiesHashMap_0() {
        try {
            l_transformInfoPropertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_transformInfosNode := this.f_document.getElementsByTagName_1(TransformInfosData.getInstance_0().f_NAME).item_1(0)
            l_transformInfosChildNodeList := l_transformInfosNode.getChildNodes_0()
            l_transformInfoNodeVector := DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().f_NAME, l_transformInfosChildNodeList)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Size: " . JR.str(l_transformInfoNodeVector.size_0())), this, "toTransformInfoPropertiesHashMap()")
            }
            l_size := l_transformInfoNodeVector.size_0()
            l_node := JNull
            l_transformInfoProperties := JNull
            l_index := 0
            jforN71850 := true
            while ((jforN71850 ? (jforN71850 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_node := l_transformInfoNodeVector.get_1(l_index)
                l_transformInfoProperties := TransformInfoPropertiesFactory.getInstance_0().getInstance_1(l_node)
                l_transformInfoPropertiesHashMap.put_2(l_transformInfoProperties.getName_0(), l_transformInfoProperties)
            }
            return l_transformInfoPropertiesHashMap
        } catch Any as jcaughtN71330e {
            jcaughtN71330 := JR.caught(jcaughtN71330e)
            if (JR.instanceOf(jcaughtN71330, "Exception")) {
                l_e := jcaughtN71330
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "toTransformInfoPropertiesHashMap()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71330
            }
        }
    }
}


