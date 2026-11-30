; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.osgi

class InputAutomationNewBundleRunnable extends JObject {
    static jinterfaces := " RunnableInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputAutomationBundleActivator := JNull
    f_running := false
    f_fileBasicArrayList := JNull
    static f_FILE := "file:"
    static f_JAR_DIR_PROP := "org.knopflerfish.gosg.jars"
    static f_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH := "ia/auto"
    static f_MODULES_START_LEVEL := 8

    initFields_InputAutomationNewBundleRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationNewBundleRunnable_1(l_inputAutomationBundleActivator) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationNewBundleRunnable()
        this.f_inputAutomationBundleActivator := l_inputAutomationBundleActivator
        this.f_fileBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    setThread_1(l_thread) {
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    updateModules_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "updateModules")
        l_list := this.findNewModules_0()
        l_size := l_list.size_0()
        l_bundle := JNull
        l_index := 0
        jforN73655 := true
        while ((jforN73655 ? (jforN73655 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bundle := this.install_1(l_list.get_1(l_index))
            if ((l_bundle != JNull)) {
                l_bundle.start_1(InputAutomationNewBundleRunnable.f_MODULES_START_LEVEL)
            }
        }
    }
    getAllJarSymbolicNameHashMap_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getAllJarSymbolicNameHashMap")
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_jarFileBasicArrayList := this.getJarModuleFileBasicArrayList_0()
        this.f_logUtil.putF_3(("Jar Module Files: " . JR.str(l_jarFileBasicArrayList)), this, "getAllJarSymbolicNameHashMap")
        l_size := l_jarFileBasicArrayList.size_0()
        l_file := JNull
        l_index := 0
        jforN74184 := true
        while ((jforN74184 ? (jforN74184 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_file := l_jarFileBasicArrayList.get_1(l_index)
            if ((!l_file.isDirectory_0())) {
                l_fileInputStream := FileInputStream().jinit_FileInputStream_1(l_file)
                l_jarInputStream := JarInputStream().jinit_JarInputStream_1(l_fileInputStream)
                l_manifest := l_jarInputStream.getManifest_0()
                if ((l_manifest == JNull)) {
                } else {
                    l_symbolicName := l_manifest.getMainAttributes_0().getValue_1(Constants.f_BUNDLE_SYMBOLICNAME)
                    if ((l_symbolicName != JNull)) {
                        l_hashMap.put_2(l_symbolicName, URL().jinit_URL_1((InputAutomationNewBundleRunnable.f_FILE . l_file.getAbsolutePath_0())))
                    }
                }
            }
        }
        return l_hashMap
    }
    getJarModuleFileBasicArrayList_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getJarModuleFileBasicArrayList")
        l_baseJarPath := System.getProperty_1(InputAutomationNewBundleRunnable.f_JAR_DIR_PROP)
        if (l_baseJarPath.startsWith_1(InputAutomationNewBundleRunnable.f_FILE)) {
            l_baseJarPath := l_baseJarPath.substring_1(InputAutomationNewBundleRunnable.f_FILE.length_0())
        }
        l_jarFileFilter := BasicFileFilterUtil.getInstance_1(".jar")
        l_path := (l_baseJarPath . InputAutomationNewBundleRunnable.f_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
        this.f_logUtil.putF_3(("Path: " . l_path), this, "getJarModuleFileBasicArrayList")
        l_file := JFile().jinit_JFile_1(l_path)
        this.f_logUtil.putF_3(((("File: " . l_file.getAbsolutePath_0()) . " isDirectory: ") . JR.boolString(l_file.isDirectory_0())), this, "getJarModuleFileBasicArrayList")
        return SubDirectory.getInstance_0().search_2(l_jarFileFilter, FileWrapperUtil.wrapFile_1(l_file))
    }
    getInstalledJarSymbolicNameBasicArrayList_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstalledJarSymbolicNameBasicArrayList")
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_bundleContext := InputAutomationBundleActivator.getBundleContext_0()
        l_bundleArray := l_bundleContext.getBundles_0()
        if ((l_bundleArray != JNull)) {
            this.f_logUtil.putF_3(("bundleArray: " . JR.str(l_bundleArray.Length)), this, "getInputAutomationModuleServices")
            l_index := 0
            jforN75634 := true
            while ((jforN75634 ? (jforN75634 := false, true) : (l_index++, true)) && ((l_index < l_bundleArray.Length))) {
                l_bundle := l_bundleArray[l_index + 1]
                l_vector.add_1(l_bundle.getSymbolicName_0())
            }
        }
        return l_vector
    }
    isInstalled_1(l_symbolicName) {
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_symbolicName), this, "isInstalled")
        l_list := this.getInstalledJarSymbolicNameBasicArrayList_0()
        l_size := l_list.size_0()
        l_nextSymbolicName := JNull
        l_index := 0
        jforN76047 := true
        while ((jforN76047 ? (jforN76047 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextSymbolicName := l_list.get_1(l_index)
            if ((l_nextSymbolicName.compareTo_1(l_symbolicName) == 0)) {
                return true
            }
        }
        return false
    }
    findNewModules_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "findNewModules")
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_hashMap := this.getAllJarSymbolicNameHashMap_0()
        this.f_logUtil.putF_3(("All: " . JR.str(l_hashMap)), this, "findNewModules")
        l_set := l_hashMap.keySet_0()
        l_symbolicNameArray := l_set.toArray_0()
        l_size := l_symbolicNameArray.Length
        l_index := 0
        jforN76621 := true
        while ((jforN76621 ? (jforN76621 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_symbolicName := l_symbolicNameArray[l_index + 1]
            if ((!this.isInstalled_1(l_symbolicName))) {
                l_vector.add_1(l_hashMap.get_1(l_symbolicName))
            }
        }
        return l_vector
    }
    install_1(l_url) {
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . JR.str(l_url)), this, "install")
        l_bundleContext := InputAutomationBundleActivator.getBundleContext_0()
        return l_bundleContext.installBundle_1(l_url.toString_0())
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            while (this.isRunning_0()) {
                l_timeHelper.setStartTimeTNT_0()
                this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
                this.updateModules_0()
                break
            }
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN77110e {
            jcaughtN77110 := JR.caught(jcaughtN77110e)
            if (JR.instanceOf(jcaughtN77110, "Exception")) {
                l_e := jcaughtN77110
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN77110
            }
        }
    }
}


