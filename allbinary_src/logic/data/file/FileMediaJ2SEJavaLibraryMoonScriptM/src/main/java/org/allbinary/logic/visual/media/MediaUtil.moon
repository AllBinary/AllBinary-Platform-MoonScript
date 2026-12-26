-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
MediaUtil = {}
package.loaded['org.allbinary.logic.visual.media.MediaUtil'] = MediaUtil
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
    self.logUtil\putF('Image Properties: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'saveImageFile()')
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
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'saveImageFile()')
  return
MediaUtil.getImageBufferPropertyHashMap = (bufferedImage) ->
  hashMap = StdUtil.getInstance()\createHashMap()
  propertyStringArray = bufferedImage\getPropertyNames()
  if not rawequal(propertyStringArray, nil)
    for index = 0, (propertyStringArray.n or (#propertyStringArray)) - 1
      propertyObject = bufferedImage\getProperty(propertyStringArray[index + 1])
      hashMap\put(propertyStringArray[index + 1], require('allbinary_java').to_string(propertyObject))
  return hashMap
MediaUtil.instance_f = MediaUtil.new()
return MediaUtil

