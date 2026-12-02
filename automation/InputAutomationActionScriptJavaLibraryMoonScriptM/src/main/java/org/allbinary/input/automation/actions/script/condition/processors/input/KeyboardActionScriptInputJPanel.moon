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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
KeyboardActionScriptInputJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel'] = KeyboardActionScriptInputJPanel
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
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
ComboBoxModel = java_lazy('javax.swing.ComboBoxModel')
KeySingletonFactory = java_lazy('org.allbinary.input.KeySingletonFactory')
InputRobot = java_lazy('org.allbinary.input.automation.robot.InputRobot')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
TempInputRobotNames = java_lazy('org.allbinary.input.automation.robot.TempInputRobotNames')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JComboBox = java_lazy('javax.swing.JComboBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JRadioButton = java_lazy('javax.swing.JRadioButton')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
SwingConstants = java_lazy('javax.swing.SwingConstants')
KeyCharDefaultComboBoxModelFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory')
KeyNameDefaultComboBoxModelFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory')
KeyboardActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface')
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
KeyboardActionScriptInputJPanel.__index = KeyboardActionScriptInputJPanel
KeyboardActionScriptInputJPanel.className = 'KeyboardActionScriptInputJPanel'
KeyboardActionScriptInputJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel'
setmetatable(KeyboardActionScriptInputJPanel, {__index: JPanel})
KeyboardActionScriptInputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.keyActionScriptInputInterface == nil
    self.keyActionScriptInputInterface = nil
  if self.addKeyJLabel == nil
    self.addKeyJLabel = nil
  if self.delayBetweenJLabel == nil
    self.delayBetweenJLabel = nil
  if self.delayJTextField == nil
    self.delayJTextField = nil
  if self.holdTimeJLabel == nil
    self.holdTimeJLabel = nil
  if self.inputAutomationTypeJComboBox == nil
    self.inputAutomationTypeJComboBox = nil
  if self.inputTypeJLabel == nil
    self.inputTypeJLabel = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.keyActionJButton == nil
    self.keyActionJButton = nil
  if self.keyActionJDialog == nil
    self.keyActionJDialog = nil
  if self.keyIntegerJComboBox == nil
    self.keyIntegerJComboBox = nil
  if self.keyNameJComboBox == nil
    self.keyNameJComboBox = nil
  if self.normalJRadioButton == nil
    self.normalJRadioButton = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.pressJRadioButton == nil
    self.pressJRadioButton = nil
  if self.releaseJRadioButton == nil
    self.releaseJRadioButton = nil
  if self.sequenceJRadioButton == nil
    self.sequenceJRadioButton = nil
  if self.simultaneousJRadioButton == nil
    self.simultaneousJRadioButton = nil
  if self.testJLabel == nil
    self.testJLabel = nil
  if self.textJTextField == nil
    self.textJTextField = nil
  if self.timeJTextField == nil
    self.timeJTextField = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  return
KeyboardActionScriptInputJPanel._jinit = (self, keyActionScriptInputInterface) ->
  java_super_init(JPanel, self)
  KeyboardActionScriptInputJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.keyActionScriptInputInterface = keyActionScriptInputInterface
  defaultComboBoxModel = DefaultComboBoxModel.new()
  defaultComboBoxModel\addElement(TempInputRobotNames.DX_NAME)
  defaultComboBoxModel\addElement(InputRobot.NAME)
  self.inputAutomationTypeJComboBox\setModel(defaultComboBoxModel)
  self.keyNameJComboBox\setModel(KeyNameDefaultComboBoxModelFactory.getInstance())
  self.keyIntegerJComboBox\setModel(KeyCharDefaultComboBoxModelFactory.getInstance())
  if self.keyActionScriptInputInterface\isNormal()
    self.normalJRadioButton\setSelected(true)
    self.pressJRadioButton\setSelected(false)
    self.releaseJRadioButton\setSelected(false)
  elseif self.keyActionScriptInputInterface\isPress()
    self.normalJRadioButton\setSelected(false)
    self.pressJRadioButton\setSelected(true)
    self.releaseJRadioButton\setSelected(false)
  elseif self.keyActionScriptInputInterface\isRelease()
    self.normalJRadioButton\setSelected(false)
    self.pressJRadioButton\setSelected(false)
    self.releaseJRadioButton\setSelected(true)
  self\set()
  return self
KeyboardActionScriptInputJPanel.new = (...) ->
  self = setmetatable({}, KeyboardActionScriptInputJPanel)
  KeyboardActionScriptInputJPanel._jinit(self, ...)
  return self
KeyboardActionScriptInputJPanel.set = =>
  inputTypeComboBoxModel = self.inputAutomationTypeJComboBox\getModel()
  inputTypeComboBoxModel\setSelectedItem(self.keyActionScriptInputInterface\getInputRobotInterface()\getName())
  self.textJTextField\setText(self.keyActionScriptInputInterface\getText())
  self.delayJTextField\setText(tostring(self.keyActionScriptInputInterface\getDelayBetweenKeys()))
  self.timeJTextField\setText(tostring(self.keyActionScriptInputInterface\getTime()))
  self.keyActionScriptInputInterface\log()
  return
java_overload(KeyboardActionScriptInputJPanel, 'set', 0)
KeyboardActionScriptInputJPanel.updateInputType = =>
  comboBoxModel = self.inputAutomationTypeJComboBox\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    self.keyActionScriptInputInterface\setInputRobotInterface(InputRobotFactory.getInstance()\get(selectedItem))
  return
java_overload(KeyboardActionScriptInputJPanel, 'updateInputType', 0)
KeyboardActionScriptInputJPanel.getSelectedKey = =>
  comboBoxModel = self.keyNameJComboBox\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    return KeySingletonFactory.getHashtable()\get(selectedItem)
  return nil
java_overload(KeyboardActionScriptInputJPanel, 'getSelectedKey', 0)
KeyboardActionScriptInputJPanel.updateKeys = =>
  text = self.textJTextField\getText()
  self.keyActionScriptInputInterface\setText(text)
  return
java_overload(KeyboardActionScriptInputJPanel, 'updateKeys', 0)
KeyboardActionScriptInputJPanel.update = =>
  self\updateInputType()
  self\updateKeys()
  self.keyActionScriptInputInterface\setTime(require('allbinary_java').number_value(tostring(self.timeJTextField\getText()), 'intValue'))
  self.keyActionScriptInputInterface\log()
  return
java_overload(KeyboardActionScriptInputJPanel, 'update', 0)
KeyboardActionScriptInputJPanel.getKeyActionJDialog = =>
  return self.keyActionJDialog
java_overload(KeyboardActionScriptInputJPanel, 'getKeyActionJDialog', 0)
KeyboardActionScriptInputJPanel.setKeyActionJDialog = (keyActionJDialog) =>
  self.keyActionJDialog = keyActionJDialog
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(KeyboardActionScriptInputJPanel, 'setKeyActionJDialog', 1, jm_fn_3)
KeyboardActionScriptInputJPanel.initComponents = =>
  self.keyActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.addKeyJLabel = JLabel.new()
  self.keyNameJComboBox = JComboBox.new()
  self.timeJTextField = JTextField.new()
  self.holdTimeJLabel = JLabel.new()
  self.inputAutomationTypeJComboBox = JComboBox.new()
  self.inputTypeJLabel = JLabel.new()
  self.delayJTextField = JTextField.new()
  self.delayBetweenJLabel = JLabel.new()
  self.testJLabel = JLabel.new()
  self.textJTextField = JTextField.new()
  self.pressJRadioButton = JRadioButton.new()
  self.releaseJRadioButton = JRadioButton.new()
  self.normalJRadioButton = JRadioButton.new()
  self.simultaneousJRadioButton = JRadioButton.new()
  self.sequenceJRadioButton = JRadioButton.new()
  self.jPanel1 = JPanel.new()
  self.okJButton = JButton.new()
  self.keyIntegerJComboBox = JComboBox.new()
  self.keyActionJButton = JButton.new()
  self.jLabel1 = JLabel.new()
  self.keyActionJDialog\setMinimumSize(Dimension.new(255, 280))
  self.titleJLabel\setHorizontalAlignment(SwingConstants.CENTER)
  self.titleJLabel\setText('Keyboard Input Options')
  self.addKeyJLabel\setText('Add Key:')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyNameJComboBoxActionPerformed and self or java_outer_self)\keyNameJComboBoxActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5)
    return o
  self.keyNameJComboBox\addActionListener((jm_fn_4)())
  self.timeJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.holdTimeJLabel\setText('Hold Time (ms):')
  self.inputTypeJLabel\setText('Input Type:')
  self.delayJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.delayBetweenJLabel\setText('Delay Between Keys (ms):')
  self.testJLabel\setText('Text:')
  self.textJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.pressJRadioButton\setText('Press')
  self.pressJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.pressJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.pressJRadioButtonActionPerformed and self or java_outer_self)\pressJRadioButtonActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.pressJRadioButton\addActionListener((jm_fn_6)())
  self.releaseJRadioButton\setText('Release')
  self.releaseJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.releaseJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.releaseJRadioButtonActionPerformed and self or java_outer_self)\releaseJRadioButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9)
    return o
  self.releaseJRadioButton\addActionListener((jm_fn_8)())
  self.normalJRadioButton\setSelected(true)
  self.normalJRadioButton\setText('Normal')
  self.normalJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.normalJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.normalJRadioButtonActionPerformed and self or java_outer_self)\normalJRadioButtonActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11)
    return o
  self.normalJRadioButton\addActionListener((jm_fn_10)())
  self.simultaneousJRadioButton\setSelected(true)
  self.simultaneousJRadioButton\setText('Simultaneous')
  self.simultaneousJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.simultaneousJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.simultaneousJRadioButtonActionPerformed and self or java_outer_self)\simultaneousJRadioButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13)
    return o
  self.simultaneousJRadioButton\addActionListener((jm_fn_12)())
  self.sequenceJRadioButton\setText('Sequence')
  self.sequenceJRadioButton\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.sequenceJRadioButton\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.sequenceJRadioButtonActionPerformed and self or java_outer_self)\sequenceJRadioButtonActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15)
    return o
  self.sequenceJRadioButton\addActionListener((jm_fn_14)())
  self.okJButton\setText('OK')
  self.okJButton\setHorizontalTextPosition(SwingConstants.CENTER)
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17)
    return o
  self.okJButton\addActionListener((jm_fn_16)())
  self.jPanel1\add(self.okJButton)
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyIntegerJComboBoxActionPerformed and self or java_outer_self)\keyIntegerJComboBoxActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19)
    return o
  self.keyIntegerJComboBox\addActionListener((jm_fn_18)())
  keyActionJDialogLayout = GroupLayout.new(self.keyActionJDialog\getContentPane())
  self.keyActionJDialog\getContentPane()\setLayout(keyActionJDialogLayout)
  keyActionJDialogLayout\setHorizontalGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.addKeyJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputTypeJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.inputAutomationTypeJComboBox, 0, 148, require('java.lang.Short').MAX_VALUE)\addComponent(self.textJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, require('java.lang.Short').MAX_VALUE)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.keyNameJComboBox, 0, 101, require('java.lang.Short').MAX_VALUE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE))))\addComponent(self.testJLabel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.normalJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.pressJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.releaseJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE))\addGroup(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout\createSequentialGroup()\addComponent(self.holdTimeJLabel)\addGap(22, 22, 22)\addComponent(self.timeJTextField, GroupLayout.DEFAULT_SIZE, 113, require('java.lang.Short').MAX_VALUE))\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.delayBetweenJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, require('java.lang.Short').MAX_VALUE)\addComponent(self.delayJTextField, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE))\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.simultaneousJRadioButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.sequenceJRadioButton)))\addContainerGap())\addComponent(self.titleJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.jPanel1, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE))
  keyActionJDialogLayout\setVerticalGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.inputTypeJLabel)\addComponent(self.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.addKeyJLabel)\addComponent(self.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.keyNameJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.testJLabel)\addComponent(self.textJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.pressJRadioButton)\addComponent(self.normalJRadioButton)\addComponent(self.releaseJRadioButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.holdTimeJLabel)\addComponent(self.timeJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.delayBetweenJLabel)\addComponent(self.delayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.simultaneousJRadioButton)\addComponent(self.sequenceJRadioButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.keyActionJButton\setText('Edit')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyActionJButtonActionPerformed and self or java_outer_self)\keyActionJButtonActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21)
    return o
  self.keyActionJButton\addActionListener((jm_fn_20)())
  self.jLabel1\setText('Key:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 49, require('java.lang.Short').MAX_VALUE)\addComponent(self.keyActionJButton)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.keyActionJButton)))
  return
java_overload(KeyboardActionScriptInputJPanel, 'initComponents', 0)
KeyboardActionScriptInputJPanel.prependText = (integer) =>
  if not rawequal(integer, nil)
    newKey = require('allbinary_java').to_string(require('allbinary_java').to_string('&#') .. require('allbinary_java').to_string(tostring(integer))) .. require('allbinary_java').to_string(';')
    self.textJTextField\setText(require('allbinary_java').to_string(newKey) .. require('allbinary_java').to_string(self.textJTextField\getText()))
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(KeyboardActionScriptInputJPanel, 'prependText', 1, jm_fn_22)
KeyboardActionScriptInputJPanel.keyIntegerJComboBoxActionPerformed = (evt) =>
  self.keyIntegerJComboBox\getSelectedIndex()
  self.keyNameJComboBox\setSelectedIndex(self.keyIntegerJComboBox\getSelectedIndex())
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyIntegerJComboBoxActionPerformed', 1, jm_fn_23)
KeyboardActionScriptInputJPanel.sequenceJRadioButtonActionPerformed = (evt) =>
  if self.sequenceJRadioButton\isSelected()
    self.delayJTextField\setText(CommonPhoneStrings.getInstance().ONE)
    self.simultaneousJRadioButton\setSelected(false)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'sequenceJRadioButtonActionPerformed', 1, jm_fn_24)
KeyboardActionScriptInputJPanel.simultaneousJRadioButtonActionPerformed = (evt) =>
  if self.simultaneousJRadioButton\isSelected()
    self.delayJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
    self.sequenceJRadioButton\setSelected(false)
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'simultaneousJRadioButtonActionPerformed', 1, jm_fn_25)
KeyboardActionScriptInputJPanel.keyNameJComboBoxActionPerformed = (evt) =>
  integer = self\getSelectedKey()
  self\prependText(integer)
  self.keyIntegerJComboBox\setSelectedIndex(self.keyNameJComboBox\getSelectedIndex())
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyNameJComboBoxActionPerformed', 1, jm_fn_26)
KeyboardActionScriptInputJPanel.okJButtonActionPerformed = (evt) =>
  jm_fn_27 = ->
    self\update()
    self\getKeyActionJDialog()\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_27)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okButtonActionPerformed', e)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'okJButtonActionPerformed', 1, jm_fn_28)
KeyboardActionScriptInputJPanel.keyActionJButtonActionPerformed = (evt) =>
  self\getKeyActionJDialog()\setVisible(true)
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyActionJButtonActionPerformed', 1, jm_fn_29)
KeyboardActionScriptInputJPanel.normalJRadioButtonActionPerformed = (evt) =>
  if self.normalJRadioButton\isSelected()
    self.keyActionScriptInputInterface\setNormal()
    self.pressJRadioButton\setSelected(false)
    self.releaseJRadioButton\setSelected(false)
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'normalJRadioButtonActionPerformed', 1, jm_fn_30)
KeyboardActionScriptInputJPanel.releaseJRadioButtonActionPerformed = (evt) =>
  if self.releaseJRadioButton\isSelected()
    self.keyActionScriptInputInterface\setRelease(true)
    self.keyActionScriptInputInterface\setPress(false)
    self.pressJRadioButton\setSelected(false)
    self.normalJRadioButton\setSelected(false)
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'releaseJRadioButtonActionPerformed', 1, jm_fn_31)
KeyboardActionScriptInputJPanel.pressJRadioButtonActionPerformed = (evt) =>
  if self.pressJRadioButton\isSelected()
    self.keyActionScriptInputInterface\setPress(true)
    self.keyActionScriptInputInterface\setRelease(false)
    self.releaseJRadioButton\setSelected(false)
    self.normalJRadioButton\setSelected(false)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'pressJRadioButtonActionPerformed', 1, jm_fn_32)
return KeyboardActionScriptInputJPanel

