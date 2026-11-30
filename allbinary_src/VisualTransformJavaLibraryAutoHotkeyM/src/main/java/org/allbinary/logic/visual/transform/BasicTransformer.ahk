; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class BasicTransformer extends AbTransformer {
    f_logUtil := JNull
    f_streamUtil := JNull
    f_abeClientInformation := JNull

    initFields_BasicTransformer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_streamUtil := StreamUtil.getInstance_0()
    }
    jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_AbTransformer_1(l_transformInfoInterface)
        this.initFields_BasicTransformer()
        this.f_abeClientInformation := l_abeClientInformation
        this.setTemplateAsInputStream_0()
        return this
    }
    setEncryptedTemplateFileAsInputStream_1(l_file) {
        l_outputStream := JNull
        l_inputStream := JNull
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_inputStream := AbFileInputStream.createFromAbFile_1(l_file)
            l_outputStream := this.f_streamUtil.get_3(l_inputStream, l_outputStream, JR.newArray(16384, 0))
            l_abCrypt := AbCrypt().jinit_AbCrypt_2(KeySpecFactory.f_DESEDE, AbKeys.getInstance_0().getKey_2(this.f_abeClientInformation, l_file.getAbsolutePath_0()))
            l_decrypted := l_abCrypt.decrypt_1(l_outputStream.toByteArray_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Decrypted Template: `n" . JR.str(JString.newString_1(l_decrypted))), this, "setEncryptedTemplateFileAsInputStream(file)")
            }
            this.setInputStream_1(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_decrypted))
            this.setURIResolver_1(BasicUriResolver().jinit_BasicUriResolver_1(TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION))
        } catch Any as jcaughtN73433e {
            jcaughtN73433 := JR.caught(jcaughtN73433e)
            if (JR.instanceOf(jcaughtN73433, "Exception")) {
                l_e := jcaughtN73433
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failed to get Encrypted File: ")
                l_stringBuffer.append_1(l_file.getPath_0())
                l_stringBuffer.append_1(" `nName:")
                l_stringBuffer.append_1(l_file.getName_0())
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "setEncryptedTemplateFileAsInputStream()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73433
            }
        } finally {
            this.f_streamUtil.close_1(l_outputStream)
            this.f_streamUtil.close_1(l_inputStream)
        }
    }
    setEncryptedTemplateAsInputStream_0() {
        l_outputStream := JNull
        l_inputStream := JNull
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_inputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(this.getTransformInfoInterface_0().getTemplate_0().getBytes_0())
            l_outputStream := this.f_streamUtil.get_3(l_inputStream, l_outputStream, JR.newArray(16384, 0))
            l_abCrypt := AbCrypt().jinit_AbCrypt_2(KeySpecFactory.f_DESEDE, AbKeys.getInstance_0().getKey_2(this.f_abeClientInformation, this.getTransformInfoInterface_0().getName_0()))
            l_decrypted := l_abCrypt.decrypt_1(l_outputStream.toByteArray_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Decrypted Template: `n" . l_decrypted.toString_0()), this, "setEncryptedTemplateAsInputStream()")
            }
            this.setInputStream_1(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_decrypted))
            this.setURIResolver_1(BasicUriResolver().jinit_BasicUriResolver_1(TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION))
        } catch Any as jcaughtN74577e {
            jcaughtN74577 := JR.caught(jcaughtN74577e)
            if (JR.instanceOf(jcaughtN74577, "Exception")) {
                l_e := jcaughtN74577
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(("Failed to set with template: " . JR.str(this.getTransformInfoInterface_0().getTemplateFilePath_0())), this, "setEncryptedTemplateFileAsInputStream()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74577
            }
        } finally {
            this.f_streamUtil.close_1(l_outputStream)
            this.f_streamUtil.close_1(l_inputStream)
        }
    }
    setTemplateAsInputStream_0() {
        l_inputStream := JNull
        l_outputStream := JNull
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()")
            }
            l_transformInfoTemplateData := TransformInfoTemplateData.getInstance_0()
            l_pathUtil := PathUtil.getInstance_0()
            if ((this.getTransformInfoInterface_0().getTemplateFilePath_0() != JNull)) {
                l_extension := l_pathUtil.getExtensionWithAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0())
                l_filePath := l_pathUtil.getWithoutExtensionWithAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0())
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                    this.f_logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()")
                }
                if ((l_extension.compareTo_1(l_transformInfoTemplateData.f_UNCRYPTED_EXTENSION) == 0)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(l_filePath)
                    l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
                    l_stringBuffer.append_1(l_transformInfoTemplateData.f_ENCRYPTED_EXTENSION)
                    l_encFile := AbFile.createAbFile_1(l_stringBuffer.toString_0())
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                        this.f_logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()")
                    }
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Encrypted Template File isFile=")
                        l_stringBuffer.appendboolean_1(l_encFile.isFile_0())
                        l_stringBuffer.append_1("`nEncTemplateFilePath: ")
                        l_stringBuffer.append_1(l_encFile.getPath_0())
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "setTemplateAsInputStream()")
                    }
                    if (l_encFile.isFile_0()) {
                        this.setEncryptedTemplateFileAsInputStream_1(l_encFile)
                        return
                    } else {
                        l_file := AbFile.createAbFileFromAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0())
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                            this.f_logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()")
                        }
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                            this.f_logUtil.putF_3(("Template File isFile=" . JR.boolString(l_file.isFile_0())), this, "setTemplateAsInputStream()")
                        }
                        if (l_file.isFile_0()) {
                            l_inputStream := AbFileInputStream.createFromAbFile_1(l_file)
                            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
                            l_outputStream := this.f_streamUtil.get_3(l_inputStream, l_outputStream, JR.newArray(16384, 0))
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                                this.f_logUtil.putF_3(("Template: " . l_outputStream.toString_0()), this, "getTemplateAsInputStream()")
                            }
                            this.setInputStream_1(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_outputStream.toByteArray_0()))
                            this.setURIResolver_1(BasicUriResolver().jinit_BasicUriResolver_1(l_transformInfoTemplateData.f_UNCRYPTED_EXTENSION))
                            return
                        }
                    }
                } else if ((l_extension.compareTo_1(l_transformInfoTemplateData.f_ENCRYPTED_EXTENSION) == 0)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(l_filePath)
                    l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
                    l_stringBuffer.append_1(l_transformInfoTemplateData.f_ENCRYPTED_EXTENSION)
                    l_file := AbFile.createAbFile_1(l_stringBuffer.toString_0())
                    if (l_file.isFile_0()) {
                        this.setEncryptedTemplateFileAsInputStream_1(l_file)
                    }
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("View Template File Type Is Not Recognized: " . JR.str(this.getTransformInfoInterface_0().getTemplateFilePath_0()))))
                }
            } else {
                this.setEncryptedTemplateAsInputStream_0()
            }
        } catch Any as jcaughtN75542e {
            jcaughtN75542 := JR.caught(jcaughtN75542e)
            if (JR.instanceOf(jcaughtN75542, "Exception")) {
                l_e := jcaughtN75542
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4("Failed to get Template Data", this, "setTemplateAsInputStream()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75542
            }
        } finally {
            this.f_streamUtil.close_1(l_outputStream)
            this.f_streamUtil.close_1(l_inputStream)
        }
        throw JR.throwable(Exception().jinit_Exception_1("Error setTemplateAsInputStream()"))
    }
}


