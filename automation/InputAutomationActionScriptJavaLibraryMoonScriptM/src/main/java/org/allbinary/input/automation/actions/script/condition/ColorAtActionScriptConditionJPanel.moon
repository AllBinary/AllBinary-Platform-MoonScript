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
-- package org.allbinary.input.automation.actions.script.condition
ColorAtActionScriptConditionJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel'] = ColorAtActionScriptConditionJPanel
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ColorAtActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface')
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
ColorAtActionScriptConditionJPanel.__index = ColorAtActionScriptConditionJPanel
ColorAtActionScriptConditionJPanel.className = 'ColorAtActionScriptConditionJPanel'
ColorAtActionScriptConditionJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel'
setmetatable(ColorAtActionScriptConditionJPanel, {__index: JPanel})
ColorAtActionScriptConditionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.colorAtActionScriptConditionInterface == nil
    self.colorAtActionScriptConditionInterface = nil
  if self.blueJLabel == nil
    self.blueJLabel = nil
  if self.colorAtActionJButton == nil
    self.colorAtActionJButton = nil
  if self.colorAtActionJDialog == nil
    self.colorAtActionJDialog = nil
  if self.colorAtXJTextField == nil
    self.colorAtXJTextField = nil
  if self.colorAtYJTextField == nil
    self.colorAtYJTextField = nil
  if self.colorRangeJLabel == nil
    self.colorRangeJLabel = nil
  if self.greenJLabel == nil
    self.greenJLabel = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.locationJLabel == nil
    self.locationJLabel = nil
  if self.maxBlueJTextField == nil
    self.maxBlueJTextField = nil
  if self.maxGreenJTextField == nil
    self.maxGreenJTextField = nil
  if self.maxJLabel == nil
    self.maxJLabel = nil
  if self.maxRedJTextField == nil
    self.maxRedJTextField = nil
  if self.minBlueJTextField == nil
    self.minBlueJTextField = nil
  if self.minGreenJTextField == nil
    self.minGreenJTextField = nil
  if self.minJLabel == nil
    self.minJLabel = nil
  if self.minRedJTextField == nil
    self.minRedJTextField = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.redJLabel == nil
    self.redJLabel = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  if self.xJLabel == nil
    self.xJLabel = nil
  if self.yJLabel == nil
    self.yJLabel = nil
  return
ColorAtActionScriptConditionJPanel._jinit = (self, colorAtActionScriptConditionInterface) ->
  java_super_init(JPanel, self)
  ColorAtActionScriptConditionJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface
  self\set()
  return self
ColorAtActionScriptConditionJPanel.new = (...) ->
  self = setmetatable({}, ColorAtActionScriptConditionJPanel)
  ColorAtActionScriptConditionJPanel._jinit(self, ...)
  return self
ColorAtActionScriptConditionJPanel.set = =>
  colorRangeInterface = self.colorAtActionScriptConditionInterface\getColorRangeInterface()
  self\getMinRedJTextField()\setText(tostring(colorRangeInterface\getMinRed()))
  self\getMaxRedJTextField()\setText(tostring(colorRangeInterface\getMaxRed()))
  self\getMinGreenJTextField()\setText(tostring(colorRangeInterface\getMinGreen()))
  self\getMaxGreenJTextField()\setText(tostring(colorRangeInterface\getMaxGreen()))
  self\getMinBlueJTextField()\setText(tostring(colorRangeInterface\getMinBlue()))
  self\getMaxBlueJTextField()\setText(tostring(colorRangeInterface\getMaxBlue()))
  self\getColorAtXJTextField()\setText(tostring(self.colorAtActionScriptConditionInterface\getPoint().x))
  self\getColorAtYJTextField()\setText(tostring(self.colorAtActionScriptConditionInterface\getPoint().y))
  self.colorAtActionScriptConditionInterface\log()
  return
java_overload(ColorAtActionScriptConditionJPanel, 'set', 0)
ColorAtActionScriptConditionJPanel.update = =>
  colorRangeInterface = self.colorAtActionScriptConditionInterface\getColorRangeInterface()
  colorRangeInterface\setMinRed(require('allbinary_java').number_value(tostring(self\getMinRedJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxRed(require('allbinary_java').number_value(tostring(self\getMaxRedJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMinGreen(require('allbinary_java').number_value(tostring(self\getMinGreenJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxGreen(require('allbinary_java').number_value(tostring(self\getMaxGreenJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMinBlue(require('allbinary_java').number_value(tostring(self\getMinBlueJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxBlue(require('allbinary_java').number_value(tostring(self\getMaxBlueJTextField()\getText()), 'intValue'))
  xString = self\getColorAtXJTextField()\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(xString))) and StringValidationUtil.getInstance()\isNumber(xString)
    self.colorAtActionScriptConditionInterface\getPoint().x = math.tointeger(tonumber(xString))
  yString = self\getColorAtYJTextField()\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(yString))) and StringValidationUtil.getInstance()\isNumber(yString)
    self.colorAtActionScriptConditionInterface\getPoint().y = math.tointeger(tonumber(xString))
  self.colorAtActionScriptConditionInterface\log()
  return
java_overload(ColorAtActionScriptConditionJPanel, 'update', 0)
ColorAtActionScriptConditionJPanel.getColorAtXJTextField = =>
  return self.colorAtXJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtXJTextField', 0)
ColorAtActionScriptConditionJPanel.setColorAtXJTextField = (colorAtXJTextField) =>
  self.colorAtXJTextField = colorAtXJTextField
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtXJTextField', 1, jm_fn_3)
ColorAtActionScriptConditionJPanel.getColorAtYJTextField = =>
  return self.colorAtYJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtYJTextField', 0)
ColorAtActionScriptConditionJPanel.setColorAtYJTextField = (colorAtYJTextField) =>
  self.colorAtYJTextField = colorAtYJTextField
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtYJTextField', 1, jm_fn_4)
ColorAtActionScriptConditionJPanel.getMaxBlueJTextField = =>
  return self.maxBlueJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxBlueJTextField', 0)
ColorAtActionScriptConditionJPanel.setMaxBlueJTextField = (maxBlueJTextField) =>
  self.maxBlueJTextField = maxBlueJTextField
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxBlueJTextField', 1, jm_fn_5)
ColorAtActionScriptConditionJPanel.getMaxGreenJTextField = =>
  return self.maxGreenJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxGreenJTextField', 0)
ColorAtActionScriptConditionJPanel.setMaxGreenJTextField = (maxGreenJTextField) =>
  self.maxGreenJTextField = maxGreenJTextField
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxGreenJTextField', 1, jm_fn_6)
ColorAtActionScriptConditionJPanel.getMaxRedJTextField = =>
  return self.maxRedJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxRedJTextField', 0)
ColorAtActionScriptConditionJPanel.setMaxRedJTextField = (maxRedJTextField) =>
  self.maxRedJTextField = maxRedJTextField
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxRedJTextField', 1, jm_fn_7)
ColorAtActionScriptConditionJPanel.getMinBlueJTextField = =>
  return self.minBlueJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMinBlueJTextField', 0)
ColorAtActionScriptConditionJPanel.setMinBlueJTextField = (minBlueJTextField) =>
  self.minBlueJTextField = minBlueJTextField
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinBlueJTextField', 1, jm_fn_8)
ColorAtActionScriptConditionJPanel.getMinGreenJTextField = =>
  return self.minGreenJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMinGreenJTextField', 0)
ColorAtActionScriptConditionJPanel.setMinGreenJTextField = (minGreenJTextField) =>
  self.minGreenJTextField = minGreenJTextField
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinGreenJTextField', 1, jm_fn_9)
ColorAtActionScriptConditionJPanel.getMinRedJTextField = =>
  return self.minRedJTextField
java_overload(ColorAtActionScriptConditionJPanel, 'getMinRedJTextField', 0)
ColorAtActionScriptConditionJPanel.setMinRedJTextField = (minRedJTextField) =>
  self.minRedJTextField = minRedJTextField
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinRedJTextField', 1, jm_fn_10)
ColorAtActionScriptConditionJPanel.getYJLabel = =>
  return self.yJLabel
java_overload(ColorAtActionScriptConditionJPanel, 'getYJLabel', 0)
ColorAtActionScriptConditionJPanel.setYJLabel = (yJLabel) =>
  self.yJLabel = yJLabel
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JLabel'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setYJLabel', 1, jm_fn_11)
ColorAtActionScriptConditionJPanel.getColorAtActionJDialog = =>
  return self.colorAtActionJDialog
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtActionJDialog', 0)
ColorAtActionScriptConditionJPanel.setColorAtActionJDialog = (colorAtActionJDialog) =>
  self.colorAtActionJDialog = colorAtActionJDialog
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtActionJDialog', 1, jm_fn_12)
ColorAtActionScriptConditionJPanel.initComponents = =>
  self.colorAtActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.locationJLabel = JLabel.new()
  self.colorAtXJTextField = JTextField.new()
  self.xJLabel = JLabel.new()
  self.yJLabel = JLabel.new()
  self.colorAtYJTextField = JTextField.new()
  self.colorRangeJLabel = JLabel.new()
  self.redJLabel = JLabel.new()
  self.minJLabel = JLabel.new()
  self.maxJLabel = JLabel.new()
  self.greenJLabel = JLabel.new()
  self.blueJLabel = JLabel.new()
  self.minRedJTextField = JTextField.new()
  self.maxRedJTextField = JTextField.new()
  self.maxGreenJTextField = JTextField.new()
  self.minBlueJTextField = JTextField.new()
  self.maxBlueJTextField = JTextField.new()
  self.okJButton = JButton.new()
  self.minGreenJTextField = JTextField.new()
  self.colorAtActionJButton = JButton.new()
  self.jLabel1 = JLabel.new()
  self.colorAtActionJDialog\setMinimumSize(Dimension.new(350, 250))
  self.titleJLabel\setText('              Color At Action Options            ')
  self.locationJLabel\setText('Location:')
  self.xJLabel\setText('X:')
  self.yJLabel\setText('Y:')
  self.colorRangeJLabel\setText('Color Range')
  self.redJLabel\setText('Red:')
  self.minJLabel\setText('Minimum')
  self.maxJLabel\setText('Maximum')
  self.greenJLabel\setText('Green:')
  self.blueJLabel\setText('Blue:')
  self.okJButton\setText('OK')
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14)
    return o
  self.okJButton\addActionListener((jm_fn_13)())
  colorAtActionJDialogLayout = GroupLayout.new(self.colorAtActionJDialog\getContentPane())
  self.colorAtActionJDialog\getContentPane()\setLayout(colorAtActionJDialogLayout)
  colorAtActionJDialogLayout\setHorizontalGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.okJButton)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.blueJLabel)\addComponent(self.greenJLabel)\addComponent(self.redJLabel)\addComponent(self.colorRangeJLabel))\addGap(29, 29, 29))\addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout\createSequentialGroup()\addComponent(self.locationJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.xJLabel)\addGap(18, 18, 18)))\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.minBlueJTextField, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.minGreenJTextField, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.minJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.minRedJTextField, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.colorAtXJTextField, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE))\addGap(16, 16, 16)))\addGap(6, 6, 6)\addComponent(self.yJLabel)\addGap(24, 24, 24)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.maxJLabel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout\createSequentialGroup()\addGap(1, 1, 1)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.maxBlueJTextField, GroupLayout.Alignment.TRAILING)\addComponent(self.maxRedJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, require('java.lang.Short').MAX_VALUE)\addComponent(self.maxGreenJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE)))\addComponent(self.colorAtYJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, require('java.lang.Short').MAX_VALUE))\addGap(22, 22, 22))\addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel)\addGap(33, 33, 33)))))
  colorAtActionJDialogLayout\setVerticalGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.titleJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGap(15, 15, 15)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.xJLabel)\addComponent(self.locationJLabel)\addComponent(self.colorAtXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.yJLabel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.minJLabel)\addComponent(self.colorRangeJLabel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.redJLabel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.greenJLabel)\addComponent(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.blueJLabel)\addComponent(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 17, require('java.lang.Short').MAX_VALUE)\addComponent(self.okJButton))\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGap(14, 14, 14)\addComponent(self.colorAtYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addContainerGap()))
  self\setPreferredSize(Dimension.new(100, 0))
  self.colorAtActionJButton\setText('Edit')
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.colorAtActionJButtonActionPerformed and self or java_outer_self)\colorAtActionJButtonActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16)
    return o
  self.colorAtActionJButton\addActionListener((jm_fn_15)())
  self.jLabel1\setText('Color At:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, require('java.lang.Short').MAX_VALUE)\addComponent(self.colorAtActionJButton)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.colorAtActionJButton)))
  return
java_overload(ColorAtActionScriptConditionJPanel, 'initComponents', 0)
ColorAtActionScriptConditionJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getColorAtActionJDialog()\setVisible(false)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ColorAtActionScriptConditionJPanel, 'okJButtonActionPerformed', 1, jm_fn_17)
ColorAtActionScriptConditionJPanel.colorAtActionJButtonActionPerformed = (evt) =>
  self\getColorAtActionJDialog()\setVisible(true)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ColorAtActionScriptConditionJPanel, 'colorAtActionJButtonActionPerformed', 1, jm_fn_18)
return ColorAtActionScriptConditionJPanel

