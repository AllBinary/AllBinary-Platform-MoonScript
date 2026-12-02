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
-- package org.allbinary.graphics.canvas.transition.progress
AndroidBasicTitleProgressBar = {}
package.loaded['org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar'] = AndroidBasicTitleProgressBar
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
Activity = java_lazy('android.app.Activity')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ExceptionUtil = java_lazy('org.allbinary.logic.java.exception.ExceptionUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
ImageScaleUtil = java_lazy('org.allbinary.media.image.ImageScaleUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
ImageAnimation = java_lazy('org.allbinary.animation.image.ImageAnimation')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
ProgressCanvas = require('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
DismissTitleProgressBarRunnable = java_lazy('org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable')
ShowTitleProgressBarRunnable = java_lazy('org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable')
TitleProgressBarPortionSetProgressRunnable = java_lazy('org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable')
TitleProgressBarSetProgressRunnable = java_lazy('org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AndroidBasicTitleProgressBar.__index = AndroidBasicTitleProgressBar
AndroidBasicTitleProgressBar.className = 'AndroidBasicTitleProgressBar'
AndroidBasicTitleProgressBar.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar'
setmetatable(AndroidBasicTitleProgressBar, {__index: ProgressCanvas})
AndroidBasicTitleProgressBar.java_implements = ' DisplayChangeEventListener '
AndroidBasicTitleProgressBar.java_interfaces = ->
  return {DisplayChangeEventListener}
AndroidBasicTitleProgressBar._init_fields = =>
  self.showTitleProgressBarRunnable = NullRunnable.getInstance()
  self.dismissTitleProgressBarRunnable = NullRunnable.getInstance()
  self.titleProgressDialogPortionSetProgressRunnable = NullRunnable.getInstance()
  self.titleProgressDialogSetProgressRunnable = NullRunnable.getInstance()
  self.midletActivity = AndroidUtil.NULL_ACTIVITY
  self.portion = 0
  self.IMAGE = java_new_array(nil, 4)
  self.image = NullImage.NULL_IMAGE
  self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
AndroidBasicTitleProgressBar._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ProgressCanvas, self, title, backgroundBasicColor, foregroundBasicColor)
  AndroidBasicTitleProgressBar._init_fields(self)
  self\init()
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  size = (self.IMAGE.n or (#self.IMAGE))
  for index = 0, size - 1
    self.IMAGE[index + 1] = NullImage.NULL_IMAGE
  return self
AndroidBasicTitleProgressBar.new = (...) ->
  self = setmetatable({}, AndroidBasicTitleProgressBar)
  AndroidBasicTitleProgressBar._jinit(self, ...)
  return self
AndroidBasicTitleProgressBar.init = =>
  jm_fn_3 = ->
    if not rawequal(AndroidBasicTitleProgressBar.background, 0)
      ResourceUtil.getInstance()\addResource(AndroidBasicTitleProgressBar.RESOURCE, AndroidBasicTitleProgressBar.background)
      GameFeatureImageCacheFactory.init()
      self.image = ImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
java_overload(AndroidBasicTitleProgressBar, 'init', 0)
AndroidBasicTitleProgressBar.initActivity = (activity) =>
  jm_fn_4 = ->
    if not rawequal(self.midletActivity, activity)
      self.midletActivity = activity
      self.showTitleProgressBarRunnable = ShowTitleProgressBarRunnable.new(self.midletActivity, self)
      self.dismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable.new(self.midletActivity, self)
      self.titleProgressDialogSetProgressRunnable = TitleProgressBarSetProgressRunnable.new(self.midletActivity, self)
      self.titleProgressDialogPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable.new(self.midletActivity, self)
      self\loadProgressImages()
    self\updateCurrent()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Activity'))
  java_overload(AndroidBasicTitleProgressBar, 'initActivity', 1, jm_fn_5)
AndroidBasicTitleProgressBar.updateCurrent = =>
  jm_fn_6 = ->
    if not (self\isBackground())
      self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
    elseif not rawequal(AndroidBasicTitleProgressBar.background, 0)
      displayInfo = DisplayInfoSingleton.getInstance()
      currentImage = nil
      if displayInfo\isPortrait()
        currentImage = self\getImage(0)
      else
        currentImage = self\getImage(2)
      if rawequal(currentImage, nil)
        self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
      else
        self.animation = ImageAnimation.new(currentImage, AnimationBehavior.getInstance())
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
  return
java_overload(AndroidBasicTitleProgressBar, 'updateCurrent', 0)
AndroidBasicTitleProgressBar.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(AndroidBasicTitleProgressBar, 'onEvent', 1, jm_fn_7)
AndroidBasicTitleProgressBar.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_8 = ->
    self\loadProgressImages()
    self\updateCurrent()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION_LABEL + ExceptionUtil.getInstance()\getStackTrace(e), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
    self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AndroidBasicTitleProgressBar, 'onDisplayChangeEvent', 1, jm_fn_9)
AndroidBasicTitleProgressBar.loadProgressImages = =>
  jm_fn_10 = ->
    displayInfo = DisplayInfoSingleton.getInstance()
    lastWidth = displayInfo\getLastWidth()
    lastHeight = displayInfo\getLastHeight()
    if displayInfo\isPortraitWH(lastWidth, lastHeight)
      self\setImages(0, lastWidth, lastHeight)
    else
      self\setImages(2, lastWidth, lastHeight)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(require('allbinary_java').to_string('IllegalArgumentException ') .. require('allbinary_java').to_string(ExceptionUtil.getInstance()\getStackTrace(e)), self, 'loadProgressImages')
    self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
java_overload(AndroidBasicTitleProgressBar, 'loadProgressImages', 0)
AndroidBasicTitleProgressBar.isInitialized = =>
  if not rawequal(self.midletActivity, AndroidUtil.NULL_ACTIVITY)
    return true
  else
    return false
  return
java_overload(AndroidBasicTitleProgressBar, 'isInitialized', 0)
AndroidBasicTitleProgressBar.start = =>
  jm_fn_11 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
    java_super(ProgressCanvas, 'start', 0)(self)
    self.midletActivity\runOnUiThread(self.showTitleProgressBarRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  return
java_overload(AndroidBasicTitleProgressBar, 'start', 0)
AndroidBasicTitleProgressBar.end_ = =>
  jm_fn_12 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
    self.midletActivity\runOnUiThread(self.dismissTitleProgressBarRunnable)
    java_super(ProgressCanvas, 'end_', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
  return
java_overload(AndroidBasicTitleProgressBar, 'end_', 0)
AndroidBasicTitleProgressBar.addEarlyPortion = (value, text, index) =>
  jm_fn_13 = ->
    self.portion = value
    java_super(ProgressCanvas, 'addEarlyPortion', 3)(self, value, text, index)
    if not rawequal(self.midletActivity, AndroidUtil.NULL_ACTIVITY)
      self.midletActivity\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  return
do
  jm_fn_14 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'addEarlyPortion', 3, jm_fn_14)
AndroidBasicTitleProgressBar.addPortion = (value, text, index) =>
  jm_fn_15 = ->
    self.portion = value
    java_super(ProgressCanvas, 'addPortion', 3)(self, value, text, index)
    self.midletActivity\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  return
do
  jm_fn_16 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'addPortion', 3, jm_fn_16)
AndroidBasicTitleProgressBar.addNormalPortion = (value, text) =>
  jm_fn_17 = ->
    self.portion = value
    java_super(ProgressCanvas, 'addNormalPortion', 2)(self, value, text)
    self.midletActivity\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  return
do
  jm_fn_18 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(AndroidBasicTitleProgressBar, 'addNormalPortion', 2, jm_fn_18)
AndroidBasicTitleProgressBar.setValue = (value) =>
  jm_fn_19 = ->
    java_super(ProgressCanvas, 'setValue', 1)(self, value)
    self.midletActivity\runOnUiThread(self.titleProgressDialogSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setValue', e)
  return
do
  jm_fn_20 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setValue', 1, jm_fn_20)
AndroidBasicTitleProgressBar.waitUntilDisplayed = =>
  return
java_overload(AndroidBasicTitleProgressBar, 'waitUntilDisplayed', 0)
AndroidBasicTitleProgressBar.setImages = (index, lastWidth, lastHeight) =>
  image = self.image
  if not rawequal(image, NullImage.NULL_IMAGE)
    if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().FULL_SCREEN)
      if rawequal(self.IMAGE[index + 1], NullImage.NULL_IMAGE)
        self.IMAGE[index + 1] = ImageScaleUtil.getInstance()\createImage2(ImageCacheFactory.getInstance(), image, (lastWidth + 0.0), (image\getWidth() + 0.0), (lastHeight + 0.0) - 20.0, (image\getHeight() + 0.0), false)
    else
      nextIndex = index + 1
      if rawequal(self.IMAGE[nextIndex + 1], NullImage.NULL_IMAGE)
        self.IMAGE[nextIndex + 1] = ImageScaleUtil.getInstance()\createImage2(ImageCacheFactory.getInstance(), image, (lastWidth + 0.0), (image\getWidth() + 0.0), (lastHeight + 0.0) - 28.0, (image\getHeight() + 0.0), false)
  return
do
  jm_fn_21 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setImages', 3, jm_fn_21)
AndroidBasicTitleProgressBar.initOpenGL = (graphics) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.INIT)
  self.image = GameFeatureImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
  preResourceImageUtil = PreResourceImageUtil.getInstance()
  size = (self.IMAGE.n or (#self.IMAGE))
  for index = 0, size - 1
    if not rawequal(self.IMAGE[index + 1], NullImage.NULL_IMAGE)
      self.IMAGE[index + 1] = preResourceImageUtil\encapsulate(self.IMAGE[index + 1])
  self\updateCurrent()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'initOpenGL', 1, jm_fn_22)
AndroidBasicTitleProgressBar.update = (graphics) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.UPDATE)
  self\initOpenGL(graphics)
  self.image = GameFeatureImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
  preResourceImageUtil = PreResourceImageUtil.getInstance()
  size = (self.IMAGE.n or (#self.IMAGE))
  for index = 0, size - 1
    if not rawequal(self.IMAGE[index + 1], NullImage.NULL_IMAGE)
      preResourceImageUtil\update(graphics, self.IMAGE[index + 1])
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'update', 1, jm_fn_23)
AndroidBasicTitleProgressBar.getImage = (index) =>
  image = NullImage.NULL_IMAGE
  if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().FULL_SCREEN)
    image = self.IMAGE[index + 1]
  else
    image = self.IMAGE[index + 1 + 1]
  return image
do
  jm_fn_24 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'getImage', 1, jm_fn_24)
AndroidBasicTitleProgressBar.paint2 = (graphics) =>
  jm_fn_25 = ->
    self.animation\paintXY(graphics, 0, 20)
    java_super(ProgressCanvas, 'paint2', 1)(self, graphics)
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT, e)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'paint2', 1, jm_fn_26)
AndroidBasicTitleProgressBar.setBackgroundResource = (background) ->
  AndroidBasicTitleProgressBar.background = background
  return
AndroidBasicTitleProgressBar.setBackground = (background) =>
  java_super(ProgressCanvas, 'setBackground', 1)(self, background)
  self\updateCurrent()
  return
do
  jm_fn_27 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AndroidBasicTitleProgressBar, 'setBackground', 1, jm_fn_27)
AndroidBasicTitleProgressBar.setPortion = (portion) =>
  self.portion = portion
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setPortion', 1, jm_fn_28)
AndroidBasicTitleProgressBar.getPortion = =>
  return self.portion
java_overload(AndroidBasicTitleProgressBar, 'getPortion', 0)
AndroidBasicTitleProgressBar.RESOURCE = 'ProgressImage'
AndroidBasicTitleProgressBar.background = 0
return AndroidBasicTitleProgressBar

