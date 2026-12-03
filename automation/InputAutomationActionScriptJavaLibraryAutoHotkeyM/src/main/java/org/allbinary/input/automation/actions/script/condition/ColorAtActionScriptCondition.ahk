; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class ColorAtActionScriptCondition extends BasicProfileActionScriptCondition {
    static jinterfaces := " ColorAtActionScriptConditionInterface "
    f_logUtil := JNull
    f_colorAtActionScriptConditionJPanel := JNull
    f_point := JNull
    f_colorRangeInterface := JNull
    static f_NAME := "If Color At"

    initFields_ColorAtActionScriptCondition() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_colorRangeInterface := ColorRange().jinit_ColorRange_0()
    }
    jinit_ColorAtActionScriptCondition_1(l_node) {
        this.jinit_BasicProfileActionScriptCondition_2(ColorAtActionScriptCondition.f_NAME, l_node)
        this.initFields_ColorAtActionScriptCondition()
        this.f_point := Point().jinit_Point_2(0, 0)
        l_actionNode := DomSearchHelper.getNode_2(ColorAtActionScriptConditionData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_index := 0
            jforN72224 := true
            while ((jforN72224 ? (jforN72224 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_LOCATION_X) == 0)) {
                    l_locationX := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.f_point.f_x := JInteger.valueOf_1(l_locationX)
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_LOCATION_Y) == 0)) {
                    l_locationY := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.f_point.f_y := JInteger.valueOf_1(l_locationY)
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MIN_RED) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMinRed_1(JInteger.valueOf_1(l_string))
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MAX_RED) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMaxRed_1(JInteger.valueOf_1(l_string))
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MIN_GREEN) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMinGreen_1(JInteger.valueOf_1(l_string))
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MAX_GREEN) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMaxGreen_1(JInteger.valueOf_1(l_string))
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MIN_BLUE) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMinBlue_1(JInteger.valueOf_1(l_string))
                } else if ((l_childNode.getNodeName_0().compareTo_1(ColorAtActionScriptConditionData.f_MAX_BLUE) == 0)) {
                    l_string := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.getColorRangeInterface_0().setMaxBlue_1(JInteger.valueOf_1(l_string))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Color At Action Script Condition Node Null"))
        }
        this.init_0()
        return this
    }
    jinit_ColorAtActionScriptCondition_0() {
        this.jinit_BasicProfileActionScriptCondition_1(ColorAtActionScriptCondition.f_NAME)
        this.initFields_ColorAtActionScriptCondition()
        this.f_point := Point().jinit_Point_2(0, 0)
        this.init_0()
        return this
    }
    init_0() {
        this.f_colorAtActionScriptConditionJPanel := ColorAtActionScriptConditionJPanel().jinit_ColorAtActionScriptConditionJPanel_1(this)
    }
    getPoint_0() {
        return this.f_point
    }
    setPoint_1(l_point) {
        this.f_point := l_point
    }
    showDialog_0() {
        this.f_colorAtActionScriptConditionJPanel.getColorAtActionJDialog_0().setVisible_1(true)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_LOCATION_X, JInteger.toString_1(this.getPoint_0().f_x))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_LOCATION_Y, JInteger.toString_1(this.getPoint_0().f_y))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MIN_RED, JInteger.toString_1(this.getColorRangeInterface_0().getMinRed_0()))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MAX_RED, JInteger.toString_1(this.getColorRangeInterface_0().getMaxRed_0()))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MIN_GREEN, JInteger.toString_1(this.getColorRangeInterface_0().getMinGreen_0()))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MAX_GREEN, JInteger.toString_1(this.getColorRangeInterface_0().getMaxGreen_0()))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MIN_BLUE, JInteger.toString_1(this.getColorRangeInterface_0().getMinBlue_0()))
        l_hashMap.put_2(ColorAtActionScriptConditionData.f_MAX_BLUE, JInteger.toString_1(this.getColorRangeInterface_0().getMaxBlue_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(l_document, ColorAtActionScriptConditionData.f_NAME, this.toHashMap_0()))
        return l_node
    }
    shouldProcess_1_long(l_frame) {
        l_capturedBufferedImageCacheable := (CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(Long.valueOf_1(l_frame))
        l_bufferedImage := l_capturedBufferedImageCacheable.getBufferedImage_0()
        l_automaticCacheInterface := ColorCacheFactory.getInstance_0()
        l_colorInteger := JInteger.valueOf_1(l_bufferedImage.getRGB_2(this.getPoint_0().f_x, this.getPoint_0().f_y))
        l_colorCacheable := l_automaticCacheInterface.get_1(l_colorInteger)
        l_color := l_colorCacheable.getColor_0()
        if (this.f_colorRangeInterface.isInRange_1(l_color)) {
            return super.shouldProcess_1(l_frame)
        }
        return false
    }
    log_0() {
        l_message := StringMaker().jinit_StringMaker_0().append_1("getPoint(): ").append_1(this.getPoint_0().toString_0()).append_1(CommonSeps.getInstance_0().f_NEW_LINE).append_1(this.getColorRangeInterface_0().toString_0()).toString_0()
        this.f_logUtil.putF_3(l_message, this, "log")
    }
    getColorRangeInterface_0() {
        return this.f_colorRangeInterface
    }
    setColorRangeInterface_1(l_colorRangeInterface) {
        this.f_colorRangeInterface := l_colorRangeInterface
    }
    shouldProcess_1_Long(a1) {
        return JR.superCall(BasicProfileActionScriptCondition, this, "shouldProcess_1", "shouldProcess_1", a1)
    }
    shouldProcess_1(a1) {
        if (JR.isInt(a1))
            return this.shouldProcess_1_long(a1)
        if (JR.isInt(a1))
            return this.shouldProcess_1_Long(a1)
        return this.shouldProcess_1_long(a1)
    }
}


