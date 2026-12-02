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
-- package org.allbinary.graphics.j2me.workarea.properties
PropertiesJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel'] = PropertiesJPanel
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
swing = java_lazy('javax.swing')
Font = java_lazy('java.awt.Font')
GridLayout = java_lazy('java.awt.GridLayout')
JButton = java_lazy('javax.swing.JButton')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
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
PropertiesJPanel.__index = PropertiesJPanel
PropertiesJPanel.className = 'PropertiesJPanel'
PropertiesJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel'
setmetatable(PropertiesJPanel, {__index: JPanel})
PropertiesJPanel._init_fields = =>
  if self.rotateJButton == nil
    self.rotateJButton = nil
  if self.copyVerticalJButton == nil
    self.copyVerticalJButton = nil
  if self.leftJButton == nil
    self.leftJButton = nil
  if self.rotateJPanel == nil
    self.rotateJPanel = nil
  if self.angleJTextField == nil
    self.angleJTextField = nil
  if self.workAreaPropertiesJPanel == nil
    self.workAreaPropertiesJPanel = nil
  if self.modifierJPanel == nil
    self.modifierJPanel = nil
  if self.upJButton == nil
    self.upJButton = nil
  if self.jPanel8 == nil
    self.jPanel8 = nil
  if self.downJButton == nil
    self.downJButton = nil
  if self.jPanel7 == nil
    self.jPanel7 = nil
  if self.rightJButton == nil
    self.rightJButton = nil
  if self.copyHorizontalJButton == nil
    self.copyHorizontalJButton = nil
  return
PropertiesJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  PropertiesJPanel._init_fields(self)
  self\initComponents()
  return self
PropertiesJPanel.new = (...) ->
  self = setmetatable({}, PropertiesJPanel)
  PropertiesJPanel._jinit(self, ...)
  return self
PropertiesJPanel.set = (panel) =>
  self.workAreaPropertiesJPanel\add(panel)
  self\repaint()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(PropertiesJPanel, 'set', 1, jm_fn_3)
PropertiesJPanel.initComponents = =>
  self.workAreaPropertiesJPanel = JPanel.new()
  self.modifierJPanel = JPanel.new()
  self.copyVerticalJButton = JButton.new()
  self.copyHorizontalJButton = JButton.new()
  self.rotateJPanel = JPanel.new()
  self.rotateJButton = JButton.new()
  self.angleJTextField = JTextField.new()
  self.jPanel7 = JPanel.new()
  self.upJButton = JButton.new()
  self.downJButton = JButton.new()
  self.jPanel8 = JPanel.new()
  self.leftJButton = JButton.new()
  self.rightJButton = JButton.new()
  self\setLayout(GridLayout.new(2, 1))
  self.workAreaPropertiesJPanel\setLayout(GridLayout.new())
  self\add(self.workAreaPropertiesJPanel)
  self.modifierJPanel\setLayout(GridLayout.new(6, 0))
  self.copyVerticalJButton\setFont(Font.new('Dialog', 0, 10))
  self.copyVerticalJButton\setText('Copy Vertical')
  self.modifierJPanel\add(self.copyVerticalJButton)
  self.copyHorizontalJButton\setFont(Font.new('Dialog', 0, 10))
  self.copyHorizontalJButton\setText('Copy Horizontal')
  self.modifierJPanel\add(self.copyHorizontalJButton)
  self.rotateJPanel\setLayout(GridLayout.new(1, 2))
  self.rotateJButton\setFont(Font.new('Dialog', 0, 10))
  self.rotateJButton\setText('Rotate')
  self.rotateJPanel\add(self.rotateJButton)
  self.angleJTextField\setText('Angle')
  self.rotateJPanel\add(self.angleJTextField)
  self.modifierJPanel\add(self.rotateJPanel)
  self.jPanel7\setLayout(GridLayout.new(1, 2))
  self.upJButton\setFont(Font.new('Dialog', 0, 10))
  self.upJButton\setText('Up')
  self.jPanel7\add(self.upJButton)
  self.downJButton\setFont(Font.new('Dialog', 0, 10))
  self.downJButton\setText('Down')
  self.jPanel7\add(self.downJButton)
  self.modifierJPanel\add(self.jPanel7)
  self.jPanel8\setLayout(GridLayout.new(1, 2))
  self.leftJButton\setFont(Font.new('Dialog', 0, 10))
  self.leftJButton\setText('Left')
  self.jPanel8\add(self.leftJButton)
  self.rightJButton\setFont(Font.new('Dialog', 0, 10))
  self.rightJButton\setText('Right')
  self.jPanel8\add(self.rightJButton)
  self.modifierJPanel\add(self.jPanel8)
  self\add(self.modifierJPanel)
  return
java_overload(PropertiesJPanel, 'initComponents', 0)
return PropertiesJPanel

