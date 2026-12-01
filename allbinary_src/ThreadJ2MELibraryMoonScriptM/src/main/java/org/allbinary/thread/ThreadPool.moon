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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
PooledThread = java_lazy('org.allbinary.thread.PooledThread')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
ThreadPoolStrings = java_lazy('org.allbinary.thread.ThreadPoolStrings')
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
  if self.poolName == nil
    self.poolName = nil
  if self.priority == nil
    self.priority = 0
  self.isAlive = false
  self.taskQueue = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if self.threadID == nil
    self.threadID = 0
  if self.numThreads == nil
    self.numThreads = 0
  if self.runningTask == nil
    self.runningTask = false
  return
ThreadPool._jinit = (self, poolName, numThreads, priority) ->
  ThreadPool._init_fields(self)
  self.poolName = poolName
  self.priority = priority
  self.numThreads = numThreads
  return self
ThreadPool.new = (...) ->
  self = setmetatable({}, ThreadPool)
  ThreadPool._jinit(self, ...)
  return self
ThreadPool.init = =>
  if not (self.isAlive)
    self.isAlive = true
    self.taskQueue = BasicArrayListD.new()
    pooledThread = nil
    for i = 0, self.numThreads - 1
      pooledThread = PooledThread.new(self)
      pooledThread\setPriority(self.priority)
      pooledThread\start()
  return
ThreadPool.runAPriorityTask = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ThreadPool.runTaskWithPriority = (task) =>
  do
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
      require('java.lang.Thread').signal(self)
  return
ThreadPool.runTask = (task) =>
  do
    if not (self.isAlive)
      self\init()
    if not rawequal(task, nil)
      self.taskQueue\add(task)
      require('java.lang.Thread').signal(self)
  return
ThreadPool.getTask = =>
  do
    while rawequal(self.taskQueue\size(), 0)
      if not (self.isAlive)
        return self.NULL_RUNNABLE
      require('java.lang.Thread').waitOn(self)
    runnable = self.taskQueue\removeAt(0)
    return runnable
  return
ThreadPool.clear = =>
  do
    if self.isAlive
      self.taskQueue\clear()
  return
ThreadPool.close = =>
  do
    if self.isAlive
      self.isAlive = false
      self.taskQueue\clear()
  return
ThreadPool.join = =>
  do
    self.isAlive = false
    self.taskQueue\clear()
    require('java.lang.Thread').signal(self, true)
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
  return
ThreadPool.startTask = (task) =>
  return
ThreadPool.completedTask = (task) =>
  return
ThreadPool.createName = =>
  jm_fn_4 = ->
    value = self.threadID
    self.threadID = value + 1
    return value
  return tostring(StringMaker.new()\append(self.poolName)\append(ThreadPool.ROOT_NAME)\appendint((jm_fn_4)()))
ThreadPool.ROOT_NAME = '-PooledThread-'
ThreadPool.NORMAL_PRIORITY = require('java.lang.Thread').NORM_PRIORITY
return ThreadPool

