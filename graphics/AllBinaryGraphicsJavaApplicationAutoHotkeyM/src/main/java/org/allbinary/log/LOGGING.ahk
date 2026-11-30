; Generated Code Do Not Modify
; package org.allbinary.log

class LOGGING extends JObject {
    f_name := JNull
    static f_logging := JNull
    static f_GRAPHICSPAINT := JNull
    static f_GRAPHICSCREATION := JNull
    static f_GRAPHICSDELETION := JNull
    static f_LOADINGERROR := JNull
    static f_MENUEVENT := JNull
    static f_MOUSEEVENT := JNull
    static f_KEYEVENT := JNull
    static f_ACTIONEVENT := JNull
    static f_ADJUSTMENTEVENT := JNull
    static f_COMPONENTEVENT := JNull
    static f_CONTAINEREVENT := JNull
    static f_FOCUSEVENT := JNull
    static f_HIERARCHYEVENT := JNull
    static f_INPUTEVENT := JNull
    static f_INVOCATIONEVENT := JNull
    static f_ITEMEVENT := JNull
    static f_PAINTEVENT := JNull
    static f_TEXTEVENT := JNull
    static f_WINDOWEVENT := JNull

    static __New() {
        if (this.Prototype.__Class != "LOGGING")
            return
        LOGGING.f_logging := BasicArrayListD().jinit_BasicArrayListD_0()
        LOGGING.f_GRAPHICSPAINT := LOGGING().jinit_LOGGING_1("Graphics Paint")
        LOGGING.f_GRAPHICSCREATION := LOGGING().jinit_LOGGING_1("Graphics Creation")
        LOGGING.f_GRAPHICSDELETION := LOGGING().jinit_LOGGING_1("Graphics Deletion")
        LOGGING.f_LOADINGERROR := LOGGING().jinit_LOGGING_1("Loading Error")
        LOGGING.f_MENUEVENT := LOGGING().jinit_LOGGING_1("Menu Action Event")
        LOGGING.f_MOUSEEVENT := LOGGING().jinit_LOGGING_1("Mouse Action Event")
        LOGGING.f_KEYEVENT := LOGGING().jinit_LOGGING_1("Keyboard Action Event")
        LOGGING.f_ACTIONEVENT := LOGGING().jinit_LOGGING_1("Action Event")
        LOGGING.f_ADJUSTMENTEVENT := LOGGING().jinit_LOGGING_1("Adjustment Action Event")
        LOGGING.f_COMPONENTEVENT := LOGGING().jinit_LOGGING_1("Component Action Event")
        LOGGING.f_CONTAINEREVENT := LOGGING().jinit_LOGGING_1("Container Action Event")
        LOGGING.f_FOCUSEVENT := LOGGING().jinit_LOGGING_1("Focus Action Event")
        LOGGING.f_HIERARCHYEVENT := LOGGING().jinit_LOGGING_1("Hierarchy Action Event")
        LOGGING.f_INPUTEVENT := LOGGING().jinit_LOGGING_1("Input Action Event")
        LOGGING.f_INVOCATIONEVENT := LOGGING().jinit_LOGGING_1("Invocation Action Event")
        LOGGING.f_ITEMEVENT := LOGGING().jinit_LOGGING_1("Item Action Event")
        LOGGING.f_PAINTEVENT := LOGGING().jinit_LOGGING_1("Paint Action Event")
        LOGGING.f_TEXTEVENT := LOGGING().jinit_LOGGING_1("Text Action Event")
        LOGGING.f_WINDOWEVENT := LOGGING().jinit_LOGGING_1("Window Action Event")
    }

    initFields_LOGGING() {
    }
    jinit_LOGGING_1(l_value) {
        this.jinit_JObject_0()
        this.initFields_LOGGING()
        this.f_name := l_value
        LOGGING.f_logging.add_1(l_value)
        return this
    }
    static contains_1(l_logType) {
        return LOGGING.f_logging.contains_1(l_logType.toString_0())
    }
    toString_0() {
        return this.f_name
    }
}


