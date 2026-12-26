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
-- package org.allbinary.graphics.form.item
CustomTextBox = {}
package.loaded['org.allbinary.graphics.form.item.CustomTextBox'] = CustomTextBox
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
GameCommandCanvas = require('org.allbinary.game.displayable.canvas.GameCommandCanvas')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
PlatformKeyFactory = java_lazy('org.allbinary.game.input.PlatformKeyFactory')
RawKeyEventListener = java_lazy('org.allbinary.game.input.event.RawKeyEventListener')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
TextItemVisitor = java_lazy('org.allbinary.graphics.form.item.validation.TextItemVisitor')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
ABTextFieldItem = java_lazy('org.allbinary.graphics.form.item.ABTextFieldItem')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
CustomTextBox.__index = CustomTextBox
CustomTextBox.className = 'CustomTextBox'
CustomTextBox.javaClassName = 'org.allbinary.graphics.form.item.CustomTextBox'
setmetatable(CustomTextBox, {__index: GameCommandCanvas})
CustomTextBox.java_implements = ' RawKeyEventListener '
CustomTextBox.java_interfaces = ->
  return {RawKeyEventListener}
CustomTextBox._init_fields = =>
  if self.textFieldItem_pCustomTextBox == nil
    self.textFieldItem_pCustomTextBox = nil
  self.inputFactory_pCustomTextBox = InputFactory.getInstance()
  return
CustomTextBox._jinit = (self, cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(GameCommandCanvas, self, cmdListener, label, backgroundBasicColor, foregroundBasicColor)
  CustomTextBox._init_fields(self)
  stringUtil = StringUtil.getInstance()
  textFieldItem = ABTextFieldItem.new(self, TextItemVisitor.new(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor)
  textFieldItem\setString(text)
  self.textFieldItem_pCustomTextBox = textFieldItem
  self\setTitle(label)
  return self
CustomTextBox.new = (...) ->
  self = setmetatable({}, CustomTextBox)
  CustomTextBox._jinit(self, ...)
  return self
CustomTextBox.submit = =>
  return
java_overload(CustomTextBox, 'submit', 0, nil, '')
CustomTextBox.onEventRaw = (keyCode, deviceId, repeated) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\appendint(keyCode)), self, 'onEvent')
  self\keyPressedByDevice(keyCode, deviceId)
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(CustomTextBox, 'onEventRaw', 3, jm_fn_3, 'INT:,INT:,BOOLEAN:')
CustomTextBox.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CustomTextBox, 'keyPressed', 1, jm_fn_4, 'INT:')
CustomTextBox.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CustomTextBox, 'keyReleased', 1, jm_fn_5, 'INT:')
CustomTextBox.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CustomTextBox, 'keyRepeated', 1, jm_fn_6, 'INT:')
CustomTextBox.keyPressedByDevice = (keyCode, deviceId) =>
  jm_fn_7 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\appendint(keyCode)), self, self.gameInputStrings.KEY_PRESSED)
    platformKeyFactory = PlatformKeyFactory.getInstance()
    input = self.inputFactory_pCustomTextBox\getInstanceById(keyCode)
    if platformKeyFactory\isSubmission(input)
      self\submit()
    else
      self.textFieldItem_pCustomTextBox\keyPressed(keyCode)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.KEY_PRESSED, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CustomTextBox, 'keyPressedByDevice', 2, jm_fn_8, 'INT:,INT:')
CustomTextBox.keyReleasedByDevice = (keyCode, deviceId) =>
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CustomTextBox, 'keyReleasedByDevice', 2, jm_fn_9, 'INT:,INT:')
CustomTextBox.paint = (graphics) =>
  graphics\setColor(self.backgroundColor)
  graphics\fillRect(0, 0, self.displayInfo\getLastWidth(), self.displayInfo\getLastHeight())
  graphics\setColor(self.foregroundColor)
  if not (J2MEUtil.isJ2ME())
    graphics\drawString(self\getTitle(), 8, 1, 0)
  self\paintXY(graphics, 8, (((graphics\getFont()\getHeight() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  java_super(GameCommandCanvas, 'paint', 1)(self, graphics)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CustomTextBox, 'paint', 1, jm_fn_10, 'ClassOrInterfaceType:Graphics')
CustomTextBox.paintXY = (graphics, x, y) =>
  self.textFieldItem_pCustomTextBox\paintXY(graphics, x, y)
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CustomTextBox, 'paintXY', 3, jm_fn_11, 'ClassOrInterfaceType:Graphics,INT:,INT:')
CustomTextBox.getTextFieldItem = =>
  return self.textFieldItem_pCustomTextBox
java_overload(CustomTextBox, 'getTextFieldItem', 0, nil, '')
return CustomTextBox

