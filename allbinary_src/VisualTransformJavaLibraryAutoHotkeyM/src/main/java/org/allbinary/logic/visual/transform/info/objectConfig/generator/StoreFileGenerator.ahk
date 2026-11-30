; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig.generator

class StoreFileGenerator extends TransformInfoObjectConfigGenerator {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_output := JNull
    f_fileAbPath := JNull
    f_file := JNull

    initFields_StoreFileGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_StoreFileGenerator_1(l_transformInfoInterface) {
        this.jinit_TransformInfoObjectConfigGenerator_0()
        this.initFields_StoreFileGenerator()
        l_httpTransformInfoInterface := l_transformInfoInterface
        l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        l_stringBuffer.append_1(l_weblisketSession.getStoreName_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_abPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_fileName := l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(InputOutputTypeData.getInstance_0().f_FILE)
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_fileName)) {
            l_transformInfoHttpStoreInterface := l_transformInfoInterface
            l_fileName := l_transformInfoInterface.getName_0().substring_1(JR.i32(l_transformInfoHttpStoreInterface.getStoreName_0().length_0() + 1))
            l_outputMappingHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_outputMappingHashMap.put_2(TransformInfosData.getInstance_0().f_PREVIEW, "Preview")
            l_outputMappingHashMap.put_2(TransformInfosData.getInstance_0().f_SMALL_PREVIEW, "SmallPreview")
            l_outputMappingHashMap.put_2(CommonSeps.getInstance_0().f_SPACE, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_replace := Replace().jinit_Replace_1(l_outputMappingHashMap)
            l_fileName := l_replace.all_1(l_fileName)
        }
        if (l_stringValidationUtil.isEmpty_1(l_fileName)) {
            throw JR.throwable(Exception().jinit_Exception_1("TransformInfoObjectConfigGenerator FileName Not Specified"))
        }
        l_tempOutput := l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(InputOutputTypeData.getInstance_0().f_NAME)
        if (l_stringValidationUtil.isEmpty_1(l_tempOutput)) {
            l_tempOutput := InputOutputTypeData.getInstance_0().f_DEFAULT
        }
        this.f_output := l_tempOutput
        if (l_stringValidationUtil.isEmpty_1(this.f_output)) {
            throw JR.throwable(Exception().jinit_Exception_1("TransformInfoObjectConfigGenerator Output=extension Not Specified"))
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_fileName)
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
        l_stringBuffer.append_1(this.f_output)
        l_abPath := AbPath().jinit_AbPath_2(l_abPath.toString_0(), l_stringBuffer.toString_0())
        this.f_fileAbPath := l_abPath
        this.f_file := AbFile.createAbFileFromAbPath_1(this.f_fileAbPath)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("File: " . this.f_fileAbPath.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    process_1(l_input) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3("Processing", this, this.f_commonStrings.f_PROCESS)
        }
        if ((!this.f_file.exists_0())) {
            this.f_file.createNewFile_0()
        }
        if (this.f_file.exists_0()) {
            l_inputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_input.getBytes_0())
            FileUtil.getInstance_0().write_2(l_inputStream, this.f_file)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("Could Not Create: " . this.f_fileAbPath.toString_0())))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3("Processed", this, this.f_commonStrings.f_PROCESS)
        }
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
}


