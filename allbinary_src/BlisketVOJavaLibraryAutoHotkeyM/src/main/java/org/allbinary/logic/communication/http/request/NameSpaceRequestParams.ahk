; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class NameSpaceRequestParams extends RequestParams {
    f_logUtil := JNull

    initFields_NameSpaceRequestParams() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NameSpaceRequestParams_0() {
        this.jinit_RequestParams_0()
        this.initFields_NameSpaceRequestParams()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3("Constructing empty", this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    jinit_NameSpaceRequestParams_1_HttpServletRequest(l_httpServletRequest) {
        this.jinit_RequestParams_1(l_httpServletRequest)
        this.initFields_NameSpaceRequestParams()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3("Constructing from HttpServletRequest", this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    jinit_NameSpaceRequestParams_1_PageContext(l_pageContext) {
        this.jinit_RequestParams_1(l_pageContext)
        this.initFields_NameSpaceRequestParams()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3("Constructing from PageContext", this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    createPackageNode_3(l_document, l_packageName, l_packagePropertiesHashMap) {
        l_node := l_document.createElement_1(l_packageName)
        l_propertyKeySet := l_packagePropertiesHashMap.keySet_0()
        l_propertyKeySetArray := l_propertyKeySet.toArray_0()
        l_size := l_propertyKeySetArray.Length
        l_index := 0
        jforN71683 := true
        while ((jforN71683 ? (jforN71683 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_propertyName := l_propertyKeySetArray[l_index + 1]
            l_propertyValue := l_packagePropertiesHashMap.get_1(l_propertyName)
            l_propertyNode := ModDomHelper.createTextNode_3(l_document, l_propertyName, l_propertyValue)
            l_node.appendChild_1(l_propertyNode)
        }
        return l_node
    }
    createPackageMultiNode_4(l_document, l_nameSpaceRequestParam, l_packageName, l_packagePropertiesHashMap) {
        l_beginIndex := l_packageName.indexOf_1(JR.charString(91))
        l_indexValue := l_packageName.substring_2(JR.i32(l_beginIndex + 1), JR.i32(l_packageName.length_0() - 1))
        l_multiElementPackage := l_packageName.substring_2(0, l_beginIndex)
        l_selectedValue := l_nameSpaceRequestParam.getValue_0()
        l_propertyValue := l_packagePropertiesHashMap.get_1(DomData.f_VALUE)
        if ((l_propertyValue.compareTo_1(NameSpaceRequestParamData.f_VALUE) != 0)) {
            l_selectedValue := l_propertyValue
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(((((("`nAppending Multinode Element: " . l_multiElementPackage) . "[") . l_indexValue) . "] ") . l_selectedValue), this, "createPackageMultiNode")
        }
        l_nextNode := ModDomHelper.createNameValueNodes_3(l_document, l_multiElementPackage, l_selectedValue)
        l_indexNode := ModDomHelper.createTextNode_3(l_document, DomData.f_INDEX, l_indexValue)
        l_nextNode.appendChild_1(l_indexNode)
        return l_nextNode
    }
    getRootNode_3(l_rootElementPackage, l_packagePropertiesHashMap, l_document) {
        l_rootNode := DomSearchHelper.getNodeNoThrow_2(l_rootElementPackage, l_document.getChildNodes_0())
        if ((l_rootNode == JNull)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3((((("`nAppending Document Root: " . "`nElementName: ") . l_rootElementPackage) . "`nProperties: ") . l_packagePropertiesHashMap.toString_0()), this, "getRootNode")
            }
            l_node := this.createPackageNode_3(l_document, l_rootElementPackage, l_packagePropertiesHashMap)
            l_document.appendChild_1(l_node)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3(("`nAppended Document Created: " . XmlDocumentHelper.toString_1(l_document)), this, "getRootNode")
            }
            return l_node
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3("`nUsing Existing Root Node", this, "getRootNode")
            }
            return l_rootNode
        }
    }
    addNewProperties_3(l_document, l_node, l_nextPackagePropertiesHashMap) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("`nAdding Any New Properties: ").append_1(l_nextPackagePropertiesHashMap.toString_0()).append_1("`nto node: ").append_1(l_node.getNodeName_0()).toString_0(), this, "addNewProperties")
        }
        l_propertyNameSet := l_nextPackagePropertiesHashMap.keySet_0()
        l_propertyNameSetArray := l_propertyNameSet.toArray_0()
        l_size := l_propertyNameSetArray.Length
        l_index := 0
        jforN74007 := true
        while ((jforN74007 ? (jforN74007 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextPropertyName := l_propertyNameSetArray[l_index + 1]
            l_propertyValue := StringUtil.getInstance_0().getNonNull_1(l_nextPackagePropertiesHashMap.get_1(l_nextPropertyName))
            l_valueNode := DomSearchHelper.getNodeNoThrow_2(l_nextPropertyName, l_node.getChildNodes_0())
            if ((l_valueNode != JNull)) {
                l_existingElementNodeTextNodeValue := DomNodeHelper.getTextNodeValue_1(l_valueNode)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3((((((((("`nIf property: `"" . l_nextPropertyName) . " is the same as:`n") . "Node: ") . JR.str(l_node.getNodeName_0())) . " then: ") . l_propertyValue) . "==") . l_existingElementNodeTextNodeValue), this, "addNewProperties")
                }
                if ((l_propertyValue.compareTo_1(l_existingElementNodeTextNodeValue) != 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                        this.f_logUtil.putF_3("At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties")
                    }
                    throw JR.throwable(Exception().jinit_Exception_1("Property Modifications Should Not Occur"))
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3(((("Adding a new Property: " . l_nextPropertyName) . "=") . l_propertyValue), this, "addNewProperties")
                }
                l_newPropertyNode := ModDomHelper.createTextNode_3(l_document, l_nextPropertyName, l_propertyValue)
                l_node.appendChild_1(l_newPropertyNode)
            }
        }
        return l_node
    }
    isElementValueTextNodeEqual_2(l_nextPackagePropertiesHashMap, l_node) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(((("`nComparing the value property in: " . l_nextPackagePropertiesHashMap.toString_0()) . "`nto node child leaves of node: ") . JR.str(l_node.getNodeName_0())), this, "isElementValueTextNodeEqual")
        }
        l_propertyValue := l_nextPackagePropertiesHashMap.get_1(DomData.f_VALUE)
        l_valueNode := DomSearchHelper.getNodeNoThrow_2(DomData.f_VALUE, l_node.getChildNodes_0())
        if ((l_valueNode != JNull)) {
            l_existingElementNodeTextNodeValue := DomNodeHelper.getTextNodeValue_1(l_valueNode)
            if ((l_propertyValue.compareTo_1(l_existingElementNodeTextNodeValue) == 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3("Value Node is the same", this, "isElementValueTextNodeEqual")
                }
                return true
            }
        } else {
            return true
        }
        return false
    }
    isElementValueTextNodeUnique_2(l_nextPackagePropertiesHashMap, l_elementNodeVector) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3((("`nComparing Properties of: " . JR.str(l_elementNodeVector.size_0())) . " Nodes"), this, "isElementValueTextNodeUnique")
        }
        l_size := l_elementNodeVector.size_0()
        l_index := 0
        jforN75936 := true
        while ((jforN75936 ? (jforN75936 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_existingElementNode := l_elementNodeVector.get_1(l_index)
            if (this.isElementValueTextNodeEqual_2(l_nextPackagePropertiesHashMap, l_existingElementNode)) {
                return l_index
            }
        }
        return JR.i32(-(1))
    }
    addChildren_3(l_document, l_rootNode, l_nameSpaceRequestParam) {
        l_node := l_rootNode
        l_packageVector := l_nameSpaceRequestParam.getPackages_0()
        l_size := l_packageVector.size_0()
        l_index := 1
        jforN76356 := true
        while ((jforN76356 ? (jforN76356 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextPackageName := l_packageVector.get_1(l_index)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("`nTrying to Add Child to Node: ").append_1(l_node.getNodeName_0()).append_1("`nwith new PackageName: ").append_1(l_nextPackageName).toString_0(), this, "addChildren")
            }
            l_nextPackagePropertiesHashMap := l_nameSpaceRequestParam.getPackageProperties_1(l_index)
            l_elementNodeVector := DomSearchHelper.getAllNodesNoThrow_2(l_nextPackageName, l_node.getChildNodes_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3((("`nDocument Contains " . JR.str(l_elementNodeVector.size_0())) . " Node(s) With Same Name"), this, "addChildren")
            }
            l_isElementValueTextNodeUniqueIndex := this.isElementValueTextNodeUnique_2(l_nextPackagePropertiesHashMap, l_elementNodeVector)
            if (((((l_elementNodeVector.size_0() == 0) || (l_isElementValueTextNodeUniqueIndex == JR.i32(-(1))))) && (!l_nextPackageName.endsWith_1(CommonSeps.getInstance_0().f_BRACKET_CLOSE)))) {
                l_nextNode := this.createPackageNode_3(l_document, l_nextPackageName, l_nextPackagePropertiesHashMap)
                l_node.appendChild_1(l_nextNode)
                l_node := l_nextNode
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3(("`nAppended Package: " . JR.str(l_node.getNodeName_0())), this, "addChildren")
                    this.f_logUtil.putF_3(("`nAppended Document Created: " . XmlDocumentHelper.toString_1(l_document)), this, "addChildren")
                }
            } else if (l_nextPackageName.endsWith_1(CommonSeps.getInstance_0().f_BRACKET_CLOSE)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3("Package is MultiNode: just append", this, "addChildren")
                }
                l_nextNode := this.createPackageMultiNode_4(l_document, l_nameSpaceRequestParam, l_nextPackageName, l_nextPackagePropertiesHashMap)
                l_node.appendChild_1(l_nextNode)
                l_node := l_nextNode
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3(("`nAppended Multinode Element: " . XmlDocumentHelper.toString_1(l_document)), this, "addChildren")
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3("Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren")
                }
                l_nodeNameDuplicateNode := l_elementNodeVector.get_1(l_isElementValueTextNodeUniqueIndex)
                l_node := this.addNewProperties_3(l_document, l_nodeNameDuplicateNode, l_nextPackagePropertiesHashMap)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3("`nDuplicate Node Found: Moving to next child ^", this, "addChildre")
                }
            }
        }
        return l_document
    }
    addNameSpace_3(l_key, l_value, l_document) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("NameSpace key: ").append_1(l_key).append_1(" Value: ").append_1(l_value).toString_0(), this, "addNameSpace")
        }
        l_nameSpaceRequestParam := NameSpaceRequestParam().jinit_NameSpaceRequestParam_2(l_key, l_value)
        l_packageVector := l_nameSpaceRequestParam.getPackages_0()
        l_size := l_packageVector.size_0()
        l_index := 0
        jforN78638 := true
        while ((jforN78638 ? (jforN78638 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_packageName := l_packageVector.get_1(l_index)
            l_packagePropertiesHashMap := l_nameSpaceRequestParam.getPackageProperties_1(l_packageVector.indexOf_1(l_packageName))
            l_rootNode := this.getRootNode_3(l_packageName, l_packagePropertiesHashMap, l_document)
            if ((l_index < JR.i32(l_size - 1))) {
                return this.addChildren_3(l_document, l_rootNode, l_nameSpaceRequestParam)
            }
        }
        return l_document
    }
    toHashMap_0() {
        l_document := DomDocumentHelper.create_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_keys := this.getMap_0().keySet_0()
        l_keyArray := l_keys.toArray_0()
        l_keySize := l_keyArray.Length
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("NameSpace Request Size: " . JR.str(l_keys.size_0())), this, "toHashMap")
        }
        l_i := 0
        jforN79498 := true
        while ((jforN79498 ? (jforN79498 := false, true) : (l_i++, true)) && ((l_i < l_keySize))) {
            l_key := l_keyArray[l_i + 1]
            l_anyType := this.getMap_0().get_1(l_key)
            l_className := JR.getClass(l_anyType).getName_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3(("Request Param Class: " . l_className), this, "toHashMap")
            }
            if (JR.instanceOf(this.getMap_0().get_1(l_key), "JString")) {
                l_value := this.getMap_0().get_1(l_key)
                if ((l_key.indexOf_1(NameSpaceRequestParamData.f_NAME) < 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                        this.f_logUtil.putF_3(((("Not NameSpace key: " . l_key) . " Value: ") . l_value), this, "toHashMap()")
                    }
                    l_hashMap.put_2(JString.newString_1(l_key), JString.newString_1(l_value))
                } else {
                    l_document := this.addNameSpace_3(JString.newString_1(l_key), JString.newString_1(l_value), l_document)
                }
            } else if (JR.instanceOf(this.getMap_0().get_1(l_key), "Array")) {
                l_values := this.getMap_0().get_1(l_key)
                if ((l_key.indexOf_1(NameSpaceRequestParamData.f_NAME) < 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                        this.f_logUtil.putF_3(((("Not NameSpace key: " . l_key) . " Value: ") . l_values[1]), this, "toHashMap()")
                    }
                    l_hashMap.put_2(JString.newString_1(l_key), JString.newString_1(l_values[1]))
                } else {
                    l_document := this.addNameSpace_3(JString.newString_1(l_key), JString.newString_1(l_values[1]), l_document)
                }
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(((((("NameSpaceRequestParams: " . this.getMap_0().toString_0()) . "`ntoHashMap(): ") . l_hashMap.toString_0()) . "`nDocument Created: ") . XmlDocumentHelper.toString_1(l_document)), this, "toHashMap()")
        }
        l_hashMap.put_2(NameSpaceRequestParamData.f_DOCUMENT, l_document)
        return l_hashMap
    }
    jinit_NameSpaceRequestParams_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_NameSpaceRequestParams_1_HttpServletRequest(a1)
        if (JR.isA(a1, "PageContext"))
            return this.jinit_NameSpaceRequestParams_1_PageContext(a1)
        return this.jinit_NameSpaceRequestParams_1_HttpServletRequest(a1)
    }
}


