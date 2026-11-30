; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class DomNodeListHelper extends JObject {

    initFields_DomNodeListHelper() {
    }

    jinit_DomNodeListHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomNodeListHelper()
        return this
    }
    static getVector_1(l_nodeList) {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_nodeList.getLength_0()
        l_index := 0
        jforN67543 := true
        while ((jforN67543 ? (jforN67543 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_vector.add_1(DomNodeHelper.getTextNodeValue_1(l_nodeList.item_1(l_index)))
        }
        return l_vector
    }
}


