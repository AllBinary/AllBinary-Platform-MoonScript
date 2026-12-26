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
PropertiesJPanel.__index = PropertiesJPanel
PropertiesJPanel.className = 'PropertiesJPanel'
PropertiesJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel'
setmetatable(PropertiesJPanel, {__index: JPanel})
PropertiesJPanel._init_fields = =>
  if self.rotateJButton_pPropertiesJPanel == nil
    self.rotateJButton_pPropertiesJPanel = nil
  if self.copyVerticalJButton_pPropertiesJPanel == nil
    self.copyVerticalJButton_pPropertiesJPanel = nil
  if self.leftJButton_pPropertiesJPanel == nil
    self.leftJButton_pPropertiesJPanel = nil
  if self.rotateJPanel_pPropertiesJPanel == nil
    self.rotateJPanel_pPropertiesJPanel = nil
  if self.angleJTextField_pPropertiesJPanel == nil
    self.angleJTextField_pPropertiesJPanel = nil
  if self.workAreaPropertiesJPanel_pPropertiesJPanel == nil
    self.workAreaPropertiesJPanel_pPropertiesJPanel = nil
  if self.modifierJPanel_pPropertiesJPanel == nil
    self.modifierJPanel_pPropertiesJPanel = nil
  if self.upJButton_pPropertiesJPanel == nil
    self.upJButton_pPropertiesJPanel = nil
  if self.jPanel8_pPropertiesJPanel == nil
    self.jPanel8_pPropertiesJPanel = nil
  if self.downJButton_pPropertiesJPanel == nil
    self.downJButton_pPropertiesJPanel = nil
  if self.jPanel7_pPropertiesJPanel == nil
    self.jPanel7_pPropertiesJPanel = nil
  if self.rightJButton_pPropertiesJPanel == nil
    self.rightJButton_pPropertiesJPanel = nil
  if self.copyHorizontalJButton_pPropertiesJPanel == nil
    self.copyHorizontalJButton_pPropertiesJPanel = nil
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
  self.workAreaPropertiesJPanel_pPropertiesJPanel\add(panel)
  self\repaint()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(PropertiesJPanel, 'set', 1, jm_fn_3, 'ClassOrInterfaceType:JPanel')
PropertiesJPanel.initComponents = =>
  self.workAreaPropertiesJPanel_pPropertiesJPanel = JPanel.new()
  self.modifierJPanel_pPropertiesJPanel = JPanel.new()
  self.copyVerticalJButton_pPropertiesJPanel = JButton.new()
  self.copyHorizontalJButton_pPropertiesJPanel = JButton.new()
  self.rotateJPanel_pPropertiesJPanel = JPanel.new()
  self.rotateJButton_pPropertiesJPanel = JButton.new()
  self.angleJTextField_pPropertiesJPanel = JTextField.new()
  self.jPanel7_pPropertiesJPanel = JPanel.new()
  self.upJButton_pPropertiesJPanel = JButton.new()
  self.downJButton_pPropertiesJPanel = JButton.new()
  self.jPanel8_pPropertiesJPanel = JPanel.new()
  self.leftJButton_pPropertiesJPanel = JButton.new()
  self.rightJButton_pPropertiesJPanel = JButton.new()
  self\setLayout(GridLayout.new(2, 1))
  self.workAreaPropertiesJPanel_pPropertiesJPanel\setLayout(GridLayout.new())
  self\add(self.workAreaPropertiesJPanel_pPropertiesJPanel)
  self.modifierJPanel_pPropertiesJPanel\setLayout(GridLayout.new(6, 0))
  self.copyVerticalJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.copyVerticalJButton_pPropertiesJPanel\setText('Copy Vertical')
  self.modifierJPanel_pPropertiesJPanel\add(self.copyVerticalJButton_pPropertiesJPanel)
  self.copyHorizontalJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.copyHorizontalJButton_pPropertiesJPanel\setText('Copy Horizontal')
  self.modifierJPanel_pPropertiesJPanel\add(self.copyHorizontalJButton_pPropertiesJPanel)
  self.rotateJPanel_pPropertiesJPanel\setLayout(GridLayout.new(1, 2))
  self.rotateJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.rotateJButton_pPropertiesJPanel\setText('Rotate')
  self.rotateJPanel_pPropertiesJPanel\add(self.rotateJButton_pPropertiesJPanel)
  self.angleJTextField_pPropertiesJPanel\setText('Angle')
  self.rotateJPanel_pPropertiesJPanel\add(self.angleJTextField_pPropertiesJPanel)
  self.modifierJPanel_pPropertiesJPanel\add(self.rotateJPanel_pPropertiesJPanel)
  self.jPanel7_pPropertiesJPanel\setLayout(GridLayout.new(1, 2))
  self.upJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.upJButton_pPropertiesJPanel\setText('Up')
  self.jPanel7_pPropertiesJPanel\add(self.upJButton_pPropertiesJPanel)
  self.downJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.downJButton_pPropertiesJPanel\setText('Down')
  self.jPanel7_pPropertiesJPanel\add(self.downJButton_pPropertiesJPanel)
  self.modifierJPanel_pPropertiesJPanel\add(self.jPanel7_pPropertiesJPanel)
  self.jPanel8_pPropertiesJPanel\setLayout(GridLayout.new(1, 2))
  self.leftJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.leftJButton_pPropertiesJPanel\setText('Left')
  self.jPanel8_pPropertiesJPanel\add(self.leftJButton_pPropertiesJPanel)
  self.rightJButton_pPropertiesJPanel\setFont(Font.new('Dialog', 0, 10))
  self.rightJButton_pPropertiesJPanel\setText('Right')
  self.jPanel8_pPropertiesJPanel\add(self.rightJButton_pPropertiesJPanel)
  self.modifierJPanel_pPropertiesJPanel\add(self.jPanel8_pPropertiesJPanel)
  self\add(self.modifierJPanel_pPropertiesJPanel)
  return
java_overload(PropertiesJPanel, 'initComponents', 0, nil, '')
return PropertiesJPanel

