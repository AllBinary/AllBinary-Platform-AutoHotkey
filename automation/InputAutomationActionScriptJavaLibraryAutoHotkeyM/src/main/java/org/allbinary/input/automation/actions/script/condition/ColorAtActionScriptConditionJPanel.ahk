; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class ColorAtActionScriptConditionJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_colorAtActionScriptConditionInterface := JNull
    f_blueJLabel := JNull
    f_colorAtActionJButton := JNull
    f_colorAtActionJDialog := JNull
    f_colorAtXJTextField := JNull
    f_colorAtYJTextField := JNull
    f_colorRangeJLabel := JNull
    f_greenJLabel := JNull
    f_jLabel1 := JNull
    f_locationJLabel := JNull
    f_maxBlueJTextField := JNull
    f_maxGreenJTextField := JNull
    f_maxJLabel := JNull
    f_maxRedJTextField := JNull
    f_minBlueJTextField := JNull
    f_minGreenJTextField := JNull
    f_minJLabel := JNull
    f_minRedJTextField := JNull
    f_okJButton := JNull
    f_redJLabel := JNull
    f_titleJLabel := JNull
    f_xJLabel := JNull
    f_yJLabel := JNull

    initFields_ColorAtActionScriptConditionJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ColorAtActionScriptConditionJPanel_1(l_colorAtActionScriptConditionInterface) {
        this.jinit_JPanel_0()
        this.initFields_ColorAtActionScriptConditionJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_colorAtActionScriptConditionInterface := l_colorAtActionScriptConditionInterface
        this.set_0()
        return this
    }
    set_0() {
        l_colorRangeInterface := this.f_colorAtActionScriptConditionInterface.getColorRangeInterface_0()
        this.getMinRedJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMinRed_0()))
        this.getMaxRedJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMaxRed_0()))
        this.getMinGreenJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMinGreen_0()))
        this.getMaxGreenJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMaxGreen_0()))
        this.getMinBlueJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMinBlue_0()))
        this.getMaxBlueJTextField_0().setText_1(JInteger.toString_1(l_colorRangeInterface.getMaxBlue_0()))
        this.getColorAtXJTextField_0().setText_1(JInteger.toString_1(this.f_colorAtActionScriptConditionInterface.getPoint_0().f_x))
        this.getColorAtYJTextField_0().setText_1(JInteger.toString_1(this.f_colorAtActionScriptConditionInterface.getPoint_0().f_y))
        this.f_colorAtActionScriptConditionInterface.log_0()
    }
    update_0() {
        l_colorRangeInterface := this.f_colorAtActionScriptConditionInterface.getColorRangeInterface_0()
        l_colorRangeInterface.setMinRed_1(JInteger.valueOf_1(this.getMinRedJTextField_0().getText_0()).intValue_0())
        l_colorRangeInterface.setMaxRed_1(JInteger.valueOf_1(this.getMaxRedJTextField_0().getText_0()).intValue_0())
        l_colorRangeInterface.setMinGreen_1(JInteger.valueOf_1(this.getMinGreenJTextField_0().getText_0()).intValue_0())
        l_colorRangeInterface.setMaxGreen_1(JInteger.valueOf_1(this.getMaxGreenJTextField_0().getText_0()).intValue_0())
        l_colorRangeInterface.setMinBlue_1(JInteger.valueOf_1(this.getMinBlueJTextField_0().getText_0()).intValue_0())
        l_colorRangeInterface.setMaxBlue_1(JInteger.valueOf_1(this.getMaxBlueJTextField_0().getText_0()).intValue_0())
        l_xString := this.getColorAtXJTextField_0().getText_0()
        if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_xString)) && StringValidationUtil.getInstance_0().isNumber_1(l_xString))) {
            this.f_colorAtActionScriptConditionInterface.getPoint_0().f_x := JInteger.parseInt_1(l_xString)
        }
        l_yString := this.getColorAtYJTextField_0().getText_0()
        if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_yString)) && StringValidationUtil.getInstance_0().isNumber_1(l_yString))) {
            this.f_colorAtActionScriptConditionInterface.getPoint_0().f_y := JInteger.parseInt_1(l_xString)
        }
        this.f_colorAtActionScriptConditionInterface.log_0()
    }
    getColorAtXJTextField_0() {
        return this.f_colorAtXJTextField
    }
    setColorAtXJTextField_1(l_colorAtXJTextField) {
        this.f_colorAtXJTextField := l_colorAtXJTextField
    }
    getColorAtYJTextField_0() {
        return this.f_colorAtYJTextField
    }
    setColorAtYJTextField_1(l_colorAtYJTextField) {
        this.f_colorAtYJTextField := l_colorAtYJTextField
    }
    getMaxBlueJTextField_0() {
        return this.f_maxBlueJTextField
    }
    setMaxBlueJTextField_1(l_maxBlueJTextField) {
        this.f_maxBlueJTextField := l_maxBlueJTextField
    }
    getMaxGreenJTextField_0() {
        return this.f_maxGreenJTextField
    }
    setMaxGreenJTextField_1(l_maxGreenJTextField) {
        this.f_maxGreenJTextField := l_maxGreenJTextField
    }
    getMaxRedJTextField_0() {
        return this.f_maxRedJTextField
    }
    setMaxRedJTextField_1(l_maxRedJTextField) {
        this.f_maxRedJTextField := l_maxRedJTextField
    }
    getMinBlueJTextField_0() {
        return this.f_minBlueJTextField
    }
    setMinBlueJTextField_1(l_minBlueJTextField) {
        this.f_minBlueJTextField := l_minBlueJTextField
    }
    getMinGreenJTextField_0() {
        return this.f_minGreenJTextField
    }
    setMinGreenJTextField_1(l_minGreenJTextField) {
        this.f_minGreenJTextField := l_minGreenJTextField
    }
    getMinRedJTextField_0() {
        return this.f_minRedJTextField
    }
    setMinRedJTextField_1(l_minRedJTextField) {
        this.f_minRedJTextField := l_minRedJTextField
    }
    getYJLabel_0() {
        return this.f_yJLabel
    }
    setYJLabel_1(l_yJLabel) {
        this.f_yJLabel := l_yJLabel
    }
    getColorAtActionJDialog_0() {
        return this.f_colorAtActionJDialog
    }
    setColorAtActionJDialog_1(l_colorAtActionJDialog) {
        this.f_colorAtActionJDialog := l_colorAtActionJDialog
    }
    initComponents_0() {
        this.f_colorAtActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_locationJLabel := JLabel().jinit_JLabel_0()
        this.f_colorAtXJTextField := JTextField().jinit_JTextField_0()
        this.f_xJLabel := JLabel().jinit_JLabel_0()
        this.f_yJLabel := JLabel().jinit_JLabel_0()
        this.f_colorAtYJTextField := JTextField().jinit_JTextField_0()
        this.f_colorRangeJLabel := JLabel().jinit_JLabel_0()
        this.f_redJLabel := JLabel().jinit_JLabel_0()
        this.f_minJLabel := JLabel().jinit_JLabel_0()
        this.f_maxJLabel := JLabel().jinit_JLabel_0()
        this.f_greenJLabel := JLabel().jinit_JLabel_0()
        this.f_blueJLabel := JLabel().jinit_JLabel_0()
        this.f_minRedJTextField := JTextField().jinit_JTextField_0()
        this.f_maxRedJTextField := JTextField().jinit_JTextField_0()
        this.f_maxGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_minBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_maxBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_minGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_colorAtActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_colorAtActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(350, 250))
        this.f_titleJLabel.setText_1("              Color At Action Options            ")
        this.f_locationJLabel.setText_1("Location:")
        this.f_xJLabel.setText_1("X:")
        this.f_yJLabel.setText_1("Y:")
        this.f_colorRangeJLabel.setText_1("Color Range")
        this.f_redJLabel.setText_1("Red:")
        this.f_minJLabel.setText_1("Minimum")
        this.f_maxJLabel.setText_1("Maximum")
        this.f_greenJLabel.setText_1("Green:")
        this.f_blueJLabel.setText_1("Blue:")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(this))
        l_colorAtActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_colorAtActionJDialog.getContentPane_0())
        this.f_colorAtActionJDialog.getContentPane_0().setLayout_1(l_colorAtActionJDialogLayout)
        l_colorAtActionJDialogLayout.setHorizontalGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_1(this.f_okJButton).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_blueJLabel).addComponent_1(this.f_greenJLabel).addComponent_1(this.f_redJLabel).addComponent_1(this.f_colorRangeJLabel)).addGap_3(29, 29, 29)).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_locationJLabel).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_1(this.f_xJLabel).addGap_3(18, 18, 18))).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_minBlueJTextField, GroupLayout.f_DEFAULT_SIZE, 40, Short.f_MAX_VALUE).addComponent_4(this.f_minGreenJTextField, GroupLayout.f_DEFAULT_SIZE, 40, Short.f_MAX_VALUE).addComponent_5(this.f_minJLabel, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_4(this.f_minRedJTextField, GroupLayout.f_DEFAULT_SIZE, 40, Short.f_MAX_VALUE).addComponent_4(this.f_colorAtXJTextField, GroupLayout.f_DEFAULT_SIZE, 40, Short.f_MAX_VALUE)).addGap_3(16, 16, 16))).addGap_3(6, 6, 6).addComponent_1(this.f_yJLabel).addGap_3(24, 24, 24).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_5(this.f_maxJLabel, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(1, 1, 1).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addComponent_2(this.f_maxBlueJTextField, GroupLayout.f_Alignment.f_TRAILING).addComponent_5(this.f_maxRedJTextField, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 43, Short.f_MAX_VALUE).addComponent_5(this.f_maxGreenJTextField, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_PREFERRED_SIZE, 43, GroupLayout.f_PREFERRED_SIZE))).addComponent_5(this.f_colorAtYJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 44, Short.f_MAX_VALUE)).addGap_3(22, 22, 22)).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_titleJLabel).addGap_3(33, 33, 33)))))
        l_colorAtActionJDialogLayout.setVerticalGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_titleJLabel).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(15, 15, 15).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_xJLabel).addComponent_1(this.f_locationJLabel).addComponent_4(this.f_colorAtXJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_yJLabel)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_minJLabel).addComponent_1(this.f_colorRangeJLabel)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_minRedJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_redJLabel)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_greenJLabel).addComponent_4(this.f_minGreenJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_blueJLabel).addComponent_4(this.f_minBlueJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 17, Short.f_MAX_VALUE).addComponent_1(this.f_okJButton)).addGroup_1(l_colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(14, 14, 14).addComponent_4(this.f_colorAtYJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_maxJLabel).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_maxRedJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_maxGreenJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_maxBlueJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))).addContainerGap_0()))
        this.setPreferredSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_colorAtActionJButton.setText_1("Edit")
        this.f_colorAtActionJButton.addActionListener_1(ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(this))
        this.f_jLabel1.setText_1("Color At:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 15, Short.f_MAX_VALUE).addComponent_1(this.f_colorAtActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_colorAtActionJButton)))
    }
    okJButtonActionPerformed_1(l_evt) {
        this.update_0()
        this.getColorAtActionJDialog_0().setVisible_1(false)
    }
    colorAtActionJButtonActionPerformed_1(l_evt) {
        this.getColorAtActionJDialog_0().setVisible_1(true)
    }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.colorAtActionJButtonActionPerformed_1(l_evt)
        }
}


