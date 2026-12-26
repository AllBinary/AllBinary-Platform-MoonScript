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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
AndroidBasicTitleProgressBar.__index = AndroidBasicTitleProgressBar
AndroidBasicTitleProgressBar.className = 'AndroidBasicTitleProgressBar'
AndroidBasicTitleProgressBar.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar'
setmetatable(AndroidBasicTitleProgressBar, {__index: ProgressCanvas})
AndroidBasicTitleProgressBar.java_implements = ' DisplayChangeEventListener '
AndroidBasicTitleProgressBar.java_interfaces = ->
  return {DisplayChangeEventListener}
AndroidBasicTitleProgressBar._init_fields = =>
  self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar = NullRunnable.getInstance()
  self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar = NullRunnable.getInstance()
  self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar = NullRunnable.getInstance()
  self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar = NullRunnable.getInstance()
  self.midletActivity_pAndroidBasicTitleProgressBar = AndroidUtil.NULL_ACTIVITY
  self.portion_pAndroidBasicTitleProgressBar = 0
  self.IMAGE_pAndroidBasicTitleProgressBar = java_new_array(nil, 4)
  self.image_pAndroidBasicTitleProgressBar = NullImage.NULL_IMAGE
  self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
AndroidBasicTitleProgressBar._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ProgressCanvas, self, title, backgroundBasicColor, foregroundBasicColor)
  AndroidBasicTitleProgressBar._init_fields(self)
  self\init()
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  size = (self.IMAGE_pAndroidBasicTitleProgressBar.n or (#self.IMAGE_pAndroidBasicTitleProgressBar))
  for index = 0, size - 1
    self.IMAGE_pAndroidBasicTitleProgressBar[index + 1] = NullImage.NULL_IMAGE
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
      self.image_pAndroidBasicTitleProgressBar = ImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidBasicTitleProgressBar, 'init', 0, nil, '')
AndroidBasicTitleProgressBar.initActivity = (activity) =>
  jm_fn_4 = ->
    if not rawequal(self.midletActivity_pAndroidBasicTitleProgressBar, activity)
      self.midletActivity_pAndroidBasicTitleProgressBar = activity
      self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar = ShowTitleProgressBarRunnable.new(self.midletActivity_pAndroidBasicTitleProgressBar, self)
      self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar = DismissTitleProgressBarRunnable.new(self.midletActivity_pAndroidBasicTitleProgressBar, self)
      self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar = TitleProgressBarSetProgressRunnable.new(self.midletActivity_pAndroidBasicTitleProgressBar, self)
      self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar = TitleProgressBarPortionSetProgressRunnable.new(self.midletActivity_pAndroidBasicTitleProgressBar, self)
      self\loadProgressImages()
    self\updateCurrent()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Activity'))
  java_overload(AndroidBasicTitleProgressBar, 'initActivity', 1, jm_fn_5, 'ClassOrInterfaceType:Activity')
AndroidBasicTitleProgressBar.updateCurrent = =>
  jm_fn_6 = ->
    if not (self\isBackground())
      self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
    elseif not rawequal(AndroidBasicTitleProgressBar.background, 0)
      displayInfo = DisplayInfoSingleton.getInstance()
      currentImage = nil
      if displayInfo\isPortrait()
        currentImage = self\getImage(0)
      else
        currentImage = self\getImage(2)
      if rawequal(currentImage, nil)
        self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
      else
        self.animation_pAndroidBasicTitleProgressBar = ImageAnimation.new(currentImage, AnimationBehavior.getInstance())
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidBasicTitleProgressBar, 'updateCurrent', 0, nil, '')
AndroidBasicTitleProgressBar.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(AndroidBasicTitleProgressBar, 'onEvent', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryEventObject')
AndroidBasicTitleProgressBar.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_8 = ->
    self\loadProgressImages()
    self\updateCurrent()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings.EXCEPTION_LABEL + ExceptionUtil.getInstance()\getStackTrace(e), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
      self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AndroidBasicTitleProgressBar, 'onDisplayChangeEvent', 1, jm_fn_9, 'ClassOrInterfaceType:DisplayChangeEvent')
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'IllegalArgumentException')
      try_ok = true
      e = try_error
      self.logUtil\putF('IllegalArgumentException ' .. require('allbinary_java').to_string(ExceptionUtil.getInstance()\getStackTrace(e)), self, 'loadProgressImages')
      self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings.EXCEPTION_LABEL + ExceptionUtil.getInstance()\getStackTrace(e), self, 'loadProgressImages')
      self.animation_pAndroidBasicTitleProgressBar = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidBasicTitleProgressBar, 'loadProgressImages', 0, nil, '')
AndroidBasicTitleProgressBar.isInitialized = =>
  if not rawequal(self.midletActivity_pAndroidBasicTitleProgressBar, AndroidUtil.NULL_ACTIVITY)
    return true
  else
    return false
  return
java_overload(AndroidBasicTitleProgressBar, 'isInitialized', 0, nil, '')
AndroidBasicTitleProgressBar.start = =>
  jm_fn_11 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
    java_super(ProgressCanvas, 'start', 0)(self)
    self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidBasicTitleProgressBar, 'start', 0, nil, '')
AndroidBasicTitleProgressBar.end_ = =>
  jm_fn_12 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
    self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar)
    java_super(ProgressCanvas, 'end_', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidBasicTitleProgressBar, 'end_', 0, nil, '')
AndroidBasicTitleProgressBar.addEarlyPortion = (value, text, index) =>
  jm_fn_13 = ->
    self.portion_pAndroidBasicTitleProgressBar = value
    java_super(ProgressCanvas, 'addEarlyPortion', 3)(self, value, text, index)
    if not rawequal(self.midletActivity_pAndroidBasicTitleProgressBar, AndroidUtil.NULL_ACTIVITY)
      self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_14 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'addEarlyPortion', 3, jm_fn_14, 'INT:,ClassOrInterfaceType:String,INT:')
AndroidBasicTitleProgressBar.addPortion = (value, text, index) =>
  jm_fn_15 = ->
    self.portion_pAndroidBasicTitleProgressBar = value
    java_super(ProgressCanvas, 'addPortion', 3)(self, value, text, index)
    self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_16 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'addPortion', 3, jm_fn_16, 'INT:,ClassOrInterfaceType:String,INT:')
AndroidBasicTitleProgressBar.addNormalPortion = (value, text) =>
  jm_fn_17 = ->
    self.portion_pAndroidBasicTitleProgressBar = value
    java_super(ProgressCanvas, 'addNormalPortion', 2)(self, value, text)
    self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_18 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(AndroidBasicTitleProgressBar, 'addNormalPortion', 2, jm_fn_18, 'INT:,ClassOrInterfaceType:String')
AndroidBasicTitleProgressBar.setValue = (value) =>
  jm_fn_19 = ->
    java_super(ProgressCanvas, 'setValue', 1)(self, value)
    self.midletActivity_pAndroidBasicTitleProgressBar\runOnUiThread(self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setValue', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_20 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setValue', 1, jm_fn_20, 'INT:')
AndroidBasicTitleProgressBar.waitUntilDisplayed = =>
  return
java_overload(AndroidBasicTitleProgressBar, 'waitUntilDisplayed', 0, nil, '')
AndroidBasicTitleProgressBar.setImages = (index, lastWidth, lastHeight) =>
  image = self.image_pAndroidBasicTitleProgressBar
  if not rawequal(image, NullImage.NULL_IMAGE)
    if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().FULL_SCREEN)
      if rawequal(self.IMAGE_pAndroidBasicTitleProgressBar[index + 1], NullImage.NULL_IMAGE)
        self.IMAGE_pAndroidBasicTitleProgressBar[index + 1] = ImageScaleUtil.getInstance()\createImage2(ImageCacheFactory.getInstance(), image, (lastWidth + 0.0), (image\getWidth() + 0.0), (lastHeight + 0.0) - 20.0, (image\getHeight() + 0.0), false)
    else
      nextIndex = (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if rawequal(self.IMAGE_pAndroidBasicTitleProgressBar[nextIndex + 1], NullImage.NULL_IMAGE)
        self.IMAGE_pAndroidBasicTitleProgressBar[nextIndex + 1] = ImageScaleUtil.getInstance()\createImage2(ImageCacheFactory.getInstance(), image, (lastWidth + 0.0), (image\getWidth() + 0.0), (lastHeight + 0.0) - 28.0, (image\getHeight() + 0.0), false)
  return
do
  jm_fn_21 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setImages', 3, jm_fn_21, 'INT:,INT:,INT:')
AndroidBasicTitleProgressBar.initOpenGL = (graphics) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.INIT)
  self.image_pAndroidBasicTitleProgressBar = GameFeatureImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
  preResourceImageUtil = PreResourceImageUtil.getInstance()
  size = (self.IMAGE_pAndroidBasicTitleProgressBar.n or (#self.IMAGE_pAndroidBasicTitleProgressBar))
  for index = 0, size - 1
    if not rawequal(self.IMAGE_pAndroidBasicTitleProgressBar[index + 1], NullImage.NULL_IMAGE)
      self.IMAGE_pAndroidBasicTitleProgressBar[index + 1] = preResourceImageUtil\encapsulate(self.IMAGE_pAndroidBasicTitleProgressBar[index + 1])
  self\updateCurrent()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'initOpenGL', 1, jm_fn_22, 'ClassOrInterfaceType:Graphics')
AndroidBasicTitleProgressBar.update = (graphics) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.UPDATE)
  self\initOpenGL(graphics)
  self.image_pAndroidBasicTitleProgressBar = GameFeatureImageCacheFactory.getInstance()\getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
  preResourceImageUtil = PreResourceImageUtil.getInstance()
  size = (self.IMAGE_pAndroidBasicTitleProgressBar.n or (#self.IMAGE_pAndroidBasicTitleProgressBar))
  for index = 0, size - 1
    if not rawequal(self.IMAGE_pAndroidBasicTitleProgressBar[index + 1], NullImage.NULL_IMAGE)
      preResourceImageUtil\update(graphics, self.IMAGE_pAndroidBasicTitleProgressBar[index + 1])
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'update', 1, jm_fn_23, 'ClassOrInterfaceType:Graphics')
AndroidBasicTitleProgressBar.getImage = (index) =>
  image = NullImage.NULL_IMAGE
  if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().FULL_SCREEN)
    image = self.IMAGE_pAndroidBasicTitleProgressBar[index + 1]
  else
    image = self.IMAGE_pAndroidBasicTitleProgressBar[index + 1 + 1]
  return image
do
  jm_fn_24 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'getImage', 1, jm_fn_24, 'INT:')
AndroidBasicTitleProgressBar.paint2 = (graphics) =>
  jm_fn_25 = ->
    self.animation_pAndroidBasicTitleProgressBar\paintXY(graphics, 0, 20)
    java_super(ProgressCanvas, 'paint2', 1)(self, graphics)
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidBasicTitleProgressBar, 'paint2', 1, jm_fn_26, 'ClassOrInterfaceType:Graphics')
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
  java_overload(AndroidBasicTitleProgressBar, 'setBackground', 1, jm_fn_27, 'BOOLEAN:')
AndroidBasicTitleProgressBar.setPortion = (portion) =>
  self.portion_pAndroidBasicTitleProgressBar = portion
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidBasicTitleProgressBar, 'setPortion', 1, jm_fn_28, 'INT:')
AndroidBasicTitleProgressBar.getPortion = =>
  return self.portion_pAndroidBasicTitleProgressBar
java_overload(AndroidBasicTitleProgressBar, 'getPortion', 0, nil, '')
AndroidBasicTitleProgressBar.RESOURCE = 'ProgressImage'
AndroidBasicTitleProgressBar.background = 0
return AndroidBasicTitleProgressBar

