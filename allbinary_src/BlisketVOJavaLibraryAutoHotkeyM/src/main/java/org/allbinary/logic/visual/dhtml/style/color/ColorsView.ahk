; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.color

class ColorsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_commonPhoneStrings := JNull
    f_HEXRADIX := 0
    f_MAX := 0
    f_delta := 0

    initFields_ColorsView() {
        this.f_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        this.f_HEXRADIX := 16
        this.f_MAX := 255
        this.f_delta := 20
    }
    jinit_ColorsView_0() {
        this.jinit_JObject_0()
        this.initFields_ColorsView()
        return this
    }
    getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex) {
        l_hexColorStringBuffer := StringMaker().jinit_StringMaker_0()
        if ((l_redIndex < this.f_HEXRADIX)) {
            l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
        }
        l_hexColorStringBuffer.append_1(JInteger.toString_2(l_redIndex, this.f_HEXRADIX))
        if ((l_greenIndex < this.f_HEXRADIX)) {
            l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
        }
        l_hexColorStringBuffer.append_1(JInteger.toString_2(l_greenIndex, this.f_HEXRADIX))
        if ((l_blueIndex < this.f_HEXRADIX)) {
            l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
        }
        l_hexColorStringBuffer.append_1(JInteger.toString_2(l_blueIndex, this.f_HEXRADIX))
        l_colorNode := ModDomHelper.createNameValueNodes_3(l_document, ColorData.getInstance_0().f_NAME, l_hexColorStringBuffer.toString_0())
        return l_colorNode
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNameValueNodes_3(l_document, ColorsData.getInstance_0().f_NAME, "RGB Colors In Hex")
        l_blackNode := ModDomHelper.createNameValueNodes_3(l_document, ColorData.getInstance_0().f_NAME, "000000")
        l_node.appendChild_1(l_blackNode)
        l_index := 0
        jforN68329 := true
        while ((jforN68329 ? (jforN68329 := false, true) : (l_index := JR.i32(l_index + this.f_delta), true)) && ((l_index < this.f_MAX))) {
            l_hexColorStringBuffer := StringMaker().jinit_StringMaker_0()
            if ((l_index < this.f_HEXRADIX)) {
                l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
            }
            l_hexColorStringBuffer.append_1(JInteger.toString_2(l_index, this.f_HEXRADIX))
            if ((l_index < this.f_HEXRADIX)) {
                l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
            }
            l_hexColorStringBuffer.append_1(JInteger.toString_2(l_index, this.f_HEXRADIX))
            if ((l_index < this.f_HEXRADIX)) {
                l_hexColorStringBuffer.append_1(this.f_commonPhoneStrings.f_ZERO)
            }
            l_hexColorStringBuffer.append_1(JInteger.toString_2(l_index, this.f_HEXRADIX))
            l_colorNode := ModDomHelper.createNameValueNodes_3(l_document, ColorData.getInstance_0().f_NAME, l_hexColorStringBuffer.toString_0())
            l_node.appendChild_1(l_colorNode)
        }
        l_whiteNode := ModDomHelper.createNameValueNodes_3(l_document, ColorData.getInstance_0().f_NAME, "FFFFFF")
        l_node.appendChild_1(l_whiteNode)
        l_blueIndex := JR.idiv(this.f_MAX, 2)
        jforN69103 := true
        while ((jforN69103 ? (jforN69103 := false, true) : (l_blueIndex := JR.i32(l_blueIndex + this.f_delta), true)) && ((l_blueIndex < this.f_MAX))) {
            l_greenIndex := 0
            jforN69111 := true
            while ((jforN69111 ? (jforN69111 := false, true) : (l_greenIndex := JR.i32(l_greenIndex + this.f_delta), true)) && ((l_greenIndex < JR.idiv(this.f_MAX, 2)))) {
                l_redIndex := 0
                jforN69119 := true
                while ((jforN69119 ? (jforN69119 := false, true) : (l_redIndex := JR.i32(l_redIndex + this.f_delta), true)) && ((l_redIndex < JR.idiv(this.f_MAX, 2)))) {
                    l_node.appendChild_1(this.getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex))
                }
            }
        }
        l_redIndex := JR.idiv(this.f_MAX, 2)
        jforN69474 := true
        while ((jforN69474 ? (jforN69474 := false, true) : (l_redIndex := JR.i32(l_redIndex + this.f_delta), true)) && ((l_redIndex < this.f_MAX))) {
            l_greenIndex := 0
            jforN69482 := true
            while ((jforN69482 ? (jforN69482 := false, true) : (l_greenIndex := JR.i32(l_greenIndex + this.f_delta), true)) && ((l_greenIndex < JR.idiv(this.f_MAX, 2)))) {
                l_blueIndex := 0
                jforN69490 := true
                while ((jforN69490 ? (jforN69490 := false, true) : (l_blueIndex := JR.i32(l_blueIndex + this.f_delta), true)) && ((l_blueIndex < JR.idiv(this.f_MAX, 2)))) {
                    l_node.appendChild_1(this.getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex))
                }
            }
        }
        l_greenIndex := JR.idiv(this.f_MAX, 2)
        jforN69845 := true
        while ((jforN69845 ? (jforN69845 := false, true) : (l_greenIndex := JR.i32(l_greenIndex + this.f_delta), true)) && ((l_greenIndex < this.f_MAX))) {
            l_redIndex := 0
            jforN69853 := true
            while ((jforN69853 ? (jforN69853 := false, true) : (l_redIndex := JR.i32(l_redIndex + this.f_delta), true)) && ((l_redIndex < JR.idiv(this.f_MAX, 2)))) {
                l_blueIndex := 0
                jforN69861 := true
                while ((jforN69861 ? (jforN69861 := false, true) : (l_blueIndex := JR.i32(l_blueIndex + this.f_delta), true)) && ((l_blueIndex < JR.idiv(this.f_MAX, 2)))) {
                    l_node.appendChild_1(this.getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex))
                }
            }
        }
        l_greenIndex := 0
        jforN70216 := true
        while ((jforN70216 ? (jforN70216 := false, true) : (l_greenIndex := JR.i32(l_greenIndex + JR.i32(2 * this.f_delta)), true)) && ((l_greenIndex < this.f_MAX))) {
            l_redIndex := 0
            jforN70224 := true
            while ((jforN70224 ? (jforN70224 := false, true) : (l_redIndex := JR.i32(l_redIndex + JR.i32(2 * this.f_delta)), true)) && ((l_redIndex < this.f_MAX))) {
                l_blueIndex := 0
                jforN70232 := true
                while ((jforN70232 ? (jforN70232 := false, true) : (l_blueIndex := JR.i32(l_blueIndex + JR.i32(2 * this.f_delta)), true)) && ((l_blueIndex < this.f_MAX))) {
                    l_node.appendChild_1(this.getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex))
                }
            }
        }
        return l_node
    }
}


