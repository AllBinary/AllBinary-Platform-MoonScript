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
-- package org.allbinary.image
ImageCache = {}
package.loaded['org.allbinary.image.ImageCache'] = ImageCache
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
InputStream = java_lazy('java.io.InputStream')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
LazyImageRotationAnimation = java_lazy('org.allbinary.animation.image.LazyImageRotationAnimation')
GameGlobalsFactory = java_lazy('org.allbinary.canvas.GameGlobalsFactory')
Processor = require('org.allbinary.canvas.Processor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
ABToGBUtil = java_lazy('org.allbinary.game.canvas.ABToGBUtil')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
GDLazyResources = java_lazy('org.allbinary.game.gd.resource.GDLazyResources')
GDResources = java_lazy('org.allbinary.game.gd.resource.GDResources')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Memory = java_lazy('org.allbinary.system.Memory')
BaseImageLoadingProcessor = java_lazy('org.allbinary.thread.BaseImageLoadingProcessor')
ConcurrentImageLoadingProcessor = java_lazy('org.allbinary.thread.ConcurrentImageLoadingProcessor')
SynchObject = java_lazy('org.allbinary.thread.SynchObject')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
ImageCacheBase = require('org.allbinary.image.ImageCacheBase')
ImageFactory = java_lazy('org.allbinary.image.ImageFactory')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
ImageCache.__index = ImageCache
ImageCache.className = 'ImageCache'
ImageCache.javaClassName = 'org.allbinary.image.ImageCache'
setmetatable(ImageCache, {__index: ImageCacheBase})
NotHTMLProcessor = {}
NotHTMLProcessor.__index = NotHTMLProcessor
NotHTMLProcessor.className = 'NotHTMLProcessor'
NotHTMLProcessor.javaClassName = 'org.allbinary.image.ImageCache$NotHTMLProcessor'
setmetatable(NotHTMLProcessor, {__index: Processor})
ImageCache.NotHTMLProcessor = NotHTMLProcessor
NotHTMLProcessor._jinit = (self) ->
  java_super_init(Processor, self)
  return self
NotHTMLProcessor.new = ->
  return NotHTMLProcessor._jinit(setmetatable({}, NotHTMLProcessor))
NotHTMLProcessor.newEnclosed = (outer) ->
  return NotHTMLProcessor._jinit(setmetatable({__javaOuter: outer}, NotHTMLProcessor))
NotHTMLProcessor.process = =>
  self.__javaOuter.concurrentImageLoadingProcessor\runTask()
  return
java_overload(NotHTMLProcessor, 'process', 0)
NotHTMLEndProcessor = {}
NotHTMLEndProcessor.__index = NotHTMLEndProcessor
NotHTMLEndProcessor.className = 'NotHTMLEndProcessor'
NotHTMLEndProcessor.javaClassName = 'org.allbinary.image.ImageCache$NotHTMLEndProcessor'
setmetatable(NotHTMLEndProcessor, {__index: Processor})
ImageCache.NotHTMLEndProcessor = NotHTMLEndProcessor
NotHTMLEndProcessor._jinit = (self) ->
  java_super_init(Processor, self)
  return self
NotHTMLEndProcessor.new = ->
  return NotHTMLEndProcessor._jinit(setmetatable({}, NotHTMLEndProcessor))
NotHTMLEndProcessor.newEnclosed = (outer) ->
  return NotHTMLEndProcessor._jinit(setmetatable({__javaOuter: outer}, NotHTMLEndProcessor))
NotHTMLEndProcessor.process = =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\endIfPaintedSinceStart()
  return
java_overload(NotHTMLEndProcessor, 'process', 0)
HTMLEndProcessor = {}
HTMLEndProcessor.__index = HTMLEndProcessor
HTMLEndProcessor.className = 'HTMLEndProcessor'
HTMLEndProcessor.javaClassName = 'org.allbinary.image.ImageCache$HTMLEndProcessor'
setmetatable(HTMLEndProcessor, {__index: Processor})
ImageCache.HTMLEndProcessor = HTMLEndProcessor
HTMLEndProcessor._jinit = (self) ->
  java_super_init(Processor, self)
  return self
HTMLEndProcessor.new = ->
  return HTMLEndProcessor._jinit(setmetatable({}, HTMLEndProcessor))
HTMLEndProcessor.newEnclosed = (outer) ->
  return HTMLEndProcessor._jinit(setmetatable({__javaOuter: outer}, HTMLEndProcessor))
HTMLEndProcessor.process = =>
  size = self.__javaOuter.gdResources.currentLayoutRequiredTotal
  if rawequal(size, 0)
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\endIfPaintedSinceStart()
  elseif self.__javaOuter.totalLoaded > java_idiv(size, 12)
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\endIfPaintedSinceStart()
    self.__javaOuter.endProcessor = NotHTMLEndProcessor.newEnclosed(self)
  return
java_overload(HTMLEndProcessor, 'process', 0)
FirstProcessor = {}
FirstProcessor.__index = FirstProcessor
FirstProcessor.className = 'FirstProcessor'
FirstProcessor.javaClassName = 'org.allbinary.image.ImageCache$FirstProcessor'
setmetatable(FirstProcessor, {__index: Processor})
ImageCache.FirstProcessor = FirstProcessor
FirstProcessor._jinit = (self) ->
  java_super_init(Processor, self)
  return self
FirstProcessor.new = ->
  return FirstProcessor._jinit(setmetatable({}, FirstProcessor))
FirstProcessor.newEnclosed = (outer) ->
  return FirstProcessor._jinit(setmetatable({__javaOuter: outer}, FirstProcessor))
FirstProcessor.process = =>
  self.__javaOuter\firstProcess()
  return
java_overload(FirstProcessor, 'process', 0)
ImageCache._init_fields = =>
  self.tsUtil = TsUtil.getInstance()
  self.concurrentImageLoadingProcessor = ConcurrentImageLoadingProcessor.new(self)
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.resourceUtil = ResourceUtil.getInstance()
  self.gameGlobalsFactory = GameGlobalsFactory.getInstance()
  self.gdResources = GDResources.getInstance()
  self.loadNowList = BasicArrayListD.new()
  self.loadSoonList = BasicArrayListD.new()
  self.loadList = BasicArrayListD.new()
  self.loadAfterList = BasicArrayListD.new()
  self.lock = SynchObject.new()
  self.firstTime = true
  self.totalLoaded = 0
  self.progressEnded_f = false
  self.hasAnyLazyAnimationFactories = false
  self.processor = FirstProcessor.newEnclosed(self)
  self.endProcessor = Processor.getInstance()
  self.LOAD_IMAGE_FOR_ANIMATION = 'Load Image Animation'
  return
ImageCache._jinit = (self) ->
  java_super_init(ImageCacheBase, self)
  ImageCache._init_fields(self)
  return self
ImageCache.new = (...) ->
  self = setmetatable({}, ImageCache)
  ImageCache._jinit(self, ...)
  return self
ImageCache.firstProcess = =>
  logUtil = LogUtil.getInstance()
  isHTML = J2MEUtil.isHTML()
  if isHTML
    self.processor = Processor.getInstance()
    self.endProcessor = HTMLEndProcessor.newEnclosed(self)
  else
    self.processor = NotHTMLProcessor.newEnclosed(self)
    self.endProcessor = NotHTMLEndProcessor.newEnclosed(self)
    jm_fn_4 = ->
      self\runTask()
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      logUtil\putF(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME)
  return
java_overload(ImageCache, 'firstProcess', 0)
ImageCache.addListener = (renderer) =>
  return
java_overload(ImageCache, 'addListener', 1)
ImageCache.waitForLoadNow = =>
  if self.firstTime
    abToGBUtil = ABToGBUtil.getInstance()
    abCanvas = abToGBUtil.abCanvas
    while self.loadNowList\isEmpty() and ((not (abCanvas\isInitialized())) or (abCanvas\isInitialized() and self.hasAnyLazyAnimationFactories)) and (not (self.progressEnded_f))
      require('java.lang.Thread').sleep(120)
    self.firstTime = false
  return
java_overload(ImageCache, 'waitForLoadNow', 0)
ImageCache.loadImageForAnimation = =>
  lazyImageRotationAnimation = nil
  do
    if self.loadNowList\isEmpty()
      self.endProcessor\process()
      if self.loadSoonList\isEmpty()
        if self.loadAfterList\isEmpty()
          if self.firstTime
            nil
          elseif self.gameGlobalsFactory.newCanvas
            nil
          else
            self\loadNextImage()
          return
        else
          lazyImageRotationAnimation = self.loadAfterList\get(0)
          if self\loadImageForLazyAnimation(lazyImageRotationAnimation)
            self.loadAfterList\remove(lazyImageRotationAnimation)
      else
        lazyImageRotationAnimation = self.loadSoonList\get(0)
        if self\loadImageForLazyAnimation(lazyImageRotationAnimation)
          self.loadSoonList\remove(lazyImageRotationAnimation)
      return
    lazyImageRotationAnimation = self.loadNowList\get(0)
  if self\loadImageForLazyAnimation(lazyImageRotationAnimation)
    do
      self.loadNowList\remove(lazyImageRotationAnimation)
    if not rawequal(lazyImageRotationAnimation.layoutIndex, 0)
      list = self\getAssociated(lazyImageRotationAnimation)
      do
        size = list\size()
        if size > 0
          self.loadSoonList\addAllList(list)
    progressCanvas = ProgressCanvasFactory.getInstance()
    isHTML = J2MEUtil.isHTML()
    if self.loadNowList\isEmpty() and ((not (isHTML)) or self.firstTime)
      progressCanvas\endFromInitialLazyLoadingComplete()
    else
      if rawequal(math.fmod(self.totalLoaded, 10), 0)
        progressCanvas\addNormalPortion(1, self.LOAD_IMAGE_FOR_ANIMATION)
  return
java_overload(ImageCache, 'loadImageForAnimation', 0)
ImageCache.loadImages = =>
  while (not (self.loadList\isEmpty())) or (not (self.loadNowList\isEmpty()))
    self\loadImageForAnimations()
    self\loadNextImage()
  return
java_overload(ImageCache, 'loadImages', 0)
ImageCache.loadImageForAnimations = =>
  while not (self.loadNowList\isEmpty())
    self\loadImageForAnimation()
  return
java_overload(ImageCache, 'loadImageForAnimations', 0)
ImageCache.loadRemainingAnimations = =>
  while (not (self.loadAfterList\isEmpty())) or (not (self.loadNowList\isEmpty()))
    while not (self.loadNowList\isEmpty())
      self\loadImageForAnimation()
    lazyImageRotationAnimation = nil
    do
      if not (self.loadAfterList\isEmpty())
        lazyImageRotationAnimation = self.loadAfterList\removeAt(0)
    if not rawequal(lazyImageRotationAnimation, nil)
      self\loadImageForLazyAnimation(lazyImageRotationAnimation)
  return
java_overload(ImageCache, 'loadRemainingAnimations', 0)
ImageCache.loadImageForLazyAnimation = (lazyImageRotationAnimation) =>
  image = lazyImageRotationAnimation.animationInterfaceFactoryInterface\getImage()
  if self\loadImage(image)
    lazyImageRotationAnimation\setRealAnimation()
    return true
  return false
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LazyImageRotationAnimation'))
  java_overload(ImageCache, 'loadImageForLazyAnimation', 1, jm_fn_5)
ImageCache.loadNextImage = =>
  image = nil
  do
    if rawequal(self.loadList\size(), 0)
      return
    image = self.loadList\removeAt(0)
  self\loadImage(image)
  return
java_overload(ImageCache, 'loadNextImage', 0)
ImageCache.loadImage = (image) =>
  if image\isReady()
    return true
  else
    if not rawequal(image\getImage(), nil)
      if image\setReady()
        if image\isReady()
          self.totalLoaded = self.totalLoaded + 1
          return true
    else
      key = image\getName()
      image2 = self\creatImage(key)
      if image2\isReady()
        self\init(image, image2)
        return true
      else
        image\setImage(image2\getImage())
  return false
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image'))
  java_overload(ImageCache, 'loadImage', 1, jm_fn_6)
ImageCache.init = (image, image2) =>
  image\init(image2\getImage())
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image')) and (java_a2 == nil or java_is(java_a2, 'Image'))
  java_overload(ImageCache, 'init', 2, jm_fn_7)
ImageCache.creatImage = (key) =>
  inputStream = self.resourceUtil\getResourceAsStream(key)
  image = ImageFactory.getInstance()\createImageFromInputStream(inputStream)
  image\setName(key)
  return image
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(ImageCache, 'creatImage', 1, jm_fn_8)
ImageCache.get = (caller, width, height) =>
  foundIndex = self\getIndexWH(width, height)
  image = self\getFromAvailable(foundIndex, width, height)
  if rawequal(image, NullImage.NULL_IMAGE)
    self.volume = self.volume + (width * height)
    if self.volume > 32000
      self.tsUtil\gc()
      self.volume = 0
    image = self\createImage(caller, width, height)
    if self.nextIndex > (self.widths.n or (#self.widths)) - 1
      if rawequal(foundIndex, -1)
        foundIndex = self.nextIndex
        self.widths[self.nextIndex + 1] = width
        self.heights[self.nextIndex + 1] = height
        self.nextIndex = self.nextIndex + 1
      self.listOfList[foundIndex + 1]\add(image)
  return image
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ImageCache, 'get', 3, jm_fn_9)
ImageCache.getWithKey = (key) =>
  image = self\getImage(key)
  if rawequal(image, NullImage.NULL_IMAGE)
    inputStream = nil
    jm_fn_10 = ->
      image = self\createImageFromInputStream(key, inputStream)
      return
    try_ok, try_error, try_value = pcall(jm_fn_10)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put('Exception: Trying Again After GC', self, self.commonStrings.GET, e)
      self.logUtil\putF(tostring(StringMaker.new()\append('InputStream: ')\append(StringUtil.getInstance()\toString(inputStream))), self, self.commonStrings.GET)
      self.tsUtil\gc()
      self.tsUtil\gc()
      self.logUtil\putF(Memory.getInfo(), self, self.commonStrings.GET)
      require('java.lang.Thread').sleep(100)
      image = self\createImageFromInputStream(key, inputStream)
    self.hashtable\put(key, image)
  return image
java_overload(ImageCache, 'getWithKey', 1)
ImageCache.getIndex = (key) =>
  gdResources = GDResources.getInstance()
  resourceStringArray = gdResources.resourceStringArray
  size = (resourceStringArray.n or (#resourceStringArray))
  for index = 0, size - 1
    if rawequal(resourceStringArray[index + 1], key)
      return index
  self.logUtil\putF(tostring(StringMaker.new()\append('unable to find key: ')\append(StringUtil.getInstance()\toString(key))), self, self.commonStrings.RUN)
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(ImageCache, 'getIndex', 1)
ImageCache.createImageFromInputStream = (key, inputStream) =>
  gdLazyResources = GDLazyResources.getInstance()
  resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray
  size = (resourceStringArray.n or (#resourceStringArray))
  for index = 0, size - 1
    if rawequal(key, resourceStringArray[index + 1])
      return self\creatImage(key)
  self\runTask()
  index = self\getIndex(key)
  width = gdLazyResources.imageResourceWidthArray[index + 1]
  height = gdLazyResources.imageResourceHeightArray[index + 1]
  image = self\createImageLater(key, width, height)
  do
    self.loadList\add(image)
  return image
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a2 == nil or java_is(java_a2, 'InputStream'))
  java_overload(ImageCache, 'createImageFromInputStream', 2, jm_fn_11)
ImageCache.createImageLater = (key, width, height) =>
  return Image.createImageLater(key, width, height)
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ImageCache, 'createImageLater', 3, jm_fn_12)
ImageCache.getAssociated = (lazyImageRotationAnimation) =>
  list = BasicArrayListD.new()
  do
    lazyImageRotationAnimation2 = nil
    size = self.loadAfterList\size()
    for index = 0, size - 1
      lazyImageRotationAnimation2 = self.loadAfterList\get(index)
      if rawequal(lazyImageRotationAnimation2.instanceId, lazyImageRotationAnimation.instanceId)
        list\add(lazyImageRotationAnimation2)
    size2 = list\size()
    for index = 0, size2 - 1
      self.loadAfterList\remove(list\get(index))
  return list
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LazyImageRotationAnimation'))
  java_overload(ImageCache, 'getAssociated', 1, jm_fn_13)
ImageCache.add = (lazyImageRotationAnimation) =>
  do
    self.loadAfterList\add(lazyImageRotationAnimation)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LazyImageRotationAnimation'))
  java_overload(ImageCache, 'add', 1, jm_fn_14)
ImageCache.insertFirst = (lazyImageRotationAnimation) =>
  if self.loadNowList\contains(lazyImageRotationAnimation)
    nil
  else
    do
      self.loadNowList\add(lazyImageRotationAnimation)
      self.loadAfterList\remove(lazyImageRotationAnimation)
  self\runTask()
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LazyImageRotationAnimation'))
  java_overload(ImageCache, 'insertFirst', 1, jm_fn_15)
ImageCache.progressEnded = =>
  self.progressEnded_f = true
  return
java_overload(ImageCache, 'progressEnded', 0)
ImageCache.runTask = =>
  self.processor\process()
  return
java_overload(ImageCache, 'runTask', 0)
ImageCache.initProgress = =>
  if self.firstTime
    self.firstTime = false
  return
java_overload(ImageCache, 'initProgress', 0)
ImageCache.isLazy = =>
  return true
java_overload(ImageCache, 'isLazy', 0)
ImageCache.NULL_IMAGE_CACHE = ImageCache.new()
return ImageCache

