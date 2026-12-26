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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
GenericProfileActionJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel'] = GenericProfileActionJPanel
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
JTreeInterfaceFactory = java_lazy('org.allbinary.input.automation.actions.script.JTreeInterfaceFactory')
AlwaysActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition')
ColorAtActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition')
ProfileActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface')
TimeIntervalActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition')
GenericProfileActionScriptJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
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
GenericProfileActionJPanel.__index = GenericProfileActionJPanel
GenericProfileActionJPanel.className = 'GenericProfileActionJPanel'
GenericProfileActionJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel'
setmetatable(GenericProfileActionJPanel, {__index: JPanel})
GenericProfileActionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.genericProfileAction_pGenericProfileActionJPanel == nil
    self.genericProfileAction_pGenericProfileActionJPanel = nil
  if self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel == nil
    self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel = nil
  if self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel == nil
    self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel = nil
  if self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel == nil
    self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel = nil
  if self.ifJLabel_pGenericProfileActionJPanel == nil
    self.ifJLabel_pGenericProfileActionJPanel = nil
  if self.newAlwaysJButton_pGenericProfileActionJPanel == nil
    self.newAlwaysJButton_pGenericProfileActionJPanel = nil
  if self.newColorAtJButton_pGenericProfileActionJPanel == nil
    self.newColorAtJButton_pGenericProfileActionJPanel = nil
  if self.newTimeIntervalJButton_pGenericProfileActionJPanel == nil
    self.newTimeIntervalJButton_pGenericProfileActionJPanel = nil
  return
GenericProfileActionJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericProfileActionJPanel._init_fields(self)
  self\initComponents()
  return self
GenericProfileActionJPanel.new = (...) ->
  self = setmetatable({}, GenericProfileActionJPanel)
  GenericProfileActionJPanel._jinit(self, ...)
  return self
GenericProfileActionJPanel.updateProfileActionUI = =>
  self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel\removeAll()
  genericProfileActionScriptJPanel = GenericProfileActionScriptJPanel.new()
  JTreeInterfaceFactory.getInstance()\set(genericProfileActionScriptJPanel)
  self\setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel)
  self\getGenericProfileActionScriptJPanel()\setGenericProfileActionScript(self\getGenericProfileAction()\getGenericProfileActionScript())
  self\getGenericProfileActionScriptJPanel()\updateJTree()
  layout = self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel\getLayout()
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
  self.logUtil\putF('Updated UI', self, 'updateUI')
  return
java_overload(GenericProfileActionJPanel, 'updateProfileActionUI', 0, nil, '')
GenericProfileActionJPanel.getGenericProfileAction = =>
  return self.genericProfileAction_pGenericProfileActionJPanel
java_overload(GenericProfileActionJPanel, 'getGenericProfileAction', 0, nil, '')
GenericProfileActionJPanel.setGenericProfileAction = (genericProfileAction) =>
  self.genericProfileAction_pGenericProfileActionJPanel = genericProfileAction
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileAction'))
  java_overload(GenericProfileActionJPanel, 'setGenericProfileAction', 1, jm_fn_3, 'ClassOrInterfaceType:GenericProfileAction')
GenericProfileActionJPanel.getGenericProfileActionScriptJPanel = =>
  return self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel
java_overload(GenericProfileActionJPanel, 'getGenericProfileActionScriptJPanel', 0, nil, '')
GenericProfileActionJPanel.setGenericProfileActionScriptJPanel = (genericProfileActionScriptJPanel) =>
  self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel = genericProfileActionScriptJPanel
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionScriptJPanel'))
  java_overload(GenericProfileActionJPanel, 'setGenericProfileActionScriptJPanel', 1, jm_fn_4, 'ClassOrInterfaceType:GenericProfileActionScriptJPanel')
GenericProfileActionJPanel.initComponents = =>
  self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel = JScrollPane.new()
  self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel = JPanel.new()
  self.ifJLabel_pGenericProfileActionJPanel = JLabel.new()
  self.newColorAtJButton_pGenericProfileActionJPanel = JButton.new()
  self.newTimeIntervalJButton_pGenericProfileActionJPanel = JButton.new()
  self.newAlwaysJButton_pGenericProfileActionJPanel = JButton.new()
  self\setMinimumSize(Dimension.new(440, 275))
  self\setPreferredSize(Dimension.new(440, 275))
  self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel\setPreferredSize(Dimension.new(474, 270))
  self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel\setMinimumSize(Dimension.new(400, 200))
  blankProfileActionScriptJPanelLayout = GroupLayout.new(self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel)
  self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel\setLayout(blankProfileActionScriptJPanelLayout)
  blankProfileActionScriptJPanelLayout\setHorizontalGroup(blankProfileActionScriptJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 9996, require('java.lang.Short').MAX_VALUE))
  blankProfileActionScriptJPanelLayout\setVerticalGroup(blankProfileActionScriptJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 9967, require('java.lang.Short').MAX_VALUE))
  self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel\setViewportView(self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel)
  self.ifJLabel_pGenericProfileActionJPanel\setText('Conditions:')
  self.newColorAtJButton_pGenericProfileActionJPanel\setText('Color Range At')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newColorAtJButtonActionPerformed and self or java_outer_self)\newColorAtJButtonActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newColorAtJButton_pGenericProfileActionJPanel\addActionListener((jm_fn_5)())
  self.newTimeIntervalJButton_pGenericProfileActionJPanel\setText('Time Interval')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newTimeIntervalJButtonActionPerformed and self or java_outer_self)\newTimeIntervalJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newTimeIntervalJButton_pGenericProfileActionJPanel\addActionListener((jm_fn_7)())
  self.newAlwaysJButton_pGenericProfileActionJPanel\setText('Always On/Off')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newAlwaysJButtonActionPerformed and self or java_outer_self)\newAlwaysJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newAlwaysJButton_pGenericProfileActionJPanel\addActionListener((jm_fn_9)())
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.ifJLabel_pGenericProfileActionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newColorAtJButton_pGenericProfileActionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newTimeIntervalJButton_pGenericProfileActionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newAlwaysJButton_pGenericProfileActionJPanel)\addContainerGap(61, require('java.lang.Short').MAX_VALUE))\addComponent(self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, 440, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.ifJLabel_pGenericProfileActionJPanel, GroupLayout.PREFERRED_SIZE, 14, GroupLayout.PREFERRED_SIZE)\addComponent(self.newColorAtJButton_pGenericProfileActionJPanel)\addComponent(self.newTimeIntervalJButton_pGenericProfileActionJPanel)\addComponent(self.newAlwaysJButton_pGenericProfileActionJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(GenericProfileActionJPanel, 'initComponents', 0, nil, '')
GenericProfileActionJPanel.newTimeIntervalJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New Time Interval Action Condition', self, 'newTimeIntervalJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(TimeIntervalActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newTimeIntervalJButtonActionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
GenericProfileActionJPanel.newAlwaysJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New EveryTime Action Condition', self, 'newEveryTimeJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(AlwaysActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newAlwaysJButtonActionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
GenericProfileActionJPanel.newColorAtJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New Color At Action Condition', self, 'newColorAtJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(ColorAtActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newColorAtJButtonActionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
return GenericProfileActionJPanel

