; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.env

class RuntimeEnvironmentVariables extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_RuntimeEnvironmentVariables() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_RuntimeEnvironmentVariables_0() {
        this.jinit_JObject_0()
        this.initFields_RuntimeEnvironmentVariables()
        return this
    }
    getTest1_0() {
        return System.getProperty_1("java.java.home")
    }
    getVariable_1(l_var) {
        l_environmentVariables := this.get_0()
        return l_environmentVariables.getProperty_1(l_var)
    }
    get_0() {
        try {
            l_process := JNull
            l_environmentVariables := Properties().jinit_Properties_0()
            l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
            l_osName := l_operatingSystemInterface.getName_0()
            l_linuxCommand := "env"
            l_windowsCommand := "cmd.exe /c set"
            l_solarisCommand := l_linuxCommand
            l_operatingSystems := OperatingSystems.getInstance_0()
            if ((l_osName.compareTo_1(l_operatingSystems.f_LINUX) == 0)) {
                l_process := Runtime.getRuntime_0().exec_1(l_linuxCommand)
            } else if ((l_osName.indexOf_1(l_operatingSystems.f_WINDOWS) >= 0)) {
                l_process := Runtime.getRuntime_0().exec_1(l_windowsCommand)
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_SOLARIS) == 0)) {
                l_process := Runtime.getRuntime_0().exec_1(l_solarisCommand)
            } else {
                throw JR.throwable(Exception().jinit_Exception_0())
            }
            l_processInputStreamReader := InputStreamReader().jinit_InputStreamReader_1(l_process.getInputStream_0())
            l_bufferedReader := BufferedReader().jinit_BufferedReader_1(l_processInputStreamReader)
            l_keyValuePair := JNull
            while ((((l_keyValuePair := l_bufferedReader.readLine_0())) != JNull)) {
                l_index := l_keyValuePair.indexOf_1(JR.charString(61))
                l_key := l_keyValuePair.substring_2(0, l_index)
                l_value := l_keyValuePair.substring_1(JR.i32(l_index + 1))
                l_environmentVariables.put_2(l_key, l_value)
            }
            return l_environmentVariables
        } catch Any as jcaughtN69624e {
            jcaughtN69624 := JR.caught(jcaughtN69624e)
            if (JR.instanceOf(jcaughtN69624, "Exception")) {
                l_e := jcaughtN69624
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "get()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69624
            }
        }
    }
    getTempDir_0() {
        try {
            return System.getProperty_1("java.io.tmpdir")
        } catch Any as jcaughtN70884e {
            jcaughtN70884 := JR.caught(jcaughtN70884e)
            if (JR.instanceOf(jcaughtN70884, "Exception")) {
                l_e := jcaughtN70884
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getTempDir()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70884
            }
        }
    }
    getLibraryPath_0() {
        try {
            return System.getProperty_1("java.library.path")
        } catch Any as jcaughtN71122e {
            jcaughtN71122 := JR.caught(jcaughtN71122e)
            if (JR.instanceOf(jcaughtN71122, "Exception")) {
                l_e := jcaughtN71122
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getLibraryPath()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71122
            }
        }
    }
    getClassPath_0() {
        try {
            return System.getProperty_1("java.class.path")
        } catch Any as jcaughtN71360e {
            jcaughtN71360 := JR.caught(jcaughtN71360e)
            if (JR.instanceOf(jcaughtN71360, "Exception")) {
                l_e := jcaughtN71360
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getClassPath()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71360
            }
        }
    }
    updateLibraryPath_1(l_libPath) {
        try {
            l_existingPath := this.getLibraryPath_0()
            System.setProperty_2("java.library.path", ((l_libPath . ":") . l_existingPath))
        } catch Any as jcaughtN71598e {
            jcaughtN71598 := JR.caught(jcaughtN71598e)
            if (JR.instanceOf(jcaughtN71598, "Exception")) {
                l_e := jcaughtN71598
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateLibraryPath()", l_e)
            }
            } else {
                throw jcaughtN71598
            }
        }
    }
    getUserHome_0() {
        try {
            return System.getProperty_1("user.home")
        } catch Any as jcaughtN71917e {
            jcaughtN71917 := JR.caught(jcaughtN71917e)
            if (JR.instanceOf(jcaughtN71917, "Exception")) {
                l_e := jcaughtN71917
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getUserHome()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71917
            }
        }
    }
    getUserDir_0() {
        try {
            return System.getProperty_1("user.dir")
        } catch Any as jcaughtN72155e {
            jcaughtN72155 := JR.caught(jcaughtN72155e)
            if (JR.instanceOf(jcaughtN72155, "Exception")) {
                l_e := jcaughtN72155
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getUserDir()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72155
            }
        }
    }
    set_0() {
        try {
        } catch Any as jcaughtN72393e {
            jcaughtN72393 := JR.caught(jcaughtN72393e)
            if (JR.instanceOf(jcaughtN72393, "Exception")) {
                l_e := jcaughtN72393
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "get()", l_e)
            }
            } else {
                throw jcaughtN72393
            }
        }
    }
    setVariable_2(l_var, l_val) {
        try {
            l_process := JNull
            l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
            l_operatingSystems := OperatingSystems.getInstance_0()
            l_osName := l_operatingSystemInterface.getName_0()
            l_windowsCommand := ((("cmd.exe /c set" . l_var) . "=") . l_val)
            if ((l_osName.compareTo_1(l_operatingSystems.f_LINUX) == 0)) {
                throw JR.throwable(Exception().jinit_Exception_0())
            } else if ((l_osName.indexOf_1(l_operatingSystems.f_WINDOWS) >= 0)) {
                l_process := Runtime.getRuntime_0().exec_1(l_windowsCommand)
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_SOLARIS) == 0)) {
                throw JR.throwable(Exception().jinit_Exception_0())
            } else {
                throw JR.throwable(Exception().jinit_Exception_0())
            }
        } catch Any as jcaughtN72589e {
            jcaughtN72589 := JR.caught(jcaughtN72589e)
            if (JR.instanceOf(jcaughtN72589, "Exception")) {
                l_e := jcaughtN72589
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setVariable()", l_e)
            }
            } else {
                throw jcaughtN72589
            }
        }
    }
}


