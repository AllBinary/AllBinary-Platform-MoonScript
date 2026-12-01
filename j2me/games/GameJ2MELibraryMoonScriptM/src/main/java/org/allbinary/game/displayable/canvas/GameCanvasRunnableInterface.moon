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
GameCanvasRunnableInterface = {}
package.loaded['org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface'] = GameCanvasRunnableInterface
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
ItemStateListener = require('javax.microedition.lcdui.ItemStateListener')
GameStateCompositeInterface = require('org.allbinary.game.state.GameStateCompositeInterface')
PaintableInterface = require('org.allbinary.graphics.paint.PaintableInterface')
RunnableInterface = require('org.allbinary.thread.RunnableInterface')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
GameCanvasRunnableInterface.__index = GameCanvasRunnableInterface
GameCanvasRunnableInterface.className = 'GameCanvasRunnableInterface'
GameCanvasRunnableInterface.javaClassName = 'org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface'
setmetatable(GameCanvasRunnableInterface, {__index: RunnableInterface})
GameCanvasRunnableInterface.java_interfaces = ->
  return {RunnableInterface, PaintableInterface, ItemStateListener, GameStateCompositeInterface}
GameCanvasRunnableInterface.getTitle = =>
  error('abstract method getTitle')
  return
GameCanvasRunnableInterface.isInitialized = =>
  error('abstract method isInitialized')
  return
GameCanvasRunnableInterface.isPaused = =>
  error('abstract method isPaused')
  return
GameCanvasRunnableInterface.unPause = =>
  error('abstract method unPause')
  return
GameCanvasRunnableInterface.pause = =>
  error('abstract method pause')
  return
GameCanvasRunnableInterface.isHighScoreSubmitted = =>
  error('abstract method isHighScoreSubmitted')
  return
GameCanvasRunnableInterface.setHighScoreSubmitted = (highScoreSubmitted) =>
  error('abstract method setHighScoreSubmitted')
  return
GameCanvasRunnableInterface.processGameOver = =>
  error('abstract method processGameOver')
  return
GameCanvasRunnableInterface.isGameOver = =>
  error('abstract method isGameOver')
  return
GameCanvasRunnableInterface.initCommands = (cmdListener) =>
  error('abstract method initCommands')
  return
GameCanvasRunnableInterface.getCurrentStateHashtable = =>
  error('abstract method getCurrentStateHashtable')
  return
GameCanvasRunnableInterface.getLoadStateHashtable = =>
  error('abstract method getLoadStateHashtable')
  return
GameCanvasRunnableInterface.setLoadStateHashtable = (hashtable) =>
  error('abstract method setLoadStateHashtable')
  return
GameCanvasRunnableInterface.getType = =>
  error('abstract method getType')
  return
return GameCanvasRunnableInterface

