; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class NameSpaceRequestParam extends JObject {
    f_logUtil := JNull
    f_nameSpaceVector := JNull
    f_nameSpacePropertiesHashMap := JNull
    f_value := JNull

    initFields_NameSpaceRequestParam() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NameSpaceRequestParam_2(l_nameSpace, l_value) {
        this.jinit_JObject_0()
        this.initFields_NameSpaceRequestParam()
        this.f_nameSpaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_nameSpacePropertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_value := l_value
        l_beginIndex := l_nameSpace.indexOf_1(NameSpaceRequestParamData.f_NAME)
        if ((l_beginIndex < 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("Not a NameSpaceRequest"))
        }
        l_packages := l_nameSpace.substring_1(JR.i32(JR.i32(l_beginIndex + NameSpaceRequestParamData.f_NAME.length_0()) + NameSpaceRequestParamData.f_SEP.length_0()))
        l_sepTokenizer := Tokenizer().jinit_Tokenizer_1(NameSpaceRequestParamData.f_SEP)
        l_nameSpaceWithPropertiesVector := l_sepTokenizer.getTokensFromString_2(l_packages, BasicArrayListD().jinit_BasicArrayListD_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("`nSep Tokens: " . l_nameSpaceWithPropertiesVector.toString_0()), this, "NameSpaceRequestParam()")
        }
        l_nameSpaceAndPropertiesTokenizer := Tokenizer().jinit_Tokenizer_1(NameSpaceRequestParamData.f_PROPERTIES)
        l_packageIndex := 0
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        l_size := l_nameSpaceWithPropertiesVector.size_0()
        while ((l_index < l_size)) {
            l_nameSpaceWithProperties := l_nameSpaceWithPropertiesVector.get_1((l_index++))
            l_list.clear_0()
            l_nameSpaceAndPropertiesVector := l_nameSpaceAndPropertiesTokenizer.getTokensFromString_2(l_nameSpaceWithProperties, l_list)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3(("`nPackageName and PackageName Properties Tokens: " . l_nameSpaceAndPropertiesVector.toString_0()), this, "NameSpaceRequestParam()")
            }
            if ((l_nameSpaceAndPropertiesVector.size_0() > 0)) {
                l_packageName := l_nameSpaceAndPropertiesVector.get_1(0)
                if ((l_packageName == JNull)) {
                    throw JR.throwable(Exception().jinit_Exception_1("Package Name Is Null"))
                }
                this.f_nameSpaceVector.add_1(l_packageName)
                if ((l_nameSpaceAndPropertiesVector.size_0() > 1)) {
                    l_properties := l_nameSpaceAndPropertiesVector.get_1(1)
                    l_packagePropertiesHashMap := this.generatePackagePropertiesHashMap_1(l_properties)
                    this.f_nameSpacePropertiesHashMap.put_2(JInteger.toString_1(l_packageIndex), l_packagePropertiesHashMap)
                }
                l_packageIndex++
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("NameSpace: " . this.f_nameSpaceVector.toString_0()), this, "NameSpaceRequestParam()")
        }
        return this
    }
    getPackages_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("NameSpace: " . this.f_nameSpaceVector.toString_0()), this, "getPackages()")
        }
        return this.f_nameSpaceVector
    }
    getPackageProperties_1(l_packageIndex) {
        l_packagePropertiesHashMap := this.f_nameSpacePropertiesHashMap.get_1(JInteger.toString_1(l_packageIndex))
        if ((l_packagePropertiesHashMap == JNull)) {
            l_packagePropertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("Package Properties: " . l_packagePropertiesHashMap.toString_0()), this, "getPackagesProperties()")
        }
        return l_packagePropertiesHashMap
    }
    getValue_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            this.f_logUtil.putF_3(("`nValue: " . this.f_value), this, "getValue()")
        }
        return this.f_value
    }
    generatePackagePropertiesHashMap_1(l_properties) {
        l_propertiesTokenizer := Tokenizer().jinit_Tokenizer_1(NameSpaceRequestParamData.f_PROPERTIESSEPARATOR)
        l_packagePropertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_propertyVector := l_propertiesTokenizer.getTokensFromString_2(l_properties, BasicArrayListD().jinit_BasicArrayListD_0())
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_propertyTokenizer := Tokenizer().jinit_Tokenizer_1(HtmlNameMathData.getInstance_0().f_EQUALS)
        l_index := 0
        l_size := l_propertyVector.size_0()
        while ((l_index < l_size)) {
            l_property := l_propertyVector.get_1(l_index)
            l_list.clear_0()
            l_propertyNameValueVector := l_propertyTokenizer.getTokensFromString_2(l_property, l_list)
            l_index2 := 0
            while ((l_index2 < l_propertyNameValueVector.size_0())) {
                l_propertyName := l_propertyNameValueVector.get_1((l_index2++))
                if ((l_propertyNameValueVector.size_0() > 1)) {
                    l_propertyValue := l_propertyNameValueVector.get_1((l_index2++))
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                        this.f_logUtil.putF_3(((("`nProperty Name: " . l_propertyName) . "`nProperty Value: ") . l_propertyValue), this, "generatePackagePropertiesHashMap()")
                    }
                    l_packagePropertiesHashMap.put_2(l_propertyName, l_propertyValue)
                } else {
                    l_packagePropertiesHashMap.put_2(l_propertyName, StringUtil.getInstance_0().f_EMPTY_STRING)
                }
            }
        }
        return l_packagePropertiesHashMap
    }
}


