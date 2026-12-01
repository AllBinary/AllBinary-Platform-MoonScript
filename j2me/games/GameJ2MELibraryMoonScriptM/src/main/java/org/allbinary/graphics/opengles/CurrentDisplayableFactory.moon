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
-- package org.allbinary.graphics.opengles
CurrentDisplayableFactory = {}
package.loaded['org.allbinary.graphics.opengles.CurrentDisplayableFactory'] = CurrentDisplayableFactory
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
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
DemoCanvas = java_lazy('org.allbinary.game.displayable.canvas.DemoCanvas')
GameInputMappingCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingCanvas')
GameInputMappingInstructionsCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas')
GameRunnable = java_lazy('org.allbinary.game.displayable.canvas.GameRunnable')
NullDisplayable = java_lazy('org.allbinary.game.displayable.canvas.NullDisplayable')
NullWaitGameRunnable = java_lazy('org.allbinary.game.displayable.canvas.NullWaitGameRunnable')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
HighScoresCanvas = java_lazy('org.allbinary.game.score.displayable.HighScoresCanvas')
GraphicsStrings = java_lazy('org.allbinary.graphics.GraphicsStrings')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
CurrentDisplayableFactory.__index = CurrentDisplayableFactory
CurrentDisplayableFactory.className = 'CurrentDisplayableFactory'
CurrentDisplayableFactory.javaClassName = 'org.allbinary.graphics.opengles.CurrentDisplayableFactory'
CurrentDisplayableFactory._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.canvasStrings = CanvasStrings.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.SET_DISPLAYABLE = 'setDisplayable'
  self.SET_RUNNABLE = 'setRunnable'
  self.CLEAR_RUNNABLE = 'clearRunnable'
  self.SET_USED_RUNNABLE = 'setUsedRunnable'
  self.RUNNABLE = 'Runnable: '
  self.RUNNABLE_WAS_ALREADY_IN_USE = 'Runnable was already in use: '
  self.DEFAULT_CHILD_NAME_LIST = BasicArrayListD.new()
  self.displayable = NullDisplayable.getInstance()
  self.openGlReadydisplayable = NullDisplayable.getInstance()
  self.runnable = NullWaitGameRunnable.getInstance()
  self.usedRunnable = NullWaitGameRunnable.getInstance()
  return
CurrentDisplayableFactory.getInstance = ->
  return CurrentDisplayableFactory.instance_f
CurrentDisplayableFactory._jinit = (self) ->
  CurrentDisplayableFactory._init_fields(self)
  self.DEFAULT_CHILD_NAME_LIST\add(self.canvasStrings.ABOUT)
  self.DEFAULT_CHILD_NAME_LIST\add(self.canvasStrings.OPTIONS)
  self.DEFAULT_CHILD_NAME_LIST\add(GameInputMappingCanvas.NAME)
  self.DEFAULT_CHILD_NAME_LIST\add(GameInputMappingInstructionsCanvas.NAME)
  self.DEFAULT_CHILD_NAME_LIST\add(HighScoresCanvas.NAME)
  return self
CurrentDisplayableFactory.new = (...) ->
  self = setmetatable({}, CurrentDisplayableFactory)
  CurrentDisplayableFactory._jinit(self, ...)
  return self
CurrentDisplayableFactory.setMyCanvas = (displayable) =>
  if java_instanceof(self.displayable, MyCanvas)
    if displayable\hasChild(self.displayable)
      PreLogUtil.put(tostring(StringMaker.new()\append('Child Displayable is already set for: ')\append(self.stringUtil\toString(displayable))), self, self.SET_DISPLAYABLE)
      return
  self\setDisplayable(displayable)
  return
CurrentDisplayableFactory.setDisplayable = (displayable) =>
  self.displayable = displayable
  self\setOpenGlReadydisplayable(displayable)
  return
CurrentDisplayableFactory.setOpenGlReadydisplayable = (openGlReadydisplayable) =>
  self.openGlReadydisplayable = openGlReadydisplayable
  self\update()
  return
CurrentDisplayableFactory.getOpenGlReadydisplayable = =>
  return self.openGlReadydisplayable
CurrentDisplayableFactory.setRunnable = (runnable) =>
  PreLogUtil.put(tostring(StringMaker.new()\append(self.RUNNABLE)\append(self.stringUtil\toString(runnable))), self, self.SET_RUNNABLE)
  self.runnable = runnable
  if not rawequal(self.usedRunnable, self.runnable)
    self\update()
  else
    PreLogUtil.put(tostring(StringMaker.new()\append(self.RUNNABLE_WAS_ALREADY_IN_USE)\append(self.stringUtil\toString(runnable))), self, self.SET_RUNNABLE)
  return
CurrentDisplayableFactory.clearRunnable = =>
  PreLogUtil.put(tostring(StringMaker.new()\append(self.RUNNABLE)\append(self.stringUtil\toString(NullRunnable.getInstance()))), self, self.CLEAR_RUNNABLE)
  self\setUsedRunnable(NullWaitGameRunnable.getInstance())
  return
CurrentDisplayableFactory.update = =>
  do
    commonSeps = CommonSeps.getInstance()
    features = Features.getInstance()
    stringMaker = StringMaker.new()
    stringMaker\append(self.stringUtil\toString(self.openGlReadydisplayable))
    if SWTUtil.isSWT and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
      PreLogUtil.put(tostring(stringMaker\append(commonSeps.SPACE)\append(SWTUtil.SWT)\append(commonSeps.SPACE)\append(self.RUNNABLE)\append(self.stringUtil\toString(NullRunnable.getInstance()))), self, self.commonStrings.UPDATE)
      self\setUsedRunnable(NullWaitGameRunnable.getInstance())
    elseif J2MEUtil.isHTML()
      PreLogUtil.put(tostring(stringMaker\append(commonSeps.SPACE)\append(GraphicsStrings.getInstance().HTML)\append(commonSeps.SPACE)\append(self.RUNNABLE)\append(self.stringUtil\toString(self.runnable))), self, self.commonStrings.UPDATE)
      self\setUsedRunnable(self.runnable)
    elseif java_instanceof(self.openGlReadydisplayable, DemoCanvas) or java_instanceof(self.openGlReadydisplayable, AllBinaryGameCanvas) or features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
      PreLogUtil.put(tostring(stringMaker\append(commonSeps.SPACE)\append(tostring(OpenGLFeatureFactory.getInstance().OPENGL))\append(commonSeps.SPACE)\append(self.RUNNABLE)\append(self.stringUtil\toString(self.runnable))), self, self.commonStrings.UPDATE)
      self\setUsedRunnable(self.runnable)
    else
      PreLogUtil.put(tostring(stringMaker\append(self.RUNNABLE)\append(self.stringUtil\toString(NullRunnable.getInstance()))), self, self.commonStrings.UPDATE)
      self\setUsedRunnable(NullWaitGameRunnable.getInstance())
  return
CurrentDisplayableFactory.getDisplayable = =>
  return self.displayable
CurrentDisplayableFactory.getUsedRunnable = =>
  return self.usedRunnable
CurrentDisplayableFactory.setUsedRunnable = (usedRunnable) =>
  PreLogUtil.put(tostring(StringMaker.new()\append(self.RUNNABLE)\append(self.stringUtil\toString(self.runnable))\append(CommonSeps.getInstance().COLON_SEP)\append(self.stringUtil\toString(usedRunnable))), self, self.SET_USED_RUNNABLE)
  self.usedRunnable = usedRunnable
  return
CurrentDisplayableFactory.instance_f = CurrentDisplayableFactory.new()
return CurrentDisplayableFactory

