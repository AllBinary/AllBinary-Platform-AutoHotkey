; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class DbConnectionInfo extends JObject {
    static jinterfaces := " DatabaseConnectionInfoInterface "
    f_jdbcDriver := JNull
    f_name := JNull
    f_userName := JNull
    f_password := JNull
    f_schema := JNull
    f_server := JNull
    f_port := JNull
    f_url := JNull
    f_host := JNull
    f_SCHEMA_SEP := JNull
    f_USER_NAME_KEY := JNull
    f_PASSWORD_KEY := JNull

    initFields_DbConnectionInfo() {
        this.f_SCHEMA_SEP := "://"
        this.f_USER_NAME_KEY := "?user="
        this.f_PASSWORD_KEY := "&password="
    }
    jinit_DbConnectionInfo_0() {
        this.jinit_JObject_0()
        this.initFields_DbConnectionInfo()
        return this
    }
    updateUrl_0() {
        this.updateHost_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.getHost_0())
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(this.getUserNameKey_0())
        l_stringBuffer.append_1(this.getUserName_0())
        l_stringBuffer.append_1(this.getPasswordKey_0())
        l_stringBuffer.append_1(this.getPassword_0())
        this.f_url := l_stringBuffer.toString_0()
    }
    getUrl_0() {
        return this.f_url
    }
    getJdbcDriver_0() {
        return this.f_jdbcDriver
    }
    getName_0() {
        return this.f_name
    }
    getUserName_0() {
        return this.f_userName
    }
    getPassword_0() {
        return this.f_password
    }
    updateHost_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.getSchema_0())
        l_stringBuffer.append_1(this.f_SCHEMA_SEP)
        l_stringBuffer.append_1(this.getServer_0())
        if (((this.getPort_0() != JNull) && (this.getPort_0().length_0() > 1))) {
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_COLON)
            l_stringBuffer.append_1(this.getPort_0())
        }
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_host := l_stringBuffer.toString_0()
    }
    getHost_0() {
        return this.f_host
    }
    getSchema_0() {
        return this.f_schema
    }
    getServer_0() {
        return this.f_server
    }
    getPort_0() {
        return this.f_port
    }
    setJdbcDriver_1(l_value) {
        this.f_jdbcDriver := l_value
    }
    setName_1(l_value) {
        this.f_name := l_value
        this.updateUrl_0()
    }
    setUserName_1(l_value) {
        this.f_userName := l_value
        this.updateUrl_0()
    }
    setPassword_1(l_value) {
        this.f_password := l_value
        this.updateUrl_0()
    }
    setSchema_1(l_value) {
        this.f_schema := l_value
        this.updateUrl_0()
    }
    setServer_1(l_value) {
        this.f_server := l_value
        this.updateUrl_0()
    }
    setPort_1(l_value) {
        this.f_port := l_value
        this.updateUrl_0()
    }
    getUserNameKey_0() {
        return this.f_USER_NAME_KEY
    }
    getPasswordKey_0() {
        return this.f_PASSWORD_KEY
    }
}


