; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class Cpu extends JObject {
    static jinterfaces := " CpuInterface HardwareComponentInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_CPUFILE := JNull
    f_cpuHashMap := JNull

    initFields_Cpu() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_CPUFILE := "/proc/cpuinfo"
    }
    jinit_Cpu_1(l_filePath) {
        this.jinit_JObject_0()
        this.initFields_Cpu()
        this.init_1(l_filePath)
        return this
    }
    jinit_Cpu_0() {
        this.jinit_JObject_0()
        this.initFields_Cpu()
        this.init_1(this.f_CPUFILE)
        return this
    }
    init_1(l_filePath) {
        l_lineNumberReader := JNull
        try {
            this.init_2(l_lineNumberReader, l_filePath)
        } catch Any as jcaughtN89126e {
            jcaughtN89126 := JR.caught(jcaughtN89126e)
            if (JR.instanceOf(jcaughtN89126, "Exception")) {
                l_e := jcaughtN89126
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1("Cpu Data: ").append_1(this.toString_0()).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN89126
            }
        }
    }
    init_2(l_lineNumberReader, l_filePath) {
        try {
            l_fileReader := FileReader().jinit_FileReader_1(l_filePath)
            l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(l_fileReader)
            this.f_cpuHashMap := StdUtil.getInstance_0().createHashMap_0()
            if ((l_lineNumberReader == JNull)) {
                l_fileVector := SubDirectory.getInstance_0().search_2(l_filePath, AbFile.createAbFile_1(FilePathData.getInstance_0().f_PATH_START))
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Cpu File BasicArrayList Size: ").appendint_1(l_fileVector.size_0()).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
                }
                if ((!l_fileVector.isEmpty_0())) {
                    l_file := l_fileVector.get_1(0)
                    l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(FileReader().jinit_FileReader_1(l_file.getPath_0()))
                }
            }
            if ((l_lineNumberReader != JNull)) {
                l_nextLine := l_lineNumberReader.readLine_0()
                while ((l_nextLine != JNull)) {
                    l_index := l_nextLine.indexOf_1(JR.charString(58))
                    if ((l_index >= 0)) {
                        l_key := l_nextLine.substring_2(0, l_index)
                        l_valueIndex := JR.i32(l_index + 1)
                        l_value := l_nextLine.substring_2(l_valueIndex, l_nextLine.length_0())
                        if ((l_key.indexOf_1(CpuInfo.f_PROCESSOR.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_PROCESSOR, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_VENDORID.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_VENDORID, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_CPUFAMILY.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_CPUFAMILY, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_MODEL.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_MODEL, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_MODELNAME.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_MODELNAME, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_STEPPING.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_STEPPING, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_CPUMHZ.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_CPUMHZ, l_value)
                        }
                        if ((l_key.indexOf_1(CpuInfo.f_CACHESIZE.toString_0()) >= 0)) {
                            this.f_cpuHashMap.put_2(CpuInfo.f_CACHESIZE, l_value)
                        }
                    }
                    l_nextLine := l_lineNumberReader.readLine_0()
                }
            }
        } finally {
            if ((l_lineNumberReader != JNull)) {
                l_lineNumberReader.close_0()
            }
        }
    }
    getProcessor_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_PROCESSOR)
    }
    getVendorId_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_VENDORID)
    }
    getCpuFamily_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_CPUFAMILY)
    }
    getModel_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_MODEL)
    }
    getModelName_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_MODELNAME)
    }
    getStepping_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_STEPPING)
    }
    getCpuSpeed_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_CPUMHZ)
    }
    getCacheSize_0() {
        return this.f_cpuHashMap.get_1(CpuInfo.f_CACHESIZE)
    }
    compareTo_1_CpuInterface(l_cpuInterface) {
        return true
    }
    compareTo_1_HardwareComponentInterface(l_componentInterface) {
        return true
    }
    toString_0() {
        l_commonLabels := CommonLabels.getInstance_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_stringMaker.append_1(CpuInfo.f_PROCESSOR.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getProcessor_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_VENDORID.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getVendorId_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_CPUFAMILY.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getCpuFamily_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_MODEL.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getModel_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_MODELNAME.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getModelName_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_STEPPING.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getStepping_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_CPUMHZ.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getCpuSpeed_0())
        l_stringMaker.append_1(l_commonSeps.f_NEW_LINE)
        l_stringMaker.append_1(CpuInfo.f_CACHESIZE.toString_0()).append_1(l_commonLabels.f_COLON_SEP).append_1(this.getCacheSize_0())
        return l_stringMaker.toString_0()
    }
    compareTo_1(a1) {
        if (JR.isA(a1, "CpuInterface"))
            return this.compareTo_1_CpuInterface(a1)
        if (JR.isA(a1, "HardwareComponentInterface"))
            return this.compareTo_1_HardwareComponentInterface(a1)
        return this.compareTo_1_CpuInterface(a1)
    }
}


