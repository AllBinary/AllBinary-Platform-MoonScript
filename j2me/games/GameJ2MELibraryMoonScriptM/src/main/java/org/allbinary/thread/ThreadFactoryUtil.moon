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
-- package org.allbinary.thread
ThreadFactoryUtil = {}
package.loaded['org.allbinary.thread.ThreadFactoryUtil'] = ThreadFactoryUtil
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
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
RunnableCanvas = java_lazy('org.allbinary.canvas.RunnableCanvas')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
DemoCanvas = java_lazy('org.allbinary.game.displayable.canvas.DemoCanvas')
GameCanvasRunnableInterface = java_lazy('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
RunnableCanvasSingleThreadStartRunnable = java_lazy('org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABRunnable = java_lazy('org.allbinary.thread.ABRunnable')
PrimaryThreadPool = java_lazy('org.allbinary.thread.PrimaryThreadPool')
ThreadPool = java_lazy('org.allbinary.thread.ThreadPool')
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
ThreadFactoryUtil.__index = ThreadFactoryUtil
ThreadFactoryUtil.className = 'ThreadFactoryUtil'
ThreadFactoryUtil.javaClassName = 'org.allbinary.thread.ThreadFactoryUtil'
ThreadFactoryUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ThreadFactoryUtil._jinit = (self) ->
  ThreadFactoryUtil._init_fields(self)
  return self
ThreadFactoryUtil.new = ->
  return ThreadFactoryUtil._jinit(setmetatable({}, ThreadFactoryUtil))
ThreadFactoryUtil.getInstance = ->
  return ThreadFactoryUtil.instance_f
ThreadFactoryUtil.getInstanceGameCanvasRunnable = (runnable) =>
  return self\getInstanceType(runnable, runnable\getType())
ThreadFactoryUtil.getInstanceForRunnable = (runnable) =>
  return self\getInstanceType(runnable, runnable\getType())
ThreadFactoryUtil.getInstanceType = (runnable, type) =>
  commonStrings = CommonStrings.getInstance()
  if J2MEUtil.isHTML()
    if rawequal(type, DemoCanvas.TYPE) or rawequal(type, AllBinaryGameCanvas.TYPE)
      demoGameSingleThreadStartRunnable = RunnableCanvasSingleThreadStartRunnable.new(runnable)
      PreLogUtil.put(tostring(StringMaker.new()\append('Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ')\append(StringUtil.getInstance()\toString(runnable))), self, commonStrings.CONSTRUCTOR)
      primaryThreadPool = PrimaryThreadPool.getInstance()
      primaryThreadPool\runTask(demoGameSingleThreadStartRunnable)
    else
      PreLogUtil.put(tostring(StringMaker.new()\append('Using Pseudo Thread for Runnable under PlayN/HTML5: ')\append(StringUtil.getInstance()\toString(runnable))), self, commonStrings.CONSTRUCTOR)
      primaryThreadPool = PrimaryThreadPool.getInstance()
      primaryThreadPool\runTask(runnable)
  thread = require('java.lang.Thread').new(runnable, tostring(runnable))
  self.logUtil\putF(tostring(thread), self, commonStrings.CONSTRUCTOR)
  return thread
ThreadFactoryUtil.start = (thread) =>
  thread\start()
  return
ThreadFactoryUtil.instance_f = ThreadFactoryUtil.new()
return ThreadFactoryUtil

