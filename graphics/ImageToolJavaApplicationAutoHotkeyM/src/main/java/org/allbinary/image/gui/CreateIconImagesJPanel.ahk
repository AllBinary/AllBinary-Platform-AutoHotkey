; Generated Code Do Not Modify
; package org.allbinary.image.gui

class CreateIconImagesJPanel extends JPanel {
    static jinterfaces := " ImageProcessorInputCompositeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageProcessorInput := JNull
    f_aboveJButton := JNull

    initFields_CreateIconImagesJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CreateIconImagesJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_CreateIconImagesJPanel()
        this.initComponents_0()
        this.f_imageProcessorInput := l_imageProcessorInput
        l_numberStringArray := JR.newArray(101, JNull)
        l_numberStringArray[1] := JInteger.toString_1(JR.i32(-(1)))
        l_index := 1
        jforN72985 := true
        while ((jforN72985 ? (jforN72985 := false, true) : (l_index++, true)) && ((l_index < 100))) {
            l_numberStringArray[l_index + 1] := JInteger.toString_1(l_index)
        }
        l_araster := this.f_imageProcessorInput.getBufferedImageArray_0()[1].getAlphaRaster_0()
        if ((l_araster == JNull)) {
            System.f_out.println_1("there is no Alpha channel!!!!!!!!!")
        } else {
            System.f_out.println_1("Alpha channel found !")
        }
        return this
    }
    process_0() {
        CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(this).start_0()
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
    }
    initComponents_0() {
        this.f_aboveJButton := JButton().jinit_JButton_0()
        this.f_aboveJButton.setText_1("Process")
        this.f_aboveJButton.addActionListener_1(CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(this))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_aboveJButton).addGap_3(0, 335, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_aboveJButton).addContainerGap_2(286, Short.f_MAX_VALUE)))
    }
    aboveJButtonActionPerformed_1(l_evt) {
        this.process_0()
    }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 extends JThread {
    f_jouter := JNull

    initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1() {
    }
        jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_imageUtil := ImageUtil.getInstance_0()
                l_stringMaker := StringMaker().jinit_StringMaker_0()
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_files := l_imageProcessorInput.getFiles_0()
                l_iconWidthList := BasicArrayListD().jinit_BasicArrayListD_0()
                l_iconHeightList := BasicArrayListD().jinit_BasicArrayListD_0()
                l_iconWidthList.add_1(864)
                l_iconHeightList.add_1(864)
                l_ANDROID := "android-icon-"
                l_IOS := "ios-icon-"
                l_size := l_iconWidthList.size_0()
                l_width := 0
                l_height := 0
                l_index2 := 0
                jforN74828 := true
                while ((jforN74828 ? (jforN74828 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
                    l_width := (l_iconWidthList.get_1(l_index2)).intValue_0()
                    l_height := (l_iconHeightList.get_1(l_index2)).intValue_0()
                    l_generatedBufferedImageArray := l_imageUtil.createBufferedImage3_4(l_imageProcessorInput.getBufferedImageArray_0(), l_width, l_height, true)
                    l_imagePersistanceUtil := ImagePersistanceUtil.getInstance_0()
                    l_index := 0
                    jforN75109 := true
                    while ((jforN75109 ? (jforN75109 := false, true) : (l_index++, true)) && ((l_index < l_generatedBufferedImageArray.Length))) {
                        l_filePath := l_files[l_index + 1].getAbsolutePath_0()
                        l_endIndex := l_filePath.lastIndexOf_1(JR.charString(92))
                        l_path := l_filePath.substring_2(0, JR.i32(l_endIndex + 1))
                        l_stringMaker.delete_2(0, l_stringMaker.length_0())
                        l_stringMaker.append_1(l_path).append_1(l_ANDROID).appendint_1(l_width).append_1(CanvasStrings.getInstance_0().f__PNG)
                        l_newFilePath := l_stringMaker.toString_0()
                        l_imagePersistanceUtil.saveWithBatik_2(AbFile.createAbFile_1(l_newFilePath), l_generatedBufferedImageArray[l_index + 1])
                        l_stringMaker.delete_2(0, l_stringMaker.length_0())
                        l_stringMaker.append_1(l_path).append_1(l_IOS).appendint_1(l_width).append_1(CanvasStrings.getInstance_0().f__PNG)
                        l_newFilePath := l_stringMaker.toString_0()
                        l_imagePersistanceUtil.saveWithBatik_2(AbFile.createAbFile_1(l_newFilePath), l_generatedBufferedImageArray[l_index + 1])
                    }
                }
                this.f_jouter.getParent_0().repaint_0()
            } catch Any as jcaughtN74291e {
                jcaughtN74291 := JR.caught(jcaughtN74291e)
                if (JR.instanceOf(jcaughtN74291, "Exception")) {
                    l_e := jcaughtN74291
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN74291
                }
            }
        }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1() {
    }
        jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.aboveJButtonActionPerformed_1(l_evt)
        }
}


