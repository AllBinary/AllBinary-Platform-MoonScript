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
TimeIntervalActionScriptConditionJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel'] = TimeIntervalActionScriptConditionJPanel
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
TimeIntervalActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
TimeIntervalActionScriptConditionJPanel.__index = TimeIntervalActionScriptConditionJPanel
TimeIntervalActionScriptConditionJPanel.className = 'TimeIntervalActionScriptConditionJPanel'
TimeIntervalActionScriptConditionJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel'
setmetatable(TimeIntervalActionScriptConditionJPanel, {__index: JPanel})
TimeIntervalActionScriptConditionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel == nil
    self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel = nil
  if self.jLabel1_pTimeIntervalActionScriptConditionJPanel == nil
    self.jLabel1_pTimeIntervalActionScriptConditionJPanel = nil
  if self.jLabel2_pTimeIntervalActionScriptConditionJPanel == nil
    self.jLabel2_pTimeIntervalActionScriptConditionJPanel = nil
  if self.okJButton_pTimeIntervalActionScriptConditionJPanel == nil
    self.okJButton_pTimeIntervalActionScriptConditionJPanel = nil
  if self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel == nil
    self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel = nil
  if self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel == nil
    self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel = nil
  if self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel == nil
    self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel = nil
  if self.titleJLabel_pTimeIntervalActionScriptConditionJPanel == nil
    self.titleJLabel_pTimeIntervalActionScriptConditionJPanel = nil
  return
TimeIntervalActionScriptConditionJPanel._jinit = (self, timeIntervalActionScriptConditionInterface) ->
  java_super_init(JPanel, self)
  TimeIntervalActionScriptConditionJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel = timeIntervalActionScriptConditionInterface
  self\set()
  return self
TimeIntervalActionScriptConditionJPanel.new = (...) ->
  self = setmetatable({}, TimeIntervalActionScriptConditionJPanel)
  TimeIntervalActionScriptConditionJPanel._jinit(self, ...)
  return self
TimeIntervalActionScriptConditionJPanel.set = =>
  self\getTimeIntervalJTextField()\setText(require('java.lang.Integer').toString(self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel\getTimeDelayHelper().delay))
  self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel\log()
  return
java_overload(TimeIntervalActionScriptConditionJPanel, 'set', 0, nil, '')
TimeIntervalActionScriptConditionJPanel.update = =>
  do
    java_o = self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel\getTimeDelayHelper()
    java_o.delay = require('java.lang.Integer').valueOf(self\getTimeIntervalJTextField()\getText())
  self.timeIntervalActionScriptConditionInterface_pTimeIntervalActionScriptConditionJPanel\log()
  return
java_overload(TimeIntervalActionScriptConditionJPanel, 'update', 0, nil, '')
TimeIntervalActionScriptConditionJPanel.getTimeIntervalJTextField = =>
  return self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel
java_overload(TimeIntervalActionScriptConditionJPanel, 'getTimeIntervalJTextField', 0, nil, '')
TimeIntervalActionScriptConditionJPanel.setTimeIntervalJTextField = (timeIntervalJTextField) =>
  self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel = timeIntervalJTextField
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(TimeIntervalActionScriptConditionJPanel, 'setTimeIntervalJTextField', 1, jm_fn_3, 'ClassOrInterfaceType:JTextField')
TimeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog = =>
  return self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel
java_overload(TimeIntervalActionScriptConditionJPanel, 'getTimeIntervalActionJDialog', 0, nil, '')
TimeIntervalActionScriptConditionJPanel.setTimeIntervalActionJDialog = (timeIntervalActionJDialog) =>
  self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel = timeIntervalActionJDialog
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(TimeIntervalActionScriptConditionJPanel, 'setTimeIntervalActionJDialog', 1, jm_fn_4, 'ClassOrInterfaceType:JDialog')
TimeIntervalActionScriptConditionJPanel.initComponents = =>
  self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel = JDialog.new()
  self.titleJLabel_pTimeIntervalActionScriptConditionJPanel = JLabel.new()
  self.okJButton_pTimeIntervalActionScriptConditionJPanel = JButton.new()
  self.jLabel2_pTimeIntervalActionScriptConditionJPanel = JLabel.new()
  self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel = JTextField.new()
  self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel = JButton.new()
  self.jLabel1_pTimeIntervalActionScriptConditionJPanel = JLabel.new()
  self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel\setMinimumSize(Dimension.new(250, 150))
  self.titleJLabel_pTimeIntervalActionScriptConditionJPanel\setText('Time Interval Condition Options')
  self.okJButton_pTimeIntervalActionScriptConditionJPanel\setText('OK')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pTimeIntervalActionScriptConditionJPanel\addActionListener((jm_fn_5)())
  self.jLabel2_pTimeIntervalActionScriptConditionJPanel\setText('Time (ms):')
  timeIntervalActionJDialogLayout = GroupLayout.new(self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel\getContentPane())
  self.timeIntervalActionJDialog_pTimeIntervalActionScriptConditionJPanel\getContentPane()\setLayout(timeIntervalActionJDialogLayout)
  timeIntervalActionJDialogLayout\setHorizontalGroup(timeIntervalActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(timeIntervalActionJDialogLayout\createSequentialGroup()\addGroup(timeIntervalActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout\createSequentialGroup()\addGap(82, 82, 82)\addComponent(self.okJButton_pTimeIntervalActionScriptConditionJPanel))\addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout\createSequentialGroup()\addGap(32, 32, 32)\addGroup(timeIntervalActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(timeIntervalActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel2_pTimeIntervalActionScriptConditionJPanel)\addGap(16, 16, 16)\addComponent(self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 85, require('java.lang.Short').MAX_VALUE))\addComponent(self.titleJLabel_pTimeIntervalActionScriptConditionJPanel))))\addContainerGap(36, require('java.lang.Short').MAX_VALUE)))
  timeIntervalActionJDialogLayout\setVerticalGroup(timeIntervalActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(timeIntervalActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.titleJLabel_pTimeIntervalActionScriptConditionJPanel)\addGap(20, 20, 20)\addGroup(timeIntervalActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel2_pTimeIntervalActionScriptConditionJPanel)\addComponent(self.timeIntervalJTextField_pTimeIntervalActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addGap(15, 15, 15)\addComponent(self.okJButton_pTimeIntervalActionScriptConditionJPanel)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel\setText('Edit')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.timeIntervalActionJButtonActionPerformed and self or java_outer_self)\timeIntervalActionJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel\addActionListener((jm_fn_7)())
  self.jLabel1_pTimeIntervalActionScriptConditionJPanel\setText('Time Interval:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1_pTimeIntervalActionScriptConditionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pTimeIntervalActionScriptConditionJPanel)\addComponent(self.timeIntervalActionJButton_pTimeIntervalActionScriptConditionJPanel)))
  return
java_overload(TimeIntervalActionScriptConditionJPanel, 'initComponents', 0, nil, '')
TimeIntervalActionScriptConditionJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getTimeIntervalActionJDialog()\setVisible(false)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(TimeIntervalActionScriptConditionJPanel, 'okJButtonActionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
TimeIntervalActionScriptConditionJPanel.timeIntervalActionJButtonActionPerformed = (evt) =>
  self\getTimeIntervalActionJDialog()\setVisible(true)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(TimeIntervalActionScriptConditionJPanel, 'timeIntervalActionJButtonActionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
return TimeIntervalActionScriptConditionJPanel

