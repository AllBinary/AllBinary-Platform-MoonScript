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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
ActionScriptItemJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel'] = ActionScriptItemJPanel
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
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JPanel = java_lazy('javax.swing.JPanel')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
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
ActionScriptItemJPanel.__index = ActionScriptItemJPanel
ActionScriptItemJPanel.className = 'ActionScriptItemJPanel'
ActionScriptItemJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel'
setmetatable(ActionScriptItemJPanel, {__index: JPanel})
ActionScriptItemJPanel._init_fields = =>
  if self.childActionScriptConditionJPanel_pActionScriptItemJPanel == nil
    self.childActionScriptConditionJPanel_pActionScriptItemJPanel = nil
  if self.newActionScriptConditionJPanel_pActionScriptItemJPanel == nil
    self.newActionScriptConditionJPanel_pActionScriptItemJPanel = nil
  if self.newActionScriptInputJPanel_pActionScriptItemJPanel == nil
    self.newActionScriptInputJPanel_pActionScriptItemJPanel = nil
  if self.removeJPanel_pActionScriptItemJPanel == nil
    self.removeJPanel_pActionScriptItemJPanel = nil
  if self.scriptItemJPanel_pActionScriptItemJPanel == nil
    self.scriptItemJPanel_pActionScriptItemJPanel = nil
  return
ActionScriptItemJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  ActionScriptItemJPanel._init_fields(self)
  self\initComponents()
  return self
ActionScriptItemJPanel.new = (...) ->
  self = setmetatable({}, ActionScriptItemJPanel)
  ActionScriptItemJPanel._jinit(self, ...)
  return self
ActionScriptItemJPanel.getNewActionScriptInputJPanel = =>
  return self.newActionScriptInputJPanel_pActionScriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getNewActionScriptInputJPanel', 0, nil, '')
ActionScriptItemJPanel.setNewActionScriptInputJPanel = (newActionScriptInputJPanel) =>
  self.newActionScriptInputJPanel_pActionScriptItemJPanel = newActionScriptInputJPanel
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setNewActionScriptInputJPanel', 1, jm_fn_3, 'ClassOrInterfaceType:JPanel')
ActionScriptItemJPanel.getRemoveJPanel = =>
  return self.removeJPanel_pActionScriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getRemoveJPanel', 0, nil, '')
ActionScriptItemJPanel.setRemoveJPanel = (removeJPanel) =>
  self.removeJPanel_pActionScriptItemJPanel = removeJPanel
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setRemoveJPanel', 1, jm_fn_4, 'ClassOrInterfaceType:JPanel')
ActionScriptItemJPanel.getScriptItemJPanel = =>
  return self.scriptItemJPanel_pActionScriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getScriptItemJPanel', 0, nil, '')
ActionScriptItemJPanel.setScriptItemJPanel = (scriptItemJPanel) =>
  self.scriptItemJPanel_pActionScriptItemJPanel = scriptItemJPanel
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setScriptItemJPanel', 1, jm_fn_5, 'ClassOrInterfaceType:JPanel')
ActionScriptItemJPanel.getNewActionScriptConditionJPanel = =>
  return self.newActionScriptConditionJPanel_pActionScriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getNewActionScriptConditionJPanel', 0, nil, '')
ActionScriptItemJPanel.setNewActionScriptConditionJPanel = (newActionScriptConditionJPanel) =>
  self.newActionScriptConditionJPanel_pActionScriptItemJPanel = newActionScriptConditionJPanel
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setNewActionScriptConditionJPanel', 1, jm_fn_6, 'ClassOrInterfaceType:JPanel')
ActionScriptItemJPanel.getChildActionScriptConditionJPanel = =>
  return self.childActionScriptConditionJPanel_pActionScriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getChildActionScriptConditionJPanel', 0, nil, '')
ActionScriptItemJPanel.setChildActionScriptConditionJPanel = (childActionScriptConditionJPanel) =>
  self.childActionScriptConditionJPanel_pActionScriptItemJPanel = childActionScriptConditionJPanel
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setChildActionScriptConditionJPanel', 1, jm_fn_7, 'ClassOrInterfaceType:JPanel')
ActionScriptItemJPanel.initComponents = =>
  self.newActionScriptInputJPanel_pActionScriptItemJPanel = JPanel.new()
  self.childActionScriptConditionJPanel_pActionScriptItemJPanel = JPanel.new()
  self.newActionScriptConditionJPanel_pActionScriptItemJPanel = JPanel.new()
  self.scriptItemJPanel_pActionScriptItemJPanel = JPanel.new()
  self.removeJPanel_pActionScriptItemJPanel = JPanel.new()
  self.newActionScriptInputJPanel_pActionScriptItemJPanel\setLayout(GridLayout.new(1, 0))
  childActionScriptConditionJPanelLayout = GroupLayout.new(self.childActionScriptConditionJPanel_pActionScriptItemJPanel)
  self.childActionScriptConditionJPanel_pActionScriptItemJPanel\setLayout(childActionScriptConditionJPanelLayout)
  childActionScriptConditionJPanelLayout\setHorizontalGroup(childActionScriptConditionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 229, require('java.lang.Short').MAX_VALUE))
  childActionScriptConditionJPanelLayout\setVerticalGroup(childActionScriptConditionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 8, require('java.lang.Short').MAX_VALUE))
  self.newActionScriptConditionJPanel_pActionScriptItemJPanel\setLayout(GridLayout.new(1, 0))
  self.scriptItemJPanel_pActionScriptItemJPanel\setLayout(GridLayout.new(1, 1))
  self.removeJPanel_pActionScriptItemJPanel\setLayout(GridLayout.new(1, 1))
  self.removeJPanel_pActionScriptItemJPanel\setMinimumSize(Dimension.new(30, 20))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.scriptItemJPanel_pActionScriptItemJPanel, GroupLayout.PREFERRED_SIZE, 167, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.removeJPanel_pActionScriptItemJPanel, GroupLayout.DEFAULT_SIZE, 56, require('java.lang.Short').MAX_VALUE))\addComponent(self.newActionScriptInputJPanel_pActionScriptItemJPanel, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.newActionScriptConditionJPanel_pActionScriptItemJPanel, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.childActionScriptConditionJPanel_pActionScriptItemJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.scriptItemJPanel_pActionScriptItemJPanel, GroupLayout.DEFAULT_SIZE, 31, require('java.lang.Short').MAX_VALUE)\addComponent(self.removeJPanel_pActionScriptItemJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.childActionScriptConditionJPanel_pActionScriptItemJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newActionScriptConditionJPanel_pActionScriptItemJPanel, GroupLayout.PREFERRED_SIZE, 28, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newActionScriptInputJPanel_pActionScriptItemJPanel, GroupLayout.PREFERRED_SIZE, 30, GroupLayout.PREFERRED_SIZE)))
  return
java_overload(ActionScriptItemJPanel, 'initComponents', 0, nil, '')
return ActionScriptItemJPanel

