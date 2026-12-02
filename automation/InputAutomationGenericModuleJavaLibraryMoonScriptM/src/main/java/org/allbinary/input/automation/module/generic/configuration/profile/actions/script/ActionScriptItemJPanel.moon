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
ActionScriptItemJPanel.__index = ActionScriptItemJPanel
ActionScriptItemJPanel.className = 'ActionScriptItemJPanel'
ActionScriptItemJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel'
setmetatable(ActionScriptItemJPanel, {__index: JPanel})
ActionScriptItemJPanel._init_fields = =>
  if self.childActionScriptConditionJPanel == nil
    self.childActionScriptConditionJPanel = nil
  if self.newActionScriptConditionJPanel == nil
    self.newActionScriptConditionJPanel = nil
  if self.newActionScriptInputJPanel == nil
    self.newActionScriptInputJPanel = nil
  if self.removeJPanel == nil
    self.removeJPanel = nil
  if self.scriptItemJPanel == nil
    self.scriptItemJPanel = nil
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
  return self.newActionScriptInputJPanel
java_overload(ActionScriptItemJPanel, 'getNewActionScriptInputJPanel', 0)
ActionScriptItemJPanel.setNewActionScriptInputJPanel = (newActionScriptInputJPanel) =>
  self.newActionScriptInputJPanel = newActionScriptInputJPanel
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setNewActionScriptInputJPanel', 1, jm_fn_3)
ActionScriptItemJPanel.getRemoveJPanel = =>
  return self.removeJPanel
java_overload(ActionScriptItemJPanel, 'getRemoveJPanel', 0)
ActionScriptItemJPanel.setRemoveJPanel = (removeJPanel) =>
  self.removeJPanel = removeJPanel
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setRemoveJPanel', 1, jm_fn_4)
ActionScriptItemJPanel.getScriptItemJPanel = =>
  return self.scriptItemJPanel
java_overload(ActionScriptItemJPanel, 'getScriptItemJPanel', 0)
ActionScriptItemJPanel.setScriptItemJPanel = (scriptItemJPanel) =>
  self.scriptItemJPanel = scriptItemJPanel
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setScriptItemJPanel', 1, jm_fn_5)
ActionScriptItemJPanel.getNewActionScriptConditionJPanel = =>
  return self.newActionScriptConditionJPanel
java_overload(ActionScriptItemJPanel, 'getNewActionScriptConditionJPanel', 0)
ActionScriptItemJPanel.setNewActionScriptConditionJPanel = (newActionScriptConditionJPanel) =>
  self.newActionScriptConditionJPanel = newActionScriptConditionJPanel
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setNewActionScriptConditionJPanel', 1, jm_fn_6)
ActionScriptItemJPanel.getChildActionScriptConditionJPanel = =>
  return self.childActionScriptConditionJPanel
java_overload(ActionScriptItemJPanel, 'getChildActionScriptConditionJPanel', 0)
ActionScriptItemJPanel.setChildActionScriptConditionJPanel = (childActionScriptConditionJPanel) =>
  self.childActionScriptConditionJPanel = childActionScriptConditionJPanel
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(ActionScriptItemJPanel, 'setChildActionScriptConditionJPanel', 1, jm_fn_7)
ActionScriptItemJPanel.initComponents = =>
  self.newActionScriptInputJPanel = JPanel.new()
  self.childActionScriptConditionJPanel = JPanel.new()
  self.newActionScriptConditionJPanel = JPanel.new()
  self.scriptItemJPanel = JPanel.new()
  self.removeJPanel = JPanel.new()
  self.newActionScriptInputJPanel\setLayout(GridLayout.new(1, 0))
  childActionScriptConditionJPanelLayout = GroupLayout.new(self.childActionScriptConditionJPanel)
  self.childActionScriptConditionJPanel\setLayout(childActionScriptConditionJPanelLayout)
  childActionScriptConditionJPanelLayout\setHorizontalGroup(childActionScriptConditionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 229, require('java.lang.Short').MAX_VALUE))
  childActionScriptConditionJPanelLayout\setVerticalGroup(childActionScriptConditionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 8, require('java.lang.Short').MAX_VALUE))
  self.newActionScriptConditionJPanel\setLayout(GridLayout.new(1, 0))
  self.scriptItemJPanel\setLayout(GridLayout.new(1, 1))
  self.removeJPanel\setLayout(GridLayout.new(1, 1))
  self.removeJPanel\setMinimumSize(Dimension.new(30, 20))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.scriptItemJPanel, GroupLayout.PREFERRED_SIZE, 167, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.removeJPanel, GroupLayout.DEFAULT_SIZE, 56, require('java.lang.Short').MAX_VALUE))\addComponent(self.newActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.newActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.childActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.scriptItemJPanel, GroupLayout.DEFAULT_SIZE, 31, require('java.lang.Short').MAX_VALUE)\addComponent(self.removeJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.childActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, 28, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 30, GroupLayout.PREFERRED_SIZE)))
  return
java_overload(ActionScriptItemJPanel, 'initComponents', 0)
return ActionScriptItemJPanel

