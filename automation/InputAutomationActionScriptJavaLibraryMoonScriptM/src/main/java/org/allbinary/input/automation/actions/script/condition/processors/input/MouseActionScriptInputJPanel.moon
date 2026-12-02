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
-- Lua's binary ~ (xor): MoonScript has no such operator
jm_bxor = (a, b) -> (a | b) & ~(a & b)
MouseActionScriptInputJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel'] = MouseActionScriptInputJPanel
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
InputEvent = java_lazy('java.awt.event.InputEvent')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
ComboBoxModel = java_lazy('javax.swing.ComboBoxModel')
InputRobot = java_lazy('org.allbinary.input.automation.robot.InputRobot')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
TempInputRobotNames = java_lazy('org.allbinary.input.automation.robot.TempInputRobotNames')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JComboBox = java_lazy('javax.swing.JComboBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
MouseActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface')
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
MouseActionScriptInputJPanel.__index = MouseActionScriptInputJPanel
MouseActionScriptInputJPanel.className = 'MouseActionScriptInputJPanel'
MouseActionScriptInputJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel'
setmetatable(MouseActionScriptInputJPanel, {__index: JPanel})
MouseActionScriptInputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.mouseActionScriptInputInterface == nil
    self.mouseActionScriptInputInterface = nil
  if self.button1JCheckBox == nil
    self.button1JCheckBox = nil
  if self.button2JCheckBox == nil
    self.button2JCheckBox = nil
  if self.inputAutomationTypeJComboBox == nil
    self.inputAutomationTypeJComboBox = nil
  if self.inputTypeJLabel == nil
    self.inputTypeJLabel = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jLabel4 == nil
    self.jLabel4 = nil
  if self.jLabel5 == nil
    self.jLabel5 = nil
  if self.jLabel6 == nil
    self.jLabel6 = nil
  if self.mouseActionJButton == nil
    self.mouseActionJButton = nil
  if self.mouseActionJDialog == nil
    self.mouseActionJDialog = nil
  if self.mouseDelayJTextField == nil
    self.mouseDelayJTextField = nil
  if self.mouseXJTextField == nil
    self.mouseXJTextField = nil
  if self.mouseYJTextField == nil
    self.mouseYJTextField = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  return
MouseActionScriptInputJPanel._jinit = (self, mouseActionScriptInputInterface) ->
  java_super_init(JPanel, self)
  MouseActionScriptInputJPanel._init_fields(self)
  self.logUtil\putF(CommonLabels.getInstance().START + mouseActionScriptInputInterface, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.mouseActionScriptInputInterface = mouseActionScriptInputInterface
  defaultComboBoxModel = DefaultComboBoxModel.new()
  defaultComboBoxModel\addElement(TempInputRobotNames.LOW_NAME)
  defaultComboBoxModel\addElement(TempInputRobotNames.SYS_NAME)
  defaultComboBoxModel\addElement(InputRobot.NAME)
  self.inputAutomationTypeJComboBox\setModel(defaultComboBoxModel)
  self\set()
  return self
MouseActionScriptInputJPanel.new = (...) ->
  self = setmetatable({}, MouseActionScriptInputJPanel)
  MouseActionScriptInputJPanel._jinit(self, ...)
  return self
MouseActionScriptInputJPanel.set = =>
  inputTypeComboBoxModel = self.inputAutomationTypeJComboBox\getModel()
  inputTypeComboBoxModel\setSelectedItem(self.mouseActionScriptInputInterface\getInputRobotInterface()\getName())
  if not rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
    self.button1JCheckBox\setSelected(true)
  else
    self.button1JCheckBox\setSelected(false)
  if not rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
    self.button2JCheckBox\setSelected(true)
  else
    self.button2JCheckBox\setSelected(false)
  self.mouseDelayJTextField\setText(tostring(self.mouseActionScriptInputInterface\getTime()))
  self.mouseXJTextField\setText(tostring(self.mouseActionScriptInputInterface\getPoint().x))
  self.mouseYJTextField\setText(tostring(self.mouseActionScriptInputInterface\getPoint().y))
  self.mouseActionScriptInputInterface\log()
  return
java_overload(MouseActionScriptInputJPanel, 'set', 0)
MouseActionScriptInputJPanel.updateInputType = =>
  comboBoxModel = self.inputAutomationTypeJComboBox\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    self.mouseActionScriptInputInterface\setInputRobotInterface(InputRobotFactory.getInstance()\get(selectedItem))
  return
java_overload(MouseActionScriptInputJPanel, 'updateInputType', 0)
MouseActionScriptInputJPanel.update = =>
  self\updateInputType()
  self.mouseActionScriptInputInterface\setTime(tostring(self.mouseDelayJTextField\getText()))
  self.logUtil\putF(require('allbinary_java').to_string('Button State: ') .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface\getButtonClicks()), self, 'update')
  if self.button1JCheckBox\isSelected()
    if rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
      self.mouseActionScriptInputInterface\setButtonClicks(self.mouseActionScriptInputInterface\getButtonClicks() | InputEvent.BUTTON1_MASK)
      self.logUtil\putF(require('allbinary_java').to_string('Button 1 Selected: ') .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface\getButtonClicks()), self, 'update')
  else
    if not rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
      self.mouseActionScriptInputInterface\setButtonClicks(jm_bxor(self.mouseActionScriptInputInterface\getButtonClicks(), InputEvent.BUTTON1_MASK))
      self.logUtil\putF(require('allbinary_java').to_string('Button 1 Deselected: ') .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface\getButtonClicks()), self, 'update')
  if self.button2JCheckBox\isSelected()
    if rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
      self.mouseActionScriptInputInterface\setButtonClicks(self.mouseActionScriptInputInterface\getButtonClicks() | InputEvent.BUTTON2_MASK)
      self.logUtil\putF(require('allbinary_java').to_string('Button 2 Selected: ') .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface\getButtonClicks()), self, 'update')
  else
    if not rawequal((self.mouseActionScriptInputInterface\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
      self.mouseActionScriptInputInterface\setButtonClicks(jm_bxor(self.mouseActionScriptInputInterface\getButtonClicks(), InputEvent.BUTTON2_MASK))
      self.logUtil\putF(require('allbinary_java').to_string('Button 2 Deselected: ') .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface\getButtonClicks()), self, 'update')
  mouseXString = self.mouseXJTextField\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(mouseXString))) and StringValidationUtil.getInstance()\isNumber(mouseXString)
    self.mouseActionScriptInputInterface\getPoint().x = math.tointeger(tonumber(mouseXString))
  mouseYString = self.mouseYJTextField\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(mouseYString))) and StringValidationUtil.getInstance()\isNumber(mouseYString)
    self.mouseActionScriptInputInterface\getPoint().y = math.tointeger(tonumber(mouseYString))
  self.mouseActionScriptInputInterface\log()
  return
java_overload(MouseActionScriptInputJPanel, 'update', 0)
MouseActionScriptInputJPanel.getMouseActionJDialog = =>
  return self.mouseActionJDialog
java_overload(MouseActionScriptInputJPanel, 'getMouseActionJDialog', 0)
MouseActionScriptInputJPanel.setMouseActionJDialog = (mouseActionJDialog) =>
  self.mouseActionJDialog = mouseActionJDialog
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(MouseActionScriptInputJPanel, 'setMouseActionJDialog', 1, jm_fn_3)
MouseActionScriptInputJPanel.initComponents = =>
  self.mouseActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.okJButton = JButton.new()
  self.jLabel2 = JLabel.new()
  self.jLabel3 = JLabel.new()
  self.button1JCheckBox = JCheckBox.new()
  self.button2JCheckBox = JCheckBox.new()
  self.jLabel4 = JLabel.new()
  self.mouseXJTextField = JTextField.new()
  self.jLabel5 = JLabel.new()
  self.mouseYJTextField = JTextField.new()
  self.inputTypeJLabel = JLabel.new()
  self.inputAutomationTypeJComboBox = JComboBox.new()
  self.jLabel6 = JLabel.new()
  self.mouseDelayJTextField = JTextField.new()
  self.mouseActionJButton = JButton.new()
  self.jLabel1 = JLabel.new()
  self.mouseActionJDialog\setMinimumSize(Dimension.new(275, 185))
  self.titleJLabel\setText('Mouse Input Options')
  self.okJButton\setText('OK')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5)
    return o
  self.okJButton\addActionListener((jm_fn_4)())
  self.jLabel2\setText('Buttons:')
  self.jLabel3\setText('Move To:')
  self.button1JCheckBox\setText(CommonPhoneStrings.getInstance().ONE)
  self.button1JCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.button1JCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  self.button2JCheckBox\setText(CommonPhoneStrings.getInstance().TWO)
  self.button2JCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.button2JCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.button2JCheckBoxActionPerformed and self or java_outer_self)\button2JCheckBoxActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.button2JCheckBox\addActionListener((jm_fn_6)())
  self.jLabel4\setText('x:')
  self.mouseXJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.jLabel5\setText('y:')
  self.mouseYJTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.inputTypeJLabel\setText('Input Type:')
  self.jLabel6\setText('Delay:')
  self.mouseDelayJTextField\setText('100')
  mouseActionJDialogLayout = GroupLayout.new(self.mouseActionJDialog\getContentPane())
  self.mouseActionJDialog\getContentPane()\setLayout(mouseActionJDialogLayout)
  mouseActionJDialogLayout\setHorizontalGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.inputTypeJLabel)\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel2)\addGap(25, 25, 25))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel3)\addComponent(self.jLabel6))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)))\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.mouseDelayJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 154, require('java.lang.Short').MAX_VALUE)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel)\addGap(45, 45, 45))\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.inputAutomationTypeJComboBox, 0, 154, require('java.lang.Short').MAX_VALUE))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.button1JCheckBox)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.button2JCheckBox))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.okJButton))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel4)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 5, require('java.lang.Short').MAX_VALUE)\addComponent(self.mouseXJTextField, GroupLayout.PREFERRED_SIZE, 59, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel5)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.mouseYJTextField, GroupLayout.DEFAULT_SIZE, 62, require('java.lang.Short').MAX_VALUE)))))\addContainerGap()))
  mouseActionJDialogLayout\setVerticalGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.inputTypeJLabel)\addComponent(self.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel2, GroupLayout.PREFERRED_SIZE, 15, GroupLayout.PREFERRED_SIZE)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.button1JCheckBox)\addComponent(self.button2JCheckBox)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel6)\addComponent(self.mouseDelayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3)\addComponent(self.jLabel4)\addComponent(self.jLabel5)\addComponent(self.mouseYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.mouseXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.okJButton)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.mouseActionJButton\setText('Edit')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.mouseActionJButtonActionPerformed and self or java_outer_self)\mouseActionJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9)
    return o
  self.mouseActionJButton\addActionListener((jm_fn_8)())
  self.jLabel1\setText('Mouse:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 36, require('java.lang.Short').MAX_VALUE)\addComponent(self.mouseActionJButton)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.mouseActionJButton)))
  return
java_overload(MouseActionScriptInputJPanel, 'initComponents', 0)
MouseActionScriptInputJPanel.button2JCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'button2JCheckBoxActionPerformed', 1, jm_fn_10)
MouseActionScriptInputJPanel.okJButtonActionPerformed = (evt) =>
  jm_fn_11 = ->
    self\update()
    self\getMouseActionJDialog()\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okButtonActionPerformed', e)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'okJButtonActionPerformed', 1, jm_fn_12)
MouseActionScriptInputJPanel.mouseActionJButtonActionPerformed = (evt) =>
  self\getMouseActionJDialog()\setVisible(true)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'mouseActionJButtonActionPerformed', 1, jm_fn_13)
return MouseActionScriptInputJPanel

