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
-- package org.allbinary.game.score
HighScores = {}
package.loaded['org.allbinary.game.score.HighScores'] = HighScores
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HighScoresInterface = require('org.allbinary.game.score.HighScoresInterface')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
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
HighScores.__index = HighScores
HighScores.className = 'HighScores'
HighScores.javaClassName = 'org.allbinary.game.score.HighScores'
HighScores.java_implements = ' HighScoresInterface '
HighScores.java_interfaces = ->
  return {HighScoresInterface}
HighScores._init_fields = =>
  self.orderedHighScoresList_pHighScores = BasicArrayListD.new()
  if self.name_f_pHighScores == nil
    self.name_f_pHighScores = nil
  if self.heading_pHighScores == nil
    self.heading_pHighScores = nil
  self.columnOneHeading_pHighScores = 'Name'
  if self.columnTwoHeading_pHighScores == nil
    self.columnTwoHeading_pHighScores = nil
  return
HighScores._jinit = (self, name, heading, columnTwoHeading) ->
  HighScores._init_fields(self)
  self.name_f_pHighScores = name
  self.heading_pHighScores = heading
  self.columnTwoHeading_pHighScores = columnTwoHeading
  return self
HighScores.new = (...) ->
  self = setmetatable({}, HighScores)
  HighScores._jinit(self, ...)
  return self
HighScores.setList = (orderedHighScoresList) =>
  self.orderedHighScoresList_pHighScores = orderedHighScoresList
  return
HighScores.getList = =>
  return self.orderedHighScoresList_pHighScores
HighScores.getName = =>
  return self.name_f_pHighScores
HighScores.getTotal = =>
  return self\getList()\size()
HighScores.addHighScore = (newHighScore) =>
  self.orderedHighScoresList_pHighScores\add(newHighScore)
  return
HighScores.getHeading = =>
  return self.heading_pHighScores
HighScores.getColumnOneHeading = =>
  return self.columnOneHeading_pHighScores
HighScores.getColumnTwoHeading = =>
  return self.columnTwoHeading_pHighScores
HighScores.isBestScore = (newHighScore) =>
  return false
HighScores.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('HighScores: ')
  stringBuffer\append(self.heading_pHighScores)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(CommonLabels.getInstance().TOTAL_LABEL)
  stringBuffer\appendint(self.orderedHighScoresList_pHighScores\size())
  return require('allbinary_java').to_string(stringBuffer)
HighScores.__tostring = (self) ->
  return self\toString()
return HighScores

