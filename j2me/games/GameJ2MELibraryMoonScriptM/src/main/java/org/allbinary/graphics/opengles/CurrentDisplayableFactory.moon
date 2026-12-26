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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
CurrentDisplayableFactory.__index = CurrentDisplayableFactory
CurrentDisplayableFactory.className = 'CurrentDisplayableFactory'
CurrentDisplayableFactory.javaClassName = 'org.allbinary.graphics.opengles.CurrentDisplayableFactory'
CurrentDisplayableFactory._init_fields = =>
  self.commonStrings_pCurrentDisplayableFactory = CommonStrings.getInstance()
  self.canvasStrings_pCurrentDisplayableFactory = CanvasStrings.getInstance()
  self.stringUtil_pCurrentDisplayableFactory = StringUtil.getInstance()
  self.SET_DISPLAYABLE_pCurrentDisplayableFactory = 'setDisplayable'
  self.SET_RUNNABLE_pCurrentDisplayableFactory = 'setRunnable'
  self.CLEAR_RUNNABLE_pCurrentDisplayableFactory = 'clearRunnable'
  self.SET_USED_RUNNABLE_pCurrentDisplayableFactory = 'setUsedRunnable'
  self.RUNNABLE_pCurrentDisplayableFactory = 'Runnable: '
  self.RUNNABLE_WAS_ALREADY_IN_USE_pCurrentDisplayableFactory = 'Runnable was already in use: '
  self.DEFAULT_CHILD_NAME_LIST = BasicArrayListD.new()
  self.displayable_pCurrentDisplayableFactory = NullDisplayable.getInstance()
  self.openGlReadydisplayable_pCurrentDisplayableFactory = NullDisplayable.getInstance()
  self.runnable_pCurrentDisplayableFactory = NullWaitGameRunnable.getInstance()
  self.usedRunnable_pCurrentDisplayableFactory = NullWaitGameRunnable.getInstance()
  return
CurrentDisplayableFactory.getInstance = ->
  return CurrentDisplayableFactory.instance_f
CurrentDisplayableFactory._jinit = (self) ->
  CurrentDisplayableFactory._init_fields(self)
  self.DEFAULT_CHILD_NAME_LIST\add(self.canvasStrings_pCurrentDisplayableFactory.ABOUT)
  self.DEFAULT_CHILD_NAME_LIST\add(self.canvasStrings_pCurrentDisplayableFactory.OPTIONS)
  self.DEFAULT_CHILD_NAME_LIST\add(GameInputMappingCanvas.NAME)
  self.DEFAULT_CHILD_NAME_LIST\add(GameInputMappingInstructionsCanvas.NAME)
  self.DEFAULT_CHILD_NAME_LIST\add(HighScoresCanvas.NAME)
  return self
CurrentDisplayableFactory.new = (...) ->
  self = setmetatable({}, CurrentDisplayableFactory)
  CurrentDisplayableFactory._jinit(self, ...)
  return self
CurrentDisplayableFactory.setMyCanvas = (displayable) =>
  if java_instanceof(self.displayable_pCurrentDisplayableFactory, MyCanvas)
    if displayable\hasChild(self.displayable_pCurrentDisplayableFactory)
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('Child Displayable is already set for: ')\append(self.stringUtil_pCurrentDisplayableFactory\toString(displayable))), self, self.SET_DISPLAYABLE_pCurrentDisplayableFactory)
      return
  self\setDisplayable(displayable)
  return
CurrentDisplayableFactory.setDisplayable = (displayable) =>
  self.displayable_pCurrentDisplayableFactory = displayable
  self\setOpenGlReadydisplayable(displayable)
  return
CurrentDisplayableFactory.setOpenGlReadydisplayable = (openGlReadydisplayable) =>
  self.openGlReadydisplayable_pCurrentDisplayableFactory = openGlReadydisplayable
  self\update()
  return
CurrentDisplayableFactory.getOpenGlReadydisplayable = =>
  return self.openGlReadydisplayable_pCurrentDisplayableFactory
CurrentDisplayableFactory.setRunnable = (runnable) =>
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(runnable))), self, self.SET_RUNNABLE_pCurrentDisplayableFactory)
  self.runnable_pCurrentDisplayableFactory = runnable
  if not rawequal(self.usedRunnable_pCurrentDisplayableFactory, self.runnable_pCurrentDisplayableFactory)
    self\update()
  else
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.RUNNABLE_WAS_ALREADY_IN_USE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(runnable))), self, self.SET_RUNNABLE_pCurrentDisplayableFactory)
  return
CurrentDisplayableFactory.clearRunnable = =>
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(NullRunnable.getInstance()))), self, self.CLEAR_RUNNABLE_pCurrentDisplayableFactory)
  self\setUsedRunnable(NullWaitGameRunnable.getInstance())
  return
CurrentDisplayableFactory.update = =>
  do
    commonSeps = CommonSeps.getInstance()
    features = Features.getInstance()
    stringMaker = StringMaker.new()
    stringMaker\append(self.stringUtil_pCurrentDisplayableFactory\toString(self.openGlReadydisplayable_pCurrentDisplayableFactory))
    if SWTUtil.isSWT and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
      PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append(commonSeps.SPACE)\append(SWTUtil.SWT)\append(commonSeps.SPACE)\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(NullRunnable.getInstance()))), self, self.commonStrings_pCurrentDisplayableFactory.UPDATE)
      self\setUsedRunnable(NullWaitGameRunnable.getInstance())
    elseif J2MEUtil.isHTML()
      PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append(commonSeps.SPACE)\append(GraphicsStrings.getInstance().HTML)\append(commonSeps.SPACE)\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(self.runnable_pCurrentDisplayableFactory))), self, self.commonStrings_pCurrentDisplayableFactory.UPDATE)
      self\setUsedRunnable(self.runnable_pCurrentDisplayableFactory)
    elseif java_instanceof(self.openGlReadydisplayable_pCurrentDisplayableFactory, DemoCanvas) or java_instanceof(self.openGlReadydisplayable_pCurrentDisplayableFactory, AllBinaryGameCanvas) or features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
      PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append(commonSeps.SPACE)\append(require('allbinary_java').to_string(OpenGLFeatureFactory.getInstance().OPENGL))\append(commonSeps.SPACE)\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(self.runnable_pCurrentDisplayableFactory))), self, self.commonStrings_pCurrentDisplayableFactory.UPDATE)
      self\setUsedRunnable(self.runnable_pCurrentDisplayableFactory)
    else
      PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(NullRunnable.getInstance()))), self, self.commonStrings_pCurrentDisplayableFactory.UPDATE)
      self\setUsedRunnable(NullWaitGameRunnable.getInstance())
  return
CurrentDisplayableFactory.getDisplayable = =>
  return self.displayable_pCurrentDisplayableFactory
CurrentDisplayableFactory.getUsedRunnable = =>
  return self.usedRunnable_pCurrentDisplayableFactory
CurrentDisplayableFactory.setUsedRunnable = (usedRunnable) =>
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.RUNNABLE_pCurrentDisplayableFactory)\append(self.stringUtil_pCurrentDisplayableFactory\toString(self.runnable_pCurrentDisplayableFactory))\append(CommonSeps.getInstance().COLON_SEP)\append(self.stringUtil_pCurrentDisplayableFactory\toString(usedRunnable))), self, self.SET_USED_RUNNABLE_pCurrentDisplayableFactory)
  self.usedRunnable_pCurrentDisplayableFactory = usedRunnable
  return
CurrentDisplayableFactory.instance_f = CurrentDisplayableFactory.new()
return CurrentDisplayableFactory

