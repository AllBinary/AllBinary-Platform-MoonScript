-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
MediaUtil = {}
package.loaded['org.allbinary.logic.visual.media.MediaUtil'] = MediaUtil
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
RenderedImage = java_lazy('java.awt.image.RenderedImage')
HashMap = java_lazy('java.util.HashMap')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ImageIOUtil = java_lazy('org.allbinary.logic.visual.media.ImageIOUtil')
MediaData = java_lazy('org.allbinary.logic.visual.media.MediaData')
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
MediaUtil.__index = MediaUtil
MediaUtil.className = 'MediaUtil'
MediaUtil.javaClassName = 'org.allbinary.logic.visual.media.MediaUtil'
MediaUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
MediaUtil.getInstance = ->
  return MediaUtil.instance_f
MediaUtil._jinit = (self) ->
  MediaUtil._init_fields(self)
  return self
MediaUtil.new = (...) ->
  self = setmetatable({}, MediaUtil)
  MediaUtil._jinit(self, ...)
  return self
MediaUtil.saveImageFile = (originalImageFile, newImageFileName, category, mediaData, newWidth, newHeight) =>
  if rawequal(originalImageFile, nil) or (not (originalImageFile\isFile()))
    error(require('java.lang.Exception').new('Original Image File Does Not Exist.'), 0)
  bufferedImage = ImageIOUtil.read(originalImageFile)
  if rawequal(bufferedImage, nil)
    error(require('java.lang.Exception').new('Unable to find ImageReader for this file.'), 0)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    hashMap = self\getImageBufferPropertyHashMap(bufferedImage)
    self.logUtil\putF(require('allbinary_java').to_string('Image Properties: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'saveImageFile()')
  imageFile = AbFile.createAbFile(require('allbinary_java').to_string(category) .. require('allbinary_java').to_string(newImageFileName))
  imageFile\createNewFile()
  imageUtil = ImageUtil.getInstance()
  newBufferedImage = imageUtil\createBufferedImageForSave(bufferedImage, newWidth, newHeight)
  isWritten = ImageIOUtil.write(newBufferedImage, mediaData\getName(), imageFile)
  if not (isWritten)
    error(require('java.lang.Exception').new('Unable to write.'), 0)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    commonLabels = CommonLabels.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append('Get Path: ')
    stringBuffer\append(originalImageFile\getPath())
    stringBuffer\append('\nNewImageFileName: ')
    stringBuffer\append(newImageFileName)
    stringBuffer\append('\nCategory: ')
    stringBuffer\append(category)
    stringBuffer\append('\nSave File Type: ')
    stringBuffer\append(mediaData\getName())
    stringBuffer\append('\nNew')\append(commonLabels.WIDTH_LABEL)
    stringBuffer\appendint(newWidth)
    stringBuffer\append('\nNew')\append(commonLabels.HEIGHT_LABEL)
    stringBuffer\appendint(newHeight)
    stringBuffer\append('\nFile Length: ')
    stringBuffer\appendlong(originalImageFile\length())
    stringBuffer\append('\nNew File Length: ')
    stringBuffer\appendlong(imageFile\length())
    self.logUtil\putF(tostring(stringBuffer), self, 'saveImageFile()')
  return
MediaUtil.getImageBufferPropertyHashMap = (bufferedImage) ->
  hashMap = StdUtil.getInstance()\createHashMap()
  propertyStringArray = bufferedImage\getPropertyNames()
  if not rawequal(propertyStringArray, nil)
    for index = 0, (propertyStringArray.n or (#propertyStringArray)) - 1
      propertyObject = bufferedImage\getProperty(propertyStringArray[index + 1])
      hashMap\put(propertyStringArray[index + 1], tostring(propertyObject))
  return hashMap
MediaUtil.instance_f = MediaUtil.new()
return MediaUtil

