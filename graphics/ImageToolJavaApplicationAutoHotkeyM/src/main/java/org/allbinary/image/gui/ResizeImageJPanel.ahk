; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ResizeImageJPanel extends JPanel {
    static jinterfaces := " ImageProcessorInputCompositeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageProcessorInput := JNull
    f_aboveJButton := JNull
    f_adjustFor16AboveJButton := JNull
    f_adjustFor16BelowJButton := JNull
    f_floatPercentJTextField := JNull
    f_jComboBox1 := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jTextField1 := JNull
    f_jTextField2 := JNull
    f_updateJButton := JNull

    initFields_ResizeImageJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ResizeImageJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_ResizeImageJPanel()
        this.initComponents_0()
        this.f_imageProcessorInput := l_imageProcessorInput
        l_numberStringArray := JR.newArray(101, JNull)
        l_numberStringArray[1] := JInteger.toString_1(JR.i32(-(1)))
        l_index := 1
        jforN72801 := true
        while ((jforN72801 ? (jforN72801 := false, true) : (l_index++, true)) && ((l_index < 100))) {
            l_numberStringArray[l_index + 1] := JInteger.toString_1(l_index)
        }
        this.f_jComboBox1.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(l_numberStringArray))
        l_araster := this.f_imageProcessorInput.getBufferedImageArray_0()[1].getAlphaRaster_0()
        if ((l_araster == JNull)) {
            System.f_out.println_1("there is no Alpha channel!!!!!!!!!")
        } else {
            System.f_out.println_1("Alpha channel found !")
        }
        return this
    }
    process_0() {
        ResizeImageJPanel_ResizeImageJPanel_Anon_process_1().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1(this).start_0()
    }
    update_0() {
        ResizeImageJPanel_ResizeImageJPanel_Anon_update_1().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1(this).start_0()
    }
    updateFor16Above_0() {
        ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1(this).start_0()
    }
    updateFor16Below_0() {
        ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1(this).start_0()
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
    }
    initComponents_0() {
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_jComboBox1 := JComboBox().jinit_JComboBox_0()
        this.f_aboveJButton := JButton().jinit_JButton_0()
        this.f_jTextField1 := JTextField().jinit_JTextField_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_jTextField2 := JTextField().jinit_JTextField_0()
        this.f_updateJButton := JButton().jinit_JButton_0()
        this.f_floatPercentJTextField := JTextField().jinit_JTextField_0()
        this.f_adjustFor16AboveJButton := JButton().jinit_JButton_0()
        this.f_adjustFor16BelowJButton := JButton().jinit_JButton_0()
        this.f_jLabel1.setText_1("Percent:")
        this.f_jComboBox1.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["Item 1", "Item 2", "Item 3", "Item 4"]))
        this.f_aboveJButton.setText_1("Process")
        this.f_aboveJButton.addActionListener_1(ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1(this))
        this.f_jLabel2.setText_1("Width:")
        this.f_jLabel3.setText_1("Height:")
        this.f_updateJButton.setText_1("Update")
        this.f_updateJButton.addActionListener_1(ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1(this))
        this.f_floatPercentJTextField.setText_1("-1.000000")
        this.f_floatPercentJTextField.setMinimumSize_1(Dimension().jinit_Dimension_2(120, 22))
        this.f_adjustFor16AboveJButton.setText_1("Adjust for 16 Above")
        this.f_adjustFor16AboveJButton.addActionListener_1(ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1(this))
        this.f_adjustFor16BelowJButton.setText_1("Adjust for 16 Below")
        this.f_adjustFor16BelowJButton.addActionListener_1(ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1(this))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jLabel1).addComponent_1(this.f_jLabel2).addComponent_1(this.f_jLabel3)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addComponent_4(this.f_jComboBox1, 0, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_1(this.f_jTextField1).addComponent_1(this.f_jTextField2)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_UNRELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_floatPercentJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_adjustFor16AboveJButton).addComponent_1(this.f_adjustFor16BelowJButton)).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_updateJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_aboveJButton).addGap_3(0, 250, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_4(this.f_jComboBox1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_floatPercentJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_jTextField1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel2).addComponent_1(this.f_adjustFor16AboveJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel3).addComponent_4(this.f_jTextField2, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_adjustFor16BelowJButton)).addGap_3(18, 18, 18).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_aboveJButton).addComponent_1(this.f_updateJButton)).addContainerGap_2(175, Short.f_MAX_VALUE)))
    }
    aboveJButtonActionPerformed_1(l_evt) {
        this.process_0()
    }
    updateJButtonActionPerformed_1(l_evt) {
        this.update_0()
    }
    adjustFor16AboveJButtonActionPerformed_1(l_evt) {
        this.updateFor16Above_0()
    }
    adjustFor16BelowJButtonActionPerformed_1(l_evt) {
        this.updateFor16Below_0()
    }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 extends JThread {
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_imageUtil := ImageUtil.getInstance_0()
                l_percent := JInteger.valueOf_1(this.f_jouter.f_jComboBox1.getSelectedItem_0())
                l_percentAsFloat := JFloat.parseFloat_1(this.f_jouter.f_floatPercentJTextField.getText_0())
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_files := l_imageProcessorInput.getFiles_0()
                l_generatedBufferedImageArray := JNull
                if ((l_percentAsFloat.intValue_0() != JR.i32(-(1)))) {
                    l_generatedBufferedImageArray := l_imageUtil.createBufferedImage2_3(l_imageProcessorInput.getBufferedImageArray_0(), l_percentAsFloat, true)
                } else if ((l_percent.intValue_0() != JR.i32(-(1)))) {
                    l_generatedBufferedImageArray := l_imageUtil.createBufferedImageForResize_3(l_imageProcessorInput.getBufferedImageArray_0(), l_percent, true)
                } else {
                    l_width := JInteger.valueOf_1(this.f_jouter.f_jTextField1.getText_0())
                    l_height := JInteger.valueOf_1(this.f_jouter.f_jTextField2.getText_0())
                    l_generatedBufferedImageArray := l_imageUtil.createBufferedImage3_4(l_imageProcessorInput.getBufferedImageArray_0(), l_width, l_height, true)
                }
                l_araster := l_generatedBufferedImageArray[1].getAlphaRaster_0()
                if ((l_araster == JNull)) {
                    System.f_out.println_1("No Alpha Channel In Result")
                } else {
                    System.f_out.println_1("Found Alpha Channel In Result")
                }
                l_imagePersistanceUtil := ImagePersistanceUtil.getInstance_0()
                l_index := 0
                jforN77970 := true
                while ((jforN77970 ? (jforN77970 := false, true) : (l_index++, true)) && ((l_index < l_generatedBufferedImageArray.Length))) {
                    l_imagePersistanceUtil.saveWithBatik_2(FileWrapperUtil.wrapFile_1(l_files[l_index + 1]), l_generatedBufferedImageArray[l_index + 1])
                }
                this.f_jouter.getParent_0().repaint_0()
            } catch Any as jcaughtN76937e {
                jcaughtN76937 := JR.caught(jcaughtN76937e)
                if (JR.instanceOf(jcaughtN76937, "Exception")) {
                    l_e := jcaughtN76937
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN76937
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 extends JThread {
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_size := l_imageProcessorInput.getBufferedImageArray_0().Length
                l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
                l_bufferedImage := JNull
                l_index := 0
                jforN78658 := true
                while ((jforN78658 ? (jforN78658 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_bufferedImage := l_bufferedImageArray[1]
                    this.f_jouter.f_jTextField1.setText_1(JInteger.toString_1(l_bufferedImage.getWidth_0()))
                    this.f_jouter.f_jTextField2.setText_1(JInteger.toString_1(l_bufferedImage.getHeight_0()))
                }
                this.f_jouter.getParent_0().repaint_0()
            } catch Any as jcaughtN78466e {
                jcaughtN78466 := JR.caught(jcaughtN78466e)
                if (JR.instanceOf(jcaughtN78466, "Exception")) {
                    l_e := jcaughtN78466
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN78466
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 extends JThread {
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_size := l_imageProcessorInput.getBufferedImageArray_0().Length
                l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
                l_bufferedImage := JNull
                l_index := 0
                jforN79417 := true
                while ((jforN79417 ? (jforN79417 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_bufferedImage := l_bufferedImageArray[1]
                    this.f_jouter.f_jTextField1.setText_1(JInteger.toString_1(JR.i32(JR.idiv(l_bufferedImage.getWidth_0(), 16) * 16)))
                    this.f_jouter.f_jTextField2.setText_1(JInteger.toString_1(JR.i32(JR.idiv(l_bufferedImage.getHeight_0(), 16) * 16)))
                }
                this.f_jouter.getParent_0().repaint_0()
            } catch Any as jcaughtN79225e {
                jcaughtN79225 := JR.caught(jcaughtN79225e)
                if (JR.instanceOf(jcaughtN79225, "Exception")) {
                    l_e := jcaughtN79225
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN79225
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 extends JThread {
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_size := l_imageProcessorInput.getBufferedImageArray_0().Length
                l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
                l_bufferedImage := JNull
                l_index := 0
                jforN80212 := true
                while ((jforN80212 ? (jforN80212 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_bufferedImage := l_bufferedImageArray[1]
                    this.f_jouter.f_jTextField1.setText_1(JInteger.toString_1(JR.i32((JR.i32((JR.idiv(l_bufferedImage.getWidth_0(), 16)) + 1)) * 16)))
                    this.f_jouter.f_jTextField2.setText_1(JInteger.toString_1(JR.i32((JR.i32((JR.idiv(l_bufferedImage.getHeight_0(), 16)) + 1)) * 16)))
                }
                this.f_jouter.getParent_0().repaint_0()
            } catch Any as jcaughtN80020e {
                jcaughtN80020 := JR.caught(jcaughtN80020e)
                if (JR.instanceOf(jcaughtN80020, "Exception")) {
                    l_e := jcaughtN80020
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN80020
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.aboveJButtonActionPerformed_1(l_evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.updateJButtonActionPerformed_1(l_evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.adjustFor16AboveJButtonActionPerformed_1(l_evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4() {
    }
        jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.adjustFor16BelowJButtonActionPerformed_1(l_evt)
        }
}


