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
-- package org.allbinary.game.displayable.canvas
GamePerformanceInitUpdatePaintable = {}
package.loaded['org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable'] = GamePerformanceInitUpdatePaintable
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
GameStatisticsFactory = java_lazy('org.allbinary.canvas.GameStatisticsFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
InitUpdatePaintable = require('org.allbinary.graphics.paint.InitUpdatePaintable')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
GamePerformanceInitUpdatePaintable.__index = GamePerformanceInitUpdatePaintable
GamePerformanceInitUpdatePaintable.className = 'GamePerformanceInitUpdatePaintable'
GamePerformanceInitUpdatePaintable.javaClassName = 'org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable'
setmetatable(GamePerformanceInitUpdatePaintable, {__index: InitUpdatePaintable})
GamePerformanceInitUpdatePaintable.java_implements = ' UpdateMyFontInterface '
GamePerformanceInitUpdatePaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
GamePerformanceInitUpdatePaintable._init_fields = =>
  self.halfHeight_pGamePerformanceInitUpdatePaintable = DisplayInfoSingleton.getInstance()\getLastHalfHeight()
  self.yArray_pGamePerformanceInitUpdatePaintable = {jt: 'I', (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 15) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 15) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 45) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.halfHeight_pGamePerformanceInitUpdatePaintable + 30 + 45) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)}
  self.myFontProcessor_pGamePerformanceInitUpdatePaintable = UpdateMyFontProcessor.new(self)
  self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable = java_new_array('\0', 0, 0)
  if self.defaultStringWidth_pGamePerformanceInitUpdatePaintable == nil
    self.defaultStringWidth_pGamePerformanceInitUpdatePaintable = 0
  self.RED_pGamePerformanceInitUpdatePaintable = require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue')
  return
GamePerformanceInitUpdatePaintable._jinit = (self) ->
  java_super_init(InitUpdatePaintable, self)
  GamePerformanceInitUpdatePaintable._init_fields(self)
  return self
GamePerformanceInitUpdatePaintable.new = ->
  return GamePerformanceInitUpdatePaintable._jinit(setmetatable({}, GamePerformanceInitUpdatePaintable))
GamePerformanceInitUpdatePaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.defaultStringWidth_pGamePerformanceInitUpdatePaintable = MyFontProcessor.defaultStringWidth(font, 2)
  self.myFontProcessor_pGamePerformanceInitUpdatePaintable = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GamePerformanceInitUpdatePaintable, 'updateMeasurement', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
GamePerformanceInitUpdatePaintable.init = =>
  return
java_overload(GamePerformanceInitUpdatePaintable, 'init', 0, nil, '')
GamePerformanceInitUpdatePaintable.update = =>
  self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable = GameStatisticsFactory.getInstance()\to2DCharArray()
  return
java_overload(GamePerformanceInitUpdatePaintable, 'update', 0, nil, '')
GamePerformanceInitUpdatePaintable.paint = (graphics) =>
  self.myFontProcessor_pGamePerformanceInitUpdatePaintable\process(graphics)
  graphics\setColor(self.RED_pGamePerformanceInitUpdatePaintable)
  charArray = nil
  charArray2 = nil
  size2 = 0
  size3 = 0
  size = (self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable.n or (#self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable)) - 2
  for index = size, 0, -2
    charArray = self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable[index + 1]
    charArray2 = self.baseRefreshHelperCharArray_pGamePerformanceInitUpdatePaintable[index + 1 + 1]
    size2 = (charArray.n or (#charArray))
    size3 = (charArray2.n or (#charArray2))
    graphics\drawChars(charArray, 0, size2, 0, self.yArray_pGamePerformanceInitUpdatePaintable[index + 1], 0)
    graphics\drawChars(charArray2, 0, size3, (((size2 * self.defaultStringWidth_pGamePerformanceInitUpdatePaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.yArray_pGamePerformanceInitUpdatePaintable[index + 1 + 1], 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GamePerformanceInitUpdatePaintable, 'paint', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
return GamePerformanceInitUpdatePaintable

