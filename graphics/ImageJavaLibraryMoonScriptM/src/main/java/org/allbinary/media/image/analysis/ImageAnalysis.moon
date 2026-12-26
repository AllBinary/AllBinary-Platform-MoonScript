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
-- package org.allbinary.media.image.analysis
ImageAnalysis = {}
package.loaded['org.allbinary.media.image.analysis.ImageAnalysis'] = ImageAnalysis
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
Color = java_lazy('java.awt.Color')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ColorCacheFactory = java_lazy('org.allbinary.graphics.color.ColorCacheFactory')
ColorCacheable = java_lazy('org.allbinary.graphics.color.ColorCacheable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ColorAverage = java_lazy('org.allbinary.media.image.analysis.ColorAverage')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
ImageAnalysisResults = java_lazy('org.allbinary.media.image.analysis.ImageAnalysisResults')
ImageColorResults = java_lazy('org.allbinary.media.image.analysis.ImageColorResults')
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
ImageAnalysis.__index = ImageAnalysis
ImageAnalysis.className = 'ImageAnalysis'
ImageAnalysis.javaClassName = 'org.allbinary.media.image.analysis.ImageAnalysis'
ImageAnalysis._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ImageAnalysis.getInstance = ->
  return ImageAnalysis.instance_f
ImageAnalysis._jinit = (self) ->
  ImageAnalysis._init_fields(self)
  return self
ImageAnalysis.new = (...) ->
  self = setmetatable({}, ImageAnalysis)
  ImageAnalysis._jinit(self, ...)
  return self
ImageAnalysis.process = (bufferedImageArray, colorRangeInterface) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(require('allbinary_java').to_string(colorRangeInterface)), self, commonStrings.PROCESS)
  imageAnalysisResultsArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    imageAnalysisResultsArray[index + 1] = ImageAnalysis.process(bufferedImageArray[index + 1], colorRangeInterface)
  return imageAnalysisResultsArray
ImageAnalysis.process = (bufferedImage, colorRangeInterface) ->
  imageAnalysisResults = ImageAnalysisResults.new()
  redTotal = 0
  greenTotal = 0
  blueTotal = 0
  for indexY = 0, bufferedImage\getHeight() - 1
    for indexX = 0, bufferedImage\getWidth() - 1
      keyInteger = require('java.lang.Integer').valueOf(bufferedImage\getRGB(indexX, indexY))
      colorCacheable = ColorCacheFactory.getInstance()\get(keyInteger)
      color = colorCacheable\getColor()
      ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color)
      ImageAnalysis.processImageColorResults(imageAnalysisResults\getImageColorResults(), colorRangeInterface, color)
      redTotal = redTotal + (color\getRed())
      greenTotal = greenTotal + (color\getGreen())
      blueTotal = blueTotal + (color\getBlue())
  totalPixels = imageAnalysisResults\getImageColorRangeResults()\getTotalPixelsChecked()
  colorAverage = imageAnalysisResults\getImageColorResults()\getColorAverage()
  colorAverage\setAvgRed((redTotal + 0.0) / (totalPixels + 0.0))
  colorAverage\setAvgGreen((greenTotal + 0.0) / (totalPixels + 0.0))
  colorAverage\setAvgBlue((blueTotal + 0.0) / (totalPixels + 0.0))
  return imageAnalysisResults
ImageAnalysis.processColorRangeResults = (imageAnalysisResults, colorRangeInterface, color) ->
  if colorRangeInterface\isInRange(color)
    imageAnalysisResults\getImageColorRangeResults()\addMatchingPixelsChecked()
  else
    nil
  imageAnalysisResults\getImageColorRangeResults()\addTotalPixelsChecked()
  return
ImageAnalysis.processImageColorResults = (imageColorResults, colorRangeInterface, color) ->
  if color\getRed() < imageColorResults\getColorRange()\getMinRed()
    imageColorResults\getColorRange()\setMinRed(color\getRed())
  if color\getGreen() < imageColorResults\getColorRange()\getMinGreen()
    imageColorResults\getColorRange()\setMinGreen(color\getGreen())
  if color\getBlue() < imageColorResults\getColorRange()\getMinBlue()
    imageColorResults\getColorRange()\setMinBlue(color\getBlue())
  if color\getRed() > imageColorResults\getColorRange()\getMaxRed()
    imageColorResults\getColorRange()\setMaxRed(color\getRed())
  if color\getGreen() > imageColorResults\getColorRange()\getMaxGreen()
    imageColorResults\getColorRange()\setMaxGreen(color\getGreen())
  if color\getBlue() > imageColorResults\getColorRange()\getMaxBlue()
    imageColorResults\getColorRange()\setMaxBlue(color\getBlue())
  return
ImageAnalysis.instance_f = ImageAnalysis.new()
return ImageAnalysis

