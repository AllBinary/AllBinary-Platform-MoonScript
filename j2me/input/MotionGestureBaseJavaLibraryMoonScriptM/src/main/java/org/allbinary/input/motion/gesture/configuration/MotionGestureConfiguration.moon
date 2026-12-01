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
CompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEvent')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MotionGestureToMotionGestureActionAssociation = java_lazy('org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
MotionGestureConfiguration.__index = MotionGestureConfiguration
MotionGestureConfiguration.className = 'MotionGestureConfiguration'
MotionGestureConfiguration.javaClassName = 'org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration'
MotionGestureConfiguration._init_fields = =>
  self.diagonalMotionGestureAllowed = true
  self.diagonalTolerance = 7
  self.minimumMotionGesture = 9
  self.button = StringUtil.getInstance().EMPTY_STRING
  self.color = BasicColorFactory.getInstance().BLUE
  self.executingActions = true
  self.mouseButtonMask = 0
  self.activeCommands = BasicArrayListD.new()
  return
MotionGestureConfiguration._jinit = (self) ->
  MotionGestureConfiguration._init_fields(self)
  return self
MotionGestureConfiguration.new = (...) ->
  self = setmetatable({}, MotionGestureConfiguration)
  MotionGestureConfiguration._jinit(self, ...)
  return self
MotionGestureConfiguration.addMotionGestureAction = (list, commandAction) =>
  self.activeCommands\add(MotionGestureToMotionGestureActionAssociation.new(list, commandAction))
  return
MotionGestureConfiguration.clearMotionGestureAction = =>
  self.activeCommands\clear()
  return
MotionGestureConfiguration.getAssociateCommandActionsList = =>
  return self.activeCommands
MotionGestureConfiguration.isDiagonalMotionGestureAllowed = =>
  return self.diagonalMotionGestureAllowed
MotionGestureConfiguration.isExecutingActionsAllowed = =>
  return self.executingActions
MotionGestureConfiguration.setExecutingActionsAllowed = (executingActionAllowed) =>
  self.executingActions = executingActionAllowed
  return
MotionGestureConfiguration.setDiagonalMotionGestureAllowed = (diagonalMotionGestureAllowed) =>
  self.diagonalMotionGestureAllowed = diagonalMotionGestureAllowed
  return
MotionGestureConfiguration.getDiagonalTolerance = =>
  return self.diagonalTolerance
MotionGestureConfiguration.setDiagonalTolerance = (diagonalTolerance) =>
  self.diagonalTolerance = diagonalTolerance
  return
MotionGestureConfiguration.getMinimumMotionGesture = =>
  return self.minimumMotionGesture
MotionGestureConfiguration.setMinimumMotionGesture = (minimumMotionGesture) =>
  self.minimumMotionGesture = minimumMotionGesture
  return
MotionGestureConfiguration.getButton = =>
  return self.button
MotionGestureConfiguration.setButton = (button) =>
  self.button = button
  return
MotionGestureConfiguration.getColor = =>
  return self.color
MotionGestureConfiguration.setColor = (color) =>
  self.color = color
  return
MotionGestureConfiguration.getMouseButtonMask = =>
  return self.mouseButtonMask
MotionGestureConfiguration.setMouseButtonMask = (mouseButtonMask) =>
  self.mouseButtonMask = mouseButtonMask
  return
return MotionGestureConfiguration

