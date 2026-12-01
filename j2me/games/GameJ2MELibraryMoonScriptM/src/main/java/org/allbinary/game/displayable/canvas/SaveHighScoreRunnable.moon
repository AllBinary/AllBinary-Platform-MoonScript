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
SaveHighScoreRunnable = {}
package.loaded['org.allbinary.game.displayable.canvas.SaveHighScoreRunnable'] = SaveHighScoreRunnable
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
HighScoreTextBox = java_lazy('org.allbinary.game.score.displayable.HighScoreTextBox')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Runnable = require('java.lang.Runnable')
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
SaveHighScoreRunnable.__index = SaveHighScoreRunnable
SaveHighScoreRunnable.className = 'SaveHighScoreRunnable'
SaveHighScoreRunnable.javaClassName = 'org.allbinary.game.displayable.canvas.SaveHighScoreRunnable'
SaveHighScoreRunnable.java_implements = ' Runnable '
SaveHighScoreRunnable.java_interfaces = ->
  return {Runnable}
SaveHighScoreRunnable._init_fields = =>
  self.progressCanvas = ProgressCanvasFactory.getInstance()
  if self.isLast == nil
    self.isLast = false
  if self.textBox == nil
    self.textBox = nil
  return
SaveHighScoreRunnable._jinit = (self, isLast, textBox) ->
  SaveHighScoreRunnable._init_fields(self)
  self.isLast = isLast
  self.textBox = textBox
  return self
SaveHighScoreRunnable.new = (...) ->
  self = setmetatable({}, SaveHighScoreRunnable)
  SaveHighScoreRunnable._jinit(self, ...)
  return self
SaveHighScoreRunnable.run = =>
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    if self.isLast
      self.textBox\submit()
    else
      self.textBox\saveHighScore()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, 'run', e)
    self.progressCanvas\end_()
  return
return SaveHighScoreRunnable

