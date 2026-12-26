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
-- package org.allbinary.animation.text
TextAnimation = {}
package.loaded['org.allbinary.animation.text.TextAnimation'] = TextAnimation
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
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
SWTJOGLProcessor = java_lazy('org.allbinary.graphics.threed.SWTJOGLProcessor')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TextChangeListener = java_lazy('org.allbinary.animation.text.TextChangeListener')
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
TextAnimation.__index = TextAnimation
TextAnimation.className = 'TextAnimation'
TextAnimation.javaClassName = 'org.allbinary.animation.text.TextAnimation'
setmetatable(TextAnimation, {__index: IndexedAnimation})
TextAnimation.java_implements = ' UpdateMyFontInterface '
TextAnimation.java_interfaces = ->
  return {UpdateMyFontInterface}
TextAnimation._init_fields = =>
  self.updateMyFontProcessor_pTextAnimation = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor_pTextAnimation
  self.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
  self.anchor_pTextAnimation = Anchor.TOP_LEFT
  self.fontHeight_pTextAnimation = 0
  self.offsetY_pTextAnimation = 0
  self.textChangeListener_pTextAnimation = TextChangeListener.getInstance()
  return
TextAnimation.isFontTextureOffset = ->
  return TextAnimation.fontTextureOffset
TextAnimation.setFontTextureOffset = (fontTextureOffset) ->
  TextAnimation.fontTextureOffset = fontTextureOffset
  return
TextAnimation._jinit = (self, text, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  TextAnimation._init_fields(self)
  self\setText(text)
  return self
TextAnimation.new = (...) ->
  self = setmetatable({}, TextAnimation)
  TextAnimation._jinit(self, ...)
  return self
TextAnimation.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight_pTextAnimation = font\getHeight()
  adjustedFontHeight = java_int(-((self.fontHeight_pTextAnimation + 0.0) * 2.00))
  jm_fn_3 = ->
    if TextAnimation.fontTextureOffset and SWTJOGLProcessor.getInstance()\isJOGL()
      return adjustedFontHeight
    else
      return 0
    return
  self.offsetY_pTextAnimation = (jm_fn_3)()
  self.textChangeListener_pTextAnimation\onMeasure()
  self.textChangeListener_pTextAnimation = TextChangeListener.getInstance()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TextAnimation, 'updateMeasurement', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
TextAnimation.nextFrame = =>
  return
java_overload(TextAnimation, 'nextFrame', 0, nil, '')
TextAnimation.paintXY = (graphics, x, y) =>
  self.myFontProcessor\process(graphics)
  self\paintXYNoUpdate(graphics, x, y)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(TextAnimation, 'paintXY', 3, jm_fn_5, 'ClassOrInterfaceType:Graphics,INT:,INT:')
TextAnimation.paintXYNoUpdate = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
  size = (self.textArrayP.n or (#self.textArrayP))
  for index = 0, size - 1
    graphics\drawString(self.textArrayP[index + 1], x, (((y + self.offsetY_pTextAnimation + (index * self.fontHeight_pTextAnimation)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.anchor_pTextAnimation)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(TextAnimation, 'paintXYNoUpdate', 3, jm_fn_6, 'ClassOrInterfaceType:Graphics,INT:,INT:')
TextAnimation.setTextWithOnMeasure = (text, textChangeListener) =>
  self\setText(text)
  self.textChangeListener_pTextAnimation = textChangeListener
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'TextChangeListener'))
  java_overload(TextAnimation, 'setTextWithOnMeasure', 2, jm_fn_7, 'ClassOrInterfaceType:String,ClassOrInterfaceType:TextChangeListener')
TextAnimation.setText = (text) =>
  list = BasicArrayListD.new()
  if (#text) > 0
    index = 0
    startIndex = 0
    endIndex = 0
    while index >= 0
      startIndex = index
      index = ((string.find(text, '\n', (startIndex) + 1, true) or 0) - 1)
      endIndex = index
      if index < 0
        endIndex = #text
      list\add(string.sub(text, (startIndex) + 1, endIndex))
      if index < 0
        break
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if list\size() > 0
    textArray = java_new_array(nil, list\size())
    size = list\size()
    for index = 0, size - 1
      textArray[index + 1] = list\get(index)
    self.textArrayP = textArray
  else
    self.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
  self.myFontProcessor = self.updateMyFontProcessor_pTextAnimation
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TextAnimation, 'setText', 1, jm_fn_8, 'ClassOrInterfaceType:String')
TextAnimation.getTextArray = =>
  return self.textArrayP
java_overload(TextAnimation, 'getTextArray', 0, nil, '')
TextAnimation.getFontHeight = =>
  return self.fontHeight_pTextAnimation
java_overload(TextAnimation, 'getFontHeight', 0, nil, '')
TextAnimation.fontTextureOffset = true
return TextAnimation

