; Generated Code Do Not Modify
; package org.allbinary.business.init

class WeblisketFinder extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_subDirectory := JNull
    static f_instance := JNull
    static f_KEY := "installerdata.dat"

    static __New() {
        if (this.Prototype.__Class != "WeblisketFinder")
            return
        WeblisketFinder.f_instance := WeblisketFinder().jinit_WeblisketFinder_0()
    }

    initFields_WeblisketFinder() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_subDirectory := SubDirectory.getInstance_0()
    }
    static getInstance_0() {
        return WeblisketFinder.f_instance
    }
    jinit_WeblisketFinder_0() {
        this.jinit_JObject_0()
        this.initFields_WeblisketFinder()
        return this
    }
    findAll_1(l_path) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "findAll")
            return this.f_subDirectory.search_2(WeblisketFinder.f_KEY, AbFile.createAbFile_1(l_path))
        } catch Any as jcaughtN70425e {
            jcaughtN70425 := JR.caught(jcaughtN70425e)
            if (JR.instanceOf(jcaughtN70425, "Exception")) {
                l_e := jcaughtN70425
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "findAll", l_e)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "findAll", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70425
            }
        }
    }
    getInstallationPath_1(l_file) {
        try {
            l_filePath := l_file.getPath_0()
            l_end := l_filePath.indexOf_1(WeblisketFinder.f_KEY)
            if ((l_end < 0)) {
                return JNull
            }
            return l_filePath.substring_2(0, l_end)
        } catch Any as jcaughtN70836e {
            jcaughtN70836 := JR.caught(jcaughtN70836e)
            if (JR.instanceOf(jcaughtN70836, "Exception")) {
                l_e := jcaughtN70836
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstallationPath", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70836
            }
        }
    }
    static main_1(l_args) {
        l_stringUtil := StringUtil.getInstance_0()
        l_vector := WeblisketFinder.getInstance_0().findAll_1(l_stringUtil.f_EMPTY_STRING)
        System.f_out.println_1(l_vector.size_0())
    }
}


