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
-- package org.allbinary.graphics.j2me.workarea.tools
ToolJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.ToolJPanel'] = ToolJPanel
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
Font = java_lazy('java.awt.Font')
GridLayout = java_lazy('java.awt.GridLayout')
MouseAdapter = java_lazy('java.awt.event.MouseAdapter')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
JButton = java_lazy('javax.swing.JButton')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
ToolFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.ToolFactory')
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
ToolJPanel.__index = ToolJPanel
ToolJPanel.className = 'ToolJPanel'
ToolJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.ToolJPanel'
setmetatable(ToolJPanel, {__index: JPanel})
ToolJPanel._init_fields = =>
  if self.arcJButton_pToolJPanel == nil
    self.arcJButton_pToolJPanel = nil
  if self.charJButton_pToolJPanel == nil
    self.charJButton_pToolJPanel = nil
  if self.colorJList_pToolJPanel == nil
    self.colorJList_pToolJPanel = nil
  if self.colorJPanel_pToolJPanel == nil
    self.colorJPanel_pToolJPanel = nil
  if self.dottedArcJButton_pToolJPanel == nil
    self.dottedArcJButton_pToolJPanel = nil
  if self.dottedFillArcJButton_pToolJPanel == nil
    self.dottedFillArcJButton_pToolJPanel = nil
  if self.dottedFillRectJButton_pToolJPanel == nil
    self.dottedFillRectJButton_pToolJPanel = nil
  if self.dottedFillRountRectJButton_pToolJPanel == nil
    self.dottedFillRountRectJButton_pToolJPanel = nil
  if self.dottedLineJButton_pToolJPanel == nil
    self.dottedLineJButton_pToolJPanel = nil
  if self.dottedRectButton_pToolJPanel == nil
    self.dottedRectButton_pToolJPanel = nil
  if self.fillArcJButton_pToolJPanel == nil
    self.fillArcJButton_pToolJPanel = nil
  if self.fillRectJButton_pToolJPanel == nil
    self.fillRectJButton_pToolJPanel = nil
  if self.fillRoundRectJButton_pToolJPanel == nil
    self.fillRoundRectJButton_pToolJPanel = nil
  if self.imageJButton_pToolJPanel == nil
    self.imageJButton_pToolJPanel = nil
  if self.lineJButton_pToolJPanel == nil
    self.lineJButton_pToolJPanel = nil
  if self.rectJButton_pToolJPanel == nil
    self.rectJButton_pToolJPanel = nil
  if self.roundRectJButton_pToolJPanel == nil
    self.roundRectJButton_pToolJPanel = nil
  if self.stringJButton_pToolJPanel == nil
    self.stringJButton_pToolJPanel = nil
  return
ToolJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  ToolJPanel._init_fields(self)
  self\initComponents()
  return self
ToolJPanel.new = (...) ->
  self = setmetatable({}, ToolJPanel)
  ToolJPanel._jinit(self, ...)
  return self
ToolJPanel.initComponents = =>
  self.lineJButton_pToolJPanel = JButton.new()
  self.rectJButton_pToolJPanel = JButton.new()
  self.arcJButton_pToolJPanel = JButton.new()
  self.stringJButton_pToolJPanel = JButton.new()
  self.charJButton_pToolJPanel = JButton.new()
  self.roundRectJButton_pToolJPanel = JButton.new()
  self.imageJButton_pToolJPanel = JButton.new()
  self.fillArcJButton_pToolJPanel = JButton.new()
  self.fillRectJButton_pToolJPanel = JButton.new()
  self.fillRoundRectJButton_pToolJPanel = JButton.new()
  self.dottedLineJButton_pToolJPanel = JButton.new()
  self.dottedRectButton_pToolJPanel = JButton.new()
  self.dottedArcJButton_pToolJPanel = JButton.new()
  self.dottedFillRectJButton_pToolJPanel = JButton.new()
  self.dottedFillArcJButton_pToolJPanel = JButton.new()
  self.dottedFillRountRectJButton_pToolJPanel = JButton.new()
  self.colorJPanel_pToolJPanel = JPanel.new()
  self.colorJList_pToolJPanel = JList.new()
  self\setLayout(GridLayout.new(17, 1))
  self.lineJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.lineJButton_pToolJPanel\setText(LinesGraphicItem.getStaticName())
  jm_fn_3 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.lineJButtonMouseClicked and self or java_outer_self)\lineJButtonMouseClicked(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_4, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.lineJButton_pToolJPanel\addMouseListener((jm_fn_3)())
  self\add(self.lineJButton_pToolJPanel)
  self.rectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.rectJButton_pToolJPanel\setText('Rect')
  jm_fn_5 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.rectJButtonMouseClicked and self or java_outer_self)\rectJButtonMouseClicked(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_6, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.rectJButton_pToolJPanel\addMouseListener((jm_fn_5)())
  self\add(self.rectJButton_pToolJPanel)
  self.arcJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.arcJButton_pToolJPanel\setText('Arc')
  jm_fn_7 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.arcJButtonMousePressed and self or java_outer_self)\arcJButtonMousePressed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_8, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.arcJButton_pToolJPanel\addMouseListener((jm_fn_7)())
  self\add(self.arcJButton_pToolJPanel)
  self.stringJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.stringJButton_pToolJPanel\setText('String')
  jm_fn_9 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.stringJButtonMousePressed and self or java_outer_self)\stringJButtonMousePressed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_10, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.stringJButton_pToolJPanel\addMouseListener((jm_fn_9)())
  self\add(self.stringJButton_pToolJPanel)
  self.charJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.charJButton_pToolJPanel\setText('Char')
  jm_fn_11 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.charJButtonMousePressed and self or java_outer_self)\charJButtonMousePressed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_12, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.charJButton_pToolJPanel\addMouseListener((jm_fn_11)())
  self\add(self.charJButton_pToolJPanel)
  self.roundRectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.roundRectJButton_pToolJPanel\setText('Round Rect')
  jm_fn_13 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.roundRectJButtonMousePressed and self or java_outer_self)\roundRectJButtonMousePressed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_14, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.roundRectJButton_pToolJPanel\addMouseListener((jm_fn_13)())
  self\add(self.roundRectJButton_pToolJPanel)
  self.imageJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.imageJButton_pToolJPanel\setText('Image')
  jm_fn_15 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.imageJButtonMousePressed and self or java_outer_self)\imageJButtonMousePressed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_16, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.imageJButton_pToolJPanel\addMouseListener((jm_fn_15)())
  self\add(self.imageJButton_pToolJPanel)
  self.fillArcJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.fillArcJButton_pToolJPanel\setText('Fill Arc')
  jm_fn_17 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillArcJButtonMousePressed and self or java_outer_self)\fillArcJButtonMousePressed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_18, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.fillArcJButton_pToolJPanel\addMouseListener((jm_fn_17)())
  self\add(self.fillArcJButton_pToolJPanel)
  self.fillRectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.fillRectJButton_pToolJPanel\setText('Fill Rect')
  jm_fn_19 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillRectJButtonMousePressed and self or java_outer_self)\fillRectJButtonMousePressed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_20, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.fillRectJButton_pToolJPanel\addMouseListener((jm_fn_19)())
  self\add(self.fillRectJButton_pToolJPanel)
  self.fillRoundRectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.fillRoundRectJButton_pToolJPanel\setText('Fill Rnd Rect')
  jm_fn_21 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillRoundRectJButtonMousePressed and self or java_outer_self)\fillRoundRectJButtonMousePressed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_22, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.fillRoundRectJButton_pToolJPanel\addMouseListener((jm_fn_21)())
  self\add(self.fillRoundRectJButton_pToolJPanel)
  self.dottedLineJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedLineJButton_pToolJPanel\setText('Dot Line')
  jm_fn_23 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedLineJButtonMousePressed and self or java_outer_self)\dottedLineJButtonMousePressed(evt)
      return
    jm_fn_24 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_24, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedLineJButton_pToolJPanel\addMouseListener((jm_fn_23)())
  self\add(self.dottedLineJButton_pToolJPanel)
  self.dottedRectButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedRectButton_pToolJPanel\setText('Dot Rect')
  jm_fn_25 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedRectButtonMousePressed and self or java_outer_self)\dottedRectButtonMousePressed(evt)
      return
    jm_fn_26 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_26, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedRectButton_pToolJPanel\addMouseListener((jm_fn_25)())
  self\add(self.dottedRectButton_pToolJPanel)
  self.dottedArcJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedArcJButton_pToolJPanel\setText('Dot Arc')
  jm_fn_27 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedArcJButtonMousePressed and self or java_outer_self)\dottedArcJButtonMousePressed(evt)
      return
    jm_fn_28 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_28, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedArcJButton_pToolJPanel\addMouseListener((jm_fn_27)())
  self\add(self.dottedArcJButton_pToolJPanel)
  self.dottedFillRectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillRectJButton_pToolJPanel\setText('Dot Fill Rect')
  jm_fn_29 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillRectJButtonMousePressed and self or java_outer_self)\dottedFillRectJButtonMousePressed(evt)
      return
    jm_fn_30 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_30, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedFillRectJButton_pToolJPanel\addMouseListener((jm_fn_29)())
  self\add(self.dottedFillRectJButton_pToolJPanel)
  self.dottedFillArcJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillArcJButton_pToolJPanel\setText('Dot Fill Arc')
  jm_fn_31 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillArcJButtonMousePressed and self or java_outer_self)\dottedFillArcJButtonMousePressed(evt)
      return
    jm_fn_32 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_32, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedFillArcJButton_pToolJPanel\addMouseListener((jm_fn_31)())
  self\add(self.dottedFillArcJButton_pToolJPanel)
  self.dottedFillRountRectJButton_pToolJPanel\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillRountRectJButton_pToolJPanel\setText('Dot Fill Rnd Rect')
  jm_fn_33 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillRountRectJButtonMousePressed and self or java_outer_self)\dottedFillRountRectJButtonMousePressed(evt)
      return
    jm_fn_34 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_34, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.dottedFillRountRectJButton_pToolJPanel\addMouseListener((jm_fn_33)())
  self\add(self.dottedFillRountRectJButton_pToolJPanel)
  self.colorJPanel_pToolJPanel\setLayout(GridLayout.new(1, 1))
  self.colorJPanel_pToolJPanel\add(self.colorJList_pToolJPanel)
  self\add(self.colorJPanel_pToolJPanel)
  return
java_overload(ToolJPanel, 'initComponents', 0, nil, '')
ToolJPanel.dottedFillRountRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillRountRectJButton_pToolJPanel\getText())
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillRountRectJButtonMousePressed', 1, jm_fn_35, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.dottedFillArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillArcJButton_pToolJPanel\getText())
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillArcJButtonMousePressed', 1, jm_fn_36, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.dottedFillRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillRectJButton_pToolJPanel\getText())
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillRectJButtonMousePressed', 1, jm_fn_37, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.dottedArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedArcJButton_pToolJPanel\getText())
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedArcJButtonMousePressed', 1, jm_fn_38, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.dottedRectButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedRectButton_pToolJPanel\getText())
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedRectButtonMousePressed', 1, jm_fn_39, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.dottedLineJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedLineJButton_pToolJPanel\getText())
  return
do
  jm_fn_40 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedLineJButtonMousePressed', 1, jm_fn_40, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.fillRoundRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillRoundRectJButton_pToolJPanel\getText())
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillRoundRectJButtonMousePressed', 1, jm_fn_41, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.fillRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillRectJButton_pToolJPanel\getText())
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillRectJButtonMousePressed', 1, jm_fn_42, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.fillArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillArcJButton_pToolJPanel\getText())
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillArcJButtonMousePressed', 1, jm_fn_43, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.imageJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.imageJButton_pToolJPanel\getText())
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'imageJButtonMousePressed', 1, jm_fn_44, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.roundRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.roundRectJButton_pToolJPanel\getText())
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'roundRectJButtonMousePressed', 1, jm_fn_45, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.charJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.charJButton_pToolJPanel\getText())
  return
do
  jm_fn_46 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'charJButtonMousePressed', 1, jm_fn_46, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.stringJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.stringJButton_pToolJPanel\getText())
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'stringJButtonMousePressed', 1, jm_fn_47, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.arcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.arcJButton_pToolJPanel\getText())
  return
do
  jm_fn_48 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'arcJButtonMousePressed', 1, jm_fn_48, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.rectJButtonMouseClicked = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.rectJButton_pToolJPanel\getText())
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'rectJButtonMouseClicked', 1, jm_fn_49, 'ClassOrInterfaceType:MouseEvent')
ToolJPanel.lineJButtonMouseClicked = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.lineJButton_pToolJPanel\getText())
  return
do
  jm_fn_50 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'lineJButtonMouseClicked', 1, jm_fn_50, 'ClassOrInterfaceType:MouseEvent')
return ToolJPanel

