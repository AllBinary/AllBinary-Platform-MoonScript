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
-- package org.allbinary.game.input
PCKeyFactory = {}
package.loaded['org.allbinary.game.input.PCKeyFactory'] = PCKeyFactory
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
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Input = java_lazy('org.allbinary.game.input.Input')
PCGameKey = java_lazy('org.allbinary.game.input.PCGameKey')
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
PCKeyFactory.__index = PCKeyFactory
PCKeyFactory.className = 'PCKeyFactory'
PCKeyFactory.javaClassName = 'org.allbinary.game.input.PCKeyFactory'
PCKeyFactory._init_fields = =>
  self.UNKNOWN = PCGameKey.new(254, 'UNKNOWN')
  self.ENTER = PCGameKey.new(13, 'Enter')
  self._A = PCGameKey.new(65, 'A')
  self._B = PCGameKey.new(66, 'B')
  self._C = PCGameKey.new(67, 'C')
  self._D = PCGameKey.new(68, 'D')
  self._E = PCGameKey.new(69, 'E')
  self._F = PCGameKey.new(70, 'F')
  self._G = PCGameKey.new(71, 'G')
  self._H = PCGameKey.new(72, 'H')
  self._I = PCGameKey.new(73, 'I')
  self._J = PCGameKey.new(74, 'J')
  self._K = PCGameKey.new(75, 'K')
  self._L = PCGameKey.new(76, 'L')
  self._M = PCGameKey.new(77, 'M')
  self._N = PCGameKey.new(78, 'N')
  self._O = PCGameKey.new(79, 'O')
  self._P = PCGameKey.new(80, 'P')
  self._Q = PCGameKey.new(81, 'Q')
  self._R = PCGameKey.new(82, 'R')
  self._S = PCGameKey.new(83, 'S')
  self._T = PCGameKey.new(84, 'T')
  self._U = PCGameKey.new(85, 'U')
  self._V = PCGameKey.new(86, 'V')
  self._W = PCGameKey.new(87, 'W')
  self._X = PCGameKey.new(88, 'X')
  self._Y = PCGameKey.new(89, 'Y')
  self._Z = PCGameKey.new(90, 'Z')
  self.a = PCGameKey.new(97, 'a')
  self.b = PCGameKey.new(98, 'b')
  self.c = PCGameKey.new(99, 'c')
  self.d = PCGameKey.new(100, 'd')
  self.e = PCGameKey.new(101, 'e')
  self.f = PCGameKey.new(102, 'f')
  self.g = PCGameKey.new(103, 'g')
  self.h = PCGameKey.new(104, 'h')
  self.i = PCGameKey.new(105, 'i')
  self.j = PCGameKey.new(106, 'j')
  self.k = PCGameKey.new(107, 'k')
  self.l = PCGameKey.new(108, 'l')
  self.m = PCGameKey.new(109, 'm')
  self.n = PCGameKey.new(110, 'n')
  self.o = PCGameKey.new(111, 'o')
  self.p = PCGameKey.new(112, 'p')
  self.q = PCGameKey.new(113, 'q')
  self.r = PCGameKey.new(114, 'r')
  self.s = PCGameKey.new(115, 's')
  self.t = PCGameKey.new(116, 't')
  self.u = PCGameKey.new(117, 'u')
  self.v = PCGameKey.new(118, 'v')
  self.w = PCGameKey.new(119, 'w')
  self.x = PCGameKey.new(120, PositionStrings.getInstance().X)
  self.y = PCGameKey.new(121, PositionStrings.getInstance().Y)
  self.z = PCGameKey.new(122, 'z')
  self.ZERO = PCGameKey.new(48, CommonPhoneStrings.getInstance().ZERO)
  self.ONE = PCGameKey.new(49, CommonPhoneStrings.getInstance().ONE)
  self.TWO = PCGameKey.new(50, CommonPhoneStrings.getInstance().TWO)
  self.THREE = PCGameKey.new(51, CommonPhoneStrings.getInstance().THREE)
  self.FOUR = PCGameKey.new(52, CommonPhoneStrings.getInstance().FOUR)
  self.FIVE = PCGameKey.new(53, CommonPhoneStrings.getInstance().FIVE)
  self.SIX = PCGameKey.new(54, CommonPhoneStrings.getInstance().SIX)
  self.SEVEN = PCGameKey.new(55, CommonPhoneStrings.getInstance().SEVEN)
  self.EIGHT = PCGameKey.new(56, CommonPhoneStrings.getInstance().EIGHT)
  self.NINE = PCGameKey.new(57, CommonPhoneStrings.getInstance().NINE)
  self.DPAD_UP = PCGameKey.new(38, CommonPhoneStrings.getInstance().UP)
  self.DPAD_DOWN = PCGameKey.new(40, CommonPhoneStrings.getInstance().DOWN)
  self.DPAD_LEFT = PCGameKey.new(37, CommonPhoneStrings.getInstance().LEFT)
  self.DPAD_RIGHT = PCGameKey.new(39, CommonPhoneStrings.getInstance().RIGHT)
  self.DPAD_UP2 = self.DPAD_UP
  self.DPAD_DOWN2 = self.DPAD_DOWN
  self.DPAD_LEFT2 = self.DPAD_LEFT
  self.DPAD_RIGHT2 = self.DPAD_RIGHT
  self.COMMA = PCGameKey.new(44, 'COMMA')
  self.SPACE = PCGameKey.new(32, 'SPACE')
  self.DEL = PCGameKey.new(46, 'DEL')
  self.STAR = PCGameKey.new(42, CommonPhoneStrings.getInstance().STAR)
  self.QUESTION = PCGameKey.new(47, '?')
  self.PERIOD = PCGameKey.new(46, CommonSeps.getInstance().PERIOD)
  self.ESCAPE = PCGameKey.new(27, 'Esc')
  self.BACK_SPACE = PCGameKey.new(8, 'Backspace')
  return
PCKeyFactory._jinit = (self) ->
  PCKeyFactory._init_fields(self)
  return self
PCKeyFactory.new = ->
  return PCKeyFactory._jinit(setmetatable({}, PCKeyFactory))
PCKeyFactory.getInstance = ->
  return PCKeyFactory.SINGLETON
PCKeyFactory.isSubmission = (input) =>
  if rawequal(input, self.ENTER)
    return true
  return false
PCKeyFactory.isDelete = (input) =>
  if rawequal(input, self.DEL)
    return true
  return false
PCKeyFactory.isBackSpace = (input) =>
  if rawequal(input, self.BACK_SPACE)
    return true
  return false
PCKeyFactory.isUp = (input) =>
  if rawequal(input, self.DPAD_UP) or rawequal(input, self.DPAD_UP2)
    return true
  return false
PCKeyFactory.isDown = (input) =>
  if rawequal(input, self.DPAD_DOWN) or rawequal(input, self.DPAD_DOWN2)
    return true
  return false
PCKeyFactory.isLeft = (input) =>
  if rawequal(input, self.DPAD_LEFT) or rawequal(input, self.DPAD_LEFT2)
    return true
  return false
PCKeyFactory.isRight = (input) =>
  if rawequal(input, self.DPAD_RIGHT) or rawequal(input, self.DPAD_RIGHT2)
    return true
  return false
PCKeyFactory.isEnter = (input) =>
  if rawequal(input, self.ENTER)
    return true
  return false
PCKeyFactory.SINGLETON = PCKeyFactory.new()
return PCKeyFactory

