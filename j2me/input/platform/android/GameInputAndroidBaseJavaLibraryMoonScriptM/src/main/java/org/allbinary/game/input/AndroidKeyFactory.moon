-- Generated Code Do Not Modify
-- package org.allbinary.game.input
AndroidKeyFactory = {}
package.loaded['org.allbinary.game.input.AndroidKeyFactory'] = AndroidKeyFactory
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
KeyEvent = java_lazy('android.view.KeyEvent')
ActivityFractureUtil = require('org.allbinary.android.ActivityFractureUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AndroidGameKey = java_lazy('org.allbinary.game.input.AndroidGameKey')
Input = java_lazy('org.allbinary.game.input.Input')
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
AndroidKeyFactory.__index = AndroidKeyFactory
AndroidKeyFactory.className = 'AndroidKeyFactory'
AndroidKeyFactory.javaClassName = 'org.allbinary.game.input.AndroidKeyFactory'
setmetatable(AndroidKeyFactory, {__index: ActivityFractureUtil})
AndroidKeyFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.UNKNOWN = AndroidGameKey.new(KeyEvent.KEYCODE_UNKNOWN, 'UNKNOWN')
  self.KEYCODE_BUTTON_L1 = self.UNKNOWN
  self.KEYCODE_BUTTON_R1 = self.UNKNOWN
  self.KEYCODE_BUTTON_THUMBR = self.UNKNOWN
  self.KEYCODE_BUTTON_THUMBL = self.UNKNOWN
  self.KEYCODE_BUTTON_START = self.UNKNOWN
  self.KEYCODE_BUTTON_MODE = self.UNKNOWN
  self.KEYCODE_BUTTON_B = self.UNKNOWN
  self.KEYCODE_BUTTON_A = self.UNKNOWN
  self.KEYCODE_BUTTON_X = self.UNKNOWN
  self.KEYCODE_BUTTON_Y = self.UNKNOWN
  self.KEYCODE_BUTTON_L2 = self.UNKNOWN
  self.KEYCODE_BUTTON_R2 = self.UNKNOWN
  self.KEYCODE_BUTTON_SELECT = self.UNKNOWN
  self.KEYCODE_BUTTON_C = self.UNKNOWN
  self.KEYCODE_BUTTON_Z = self.UNKNOWN
  self.KEYCODE_BUTTON_1 = self.UNKNOWN
  self.KEYCODE_BUTTON_10 = self.UNKNOWN
  self.KEYCODE_BUTTON_11 = self.UNKNOWN
  self.KEYCODE_BUTTON_12 = self.UNKNOWN
  self.KEYCODE_BUTTON_13 = self.UNKNOWN
  self.KEYCODE_BUTTON_14 = self.UNKNOWN
  self.KEYCODE_BUTTON_15 = self.UNKNOWN
  self.KEYCODE_BUTTON_16 = self.UNKNOWN
  self.KEYCODE_BUTTON_2 = self.UNKNOWN
  self.KEYCODE_BUTTON_3 = self.UNKNOWN
  self.KEYCODE_BUTTON_4 = self.UNKNOWN
  self.KEYCODE_BUTTON_5 = self.UNKNOWN
  self.KEYCODE_BUTTON_6 = self.UNKNOWN
  self.KEYCODE_BUTTON_7 = self.UNKNOWN
  self.KEYCODE_BUTTON_8 = self.UNKNOWN
  self.KEYCODE_BUTTON_9 = self.UNKNOWN
  self.SOFT_LEFT = AndroidGameKey.new(KeyEvent.KEYCODE_SOFT_LEFT, 'SOFT_LEFT')
  self.SOFT_RIGHT = AndroidGameKey.new(KeyEvent.KEYCODE_SOFT_RIGHT, 'SOFT_RIGHT')
  self.HOME = AndroidGameKey.new(KeyEvent.KEYCODE_HOME, 'HOME')
  self.BACK = AndroidGameKey.new(KeyEvent.KEYCODE_BACK, 'BACK')
  self.CALL = AndroidGameKey.new(KeyEvent.KEYCODE_CALL, 'CALL')
  self.ENDCALL = AndroidGameKey.new(KeyEvent.KEYCODE_ENDCALL, 'ENDCALL')
  self.ZERO = AndroidGameKey.new(KeyEvent.KEYCODE_0, CommonPhoneStrings.getInstance().ZERO)
  self.ONE = AndroidGameKey.new(KeyEvent.KEYCODE_1, CommonPhoneStrings.getInstance().ONE)
  self.TWO = AndroidGameKey.new(KeyEvent.KEYCODE_2, CommonPhoneStrings.getInstance().TWO)
  self.THREE = AndroidGameKey.new(KeyEvent.KEYCODE_3, CommonPhoneStrings.getInstance().THREE)
  self.FOUR = AndroidGameKey.new(KeyEvent.KEYCODE_4, CommonPhoneStrings.getInstance().FOUR)
  self.FIVE = AndroidGameKey.new(KeyEvent.KEYCODE_5, CommonPhoneStrings.getInstance().FIVE)
  self.SIX = AndroidGameKey.new(KeyEvent.KEYCODE_6, CommonPhoneStrings.getInstance().SIX)
  self.SEVEN = AndroidGameKey.new(KeyEvent.KEYCODE_7, CommonPhoneStrings.getInstance().SEVEN)
  self.EIGHT = AndroidGameKey.new(KeyEvent.KEYCODE_8, CommonPhoneStrings.getInstance().EIGHT)
  self.NINE = AndroidGameKey.new(KeyEvent.KEYCODE_9, CommonPhoneStrings.getInstance().NINE)
  self.STAR = AndroidGameKey.new(KeyEvent.KEYCODE_STAR, CommonPhoneStrings.getInstance().STAR)
  self.POUND = AndroidGameKey.new(KeyEvent.KEYCODE_POUND, CommonPhoneStrings.getInstance().POUND)
  self.DPAD_UP = AndroidGameKey.new(KeyEvent.KEYCODE_DPAD_UP, 'UP')
  self.DPAD_DOWN = AndroidGameKey.new(KeyEvent.KEYCODE_DPAD_DOWN, 'DOWN')
  self.DPAD_LEFT = AndroidGameKey.new(KeyEvent.KEYCODE_DPAD_LEFT, 'LEFT')
  self.DPAD_RIGHT = AndroidGameKey.new(KeyEvent.KEYCODE_DPAD_RIGHT, 'RIGHT')
  self.DPAD_CENTER = AndroidGameKey.new(KeyEvent.KEYCODE_DPAD_CENTER, 'CENTER')
  self.VOLUME_UP = AndroidGameKey.new(KeyEvent.KEYCODE_VOLUME_UP, 'VOLUME_UP')
  self.VOLUME_DOWN = AndroidGameKey.new(KeyEvent.KEYCODE_VOLUME_DOWN, 'VOLUME_DOWN')
  self.POWER = AndroidGameKey.new(KeyEvent.KEYCODE_POWER, 'POWER')
  self.CAMERA = AndroidGameKey.new(KeyEvent.KEYCODE_CAMERA, 'CAMERA')
  self.CLEAR = AndroidGameKey.new(KeyEvent.KEYCODE_CLEAR, 'CLEAR')
  self.A = AndroidGameKey.new(KeyEvent.KEYCODE_A, 'A')
  self.B = AndroidGameKey.new(KeyEvent.KEYCODE_B, 'B')
  self.C = AndroidGameKey.new(KeyEvent.KEYCODE_C, 'C')
  self.D = AndroidGameKey.new(KeyEvent.KEYCODE_D, 'D')
  self.E = AndroidGameKey.new(KeyEvent.KEYCODE_E, 'E')
  self.F = AndroidGameKey.new(KeyEvent.KEYCODE_F, 'F')
  self.G = AndroidGameKey.new(KeyEvent.KEYCODE_G, 'G')
  self.H = AndroidGameKey.new(KeyEvent.KEYCODE_H, 'H')
  self.I = AndroidGameKey.new(KeyEvent.KEYCODE_I, 'I')
  self.J = AndroidGameKey.new(KeyEvent.KEYCODE_J, 'J')
  self.K = AndroidGameKey.new(KeyEvent.KEYCODE_K, 'K')
  self.L = AndroidGameKey.new(KeyEvent.KEYCODE_L, 'L')
  self.M = AndroidGameKey.new(KeyEvent.KEYCODE_M, 'M')
  self.N = AndroidGameKey.new(KeyEvent.KEYCODE_N, 'N')
  self.O = AndroidGameKey.new(KeyEvent.KEYCODE_O, 'O')
  self.P = AndroidGameKey.new(KeyEvent.KEYCODE_P, 'P')
  self.Q = AndroidGameKey.new(KeyEvent.KEYCODE_Q, 'Q')
  self.R = AndroidGameKey.new(KeyEvent.KEYCODE_R, 'R')
  self.S = AndroidGameKey.new(KeyEvent.KEYCODE_S, 'S')
  self.T = AndroidGameKey.new(KeyEvent.KEYCODE_T, 'T')
  self.U = AndroidGameKey.new(KeyEvent.KEYCODE_U, 'U')
  self.V = AndroidGameKey.new(KeyEvent.KEYCODE_V, 'V')
  self.W = AndroidGameKey.new(KeyEvent.KEYCODE_W, 'W')
  self.X = AndroidGameKey.new(KeyEvent.KEYCODE_X, 'X')
  self.Y = AndroidGameKey.new(KeyEvent.KEYCODE_Y, 'Y')
  self.Z = AndroidGameKey.new(KeyEvent.KEYCODE_Z, 'Z')
  self.COMMA = AndroidGameKey.new(KeyEvent.KEYCODE_COMMA, 'COMMA')
  self.PERIOD = AndroidGameKey.new(KeyEvent.KEYCODE_PERIOD, AbPathData.getInstance().EXTENSION_SEP)
  self.ALT_LEFT = AndroidGameKey.new(KeyEvent.KEYCODE_ALT_LEFT, 'ALT_LEFT')
  self.ALT_RIGHT = AndroidGameKey.new(KeyEvent.KEYCODE_ALT_RIGHT, 'ALT_RIGHT')
  self.SHIFT_LEFT = AndroidGameKey.new(KeyEvent.KEYCODE_SHIFT_LEFT, 'SHIFT_LEFT')
  self.SHIFT_RIGHT = AndroidGameKey.new(KeyEvent.KEYCODE_SHIFT_RIGHT, 'SHIFT_RIGHT')
  self.TAB = AndroidGameKey.new(KeyEvent.KEYCODE_TAB, 'TAB')
  self.SPACE = AndroidGameKey.new(KeyEvent.KEYCODE_SPACE, 'SPACE')
  self.SYM = AndroidGameKey.new(KeyEvent.KEYCODE_SYM, 'SYM')
  self.EXPLORER = AndroidGameKey.new(KeyEvent.KEYCODE_EXPLORER, 'EXPLORER')
  self.ENVELOPE = AndroidGameKey.new(KeyEvent.KEYCODE_ENVELOPE, 'ENVELOPE')
  self.ENTER = AndroidGameKey.new(KeyEvent.KEYCODE_ENTER, 'ENTER')
  self.DEL = AndroidGameKey.new(KeyEvent.KEYCODE_DEL, 'DEL')
  self.GRAVE = AndroidGameKey.new(KeyEvent.KEYCODE_GRAVE, 'GRAVE')
  self.MINUS = AndroidGameKey.new(KeyEvent.KEYCODE_MINUS, 'MINUS')
  self.EQUALS = AndroidGameKey.new(KeyEvent.KEYCODE_EQUALS, 'EQUALS')
  self.LEFT_BRACKET = AndroidGameKey.new(KeyEvent.KEYCODE_LEFT_BRACKET, 'LEFT_BRACKET')
  self.RIGHT_BRACKET = AndroidGameKey.new(KeyEvent.KEYCODE_RIGHT_BRACKET, 'RIGHT_BRACKET')
  self.BACKSLASH = AndroidGameKey.new(KeyEvent.KEYCODE_BACKSLASH, 'BACKSLASH')
  self.SEMICOLON = AndroidGameKey.new(KeyEvent.KEYCODE_SEMICOLON, 'SEMICOLON')
  self.APOSTROPHE = AndroidGameKey.new(KeyEvent.KEYCODE_APOSTROPHE, 'APOSTROPHE')
  self.SLASH = AndroidGameKey.new(KeyEvent.KEYCODE_SLASH, 'SLASH')
  self.AT = AndroidGameKey.new(KeyEvent.KEYCODE_AT, 'AT')
  self.NUM = AndroidGameKey.new(KeyEvent.KEYCODE_NUM, 'NUM')
  self.HEADSETHOOK = AndroidGameKey.new(KeyEvent.KEYCODE_HEADSETHOOK, 'HEADSETHOOK')
  self.FOCUS = AndroidGameKey.new(KeyEvent.KEYCODE_FOCUS, 'FOCUS')
  self.PLUS = AndroidGameKey.new(KeyEvent.KEYCODE_PLUS, 'PLUS')
  self.MENU = AndroidGameKey.new(KeyEvent.KEYCODE_MENU, 'MENU')
  self.NOTIFICATION = AndroidGameKey.new(KeyEvent.KEYCODE_NOTIFICATION, 'NOTIFICATION')
  self.SEARCH = AndroidGameKey.new(KeyEvent.KEYCODE_SEARCH, 'SEARCH')
  return
AndroidKeyFactory._jinit = (self) ->
  java_super_init(ActivityFractureUtil, self)
  AndroidKeyFactory._init_fields(self)
  return self
AndroidKeyFactory.new = ->
  return AndroidKeyFactory._jinit(setmetatable({}, AndroidKeyFactory))
AndroidKeyFactory.init = =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF('Start/End', self, commonStrings.INIT)
  return
java_overload(AndroidKeyFactory, 'init', 0, nil, '')
AndroidKeyFactory.isSubmission = (input) =>
  if rawequal(input, self.ENTER)
    return true
  elseif rawequal(input, self.DPAD_CENTER)
    return true
  return false
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isSubmission', 1, jm_fn_3, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isDelete = (input) =>
  return false
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isDelete', 1, jm_fn_4, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isBackSpace = (input) =>
  if rawequal(input, self.DEL)
    return true
  return false
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isBackSpace', 1, jm_fn_5, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isLeft = (input) =>
  if rawequal(input, self.DPAD_LEFT)
    return true
  return false
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isLeft', 1, jm_fn_6, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isRight = (input) =>
  if rawequal(input, self.DPAD_RIGHT)
    return true
  return false
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isRight', 1, jm_fn_7, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isUp = (input) =>
  if rawequal(input, self.DPAD_UP)
    return true
  return false
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isUp', 1, jm_fn_8, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isDown = (input) =>
  if rawequal(input, self.DPAD_DOWN)
    return true
  return false
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isDown', 1, jm_fn_9, 'ClassOrInterfaceType:Input')
AndroidKeyFactory.isEnter = (input) =>
  if rawequal(input, self.DPAD_CENTER)
    return true
  elseif rawequal(input, self.ENTER)
    return true
  elseif rawequal(input, self.CALL)
    return true
  return false
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input'))
  java_overload(AndroidKeyFactory, 'isEnter', 1, jm_fn_10, 'ClassOrInterfaceType:Input')
return AndroidKeyFactory

