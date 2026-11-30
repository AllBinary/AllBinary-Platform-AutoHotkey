; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryUtil extends JObject {

    initFields_CategoryUtil() {
    }
    jinit_CategoryUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryUtil()
        return this
    }
    static getPathLevel_1(l_categoryPath) {
        l_count := StringUtils.countMatches_2(l_categoryPath.toString_0(), AbPathData.getInstance_0().f_SEPARATOR)
        return l_count
    }
    static getNameFromNode_1(l_node) {
        l_attributes := l_node.getAttributes_0()
        l_attrNode := l_attributes.getNamedItem_1(CategoryData.getInstance_0().f_LABEL)
        if ((l_attrNode != JNull)) {
            return l_attrNode.getValue_0()
        } else {
            l_labelNode := DomSearchHelper.getNodeNoThrow_2(CategoryData.getInstance_0().f_LABEL, l_node.getChildNodes_0())
            if ((l_labelNode != JNull)) {
                return DomNodeHelper.getTextNodeValue_1(l_labelNode)
            }
        }
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
}


