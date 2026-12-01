-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
NullGameCanvasRunnable = {}
package.loaded['org.allbinary.game.displayable.canvas.NullGameCanvasRunnable'] = NullGameCanvasRunnable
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Item = java_lazy('javax.microedition.lcdui.Item')
GameState = java_lazy('org.allbinary.game.state.GameState')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
GameCanvasRunnableInterface = require('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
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
NullGameCanvasRunnable.__index = NullGameCanvasRunnable
NullGameCanvasRunnable.className = 'NullGameCanvasRunnable'
NullGameCanvasRunnable.javaClassName = 'org.allbinary.game.displayable.canvas.NullGameCanvasRunnable'
NullGameCanvasRunnable.java_implements = ' GameCanvasRunnableInterface '
NullGameCanvasRunnable.java_interfaces = ->
  return {GameCanvasRunnableInterface}
NullGameCanvasRunnable._init_fields = =>
  self.gameStateFactory = GameStateFactory.getInstance()
  return
NullGameCanvasRunnable._jinit = (self) ->
  NullGameCanvasRunnable._init_fields(self)
  return self
NullGameCanvasRunnable.new = ->
  return NullGameCanvasRunnable._jinit(setmetatable({}, NullGameCanvasRunnable))
NullGameCanvasRunnable.getTitle = =>
  return StringUtil.getInstance().EMPTY_STRING
NullGameCanvasRunnable.isInitialized = =>
  return false
NullGameCanvasRunnable.isPaused = =>
  return false
NullGameCanvasRunnable.unPause = =>
  return
NullGameCanvasRunnable.pause = =>
  return
NullGameCanvasRunnable.isHighScoreSubmitted = =>
  return false
NullGameCanvasRunnable.setHighScoreSubmitted = (highScoreSubmitted) =>
  return
NullGameCanvasRunnable.processGameOver = =>
  return
NullGameCanvasRunnable.isGameOver = =>
  return false
NullGameCanvasRunnable.initCommands = (cmdListener) =>
  return
NullGameCanvasRunnable.getCurrentStateHashtable = =>
  return StdUtil.getInstance().NULL_TABLE
NullGameCanvasRunnable.getLoadStateHashtable = =>
  return StdUtil.getInstance().NULL_TABLE
NullGameCanvasRunnable.setLoadStateHashtable = (hashtable) =>
  return
NullGameCanvasRunnable.getType = =>
  return -1
NullGameCanvasRunnable.setGameState = (gameState) =>
  return
NullGameCanvasRunnable.getGameState = =>
  return self.gameStateFactory.NO_GAME_STATE
NullGameCanvasRunnable.itemStateChanged = (item) =>
  return
NullGameCanvasRunnable.paint = (graphics) =>
  return
NullGameCanvasRunnable.paintThreed = (graphics) =>
  return
NullGameCanvasRunnable.isRunning = =>
  return false
NullGameCanvasRunnable.setRunning = (isRunning) =>
  return
NullGameCanvasRunnable.setThread = (thread) =>
  return
NullGameCanvasRunnable.run = =>
  return
NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE = NullGameCanvasRunnable.new()
return NullGameCanvasRunnable

