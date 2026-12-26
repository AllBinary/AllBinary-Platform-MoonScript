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
-- package org.allbinary.input.motion.gesture.configuration
MotionGestureConfiguration = {}
package.loaded['org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration'] = MotionGestureConfiguration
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
CompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEvent')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MotionGestureToMotionGestureActionAssociation = java_lazy('org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
MotionGestureConfiguration.__index = MotionGestureConfiguration
MotionGestureConfiguration.className = 'MotionGestureConfiguration'
MotionGestureConfiguration.javaClassName = 'org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration'
MotionGestureConfiguration._init_fields = =>
  self.diagonalMotionGestureAllowed_pMotionGestureConfiguration = true
  self.diagonalTolerance_pMotionGestureConfiguration = 7
  self.minimumMotionGesture_pMotionGestureConfiguration = 9
  self.button_pMotionGestureConfiguration = StringUtil.getInstance().EMPTY_STRING
  self.color_pMotionGestureConfiguration = BasicColorFactory.getInstance().BLUE
  self.executingActions_pMotionGestureConfiguration = true
  self.mouseButtonMask_pMotionGestureConfiguration = 0
  self.activeCommands_pMotionGestureConfiguration = BasicArrayListD.new()
  return
MotionGestureConfiguration._jinit = (self) ->
  MotionGestureConfiguration._init_fields(self)
  return self
MotionGestureConfiguration.new = (...) ->
  self = setmetatable({}, MotionGestureConfiguration)
  MotionGestureConfiguration._jinit(self, ...)
  return self
MotionGestureConfiguration.addMotionGestureAction = (list, commandAction) =>
  self.activeCommands_pMotionGestureConfiguration\add(MotionGestureToMotionGestureActionAssociation.new(list, commandAction))
  return
MotionGestureConfiguration.clearMotionGestureAction = =>
  self.activeCommands_pMotionGestureConfiguration\clear()
  return
MotionGestureConfiguration.getAssociateCommandActionsList = =>
  return self.activeCommands_pMotionGestureConfiguration
MotionGestureConfiguration.isDiagonalMotionGestureAllowed = =>
  return self.diagonalMotionGestureAllowed_pMotionGestureConfiguration
MotionGestureConfiguration.isExecutingActionsAllowed = =>
  return self.executingActions_pMotionGestureConfiguration
MotionGestureConfiguration.setExecutingActionsAllowed = (executingActionAllowed) =>
  self.executingActions_pMotionGestureConfiguration = executingActionAllowed
  return
MotionGestureConfiguration.setDiagonalMotionGestureAllowed = (diagonalMotionGestureAllowed) =>
  self.diagonalMotionGestureAllowed_pMotionGestureConfiguration = diagonalMotionGestureAllowed
  return
MotionGestureConfiguration.getDiagonalTolerance = =>
  return self.diagonalTolerance_pMotionGestureConfiguration
MotionGestureConfiguration.setDiagonalTolerance = (diagonalTolerance) =>
  self.diagonalTolerance_pMotionGestureConfiguration = diagonalTolerance
  return
MotionGestureConfiguration.getMinimumMotionGesture = =>
  return self.minimumMotionGesture_pMotionGestureConfiguration
MotionGestureConfiguration.setMinimumMotionGesture = (minimumMotionGesture) =>
  self.minimumMotionGesture_pMotionGestureConfiguration = minimumMotionGesture
  return
MotionGestureConfiguration.getButton = =>
  return self.button_pMotionGestureConfiguration
MotionGestureConfiguration.setButton = (button) =>
  self.button_pMotionGestureConfiguration = button
  return
MotionGestureConfiguration.getColor = =>
  return self.color_pMotionGestureConfiguration
MotionGestureConfiguration.setColor = (color) =>
  self.color_pMotionGestureConfiguration = color
  return
MotionGestureConfiguration.getMouseButtonMask = =>
  return self.mouseButtonMask_pMotionGestureConfiguration
MotionGestureConfiguration.setMouseButtonMask = (mouseButtonMask) =>
  self.mouseButtonMask_pMotionGestureConfiguration = mouseButtonMask
  return
return MotionGestureConfiguration

