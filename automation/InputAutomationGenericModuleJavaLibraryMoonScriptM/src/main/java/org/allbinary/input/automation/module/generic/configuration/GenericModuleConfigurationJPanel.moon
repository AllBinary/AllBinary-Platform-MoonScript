-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration
GenericModuleConfigurationJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel'] = GenericModuleConfigurationJPanel
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GenericProfile = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile')
GenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType')
GenericProfiles = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles')
GenericProfileActions = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions')
GenericProfileActionsJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
ButtonGroup = java_lazy('javax.swing.ButtonGroup')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
JRadioButton = java_lazy('javax.swing.JRadioButton')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTabbedPane = java_lazy('javax.swing.JTabbedPane')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ListSelectionEvent = java_lazy('javax.swing.event.ListSelectionEvent')
ListSelectionListener = java_lazy('javax.swing.event.ListSelectionListener')
GenericModuleConfigurationInterface = require('org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
GenericModuleConfigurationJPanel.__index = GenericModuleConfigurationJPanel
GenericModuleConfigurationJPanel.className = 'GenericModuleConfigurationJPanel'
GenericModuleConfigurationJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel'
setmetatable(GenericModuleConfigurationJPanel, {__index: JPanel})
GenericModuleConfigurationJPanel.java_implements = ' GenericModuleConfigurationInterface '
GenericModuleConfigurationJPanel.java_interfaces = ->
  return {GenericModuleConfigurationInterface}
GenericModuleConfigurationJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.genericProfiles == nil
    self.genericProfiles = nil
  if self.selectedGenericProfile == nil
    self.selectedGenericProfile = nil
  if self.blankGenericProfileActionsJPanel == nil
    self.blankGenericProfileActionsJPanel = nil
  if self.buttonGroup2 == nil
    self.buttonGroup2 = nil
  if self.captureComparisonJCheckBox == nil
    self.captureComparisonJCheckBox = nil
  if self.captureMotionAnalysisJCheckBox == nil
    self.captureMotionAnalysisJCheckBox = nil
  if self.deleteProfileJButton == nil
    self.deleteProfileJButton = nil
  if self.genericJTabbedPane == nil
    self.genericJTabbedPane = nil
  if self.genericProfilesJList == nil
    self.genericProfilesJList = nil
  if self.genericProfilesJPanel == nil
    self.genericProfilesJPanel = nil
  if self.genericProfilesJScrollPane == nil
    self.genericProfilesJScrollPane = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.newProfileJButton == nil
    self.newProfileJButton = nil
  if self.newProfileJDialog == nil
    self.newProfileJDialog = nil
  if self.newProfileNameJLabel == nil
    self.newProfileNameJLabel = nil
  if self.newProfileNameJTextField == nil
    self.newProfileNameJTextField = nil
  if self.okNewProfileJButton == nil
    self.okNewProfileJButton = nil
  if self.savedCaptureJRadioButton == nil
    self.savedCaptureJRadioButton = nil
  if self.screenCaptureJRadioButton == nil
    self.screenCaptureJRadioButton = nil
  return
GenericModuleConfigurationJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericModuleConfigurationJPanel._init_fields(self)
  self\initComponents()
  self\setGenericProfiles(GenericProfiles.new(GenericProfiles.DEFAULT_FILE))
  self\selectFirstElement()
  return self
GenericModuleConfigurationJPanel.new = (...) ->
  self = setmetatable({}, GenericModuleConfigurationJPanel)
  GenericModuleConfigurationJPanel._jinit(self, ...)
  return self
GenericModuleConfigurationJPanel.initComponents = =>
  self.newProfileJDialog = JDialog.new()
  self.okNewProfileJButton = JButton.new()
  self.newProfileNameJLabel = JLabel.new()
  self.newProfileNameJTextField = JTextField.new()
  self.buttonGroup2 = ButtonGroup.new()
  self.genericJTabbedPane = JTabbedPane.new()
  self.genericProfilesJPanel = JPanel.new()
  self.genericProfilesJScrollPane = JScrollPane.new()
  self.genericProfilesJList = JList.new()
  self.newProfileJButton = JButton.new()
  self.deleteProfileJButton = JButton.new()
  self.jPanel1 = JPanel.new()
  self.screenCaptureJRadioButton = JRadioButton.new()
  self.jLabel1 = JLabel.new()
  self.jLabel2 = JLabel.new()
  self.savedCaptureJRadioButton = JRadioButton.new()
  self.captureMotionAnalysisJCheckBox = JCheckBox.new()
  self.captureComparisonJCheckBox = JCheckBox.new()
  self.jLabel3 = JLabel.new()
  self.blankGenericProfileActionsJPanel = JPanel.new()
  self.newProfileJDialog\setMinimumSize(Dimension.new(250, 150))
  self.newProfileJDialog\setResizable(false)
  self.okNewProfileJButton\setText('Ok')
  jm_fn_3 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okNewProfileJButtonActionPerformed and self or java_outer_self)\okNewProfileJButtonActionPerformed(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_4)
    return o
  self.okNewProfileJButton\addActionListener((jm_fn_3)())
  self.newProfileNameJLabel\setText('New Profile Name')
  newProfileJDialogLayout = GroupLayout.new(self.newProfileJDialog\getContentPane())
  self.newProfileJDialog\getContentPane()\setLayout(newProfileJDialogLayout)
  newProfileJDialogLayout\setHorizontalGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(80, 80, 80)\addComponent(self.newProfileNameJLabel))\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(30, 30, 30)\addComponent(self.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE))\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(100, 100, 100)\addComponent(self.okNewProfileJButton)))\addContainerGap(35, require('java.lang.Short').MAX_VALUE)))
  newProfileJDialogLayout\setVerticalGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(10, 10, 10)\addComponent(self.newProfileNameJLabel)\addGap(16, 16, 16)\addComponent(self.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(20, 20, 20)\addComponent(self.okNewProfileJButton)))
  self\setLayout(GridLayout.new(1, 0))
  self\setMinimumSize(Dimension.new(400, 300))
  self\setPreferredSize(Dimension.new(700, 700))
  self.genericJTabbedPane\setToolTipText(self.stringUtil.EMPTY_STRING)
  self.genericJTabbedPane\setMinimumSize(Dimension.new(800, 600))
  self.genericProfilesJPanel\setMinimumSize(Dimension.new(400, 300))
  self.genericProfilesJPanel\setPreferredSize(Dimension.new(0, 0))
  jm_fn_5 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.genericProfilesJListValueChanged and self or java_outer_self)\genericProfilesJListValueChanged(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_6)
    return o
  self.genericProfilesJList\addListSelectionListener((jm_fn_5)())
  self.genericProfilesJScrollPane\setViewportView(self.genericProfilesJList)
  self.newProfileJButton\setText('New')
  self.newProfileJButton\setToolTipText('Creates a new profile')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newProfileJButtonActionPerformed and self or java_outer_self)\newProfileJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.newProfileJButton\addActionListener((jm_fn_7)())
  self.deleteProfileJButton\setText('Delete')
  self.deleteProfileJButton\setToolTipText('Deletes the selected profile')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.deleteProfileJButtonActionPerformed and self or java_outer_self)\deleteProfileJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.deleteProfileJButton\addActionListener((jm_fn_9)())
  self.jPanel1\setPreferredSize(Dimension.new(1000, 100))
  self.screenCaptureJRadioButton\setText('Screen Captures')
  self.screenCaptureJRadioButton\setToolTipText('Records the screen into memory for logical processing')
  self.screenCaptureJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.screenCaptureJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.screenCaptureJRadioButtonActionPerformed and self or java_outer_self)\screenCaptureJRadioButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12)
    return o
  self.screenCaptureJRadioButton\addActionListener((jm_fn_11)())
  self.jLabel1\setText('Profile Options')
  self.jLabel2\setText('Process From:')
  self.savedCaptureJRadioButton\setText('Saved Images')
  self.savedCaptureJRadioButton\setToolTipText('Loads images from files for logical processing.  Usually for debugging your profile actions')
  self.savedCaptureJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.savedCaptureJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.savedCaptureJRadioButtonActionPerformed and self or java_outer_self)\savedCaptureJRadioButtonActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14)
    return o
  self.savedCaptureJRadioButton\addActionListener((jm_fn_13)())
  self.captureMotionAnalysisJCheckBox\setText('Motion Analysis')
  self.captureMotionAnalysisJCheckBox\setToolTipText('Uses image comparison and contraints to locate moving objects')
  self.captureMotionAnalysisJCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.captureMotionAnalysisJCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.captureMotionAnalysisJCheckBoxActionPerformed and self or java_outer_self)\captureMotionAnalysisJCheckBoxActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16)
    return o
  self.captureMotionAnalysisJCheckBox\addActionListener((jm_fn_15)())
  self.captureComparisonJCheckBox\setText('Comparison')
  self.captureComparisonJCheckBox\setToolTipText('Compares the last two input images for multi image logic')
  self.captureComparisonJCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.captureComparisonJCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_17 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.captureComparisonJCheckBoxActionPerformed and self or java_outer_self)\captureComparisonJCheckBoxActionPerformed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_18)
    return o
  self.captureComparisonJCheckBox\addActionListener((jm_fn_17)())
  self.jLabel3\setText('Image Processing:')
  self.jLabel3\setToolTipText('Turns on/off various extended image processing')
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.screenCaptureJRadioButton)\addComponent(self.jLabel1)\addComponent(self.jLabel2)\addComponent(self.savedCaptureJRadioButton)\addComponent(self.captureMotionAnalysisJCheckBox)\addComponent(self.captureComparisonJCheckBox)\addComponent(self.jLabel3))\addContainerGap(22, require('java.lang.Short').MAX_VALUE)))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel2)\addGap(7, 7, 7)\addComponent(self.screenCaptureJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.savedCaptureJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3)\addGap(7, 7, 7)\addComponent(self.captureComparisonJCheckBox)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.captureMotionAnalysisJCheckBox)\addContainerGap(106, require('java.lang.Short').MAX_VALUE)))
  genericProfilesJPanelLayout = GroupLayout.new(self.genericProfilesJPanel)
  self.genericProfilesJPanel\setLayout(genericProfilesJPanelLayout)
  genericProfilesJPanelLayout\setHorizontalGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addComponent(self.newProfileJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.deleteProfileJButton))\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addComponent(self.genericProfilesJScrollPane, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1, GroupLayout.DEFAULT_SIZE, 119, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  genericProfilesJPanelLayout\setVerticalGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.newProfileJButton)\addComponent(self.deleteProfileJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jPanel1, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE)\addComponent(self.genericProfilesJScrollPane, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE))))
  self.genericJTabbedPane\addTab('Profiles', self.genericProfilesJPanel)
  blankGenericProfileActionsJPanelLayout = GroupLayout.new(self.blankGenericProfileActionsJPanel)
  self.blankGenericProfileActionsJPanel\setLayout(blankGenericProfileActionsJPanelLayout)
  blankGenericProfileActionsJPanelLayout\setHorizontalGroup(blankGenericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE))
  blankGenericProfileActionsJPanelLayout\setVerticalGroup(blankGenericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 275, require('java.lang.Short').MAX_VALUE))
  self.genericJTabbedPane\addTab('Actions', self.blankGenericProfileActionsJPanel)
  self\add(self.genericJTabbedPane)
  return
java_overload(GenericModuleConfigurationJPanel, 'initComponents', 0)
GenericModuleConfigurationJPanel.savedCaptureJRadioButtonActionPerformed = (evt) =>
  jm_fn_19 = ->
    if self.savedCaptureJRadioButton\isSelected()
      self.logUtil\putF('Selected', self, 'savedCaptureJRadioButtonActionPerformed')
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SAVED_CAPTURE)
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self.screenCaptureJRadioButton\setSelected(false)
      self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'savedCaptureJRadioButtonActionPerformed', e)
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'savedCaptureJRadioButtonActionPerformed', 1, jm_fn_20)
GenericModuleConfigurationJPanel.screenCaptureJRadioButtonActionPerformed = (evt) =>
  jm_fn_21 = ->
    if self.screenCaptureJRadioButton\isSelected()
      self.logUtil\putF('Selected', self, 'screenCaptureJRadioButtonActionPerformed')
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.SAVED_CAPTURE)
      self.savedCaptureJRadioButton\setSelected(false)
      self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_21)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'screenCaptureJRadioButtonActionPerformed', e)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'screenCaptureJRadioButtonActionPerformed', 1, jm_fn_22)
GenericModuleConfigurationJPanel.captureMotionAnalysisJCheckBoxActionPerformed = (evt) =>
  jm_fn_23 = ->
    if self.captureMotionAnalysisJCheckBox\isSelected()
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.MOTION)
    else
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.MOTION)
    self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_23)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', e)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'captureMotionAnalysisJCheckBoxActionPerformed', 1, jm_fn_24)
GenericModuleConfigurationJPanel.captureComparisonJCheckBoxActionPerformed = (evt) =>
  jm_fn_25 = ->
    if self.captureComparisonJCheckBox\isSelected()
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.COMPARISON)
    else
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.COMPARISON)
    self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', e)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'captureComparisonJCheckBoxActionPerformed', 1, jm_fn_26)
GenericModuleConfigurationJPanel.updateProfileUI = (profileNameString) =>
  self\getBlankGenericProfileActionsJPanel()\removeAll()
  if not rawequal(profileNameString, nil)
    genericProfileActionsJPanel = GenericProfileActionsJPanel.new()
    self\setSelectedGenericProfile(self\getGenericProfiles()\get(profileNameString))
    self\getSelectedGenericProfile()\setGenericProfileActions(GenericProfileActions.new(genericProfileActionsJPanel, profileNameString))
    genericProfileActionsJPanel\setGenericProfileActions(self\getSelectedGenericProfile()\getGenericProfileActions())
    genericProfileActionsJPanel\selectFirstElement()
    layout = self\getBlankGenericProfileActionsJPanel()\getLayout()
    layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    self\updateProfileOptions()
    self.logUtil\putF('Setting Configuration Profile JPanel', self, 'updateProfileUI')
  else
    self.logUtil\putF('Null Configuration Profile', self, 'updateProfileUI')
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(GenericModuleConfigurationJPanel, 'updateProfileUI', 1, jm_fn_27)
GenericModuleConfigurationJPanel.selectFirstElement = =>
  self.genericProfilesJList\setModel(self\getGenericProfiles()\getDefaultListModelHelper()\getListModel())
  if self.genericProfilesJList\getModel()\getSize() > 0
    self.genericProfilesJList\setSelectedValue(self.genericProfilesJList\getModel()\getElementAt(0), true)
    self\updateProfileUI(self.genericProfilesJList\getModel()\getElementAt(0))
  return
java_overload(GenericModuleConfigurationJPanel, 'selectFirstElement', 0)
GenericModuleConfigurationJPanel.updateProfileOptions = =>
  self.logUtil\putF(self.commonStrings.START, self, 'updateProfileOptions')
  genericProfile = self\getSelectedGenericProfile()
  vector = genericProfile\getGenericProfileDataWorkerTypeVector()
  self.screenCaptureJRadioButton\setSelected(false)
  self.savedCaptureJRadioButton\setSelected(false)
  self.captureComparisonJCheckBox\setSelected(false)
  self.captureMotionAnalysisJCheckBox\setSelected(false)
  size = vector\size()
  for index = 0, size - 1
    genericProfileDataWorkerType = vector\get(index)
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(genericProfile\getName()) .. require('allbinary_java').to_string(' has GenericProfileDataWorkerType: ')) .. require('allbinary_java').to_string(tostring(genericProfileDataWorkerType)), self, 'updateProfileOptions')
    if rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self.logUtil\putF('Screen Capture Selected', self, 'updateProfileOptions')
      self.screenCaptureJRadioButton\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE)
      self.logUtil\putF('Saved Capture Selected', self, 'updateProfileOptions')
      self.savedCaptureJRadioButton\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON)
      self.logUtil\putF('Checking Comparison Box', self, 'updateProfileOptions')
      self.captureComparisonJCheckBox\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION)
      self.logUtil\putF('Checking Motion Box', self, 'updateProfileOptions')
      self.captureMotionAnalysisJCheckBox\setSelected(true)
  if (not (self.screenCaptureJRadioButton\isSelected())) and (not (self.savedCaptureJRadioButton\isSelected()))
    self.screenCaptureJRadioButton\setSelected(true)
    self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
  self.logUtil\putF(self.commonStrings.END, self, 'updateProfileOptions')
  return
java_overload(GenericModuleConfigurationJPanel, 'updateProfileOptions', 0)
GenericModuleConfigurationJPanel.getBlankGenericProfileActionsJPanel = =>
  return self.blankGenericProfileActionsJPanel
java_overload(GenericModuleConfigurationJPanel, 'getBlankGenericProfileActionsJPanel', 0)
GenericModuleConfigurationJPanel.setBlankGenericProfileActionsJPanel = (blankGenericProfileActionsJPanel) =>
  self.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(GenericModuleConfigurationJPanel, 'setBlankGenericProfileActionsJPanel', 1, jm_fn_28)
GenericModuleConfigurationJPanel.getGenericProfiles = =>
  return self.genericProfiles
java_overload(GenericModuleConfigurationJPanel, 'getGenericProfiles', 0)
GenericModuleConfigurationJPanel.setGenericProfiles = (genericProfiles) =>
  self.genericProfiles = genericProfiles
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfiles'))
  java_overload(GenericModuleConfigurationJPanel, 'setGenericProfiles', 1, jm_fn_29)
GenericModuleConfigurationJPanel.getSelectedGenericProfile = =>
  return self.selectedGenericProfile
java_overload(GenericModuleConfigurationJPanel, 'getSelectedGenericProfile', 0)
GenericModuleConfigurationJPanel.setSelectedGenericProfile = (selectedGenericProfile) =>
  self.selectedGenericProfile = selectedGenericProfile
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfile'))
  java_overload(GenericModuleConfigurationJPanel, 'setSelectedGenericProfile', 1, jm_fn_30)
GenericModuleConfigurationJPanel.genericProfilesJListValueChanged = (evt) =>
  jm_fn_31 = ->
    profileNameString = self.genericProfilesJList\getSelectedValue()
    self\updateProfileUI(profileNameString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_31)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'genericProfilesJListValueChanged', e)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'genericProfilesJListValueChanged', 1, jm_fn_32)
GenericModuleConfigurationJPanel.deleteProfileJButtonActionPerformed = (evt) =>
  jm_fn_33 = ->
    anyType = self.genericProfilesJList\getSelectedValues()
    for index = 0, (anyType.n or (#anyType)) - 1
      nextSelectedValueString = anyType[index + 1]
      self\getGenericProfiles()\remove(nextSelectedValueString)
    self\selectFirstElement()
    return
  try_ok, try_error, try_value = pcall(jm_fn_33)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'deleteProfileJButtonActionPerformed', e)
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'deleteProfileJButtonActionPerformed', 1, jm_fn_34)
GenericModuleConfigurationJPanel.okNewProfileJButtonActionPerformed = (evt) =>
  jm_fn_35 = ->
    newProfileName = self.newProfileNameJTextField\getText()
    self\getGenericProfiles()\add(newProfileName)
    self.genericProfilesJList\setModel(self\getGenericProfiles()\getDefaultListModelHelper()\getListModel())
    self.genericProfilesJList\setSelectedValue(newProfileName, true)
    self.newProfileJDialog\setVisible(false)
    self\updateProfileUI(newProfileName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_35)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okNewProfileJButtonActionPerformed', e)
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'okNewProfileJButtonActionPerformed', 1, jm_fn_36)
GenericModuleConfigurationJPanel.newProfileJButtonActionPerformed = (evt) =>
  self.newProfileJDialog\setVisible(true)
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'newProfileJButtonActionPerformed', 1, jm_fn_37)
return GenericModuleConfigurationJPanel

