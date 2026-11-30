; Generated Code Do Not Modify
; package org.allbinary.data.generator

class UniqueIdGenerator extends JObject {
    static jinterfaces := " IdGeneratorInterface "
    f_logUtil := JNull
    f_idGeneratorEntity := JNull
    f_name := JNull
    static f_EXT := ".unq"

    initFields_UniqueIdGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UniqueIdGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_UniqueIdGenerator()
        this.f_idGeneratorEntity := IdGeneratorEntityFactory.getInstance_0()
        return this
    }
    initialize_1(l_value) {
        try {
            l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_vector.add_1(this.f_name)
            l_vector.add_1(Long.valueOf_1(l_value).toString_0())
            this.f_idGeneratorEntity.insert_1(l_vector)
        } catch Any as jcaughtN73235e {
            jcaughtN73235 := JR.caught(jcaughtN73235e)
            if (JR.instanceOf(jcaughtN73235, "Exception")) {
                l_e := jcaughtN73235
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "initialize", l_e)
            }
            } else {
                throw jcaughtN73235
            }
        }
    }
    setFile_2(l_filePathName, l_name) {
        this.f_name := l_name
    }
    getNext_0() {
        try {
            l_idLong := this.f_idGeneratorEntity.get_1(this.f_name)
            l_newValue := Long.valueOf_1((l_idLong.longValue_0() + 1))
            this.f_idGeneratorEntity.update_2(this.f_name, l_newValue)
            return l_idLong.toString_0()
        } catch Any as jcaughtN73759e {
            jcaughtN73759 := JR.caught(jcaughtN73759e)
            if (JR.instanceOf(jcaughtN73759, "Exception")) {
                l_e := jcaughtN73759
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getNext", l_e)
            }
            return "Error"
            } else {
                throw jcaughtN73759
            }
        }
    }
}


