; Generated Code Do Not Modify
; package org.allbinary.business.init

class InitInfo extends JObject {
    f_TESTING_7 := JNull
    f_MAINPATH_8 := JNull
    f_TESTHTMLPATH_12 := JNull
    f_testing_0 := JNull
    f_mainPath_1 := JNull
    f_testHtmlPath_2 := JNull
    f_hasRead := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InitInfo")
            return
        InitInfo.f_instance := InitInfo().jinit_InitInfo_0()
    }

    initFields_InitInfo() {
        this.f_TESTING_7 := "TESTING"
        this.f_MAINPATH_8 := "MAINPATH"
        this.f_TESTHTMLPATH_12 := "TESTHTMLPATH"
        this.f_testing_0 := JNull
        this.f_mainPath_1 := JNull
        this.f_testHtmlPath_2 := JNull
        this.f_hasRead := false
    }
    static getInstance_0() {
        return InitInfo.f_instance
    }
    jinit_InitInfo_0() {
        this.jinit_JObject_0()
        this.initFields_InitInfo()
        return this
    }
    set_0() {
        try {
            l_initInfoEntity := InitInfoEntity().jinit_InitInfoEntity_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                PreLogUtil.put_3("created entity", "InitInfo", "set()")
            }
            if ((!l_initInfoEntity.is_0())) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    PreLogUtil.put_3("adding", "InitInfo", "set()")
                }
                l_initInfoEntity.add_0()
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    PreLogUtil.put_3("update", "InitInfo", "set()")
                }
                l_initInfoEntity.update_0()
            }
            this.f_hasRead := false
        } catch Any as jcaughtN71846e {
            jcaughtN71846 := JR.caught(jcaughtN71846e)
            if (JR.instanceOf(jcaughtN71846, "Exception")) {
                l_e := jcaughtN71846
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4("error", "InitInfo", "set()", l_e)
            }
            } else {
                throw jcaughtN71846
            }
        }
    }
    set_1(l_hashMap) {
        try {
            this.f_testing_0 := l_hashMap.get_1(this.f_TESTING_7)
            this.f_mainPath_1 := AbPath().jinit_AbPath_2(l_hashMap.get_1(this.f_MAINPATH_8), StringUtil.getInstance_0().f_EMPTY_STRING)
            this.f_testHtmlPath_2 := AbPath().jinit_AbPath_2(l_hashMap.get_1(this.f_TESTHTMLPATH_12), StringUtil.getInstance_0().f_EMPTY_STRING)
        } catch Any as jcaughtN72471e {
            jcaughtN72471 := JR.caught(jcaughtN72471e)
            if (JR.instanceOf(jcaughtN72471, "Exception")) {
                l_e := jcaughtN72471
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4("error", "InitInfo", "set()", l_e)
            }
            } else {
                throw jcaughtN72471
            }
        }
    }
    get_0() {
        try {
            this.f_testing_0 := JNull
            this.f_mainPath_1 := JNull
            this.f_testHtmlPath_2 := JNull
            l_initInfoEntity := InitInfoEntity().jinit_InitInfoEntity_0()
            l_initInfoEntity.get_0()
        } catch Any as jcaughtN72932e {
            jcaughtN72932 := JR.caught(jcaughtN72932e)
            if (JR.instanceOf(jcaughtN72932, "Exception")) {
                l_e := jcaughtN72932
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4("error", "InitInfo", "set()", l_e)
            }
            return
            } else {
                throw jcaughtN72932
            }
        }
    }
    setHasRead_1(l_value) {
        this.f_hasRead := l_value
    }
    updateIfNeeded_0() {
        try {
            if ((!this.f_hasRead)) {
                this.f_hasRead := true
                this.get_0()
            }
        } catch Any as jcaughtN73314e {
            jcaughtN73314 := JR.caught(jcaughtN73314e)
            if (JR.instanceOf(jcaughtN73314, "Exception")) {
                l_e := jcaughtN73314
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", l_e)
            }
            return
            } else {
                throw jcaughtN73314
            }
        }
    }
    isTesting_0() {
        try {
            this.updateIfNeeded_0()
            return BooleanUtil.getInstance_0().getFromString_1(this.f_testing_0)
        } catch Any as jcaughtN73560e {
            jcaughtN73560 := JR.caught(jcaughtN73560e)
            if (JR.instanceOf(jcaughtN73560, "Exception")) {
                l_e := jcaughtN73560
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", l_e)
            }
            return false
            } else {
                throw jcaughtN73560
            }
        }
    }
    getTesting_0() {
        this.updateIfNeeded_0()
        return this.f_testing_0
    }
    getTestHtmlPath_0() {
        this.updateIfNeeded_0()
        if ((this.f_testHtmlPath_2 != JNull)) {
            return this.f_testHtmlPath_2.toString_0()
        } else {
            return JNull
        }
    }
    getMainPath_0() {
        this.updateIfNeeded_0()
        if ((this.f_mainPath_1 != JNull)) {
            return this.f_mainPath_1.toString_0()
        } else {
            return JNull
        }
    }
    setTesting_1(l_value) {
        this.f_testing_0 := l_value
    }
    setTestHtmlPath_1(l_value) {
        this.f_testHtmlPath_2 := l_value
    }
    setMainPath_1(l_value) {
        this.f_mainPath_1 := l_value
    }
    isMainPathValid_1(l_abPath) {
        return true
    }
    isTestHtmlPathValid_1(l_abPath) {
        return true
    }
    isTestingValid_1(l_testing) {
        return BooleanUtil.getInstance_0().isStringBoolean_1(l_testing)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(this.f_TESTING_7, this.getTesting_0())
        l_hashMap.put_2(this.f_MAINPATH_8, this.getMainPath_0())
        l_hashMap.put_2(this.f_TESTHTMLPATH_12, this.getTestHtmlPath_0())
        return l_hashMap
    }
}


