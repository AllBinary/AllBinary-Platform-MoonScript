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
-- package org.allbinary.input.motion.gesture.observer
ResolveCompleteMotionGestureListener = {}
package.loaded['org.allbinary.input.motion.gesture.observer.ResolveCompleteMotionGestureListener'] = ResolveCompleteMotionGestureListener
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
CompleteMotionGestureInputEventHandler = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEventHandler')
GameKeyCompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent')
GameKeyFromMotionGestureEventListener = java_lazy('org.allbinary.game.input.motion.action.GameKeyFromMotionGestureEventListener')
MotionGestureToMotionGestureActionAssociation = java_lazy('org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation')
MotionGestureConfiguration = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration')
MotionGestureConfigurationFactory = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CompleteMotionGestureListenerInterface = require('org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface')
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
ResolveCompleteMotionGestureListener.__index = ResolveCompleteMotionGestureListener
ResolveCompleteMotionGestureListener.className = 'ResolveCompleteMotionGestureListener'
ResolveCompleteMotionGestureListener.javaClassName = 'org.allbinary.input.motion.gesture.observer.ResolveCompleteMotionGestureListener'
ResolveCompleteMotionGestureListener.java_implements = ' CompleteMotionGestureListenerInterface '
ResolveCompleteMotionGestureListener.java_interfaces = ->
  return {CompleteMotionGestureListenerInterface}
ResolveCompleteMotionGestureListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ResolveCompleteMotionGestureListener._jinit = (self) ->
  ResolveCompleteMotionGestureListener._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF('MotionGesture to CompleteMotionGesture Reciever', self, commonStrings.CONSTRUCTOR)
  CompleteMotionGestureInputEventHandler.getInstance()\addListener(GameKeyFromMotionGestureEventListener.new())
  return self
ResolveCompleteMotionGestureListener.new = (...) ->
  self = setmetatable({}, ResolveCompleteMotionGestureListener)
  ResolveCompleteMotionGestureListener._jinit(self, ...)
  return self
ResolveCompleteMotionGestureListener.onMotionGestureCompleted = (list) =>
  configuration = MotionGestureConfigurationFactory.getInstance()
  commandActionsList = configuration\getAssociateCommandActionsList()
  size = commandActionsList\size()
  for index = size - 1, 0, -1
    association = commandActionsList.objectArray[index + 1]
    if rawequal(association\isMotionGestureArrayEquals(list), true)
      completeMotionGestureInputEvent = association\getCommandAction()
      CompleteMotionGestureInputEventHandler.getInstance()\fireEvent(completeMotionGestureInputEvent)
      break
  return
return ResolveCompleteMotionGestureListener

