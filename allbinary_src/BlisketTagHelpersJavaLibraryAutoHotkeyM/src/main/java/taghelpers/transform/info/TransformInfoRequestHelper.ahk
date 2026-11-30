; Generated Code Do Not Modify
; package taghelpers.transform.info

class TransformInfoRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_transformInfoInterface := JNull

    initFields_TransformInfoRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoRequestHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_TransformInfoRequestHelper()
        this.f_transformInfoInterface := TransformInfoHttpStoreNoManipulation().jinit_TransformInfoHttpStoreNoManipulation_2(l_propertiesHashMap, l_pageContext)
        return this
    }
    update_0() {
        try {
            l_success := "Updated Successfully"
            l_hashMapData := this.f_transformInfoInterface.toHashMap_0()
            TransformInfoEntityBuilder.getInstance_0().update_1(l_hashMapData)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN70762e {
            jcaughtN70762 := JR.caught(jcaughtN70762e)
            if (JR.instanceOf(jcaughtN70762, "Exception")) {
                l_e := jcaughtN70762
            l_error := "Failed to update storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70762
            }
        }
    }
    insert_0() {
        try {
            l_success := "Added TransformInfo Successfully"
            l_values := this.f_transformInfoInterface.toVector_0()
            TransformInfoEntityBuilder.getInstance_0().insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN71231e {
            jcaughtN71231 := JR.caught(jcaughtN71231e)
            if (JR.instanceOf(jcaughtN71231, "Exception")) {
                l_e := jcaughtN71231
            l_error := "Failed to add storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71231
            }
        }
    }
    delete_0() {
        try {
            l_success := "Delete Successfully"
            TransformInfoEntityBuilder.getInstance_0().delete_1(this.f_transformInfoInterface.getKey_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN71700e {
            jcaughtN71700 := JR.caught(jcaughtN71700e)
            if (JR.instanceOf(jcaughtN71700, "Exception")) {
                l_e := jcaughtN71700
            l_error := "Failed to delete storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71700
            }
        }
    }
}


