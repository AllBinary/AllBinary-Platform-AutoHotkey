; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageTypes extends JObject {
    f_vector := JNull

    initFields_ImageTypes() {
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_ImageTypes_0() {
        this.jinit_JObject_0()
        this.initFields_ImageTypes()
        return this
    }
    jinit_ImageTypes_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_ImageTypes()
        l_nodeList := l_node.getChildNodes_0()
        l_index := 0
        jforN68509 := true
        while ((jforN68509 ? (jforN68509 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_childNode := l_nodeList.item_1(l_index)
            if ((l_childNode.getNodeName_0().compareTo_1(ImageActionScriptOutputData.f_TYPE) == 0)) {
                l_nextImageTypeString := DomNodeHelper.getTextNodeValue_1(l_childNode)
                this.getVector_0().add_1(InputImageType.getInstance_1(l_nextImageTypeString))
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("ImageTypes Unknown Node"))
            }
        }
        return this
    }
    static valueOf_1(l_anyType) {
        l_imageTypes := ImageTypes().jinit_ImageTypes_0()
        l_index := 0
        jforN68938 := true
        while ((jforN68938 ? (jforN68938 := false, true) : (l_index++, true)) && ((l_index < l_anyType.Length))) {
            l_imageType := InputImageType.getInstance_1(l_anyType[l_index + 1])
            l_imageTypes.getVector_0().add_1(l_imageType)
        }
        return l_imageTypes
    }
    getVector_0() {
        return this.f_vector
    }
    toXmlNode_1(l_document) {
        l_newNode := l_document.createElement_1(ImageActionScriptOutputData.f_TYPES)
        l_size := this.f_vector.size_0()
        l_index := 0
        jforN69377 := true
        while ((jforN69377 ? (jforN69377 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageType := this.f_vector.get_1(l_index)
            l_newNode.appendChild_1(ModDomHelper.createTextNode_3(l_document, ImageActionScriptOutputData.f_TYPE, l_imageType.getName_0()))
        }
        return l_newNode
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("ImageTypes: ")
        l_size := this.f_vector.size_0()
        l_index := 0
        jforN69798 := true
        while ((jforN69798 ? (jforN69798 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageType := this.f_vector.get_1(l_index)
            l_stringBuffer.append_1(l_imageType.getName_0())
            if ((l_index < JR.i32(l_size - 1))) {
                l_stringBuffer.append_1(", ")
            }
        }
        return l_stringBuffer.toString_0()
    }
}


