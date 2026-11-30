; Generated Code Do Not Modify
; package org.allbinary.logic.java.help

class JavaHelpSetNotifier extends JObject {
    static f_vector := JNull

    static __New() {
        if (this.Prototype.__Class != "JavaHelpSetNotifier")
            return
        JavaHelpSetNotifier.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_JavaHelpSetNotifier() {
    }
    jinit_JavaHelpSetNotifier_0() {
        this.jinit_JObject_0()
        this.initFields_JavaHelpSetNotifier()
        return this
    }
    static get_0() {
        return JavaHelpSetNotifier.f_vector
    }
    static isNotified_1(l_helpSet) {
        l_isNotified := false
        l_url := l_helpSet.getHelpSetURL_0()
        l_size := JavaHelpSetNotifier.f_vector.size_0()
        l_urlArray := JavaHelpSetNotifier.f_vector.toArray_0()
        l_i := 0
        jforN67192 := true
        while ((jforN67192 ? (jforN67192 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_nextURL := l_urlArray[l_i + 1]
            if ((l_url.toString_0().compareTo_1(l_nextURL.toString_0()) == 0)) {
                l_isNotified := true
            }
        }
        JavaHelpSetNotifier.f_vector.add_1(l_url)
        return l_isNotified
    }
}


