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
-- package org.allbinary.game.ag.layer.hud.basic
NumberStringHud = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.NumberStringHud'] = NumberStringHud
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicHud = require('org.allbinary.game.graphics.hud.BasicHud')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
local java_chars
java_chars = (text) ->
  chars = {}
  for index = 1, #text
    chars[index] = string.sub(text, index, index)
  return chars
NumberStringHud.__index = NumberStringHud
NumberStringHud.className = 'NumberStringHud'
NumberStringHud.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.NumberStringHud'
setmetatable(NumberStringHud, {__index: BasicHud})
NumberStringHud.java_implements = ' PaintableInterface '
NumberStringHud.java_interfaces = ->
  return {PaintableInterface}
NumberStringHud._init_fields = =>
  if self.primitiveLongUtil_pNumberStringHud == nil
    self.primitiveLongUtil_pNumberStringHud = nil
  if self.prependString_pNumberStringHud == nil
    self.prependString_pNumberStringHud = nil
  if self.PREPEND_STRING_pNumberStringHud == nil
    self.PREPEND_STRING_pNumberStringHud = nil
  if self.value_pNumberStringHud == nil
    self.value_pNumberStringHud = 0
  if self.max_pNumberStringHud == nil
    self.max_pNumberStringHud = 0
  if self.offset_pNumberStringHud == nil
    self.offset_pNumberStringHud = 0
  if self.valueString_pNumberStringHud == nil
    self.valueString_pNumberStringHud = nil
  if self.valueTotalDigits_pNumberStringHud == nil
    self.valueTotalDigits_pNumberStringHud = 0
  return
NumberStringHud._jinit = (self, prependString, max, location, direction, bufferZone, basicColor) ->
  java_super_init(BasicHud, self, location, direction, bufferZone, basicColor)
  NumberStringHud._init_fields(self)
  self.prependString_pNumberStringHud = prependString
  self.PREPEND_STRING_pNumberStringHud = java_chars(prependString)
  self.valueString_pNumberStringHud = PrimitiveLongSingleton.getInstance().NUMBER_CHAR_ARRAYS[1]
  self.primitiveLongUtil_pNumberStringHud = PrimitiveLongUtil.createPowerOfTen((((max + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.max_pNumberStringHud = max
  self.value_pNumberStringHud = 0
  if rawequal(direction, 0)
    error(require('java.lang.RuntimeException').new(BasicHudFactory.getInstance().DIRECTION_EXCEPTION), 0)
  return self
NumberStringHud.new = (...) ->
  self = setmetatable({}, NumberStringHud)
  NumberStringHud._jinit(self, ...)
  return self
NumberStringHud.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.offset_pNumberStringHud = (((font\stringWidth(self.prependString_pNumberStringHud) + MyFontProcessor.defaultCharWidth(font)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  java_super(BasicHud, 'updateMeasurement', 1)(self, graphics)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(NumberStringHud, 'updateMeasurement', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
NumberStringHud.get = =>
  return self.value_pNumberStringHud
java_overload(NumberStringHud, 'get', 0, nil, '')
NumberStringHud.add = (value) =>
  self\set((((self.value_pNumberStringHud + value) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(NumberStringHud, 'add', 1, jm_fn_5, 'INT:')
NumberStringHud.set = (value) =>
  self.value_pNumberStringHud = value
  if self.value_pNumberStringHud > self.max_pNumberStringHud
    self.value_pNumberStringHud = 0
  self.valueString_pNumberStringHud = self.primitiveLongUtil_pNumberStringHud\getCharArray(self.value_pNumberStringHud)
  self.valueTotalDigits_pNumberStringHud = self.primitiveLongUtil_pNumberStringHud\getCurrentTotalDigits()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(NumberStringHud, 'set', 1, jm_fn_6, 'INT:')
NumberStringHud.reduce = (value) =>
  self\set((((self.value_pNumberStringHud - value) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(NumberStringHud, 'reduce', 1, jm_fn_7, 'INT:')
NumberStringHud.paint = (graphics) =>
  java_super(BasicHud, 'paintDX', 8)(self, graphics, self.PREPEND_STRING_pNumberStringHud, 0, (self.PREPEND_STRING_pNumberStringHud.n or (#self.PREPEND_STRING_pNumberStringHud)), self.valueString_pNumberStringHud, 0, self.valueTotalDigits_pNumberStringHud, self.offset_pNumberStringHud)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(NumberStringHud, 'paint', 1, jm_fn_8, 'ClassOrInterfaceType:Graphics')
NumberStringHud.paintXY = (graphics, x, y) =>
  self.myFontProcessor\process(graphics)
  charArray = self.PREPEND_STRING_pNumberStringHud
  len = (self.PREPEND_STRING_pNumberStringHud.n or (#self.PREPEND_STRING_pNumberStringHud))
  charArray2 = self.valueString_pNumberStringHud
  len2 = self.valueTotalDigits_pNumberStringHud
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  graphics\drawChars(charArray, 0, len, x, y, 0)
  graphics\drawChars(charArray2, 0, len2, (((x - self.offset_pNumberStringHud) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, 0)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(NumberStringHud, 'paintXY', 3, jm_fn_9, 'ClassOrInterfaceType:Graphics,INT:,INT:')
NumberStringHud.paintThreed = (graphics) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(NumberStringHud, 'paintThreed', 1, jm_fn_10, 'ClassOrInterfaceType:Graphics')
return NumberStringHud

