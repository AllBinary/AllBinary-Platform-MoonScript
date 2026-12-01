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
ThreadPool = {}
package.loaded['org.allbinary.thread.ThreadPool'] = ThreadPool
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
ThreadPoolStrings = java_lazy('org.allbinary.thread.ThreadPoolStrings')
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
ThreadPool.__index = ThreadPool
ThreadPool.className = 'ThreadPool'
ThreadPool.javaClassName = 'org.allbinary.thread.ThreadPool'
ThreadPool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.NULL_RUNNABLE = NullRunnable.getInstance()
  self.threadPoolStrings = ThreadPoolStrings.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  if self.isAlive == nil
    self.isAlive = false
  self.taskQueue = BasicArrayListD.new()
  if self.numThreads == nil
    self.numThreads = 0
  if self.runningTask == nil
    self.runningTask = false
  self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool._jinit = (self, poolName, numThreads, priority) ->
  ThreadPool._init_fields(self)
  return self
ThreadPool.new = (...) ->
  self = setmetatable({}, ThreadPool)
  ThreadPool._jinit(self, ...)
  return self
ThreadPool.runAPriorityTask = =>
  if not (self.currentPriorityRunnable\isDone())
    self.currentPriorityRunnable\run()
  else
    runnable = self\getTask()
    if rawequal(runnable, self.NULL_RUNNABLE)
      return
    self.currentPriorityRunnable = runnable
    if not (rawequal(self.currentPriorityRunnable, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
      self.currentPriorityRunnable\reset()
      self.currentPriorityRunnable\run()
  return
ThreadPool.runATask = =>
  runnable = self\getTask()
  if not rawequal(runnable, nil)
    runnable\run()
  return
ThreadPool.init = =>
  if not (self.isAlive)
    self.isAlive = true
    self.taskQueue = BasicArrayListD.new()
  return
ThreadPool.runTaskWithPriority = (task) =>
  if not (self.isAlive)
    self\init()
  if not rawequal(task, nil)
    size = self.taskQueue\size()
    runnable = nil
    lowerPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    for index = 0, size - 1
      runnable = self.taskQueue\get(index)
      if runnable\getPriority() > task\getPriority()
        lowerPriorityRunnable = runnable
        break
    if rawequal(lowerPriorityRunnable, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
      self.taskQueue\add(task)
    else
      index = self.taskQueue\indexOf(lowerPriorityRunnable)
      self.taskQueue\addAt(index, task)
  return
ThreadPool.runTask = (task) =>
  if not (self.isAlive)
    self\init()
  if not rawequal(task, nil)
    self.taskQueue\add(task)
  return
ThreadPool.getTask = =>
  if self.taskQueue\isEmpty()
    return self.NULL_RUNNABLE
  return self.taskQueue\removeAt(0)
ThreadPool.clear = =>
  self.taskQueue\clear()
  return
ThreadPool.close = =>
  if self.isAlive
    self.isAlive = false
    self.taskQueue\clear()
    self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.join = =>
  self.isAlive = false
  self.taskQueue\clear()
  self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.isBusy = =>
  if not (self.isAlive)
    return false
  if self.taskQueue\size() > 0
    return true
  if self.runningTask
    return true
  return false
ThreadPool.threadStarted = =>
  return
ThreadPool.threadStopped = =>
  if rawequal(self.numThreads, 1)
    self.isAlive = false
    self.taskQueue\clear()
    self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.startTask = (task) =>
  return
ThreadPool.completedTask = (task) =>
  return
ThreadPool.NORMAL_PRIORITY = 5
return ThreadPool

