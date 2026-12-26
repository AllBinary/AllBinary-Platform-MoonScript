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
-- package org.allbinary.math
NoDecimalTrigTable = {}
package.loaded['org.allbinary.math.NoDecimalTrigTable'] = NoDecimalTrigTable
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
JsType = java_lazy('jsinterop.annotations.JsType')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
Angle = java_lazy('org.allbinary.math.Angle')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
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
NoDecimalTrigTable.__index = NoDecimalTrigTable
NoDecimalTrigTable.className = 'NoDecimalTrigTable'
NoDecimalTrigTable.javaClassName = 'org.allbinary.math.NoDecimalTrigTable'
NoDecimalTrigTable._init_fields = =>
  self.mathUtil_pNoDecimalTrigTable = MathUtil.getInstance()
  if self.noDecimalSin_pNoDecimalTrigTable == nil
    self.noDecimalSin_pNoDecimalTrigTable = nil
  if self.noDecimalCos_pNoDecimalTrigTable == nil
    self.noDecimalCos_pNoDecimalTrigTable = nil
  if self.noDecimalTan_pNoDecimalTrigTable == nil
    self.noDecimalTan_pNoDecimalTrigTable = nil
  self.SCALE = 10000
  return
NoDecimalTrigTable.getInstance = ->
  return NoDecimalTrigTable.instance_f
NoDecimalTrigTable._jinit = (self) ->
  NoDecimalTrigTable._init_fields(self)
  TOTAL_ANGLE = AngleFactory.getInstance().TOTAL_ANGLE
  MAX_VALUE = (require('java.lang.Integer').MAX_VALUE)
  self.noDecimalSin_pNoDecimalTrigTable = java_typed_array('J', java_new_array(0, TOTAL_ANGLE))
  self.noDecimalCos_pNoDecimalTrigTable = java_typed_array('J', java_new_array(0, TOTAL_ANGLE))
  self.noDecimalTan_pNoDecimalTrigTable = java_typed_array('J', java_new_array(0, TOTAL_ANGLE + 1))
  self.noDecimalSin_pNoDecimalTrigTable[1] = 0
  self.noDecimalSin_pNoDecimalTrigTable[2] = 174
  self.noDecimalSin_pNoDecimalTrigTable[3] = 348
  self.noDecimalSin_pNoDecimalTrigTable[4] = 523
  self.noDecimalSin_pNoDecimalTrigTable[5] = 697
  self.noDecimalSin_pNoDecimalTrigTable[6] = 871
  self.noDecimalSin_pNoDecimalTrigTable[7] = 1045
  self.noDecimalSin_pNoDecimalTrigTable[8] = 1218
  self.noDecimalSin_pNoDecimalTrigTable[9] = 1391
  self.noDecimalSin_pNoDecimalTrigTable[10] = 1564
  self.noDecimalSin_pNoDecimalTrigTable[11] = 1736
  self.noDecimalSin_pNoDecimalTrigTable[12] = 1908
  self.noDecimalSin_pNoDecimalTrigTable[13] = 2079
  self.noDecimalSin_pNoDecimalTrigTable[14] = 2249
  self.noDecimalSin_pNoDecimalTrigTable[15] = 2419
  self.noDecimalSin_pNoDecimalTrigTable[16] = 2588
  self.noDecimalSin_pNoDecimalTrigTable[17] = 2756
  self.noDecimalSin_pNoDecimalTrigTable[18] = 2923
  self.noDecimalSin_pNoDecimalTrigTable[19] = 3090
  self.noDecimalSin_pNoDecimalTrigTable[20] = 3255
  self.noDecimalSin_pNoDecimalTrigTable[21] = 3420
  self.noDecimalSin_pNoDecimalTrigTable[22] = 3583
  self.noDecimalSin_pNoDecimalTrigTable[23] = 3746
  self.noDecimalSin_pNoDecimalTrigTable[24] = 3907
  self.noDecimalSin_pNoDecimalTrigTable[25] = 4067
  self.noDecimalSin_pNoDecimalTrigTable[26] = 4226
  self.noDecimalSin_pNoDecimalTrigTable[27] = 4383
  self.noDecimalSin_pNoDecimalTrigTable[28] = 4539
  self.noDecimalSin_pNoDecimalTrigTable[29] = 4694
  self.noDecimalSin_pNoDecimalTrigTable[30] = 4848
  self.noDecimalSin_pNoDecimalTrigTable[31] = 4999
  self.noDecimalSin_pNoDecimalTrigTable[32] = 5150
  self.noDecimalSin_pNoDecimalTrigTable[33] = 5299
  self.noDecimalSin_pNoDecimalTrigTable[34] = 5446
  self.noDecimalSin_pNoDecimalTrigTable[35] = 5591
  self.noDecimalSin_pNoDecimalTrigTable[36] = 5735
  self.noDecimalSin_pNoDecimalTrigTable[37] = 5877
  self.noDecimalSin_pNoDecimalTrigTable[38] = 6018
  self.noDecimalSin_pNoDecimalTrigTable[39] = 6156
  self.noDecimalSin_pNoDecimalTrigTable[40] = 6293
  self.noDecimalSin_pNoDecimalTrigTable[41] = 6427
  self.noDecimalSin_pNoDecimalTrigTable[42] = 6560
  self.noDecimalSin_pNoDecimalTrigTable[43] = 6691
  self.noDecimalSin_pNoDecimalTrigTable[44] = 6819
  self.noDecimalSin_pNoDecimalTrigTable[45] = 6946
  self.noDecimalSin_pNoDecimalTrigTable[46] = 7071
  self.noDecimalSin_pNoDecimalTrigTable[47] = 7193
  self.noDecimalSin_pNoDecimalTrigTable[48] = 7313
  self.noDecimalSin_pNoDecimalTrigTable[49] = 7431
  self.noDecimalSin_pNoDecimalTrigTable[50] = 7547
  self.noDecimalSin_pNoDecimalTrigTable[51] = 7660
  self.noDecimalSin_pNoDecimalTrigTable[52] = 7771
  self.noDecimalSin_pNoDecimalTrigTable[53] = 7880
  self.noDecimalSin_pNoDecimalTrigTable[54] = 7986
  self.noDecimalSin_pNoDecimalTrigTable[55] = 8090
  self.noDecimalSin_pNoDecimalTrigTable[56] = 8191
  self.noDecimalSin_pNoDecimalTrigTable[57] = 8290
  self.noDecimalSin_pNoDecimalTrigTable[58] = 8386
  self.noDecimalSin_pNoDecimalTrigTable[59] = 8480
  self.noDecimalSin_pNoDecimalTrigTable[60] = 8571
  self.noDecimalSin_pNoDecimalTrigTable[61] = 8660
  self.noDecimalSin_pNoDecimalTrigTable[62] = 8746
  self.noDecimalSin_pNoDecimalTrigTable[63] = 8829
  self.noDecimalSin_pNoDecimalTrigTable[64] = 8910
  self.noDecimalSin_pNoDecimalTrigTable[65] = 8987
  self.noDecimalSin_pNoDecimalTrigTable[66] = 9063
  self.noDecimalSin_pNoDecimalTrigTable[67] = 9135
  self.noDecimalSin_pNoDecimalTrigTable[68] = 9205
  self.noDecimalSin_pNoDecimalTrigTable[69] = 9271
  self.noDecimalSin_pNoDecimalTrigTable[70] = 9335
  self.noDecimalSin_pNoDecimalTrigTable[71] = 9396
  self.noDecimalSin_pNoDecimalTrigTable[72] = 9455
  self.noDecimalSin_pNoDecimalTrigTable[73] = 9510
  self.noDecimalSin_pNoDecimalTrigTable[74] = 9563
  self.noDecimalSin_pNoDecimalTrigTable[75] = 9612
  self.noDecimalSin_pNoDecimalTrigTable[76] = 9659
  self.noDecimalSin_pNoDecimalTrigTable[77] = 9702
  self.noDecimalSin_pNoDecimalTrigTable[78] = 9743
  self.noDecimalSin_pNoDecimalTrigTable[79] = 9781
  self.noDecimalSin_pNoDecimalTrigTable[80] = 9816
  self.noDecimalSin_pNoDecimalTrigTable[81] = 9848
  self.noDecimalSin_pNoDecimalTrigTable[82] = 9876
  self.noDecimalSin_pNoDecimalTrigTable[83] = 9902
  self.noDecimalSin_pNoDecimalTrigTable[84] = 9925
  self.noDecimalSin_pNoDecimalTrigTable[85] = 9945
  self.noDecimalSin_pNoDecimalTrigTable[86] = 9961
  self.noDecimalSin_pNoDecimalTrigTable[87] = 9975
  self.noDecimalSin_pNoDecimalTrigTable[88] = 9986
  self.noDecimalSin_pNoDecimalTrigTable[89] = 9993
  self.noDecimalSin_pNoDecimalTrigTable[90] = 9998
  self.noDecimalSin_pNoDecimalTrigTable[91] = 10000
  self.noDecimalSin_pNoDecimalTrigTable[92] = 9998
  self.noDecimalSin_pNoDecimalTrigTable[93] = 9993
  self.noDecimalSin_pNoDecimalTrigTable[94] = 9986
  self.noDecimalSin_pNoDecimalTrigTable[95] = 9975
  self.noDecimalSin_pNoDecimalTrigTable[96] = 9961
  self.noDecimalSin_pNoDecimalTrigTable[97] = 9945
  self.noDecimalSin_pNoDecimalTrigTable[98] = 9925
  self.noDecimalSin_pNoDecimalTrigTable[99] = 9902
  self.noDecimalSin_pNoDecimalTrigTable[100] = 9876
  self.noDecimalSin_pNoDecimalTrigTable[101] = 9848
  self.noDecimalSin_pNoDecimalTrigTable[102] = 9816
  self.noDecimalSin_pNoDecimalTrigTable[103] = 9781
  self.noDecimalSin_pNoDecimalTrigTable[104] = 9743
  self.noDecimalSin_pNoDecimalTrigTable[105] = 9702
  self.noDecimalSin_pNoDecimalTrigTable[106] = 9659
  self.noDecimalSin_pNoDecimalTrigTable[107] = 9612
  self.noDecimalSin_pNoDecimalTrigTable[108] = 9563
  self.noDecimalSin_pNoDecimalTrigTable[109] = 9510
  self.noDecimalSin_pNoDecimalTrigTable[110] = 9455
  self.noDecimalSin_pNoDecimalTrigTable[111] = 9396
  self.noDecimalSin_pNoDecimalTrigTable[112] = 9335
  self.noDecimalSin_pNoDecimalTrigTable[113] = 9271
  self.noDecimalSin_pNoDecimalTrigTable[114] = 9205
  self.noDecimalSin_pNoDecimalTrigTable[115] = 9135
  self.noDecimalSin_pNoDecimalTrigTable[116] = 9063
  self.noDecimalSin_pNoDecimalTrigTable[117] = 8987
  self.noDecimalSin_pNoDecimalTrigTable[118] = 8910
  self.noDecimalSin_pNoDecimalTrigTable[119] = 8829
  self.noDecimalSin_pNoDecimalTrigTable[120] = 8746
  self.noDecimalSin_pNoDecimalTrigTable[121] = 8660
  self.noDecimalSin_pNoDecimalTrigTable[122] = 8571
  self.noDecimalSin_pNoDecimalTrigTable[123] = 8480
  self.noDecimalSin_pNoDecimalTrigTable[124] = 8386
  self.noDecimalSin_pNoDecimalTrigTable[125] = 8290
  self.noDecimalSin_pNoDecimalTrigTable[126] = 8191
  self.noDecimalSin_pNoDecimalTrigTable[127] = 8090
  self.noDecimalSin_pNoDecimalTrigTable[128] = 7986
  self.noDecimalSin_pNoDecimalTrigTable[129] = 7880
  self.noDecimalSin_pNoDecimalTrigTable[130] = 7771
  self.noDecimalSin_pNoDecimalTrigTable[131] = 7660
  self.noDecimalSin_pNoDecimalTrigTable[132] = 7547
  self.noDecimalSin_pNoDecimalTrigTable[133] = 7431
  self.noDecimalSin_pNoDecimalTrigTable[134] = 7313
  self.noDecimalSin_pNoDecimalTrigTable[135] = 7193
  self.noDecimalSin_pNoDecimalTrigTable[136] = 7071
  self.noDecimalSin_pNoDecimalTrigTable[137] = 6946
  self.noDecimalSin_pNoDecimalTrigTable[138] = 6819
  self.noDecimalSin_pNoDecimalTrigTable[139] = 6691
  self.noDecimalSin_pNoDecimalTrigTable[140] = 6560
  self.noDecimalSin_pNoDecimalTrigTable[141] = 6427
  self.noDecimalSin_pNoDecimalTrigTable[142] = 6293
  self.noDecimalSin_pNoDecimalTrigTable[143] = 6156
  self.noDecimalSin_pNoDecimalTrigTable[144] = 6018
  self.noDecimalSin_pNoDecimalTrigTable[145] = 5877
  self.noDecimalSin_pNoDecimalTrigTable[146] = 5735
  self.noDecimalSin_pNoDecimalTrigTable[147] = 5591
  self.noDecimalSin_pNoDecimalTrigTable[148] = 5446
  self.noDecimalSin_pNoDecimalTrigTable[149] = 5299
  self.noDecimalSin_pNoDecimalTrigTable[150] = 5150
  self.noDecimalSin_pNoDecimalTrigTable[151] = 4999
  self.noDecimalSin_pNoDecimalTrigTable[152] = 4848
  self.noDecimalSin_pNoDecimalTrigTable[153] = 4694
  self.noDecimalSin_pNoDecimalTrigTable[154] = 4539
  self.noDecimalSin_pNoDecimalTrigTable[155] = 4383
  self.noDecimalSin_pNoDecimalTrigTable[156] = 4226
  self.noDecimalSin_pNoDecimalTrigTable[157] = 4067
  self.noDecimalSin_pNoDecimalTrigTable[158] = 3907
  self.noDecimalSin_pNoDecimalTrigTable[159] = 3746
  self.noDecimalSin_pNoDecimalTrigTable[160] = 3583
  self.noDecimalSin_pNoDecimalTrigTable[161] = 3420
  self.noDecimalSin_pNoDecimalTrigTable[162] = 3255
  self.noDecimalSin_pNoDecimalTrigTable[163] = 3090
  self.noDecimalSin_pNoDecimalTrigTable[164] = 2923
  self.noDecimalSin_pNoDecimalTrigTable[165] = 2756
  self.noDecimalSin_pNoDecimalTrigTable[166] = 2588
  self.noDecimalSin_pNoDecimalTrigTable[167] = 2419
  self.noDecimalSin_pNoDecimalTrigTable[168] = 2249
  self.noDecimalSin_pNoDecimalTrigTable[169] = 2079
  self.noDecimalSin_pNoDecimalTrigTable[170] = 1908
  self.noDecimalSin_pNoDecimalTrigTable[171] = 1736
  self.noDecimalSin_pNoDecimalTrigTable[172] = 1564
  self.noDecimalSin_pNoDecimalTrigTable[173] = 1391
  self.noDecimalSin_pNoDecimalTrigTable[174] = 1218
  self.noDecimalSin_pNoDecimalTrigTable[175] = 1045
  self.noDecimalSin_pNoDecimalTrigTable[176] = 871
  self.noDecimalSin_pNoDecimalTrigTable[177] = 697
  self.noDecimalSin_pNoDecimalTrigTable[178] = 523
  self.noDecimalSin_pNoDecimalTrigTable[179] = 348
  self.noDecimalSin_pNoDecimalTrigTable[180] = 174
  self.noDecimalSin_pNoDecimalTrigTable[181] = 0
  self.noDecimalSin_pNoDecimalTrigTable[182] = -(174)
  self.noDecimalSin_pNoDecimalTrigTable[183] = -(348)
  self.noDecimalSin_pNoDecimalTrigTable[184] = -(523)
  self.noDecimalSin_pNoDecimalTrigTable[185] = -(697)
  self.noDecimalSin_pNoDecimalTrigTable[186] = -(871)
  self.noDecimalSin_pNoDecimalTrigTable[187] = -(1045)
  self.noDecimalSin_pNoDecimalTrigTable[188] = -(1218)
  self.noDecimalSin_pNoDecimalTrigTable[189] = -(1391)
  self.noDecimalSin_pNoDecimalTrigTable[190] = -(1564)
  self.noDecimalSin_pNoDecimalTrigTable[191] = -(1736)
  self.noDecimalSin_pNoDecimalTrigTable[192] = -(1908)
  self.noDecimalSin_pNoDecimalTrigTable[193] = -(2079)
  self.noDecimalSin_pNoDecimalTrigTable[194] = -(2249)
  self.noDecimalSin_pNoDecimalTrigTable[195] = -(2419)
  self.noDecimalSin_pNoDecimalTrigTable[196] = -(2588)
  self.noDecimalSin_pNoDecimalTrigTable[197] = -(2756)
  self.noDecimalSin_pNoDecimalTrigTable[198] = -(2923)
  self.noDecimalSin_pNoDecimalTrigTable[199] = -(3090)
  self.noDecimalSin_pNoDecimalTrigTable[200] = -(3255)
  self.noDecimalSin_pNoDecimalTrigTable[201] = -(3420)
  self.noDecimalSin_pNoDecimalTrigTable[202] = -(3583)
  self.noDecimalSin_pNoDecimalTrigTable[203] = -(3746)
  self.noDecimalSin_pNoDecimalTrigTable[204] = -(3907)
  self.noDecimalSin_pNoDecimalTrigTable[205] = -(4067)
  self.noDecimalSin_pNoDecimalTrigTable[206] = -(4226)
  self.noDecimalSin_pNoDecimalTrigTable[207] = -(4383)
  self.noDecimalSin_pNoDecimalTrigTable[208] = -(4539)
  self.noDecimalSin_pNoDecimalTrigTable[209] = -(4694)
  self.noDecimalSin_pNoDecimalTrigTable[210] = -(4848)
  self.noDecimalSin_pNoDecimalTrigTable[211] = -(5000)
  self.noDecimalSin_pNoDecimalTrigTable[212] = -(5150)
  self.noDecimalSin_pNoDecimalTrigTable[213] = -(5299)
  self.noDecimalSin_pNoDecimalTrigTable[214] = -(5446)
  self.noDecimalSin_pNoDecimalTrigTable[215] = -(5591)
  self.noDecimalSin_pNoDecimalTrigTable[216] = -(5735)
  self.noDecimalSin_pNoDecimalTrigTable[217] = -(5877)
  self.noDecimalSin_pNoDecimalTrigTable[218] = -(6018)
  self.noDecimalSin_pNoDecimalTrigTable[219] = -(6156)
  self.noDecimalSin_pNoDecimalTrigTable[220] = -(6293)
  self.noDecimalSin_pNoDecimalTrigTable[221] = -(6427)
  self.noDecimalSin_pNoDecimalTrigTable[222] = -(6560)
  self.noDecimalSin_pNoDecimalTrigTable[223] = -(6691)
  self.noDecimalSin_pNoDecimalTrigTable[224] = -(6819)
  self.noDecimalSin_pNoDecimalTrigTable[225] = -(6946)
  self.noDecimalSin_pNoDecimalTrigTable[226] = -(7071)
  self.noDecimalSin_pNoDecimalTrigTable[227] = -(7193)
  self.noDecimalSin_pNoDecimalTrigTable[228] = -(7313)
  self.noDecimalSin_pNoDecimalTrigTable[229] = -(7431)
  self.noDecimalSin_pNoDecimalTrigTable[230] = -(7547)
  self.noDecimalSin_pNoDecimalTrigTable[231] = -(7660)
  self.noDecimalSin_pNoDecimalTrigTable[232] = -(7771)
  self.noDecimalSin_pNoDecimalTrigTable[233] = -(7880)
  self.noDecimalSin_pNoDecimalTrigTable[234] = -(7986)
  self.noDecimalSin_pNoDecimalTrigTable[235] = -(8090)
  self.noDecimalSin_pNoDecimalTrigTable[236] = -(8191)
  self.noDecimalSin_pNoDecimalTrigTable[237] = -(8290)
  self.noDecimalSin_pNoDecimalTrigTable[238] = -(8386)
  self.noDecimalSin_pNoDecimalTrigTable[239] = -(8480)
  self.noDecimalSin_pNoDecimalTrigTable[240] = -(8571)
  self.noDecimalSin_pNoDecimalTrigTable[241] = -(8660)
  self.noDecimalSin_pNoDecimalTrigTable[242] = -(8746)
  self.noDecimalSin_pNoDecimalTrigTable[243] = -(8829)
  self.noDecimalSin_pNoDecimalTrigTable[244] = -(8910)
  self.noDecimalSin_pNoDecimalTrigTable[245] = -(8987)
  self.noDecimalSin_pNoDecimalTrigTable[246] = -(9063)
  self.noDecimalSin_pNoDecimalTrigTable[247] = -(9135)
  self.noDecimalSin_pNoDecimalTrigTable[248] = -(9205)
  self.noDecimalSin_pNoDecimalTrigTable[249] = -(9271)
  self.noDecimalSin_pNoDecimalTrigTable[250] = -(9335)
  self.noDecimalSin_pNoDecimalTrigTable[251] = -(9396)
  self.noDecimalSin_pNoDecimalTrigTable[252] = -(9455)
  self.noDecimalSin_pNoDecimalTrigTable[253] = -(9510)
  self.noDecimalSin_pNoDecimalTrigTable[254] = -(9563)
  self.noDecimalSin_pNoDecimalTrigTable[255] = -(9612)
  self.noDecimalSin_pNoDecimalTrigTable[256] = -(9659)
  self.noDecimalSin_pNoDecimalTrigTable[257] = -(9702)
  self.noDecimalSin_pNoDecimalTrigTable[258] = -(9743)
  self.noDecimalSin_pNoDecimalTrigTable[259] = -(9781)
  self.noDecimalSin_pNoDecimalTrigTable[260] = -(9816)
  self.noDecimalSin_pNoDecimalTrigTable[261] = -(9848)
  self.noDecimalSin_pNoDecimalTrigTable[262] = -(9876)
  self.noDecimalSin_pNoDecimalTrigTable[263] = -(9902)
  self.noDecimalSin_pNoDecimalTrigTable[264] = -(9925)
  self.noDecimalSin_pNoDecimalTrigTable[265] = -(9945)
  self.noDecimalSin_pNoDecimalTrigTable[266] = -(9961)
  self.noDecimalSin_pNoDecimalTrigTable[267] = -(9975)
  self.noDecimalSin_pNoDecimalTrigTable[268] = -(9986)
  self.noDecimalSin_pNoDecimalTrigTable[269] = -(9993)
  self.noDecimalSin_pNoDecimalTrigTable[270] = -(9998)
  self.noDecimalSin_pNoDecimalTrigTable[271] = -(10000)
  self.noDecimalSin_pNoDecimalTrigTable[272] = -(9998)
  self.noDecimalSin_pNoDecimalTrigTable[273] = -(9993)
  self.noDecimalSin_pNoDecimalTrigTable[274] = -(9986)
  self.noDecimalSin_pNoDecimalTrigTable[275] = -(9975)
  self.noDecimalSin_pNoDecimalTrigTable[276] = -(9961)
  self.noDecimalSin_pNoDecimalTrigTable[277] = -(9945)
  self.noDecimalSin_pNoDecimalTrigTable[278] = -(9925)
  self.noDecimalSin_pNoDecimalTrigTable[279] = -(9902)
  self.noDecimalSin_pNoDecimalTrigTable[280] = -(9876)
  self.noDecimalSin_pNoDecimalTrigTable[281] = -(9848)
  self.noDecimalSin_pNoDecimalTrigTable[282] = -(9816)
  self.noDecimalSin_pNoDecimalTrigTable[283] = -(9781)
  self.noDecimalSin_pNoDecimalTrigTable[284] = -(9743)
  self.noDecimalSin_pNoDecimalTrigTable[285] = -(9702)
  self.noDecimalSin_pNoDecimalTrigTable[286] = -(9659)
  self.noDecimalSin_pNoDecimalTrigTable[287] = -(9612)
  self.noDecimalSin_pNoDecimalTrigTable[288] = -(9563)
  self.noDecimalSin_pNoDecimalTrigTable[289] = -(9510)
  self.noDecimalSin_pNoDecimalTrigTable[290] = -(9455)
  self.noDecimalSin_pNoDecimalTrigTable[291] = -(9396)
  self.noDecimalSin_pNoDecimalTrigTable[292] = -(9335)
  self.noDecimalSin_pNoDecimalTrigTable[293] = -(9271)
  self.noDecimalSin_pNoDecimalTrigTable[294] = -(9205)
  self.noDecimalSin_pNoDecimalTrigTable[295] = -(9135)
  self.noDecimalSin_pNoDecimalTrigTable[296] = -(9063)
  self.noDecimalSin_pNoDecimalTrigTable[297] = -(8987)
  self.noDecimalSin_pNoDecimalTrigTable[298] = -(8910)
  self.noDecimalSin_pNoDecimalTrigTable[299] = -(8829)
  self.noDecimalSin_pNoDecimalTrigTable[300] = -(8746)
  self.noDecimalSin_pNoDecimalTrigTable[301] = -(8660)
  self.noDecimalSin_pNoDecimalTrigTable[302] = -(8571)
  self.noDecimalSin_pNoDecimalTrigTable[303] = -(8480)
  self.noDecimalSin_pNoDecimalTrigTable[304] = -(8386)
  self.noDecimalSin_pNoDecimalTrigTable[305] = -(8290)
  self.noDecimalSin_pNoDecimalTrigTable[306] = -(8191)
  self.noDecimalSin_pNoDecimalTrigTable[307] = -(8090)
  self.noDecimalSin_pNoDecimalTrigTable[308] = -(7986)
  self.noDecimalSin_pNoDecimalTrigTable[309] = -(7880)
  self.noDecimalSin_pNoDecimalTrigTable[310] = -(7771)
  self.noDecimalSin_pNoDecimalTrigTable[311] = -(7660)
  self.noDecimalSin_pNoDecimalTrigTable[312] = -(7547)
  self.noDecimalSin_pNoDecimalTrigTable[313] = -(7431)
  self.noDecimalSin_pNoDecimalTrigTable[314] = -(7313)
  self.noDecimalSin_pNoDecimalTrigTable[315] = -(7193)
  self.noDecimalSin_pNoDecimalTrigTable[316] = -(7071)
  self.noDecimalSin_pNoDecimalTrigTable[317] = -(6946)
  self.noDecimalSin_pNoDecimalTrigTable[318] = -(6819)
  self.noDecimalSin_pNoDecimalTrigTable[319] = -(6691)
  self.noDecimalSin_pNoDecimalTrigTable[320] = -(6560)
  self.noDecimalSin_pNoDecimalTrigTable[321] = -(6427)
  self.noDecimalSin_pNoDecimalTrigTable[322] = -(6293)
  self.noDecimalSin_pNoDecimalTrigTable[323] = -(6156)
  self.noDecimalSin_pNoDecimalTrigTable[324] = -(6018)
  self.noDecimalSin_pNoDecimalTrigTable[325] = -(5877)
  self.noDecimalSin_pNoDecimalTrigTable[326] = -(5735)
  self.noDecimalSin_pNoDecimalTrigTable[327] = -(5591)
  self.noDecimalSin_pNoDecimalTrigTable[328] = -(5446)
  self.noDecimalSin_pNoDecimalTrigTable[329] = -(5299)
  self.noDecimalSin_pNoDecimalTrigTable[330] = -(5150)
  self.noDecimalSin_pNoDecimalTrigTable[331] = -(5000)
  self.noDecimalSin_pNoDecimalTrigTable[332] = -(4848)
  self.noDecimalSin_pNoDecimalTrigTable[333] = -(4694)
  self.noDecimalSin_pNoDecimalTrigTable[334] = -(4539)
  self.noDecimalSin_pNoDecimalTrigTable[335] = -(4383)
  self.noDecimalSin_pNoDecimalTrigTable[336] = -(4226)
  self.noDecimalSin_pNoDecimalTrigTable[337] = -(4067)
  self.noDecimalSin_pNoDecimalTrigTable[338] = -(3907)
  self.noDecimalSin_pNoDecimalTrigTable[339] = -(3746)
  self.noDecimalSin_pNoDecimalTrigTable[340] = -(3583)
  self.noDecimalSin_pNoDecimalTrigTable[341] = -(3420)
  self.noDecimalSin_pNoDecimalTrigTable[342] = -(3255)
  self.noDecimalSin_pNoDecimalTrigTable[343] = -(3090)
  self.noDecimalSin_pNoDecimalTrigTable[344] = -(2923)
  self.noDecimalSin_pNoDecimalTrigTable[345] = -(2756)
  self.noDecimalSin_pNoDecimalTrigTable[346] = -(2588)
  self.noDecimalSin_pNoDecimalTrigTable[347] = -(2419)
  self.noDecimalSin_pNoDecimalTrigTable[348] = -(2249)
  self.noDecimalSin_pNoDecimalTrigTable[349] = -(2079)
  self.noDecimalSin_pNoDecimalTrigTable[350] = -(1908)
  self.noDecimalSin_pNoDecimalTrigTable[351] = -(1736)
  self.noDecimalSin_pNoDecimalTrigTable[352] = -(1564)
  self.noDecimalSin_pNoDecimalTrigTable[353] = -(1391)
  self.noDecimalSin_pNoDecimalTrigTable[354] = -(1218)
  self.noDecimalSin_pNoDecimalTrigTable[355] = -(1045)
  self.noDecimalSin_pNoDecimalTrigTable[356] = -(871)
  self.noDecimalSin_pNoDecimalTrigTable[357] = -(697)
  self.noDecimalSin_pNoDecimalTrigTable[358] = -(523)
  self.noDecimalSin_pNoDecimalTrigTable[359] = -(348)
  self.noDecimalSin_pNoDecimalTrigTable[360] = -(174)
  self.noDecimalCos_pNoDecimalTrigTable[1] = 10000
  self.noDecimalCos_pNoDecimalTrigTable[2] = 9998
  self.noDecimalCos_pNoDecimalTrigTable[3] = 9993
  self.noDecimalCos_pNoDecimalTrigTable[4] = 9986
  self.noDecimalCos_pNoDecimalTrigTable[5] = 9975
  self.noDecimalCos_pNoDecimalTrigTable[6] = 9961
  self.noDecimalCos_pNoDecimalTrigTable[7] = 9945
  self.noDecimalCos_pNoDecimalTrigTable[8] = 9925
  self.noDecimalCos_pNoDecimalTrigTable[9] = 9902
  self.noDecimalCos_pNoDecimalTrigTable[10] = 9876
  self.noDecimalCos_pNoDecimalTrigTable[11] = 9848
  self.noDecimalCos_pNoDecimalTrigTable[12] = 9816
  self.noDecimalCos_pNoDecimalTrigTable[13] = 9781
  self.noDecimalCos_pNoDecimalTrigTable[14] = 9743
  self.noDecimalCos_pNoDecimalTrigTable[15] = 9702
  self.noDecimalCos_pNoDecimalTrigTable[16] = 9659
  self.noDecimalCos_pNoDecimalTrigTable[17] = 9612
  self.noDecimalCos_pNoDecimalTrigTable[18] = 9563
  self.noDecimalCos_pNoDecimalTrigTable[19] = 9510
  self.noDecimalCos_pNoDecimalTrigTable[20] = 9455
  self.noDecimalCos_pNoDecimalTrigTable[21] = 9396
  self.noDecimalCos_pNoDecimalTrigTable[22] = 9335
  self.noDecimalCos_pNoDecimalTrigTable[23] = 9271
  self.noDecimalCos_pNoDecimalTrigTable[24] = 9205
  self.noDecimalCos_pNoDecimalTrigTable[25] = 9135
  self.noDecimalCos_pNoDecimalTrigTable[26] = 9063
  self.noDecimalCos_pNoDecimalTrigTable[27] = 8987
  self.noDecimalCos_pNoDecimalTrigTable[28] = 8910
  self.noDecimalCos_pNoDecimalTrigTable[29] = 8829
  self.noDecimalCos_pNoDecimalTrigTable[30] = 8746
  self.noDecimalCos_pNoDecimalTrigTable[31] = 8660
  self.noDecimalCos_pNoDecimalTrigTable[32] = 8571
  self.noDecimalCos_pNoDecimalTrigTable[33] = 8480
  self.noDecimalCos_pNoDecimalTrigTable[34] = 8386
  self.noDecimalCos_pNoDecimalTrigTable[35] = 8290
  self.noDecimalCos_pNoDecimalTrigTable[36] = 8191
  self.noDecimalCos_pNoDecimalTrigTable[37] = 8090
  self.noDecimalCos_pNoDecimalTrigTable[38] = 7986
  self.noDecimalCos_pNoDecimalTrigTable[39] = 7880
  self.noDecimalCos_pNoDecimalTrigTable[40] = 7771
  self.noDecimalCos_pNoDecimalTrigTable[41] = 7660
  self.noDecimalCos_pNoDecimalTrigTable[42] = 7547
  self.noDecimalCos_pNoDecimalTrigTable[43] = 7431
  self.noDecimalCos_pNoDecimalTrigTable[44] = 7313
  self.noDecimalCos_pNoDecimalTrigTable[45] = 7193
  self.noDecimalCos_pNoDecimalTrigTable[46] = 7071
  self.noDecimalCos_pNoDecimalTrigTable[47] = 6946
  self.noDecimalCos_pNoDecimalTrigTable[48] = 6819
  self.noDecimalCos_pNoDecimalTrigTable[49] = 6691
  self.noDecimalCos_pNoDecimalTrigTable[50] = 6560
  self.noDecimalCos_pNoDecimalTrigTable[51] = 6427
  self.noDecimalCos_pNoDecimalTrigTable[52] = 6293
  self.noDecimalCos_pNoDecimalTrigTable[53] = 6156
  self.noDecimalCos_pNoDecimalTrigTable[54] = 6018
  self.noDecimalCos_pNoDecimalTrigTable[55] = 5877
  self.noDecimalCos_pNoDecimalTrigTable[56] = 5735
  self.noDecimalCos_pNoDecimalTrigTable[57] = 5591
  self.noDecimalCos_pNoDecimalTrigTable[58] = 5446
  self.noDecimalCos_pNoDecimalTrigTable[59] = 5299
  self.noDecimalCos_pNoDecimalTrigTable[60] = 5150
  self.noDecimalCos_pNoDecimalTrigTable[61] = 5000
  self.noDecimalCos_pNoDecimalTrigTable[62] = 4848
  self.noDecimalCos_pNoDecimalTrigTable[63] = 4694
  self.noDecimalCos_pNoDecimalTrigTable[64] = 4539
  self.noDecimalCos_pNoDecimalTrigTable[65] = 4383
  self.noDecimalCos_pNoDecimalTrigTable[66] = 4226
  self.noDecimalCos_pNoDecimalTrigTable[67] = 4067
  self.noDecimalCos_pNoDecimalTrigTable[68] = 3907
  self.noDecimalCos_pNoDecimalTrigTable[69] = 3746
  self.noDecimalCos_pNoDecimalTrigTable[70] = 3583
  self.noDecimalCos_pNoDecimalTrigTable[71] = 3420
  self.noDecimalCos_pNoDecimalTrigTable[72] = 3255
  self.noDecimalCos_pNoDecimalTrigTable[73] = 3090
  self.noDecimalCos_pNoDecimalTrigTable[74] = 2923
  self.noDecimalCos_pNoDecimalTrigTable[75] = 2756
  self.noDecimalCos_pNoDecimalTrigTable[76] = 2588
  self.noDecimalCos_pNoDecimalTrigTable[77] = 2419
  self.noDecimalCos_pNoDecimalTrigTable[78] = 2249
  self.noDecimalCos_pNoDecimalTrigTable[79] = 2079
  self.noDecimalCos_pNoDecimalTrigTable[80] = 1908
  self.noDecimalCos_pNoDecimalTrigTable[81] = 1736
  self.noDecimalCos_pNoDecimalTrigTable[82] = 1564
  self.noDecimalCos_pNoDecimalTrigTable[83] = 1391
  self.noDecimalCos_pNoDecimalTrigTable[84] = 1218
  self.noDecimalCos_pNoDecimalTrigTable[85] = 1045
  self.noDecimalCos_pNoDecimalTrigTable[86] = 871
  self.noDecimalCos_pNoDecimalTrigTable[87] = 697
  self.noDecimalCos_pNoDecimalTrigTable[88] = 523
  self.noDecimalCos_pNoDecimalTrigTable[89] = 348
  self.noDecimalCos_pNoDecimalTrigTable[90] = 174
  self.noDecimalCos_pNoDecimalTrigTable[91] = 0
  self.noDecimalCos_pNoDecimalTrigTable[92] = -(174)
  self.noDecimalCos_pNoDecimalTrigTable[93] = -(348)
  self.noDecimalCos_pNoDecimalTrigTable[94] = -(523)
  self.noDecimalCos_pNoDecimalTrigTable[95] = -(697)
  self.noDecimalCos_pNoDecimalTrigTable[96] = -(871)
  self.noDecimalCos_pNoDecimalTrigTable[97] = -(1045)
  self.noDecimalCos_pNoDecimalTrigTable[98] = -(1218)
  self.noDecimalCos_pNoDecimalTrigTable[99] = -(1391)
  self.noDecimalCos_pNoDecimalTrigTable[100] = -(1564)
  self.noDecimalCos_pNoDecimalTrigTable[101] = -(1736)
  self.noDecimalCos_pNoDecimalTrigTable[102] = -(1908)
  self.noDecimalCos_pNoDecimalTrigTable[103] = -(2079)
  self.noDecimalCos_pNoDecimalTrigTable[104] = -(2249)
  self.noDecimalCos_pNoDecimalTrigTable[105] = -(2419)
  self.noDecimalCos_pNoDecimalTrigTable[106] = -(2588)
  self.noDecimalCos_pNoDecimalTrigTable[107] = -(2756)
  self.noDecimalCos_pNoDecimalTrigTable[108] = -(2923)
  self.noDecimalCos_pNoDecimalTrigTable[109] = -(3090)
  self.noDecimalCos_pNoDecimalTrigTable[110] = -(3255)
  self.noDecimalCos_pNoDecimalTrigTable[111] = -(3420)
  self.noDecimalCos_pNoDecimalTrigTable[112] = -(3583)
  self.noDecimalCos_pNoDecimalTrigTable[113] = -(3746)
  self.noDecimalCos_pNoDecimalTrigTable[114] = -(3907)
  self.noDecimalCos_pNoDecimalTrigTable[115] = -(4067)
  self.noDecimalCos_pNoDecimalTrigTable[116] = -(4226)
  self.noDecimalCos_pNoDecimalTrigTable[117] = -(4383)
  self.noDecimalCos_pNoDecimalTrigTable[118] = -(4539)
  self.noDecimalCos_pNoDecimalTrigTable[119] = -(4694)
  self.noDecimalCos_pNoDecimalTrigTable[120] = -(4848)
  self.noDecimalCos_pNoDecimalTrigTable[121] = -(4999)
  self.noDecimalCos_pNoDecimalTrigTable[122] = -(5150)
  self.noDecimalCos_pNoDecimalTrigTable[123] = -(5299)
  self.noDecimalCos_pNoDecimalTrigTable[124] = -(5446)
  self.noDecimalCos_pNoDecimalTrigTable[125] = -(5591)
  self.noDecimalCos_pNoDecimalTrigTable[126] = -(5735)
  self.noDecimalCos_pNoDecimalTrigTable[127] = -(5877)
  self.noDecimalCos_pNoDecimalTrigTable[128] = -(6018)
  self.noDecimalCos_pNoDecimalTrigTable[129] = -(6156)
  self.noDecimalCos_pNoDecimalTrigTable[130] = -(6293)
  self.noDecimalCos_pNoDecimalTrigTable[131] = -(6427)
  self.noDecimalCos_pNoDecimalTrigTable[132] = -(6560)
  self.noDecimalCos_pNoDecimalTrigTable[133] = -(6691)
  self.noDecimalCos_pNoDecimalTrigTable[134] = -(6819)
  self.noDecimalCos_pNoDecimalTrigTable[135] = -(6946)
  self.noDecimalCos_pNoDecimalTrigTable[136] = -(7071)
  self.noDecimalCos_pNoDecimalTrigTable[137] = -(7193)
  self.noDecimalCos_pNoDecimalTrigTable[138] = -(7313)
  self.noDecimalCos_pNoDecimalTrigTable[139] = -(7431)
  self.noDecimalCos_pNoDecimalTrigTable[140] = -(7547)
  self.noDecimalCos_pNoDecimalTrigTable[141] = -(7660)
  self.noDecimalCos_pNoDecimalTrigTable[142] = -(7771)
  self.noDecimalCos_pNoDecimalTrigTable[143] = -(7880)
  self.noDecimalCos_pNoDecimalTrigTable[144] = -(7986)
  self.noDecimalCos_pNoDecimalTrigTable[145] = -(8090)
  self.noDecimalCos_pNoDecimalTrigTable[146] = -(8191)
  self.noDecimalCos_pNoDecimalTrigTable[147] = -(8290)
  self.noDecimalCos_pNoDecimalTrigTable[148] = -(8386)
  self.noDecimalCos_pNoDecimalTrigTable[149] = -(8480)
  self.noDecimalCos_pNoDecimalTrigTable[150] = -(8571)
  self.noDecimalCos_pNoDecimalTrigTable[151] = -(8660)
  self.noDecimalCos_pNoDecimalTrigTable[152] = -(8746)
  self.noDecimalCos_pNoDecimalTrigTable[153] = -(8829)
  self.noDecimalCos_pNoDecimalTrigTable[154] = -(8910)
  self.noDecimalCos_pNoDecimalTrigTable[155] = -(8987)
  self.noDecimalCos_pNoDecimalTrigTable[156] = -(9063)
  self.noDecimalCos_pNoDecimalTrigTable[157] = -(9135)
  self.noDecimalCos_pNoDecimalTrigTable[158] = -(9205)
  self.noDecimalCos_pNoDecimalTrigTable[159] = -(9271)
  self.noDecimalCos_pNoDecimalTrigTable[160] = -(9335)
  self.noDecimalCos_pNoDecimalTrigTable[161] = -(9396)
  self.noDecimalCos_pNoDecimalTrigTable[162] = -(9455)
  self.noDecimalCos_pNoDecimalTrigTable[163] = -(9510)
  self.noDecimalCos_pNoDecimalTrigTable[164] = -(9563)
  self.noDecimalCos_pNoDecimalTrigTable[165] = -(9612)
  self.noDecimalCos_pNoDecimalTrigTable[166] = -(9659)
  self.noDecimalCos_pNoDecimalTrigTable[167] = -(9702)
  self.noDecimalCos_pNoDecimalTrigTable[168] = -(9743)
  self.noDecimalCos_pNoDecimalTrigTable[169] = -(9781)
  self.noDecimalCos_pNoDecimalTrigTable[170] = -(9816)
  self.noDecimalCos_pNoDecimalTrigTable[171] = -(9848)
  self.noDecimalCos_pNoDecimalTrigTable[172] = -(9876)
  self.noDecimalCos_pNoDecimalTrigTable[173] = -(9902)
  self.noDecimalCos_pNoDecimalTrigTable[174] = -(9925)
  self.noDecimalCos_pNoDecimalTrigTable[175] = -(9945)
  self.noDecimalCos_pNoDecimalTrigTable[176] = -(9961)
  self.noDecimalCos_pNoDecimalTrigTable[177] = -(9975)
  self.noDecimalCos_pNoDecimalTrigTable[178] = -(9986)
  self.noDecimalCos_pNoDecimalTrigTable[179] = -(9993)
  self.noDecimalCos_pNoDecimalTrigTable[180] = -(9998)
  self.noDecimalCos_pNoDecimalTrigTable[181] = -(10000)
  self.noDecimalCos_pNoDecimalTrigTable[182] = -(9998)
  self.noDecimalCos_pNoDecimalTrigTable[183] = -(9993)
  self.noDecimalCos_pNoDecimalTrigTable[184] = -(9986)
  self.noDecimalCos_pNoDecimalTrigTable[185] = -(9975)
  self.noDecimalCos_pNoDecimalTrigTable[186] = -(9961)
  self.noDecimalCos_pNoDecimalTrigTable[187] = -(9945)
  self.noDecimalCos_pNoDecimalTrigTable[188] = -(9925)
  self.noDecimalCos_pNoDecimalTrigTable[189] = -(9902)
  self.noDecimalCos_pNoDecimalTrigTable[190] = -(9876)
  self.noDecimalCos_pNoDecimalTrigTable[191] = -(9848)
  self.noDecimalCos_pNoDecimalTrigTable[192] = -(9816)
  self.noDecimalCos_pNoDecimalTrigTable[193] = -(9781)
  self.noDecimalCos_pNoDecimalTrigTable[194] = -(9743)
  self.noDecimalCos_pNoDecimalTrigTable[195] = -(9702)
  self.noDecimalCos_pNoDecimalTrigTable[196] = -(9659)
  self.noDecimalCos_pNoDecimalTrigTable[197] = -(9612)
  self.noDecimalCos_pNoDecimalTrigTable[198] = -(9563)
  self.noDecimalCos_pNoDecimalTrigTable[199] = -(9510)
  self.noDecimalCos_pNoDecimalTrigTable[200] = -(9455)
  self.noDecimalCos_pNoDecimalTrigTable[201] = -(9396)
  self.noDecimalCos_pNoDecimalTrigTable[202] = -(9335)
  self.noDecimalCos_pNoDecimalTrigTable[203] = -(9271)
  self.noDecimalCos_pNoDecimalTrigTable[204] = -(9205)
  self.noDecimalCos_pNoDecimalTrigTable[205] = -(9135)
  self.noDecimalCos_pNoDecimalTrigTable[206] = -(9063)
  self.noDecimalCos_pNoDecimalTrigTable[207] = -(8987)
  self.noDecimalCos_pNoDecimalTrigTable[208] = -(8910)
  self.noDecimalCos_pNoDecimalTrigTable[209] = -(8829)
  self.noDecimalCos_pNoDecimalTrigTable[210] = -(8746)
  self.noDecimalCos_pNoDecimalTrigTable[211] = -(8660)
  self.noDecimalCos_pNoDecimalTrigTable[212] = -(8571)
  self.noDecimalCos_pNoDecimalTrigTable[213] = -(8480)
  self.noDecimalCos_pNoDecimalTrigTable[214] = -(8386)
  self.noDecimalCos_pNoDecimalTrigTable[215] = -(8290)
  self.noDecimalCos_pNoDecimalTrigTable[216] = -(8191)
  self.noDecimalCos_pNoDecimalTrigTable[217] = -(8090)
  self.noDecimalCos_pNoDecimalTrigTable[218] = -(7986)
  self.noDecimalCos_pNoDecimalTrigTable[219] = -(7880)
  self.noDecimalCos_pNoDecimalTrigTable[220] = -(7771)
  self.noDecimalCos_pNoDecimalTrigTable[221] = -(7660)
  self.noDecimalCos_pNoDecimalTrigTable[222] = -(7547)
  self.noDecimalCos_pNoDecimalTrigTable[223] = -(7431)
  self.noDecimalCos_pNoDecimalTrigTable[224] = -(7313)
  self.noDecimalCos_pNoDecimalTrigTable[225] = -(7193)
  self.noDecimalCos_pNoDecimalTrigTable[226] = -(7071)
  self.noDecimalCos_pNoDecimalTrigTable[227] = -(6946)
  self.noDecimalCos_pNoDecimalTrigTable[228] = -(6819)
  self.noDecimalCos_pNoDecimalTrigTable[229] = -(6691)
  self.noDecimalCos_pNoDecimalTrigTable[230] = -(6560)
  self.noDecimalCos_pNoDecimalTrigTable[231] = -(6427)
  self.noDecimalCos_pNoDecimalTrigTable[232] = -(6293)
  self.noDecimalCos_pNoDecimalTrigTable[233] = -(6156)
  self.noDecimalCos_pNoDecimalTrigTable[234] = -(6018)
  self.noDecimalCos_pNoDecimalTrigTable[235] = -(5877)
  self.noDecimalCos_pNoDecimalTrigTable[236] = -(5735)
  self.noDecimalCos_pNoDecimalTrigTable[237] = -(5591)
  self.noDecimalCos_pNoDecimalTrigTable[238] = -(5446)
  self.noDecimalCos_pNoDecimalTrigTable[239] = -(5299)
  self.noDecimalCos_pNoDecimalTrigTable[240] = -(5150)
  self.noDecimalCos_pNoDecimalTrigTable[241] = -(5000)
  self.noDecimalCos_pNoDecimalTrigTable[242] = -(4848)
  self.noDecimalCos_pNoDecimalTrigTable[243] = -(4694)
  self.noDecimalCos_pNoDecimalTrigTable[244] = -(4539)
  self.noDecimalCos_pNoDecimalTrigTable[245] = -(4383)
  self.noDecimalCos_pNoDecimalTrigTable[246] = -(4226)
  self.noDecimalCos_pNoDecimalTrigTable[247] = -(4067)
  self.noDecimalCos_pNoDecimalTrigTable[248] = -(3907)
  self.noDecimalCos_pNoDecimalTrigTable[249] = -(3746)
  self.noDecimalCos_pNoDecimalTrigTable[250] = -(3583)
  self.noDecimalCos_pNoDecimalTrigTable[251] = -(3420)
  self.noDecimalCos_pNoDecimalTrigTable[252] = -(3255)
  self.noDecimalCos_pNoDecimalTrigTable[253] = -(3090)
  self.noDecimalCos_pNoDecimalTrigTable[254] = -(2923)
  self.noDecimalCos_pNoDecimalTrigTable[255] = -(2756)
  self.noDecimalCos_pNoDecimalTrigTable[256] = -(2588)
  self.noDecimalCos_pNoDecimalTrigTable[257] = -(2419)
  self.noDecimalCos_pNoDecimalTrigTable[258] = -(2249)
  self.noDecimalCos_pNoDecimalTrigTable[259] = -(2079)
  self.noDecimalCos_pNoDecimalTrigTable[260] = -(1908)
  self.noDecimalCos_pNoDecimalTrigTable[261] = -(1736)
  self.noDecimalCos_pNoDecimalTrigTable[262] = -(1564)
  self.noDecimalCos_pNoDecimalTrigTable[263] = -(1391)
  self.noDecimalCos_pNoDecimalTrigTable[264] = -(1218)
  self.noDecimalCos_pNoDecimalTrigTable[265] = -(1045)
  self.noDecimalCos_pNoDecimalTrigTable[266] = -(871)
  self.noDecimalCos_pNoDecimalTrigTable[267] = -(697)
  self.noDecimalCos_pNoDecimalTrigTable[268] = -(523)
  self.noDecimalCos_pNoDecimalTrigTable[269] = -(348)
  self.noDecimalCos_pNoDecimalTrigTable[270] = -(174)
  self.noDecimalCos_pNoDecimalTrigTable[271] = 0
  self.noDecimalCos_pNoDecimalTrigTable[272] = 174
  self.noDecimalCos_pNoDecimalTrigTable[273] = 348
  self.noDecimalCos_pNoDecimalTrigTable[274] = 523
  self.noDecimalCos_pNoDecimalTrigTable[275] = 697
  self.noDecimalCos_pNoDecimalTrigTable[276] = 871
  self.noDecimalCos_pNoDecimalTrigTable[277] = 1045
  self.noDecimalCos_pNoDecimalTrigTable[278] = 1218
  self.noDecimalCos_pNoDecimalTrigTable[279] = 1391
  self.noDecimalCos_pNoDecimalTrigTable[280] = 1564
  self.noDecimalCos_pNoDecimalTrigTable[281] = 1736
  self.noDecimalCos_pNoDecimalTrigTable[282] = 1908
  self.noDecimalCos_pNoDecimalTrigTable[283] = 2079
  self.noDecimalCos_pNoDecimalTrigTable[284] = 2249
  self.noDecimalCos_pNoDecimalTrigTable[285] = 2419
  self.noDecimalCos_pNoDecimalTrigTable[286] = 2588
  self.noDecimalCos_pNoDecimalTrigTable[287] = 2756
  self.noDecimalCos_pNoDecimalTrigTable[288] = 2923
  self.noDecimalCos_pNoDecimalTrigTable[289] = 3090
  self.noDecimalCos_pNoDecimalTrigTable[290] = 3255
  self.noDecimalCos_pNoDecimalTrigTable[291] = 3420
  self.noDecimalCos_pNoDecimalTrigTable[292] = 3583
  self.noDecimalCos_pNoDecimalTrigTable[293] = 3746
  self.noDecimalCos_pNoDecimalTrigTable[294] = 3907
  self.noDecimalCos_pNoDecimalTrigTable[295] = 4067
  self.noDecimalCos_pNoDecimalTrigTable[296] = 4226
  self.noDecimalCos_pNoDecimalTrigTable[297] = 4383
  self.noDecimalCos_pNoDecimalTrigTable[298] = 4539
  self.noDecimalCos_pNoDecimalTrigTable[299] = 4694
  self.noDecimalCos_pNoDecimalTrigTable[300] = 4848
  self.noDecimalCos_pNoDecimalTrigTable[301] = 5000
  self.noDecimalCos_pNoDecimalTrigTable[302] = 5150
  self.noDecimalCos_pNoDecimalTrigTable[303] = 5299
  self.noDecimalCos_pNoDecimalTrigTable[304] = 5446
  self.noDecimalCos_pNoDecimalTrigTable[305] = 5591
  self.noDecimalCos_pNoDecimalTrigTable[306] = 5735
  self.noDecimalCos_pNoDecimalTrigTable[307] = 5877
  self.noDecimalCos_pNoDecimalTrigTable[308] = 6018
  self.noDecimalCos_pNoDecimalTrigTable[309] = 6156
  self.noDecimalCos_pNoDecimalTrigTable[310] = 6293
  self.noDecimalCos_pNoDecimalTrigTable[311] = 6427
  self.noDecimalCos_pNoDecimalTrigTable[312] = 6560
  self.noDecimalCos_pNoDecimalTrigTable[313] = 6691
  self.noDecimalCos_pNoDecimalTrigTable[314] = 6819
  self.noDecimalCos_pNoDecimalTrigTable[315] = 6946
  self.noDecimalCos_pNoDecimalTrigTable[316] = 7071
  self.noDecimalCos_pNoDecimalTrigTable[317] = 7193
  self.noDecimalCos_pNoDecimalTrigTable[318] = 7313
  self.noDecimalCos_pNoDecimalTrigTable[319] = 7431
  self.noDecimalCos_pNoDecimalTrigTable[320] = 7547
  self.noDecimalCos_pNoDecimalTrigTable[321] = 7660
  self.noDecimalCos_pNoDecimalTrigTable[322] = 7771
  self.noDecimalCos_pNoDecimalTrigTable[323] = 7880
  self.noDecimalCos_pNoDecimalTrigTable[324] = 7986
  self.noDecimalCos_pNoDecimalTrigTable[325] = 8090
  self.noDecimalCos_pNoDecimalTrigTable[326] = 8191
  self.noDecimalCos_pNoDecimalTrigTable[327] = 8290
  self.noDecimalCos_pNoDecimalTrigTable[328] = 8386
  self.noDecimalCos_pNoDecimalTrigTable[329] = 8480
  self.noDecimalCos_pNoDecimalTrigTable[330] = 8571
  self.noDecimalCos_pNoDecimalTrigTable[331] = 8660
  self.noDecimalCos_pNoDecimalTrigTable[332] = 8746
  self.noDecimalCos_pNoDecimalTrigTable[333] = 8829
  self.noDecimalCos_pNoDecimalTrigTable[334] = 8910
  self.noDecimalCos_pNoDecimalTrigTable[335] = 8987
  self.noDecimalCos_pNoDecimalTrigTable[336] = 9063
  self.noDecimalCos_pNoDecimalTrigTable[337] = 9135
  self.noDecimalCos_pNoDecimalTrigTable[338] = 9205
  self.noDecimalCos_pNoDecimalTrigTable[339] = 9271
  self.noDecimalCos_pNoDecimalTrigTable[340] = 9335
  self.noDecimalCos_pNoDecimalTrigTable[341] = 9396
  self.noDecimalCos_pNoDecimalTrigTable[342] = 9455
  self.noDecimalCos_pNoDecimalTrigTable[343] = 9510
  self.noDecimalCos_pNoDecimalTrigTable[344] = 9563
  self.noDecimalCos_pNoDecimalTrigTable[345] = 9612
  self.noDecimalCos_pNoDecimalTrigTable[346] = 9659
  self.noDecimalCos_pNoDecimalTrigTable[347] = 9702
  self.noDecimalCos_pNoDecimalTrigTable[348] = 9743
  self.noDecimalCos_pNoDecimalTrigTable[349] = 9781
  self.noDecimalCos_pNoDecimalTrigTable[350] = 9816
  self.noDecimalCos_pNoDecimalTrigTable[351] = 9848
  self.noDecimalCos_pNoDecimalTrigTable[352] = 9876
  self.noDecimalCos_pNoDecimalTrigTable[353] = 9902
  self.noDecimalCos_pNoDecimalTrigTable[354] = 9925
  self.noDecimalCos_pNoDecimalTrigTable[355] = 9945
  self.noDecimalCos_pNoDecimalTrigTable[356] = 9961
  self.noDecimalCos_pNoDecimalTrigTable[357] = 9975
  self.noDecimalCos_pNoDecimalTrigTable[358] = 9986
  self.noDecimalCos_pNoDecimalTrigTable[359] = 9993
  self.noDecimalCos_pNoDecimalTrigTable[360] = 9998
  self.noDecimalTan_pNoDecimalTrigTable[1] = 0
  self.noDecimalTan_pNoDecimalTrigTable[2] = 174
  self.noDecimalTan_pNoDecimalTrigTable[3] = 349
  self.noDecimalTan_pNoDecimalTrigTable[4] = 524
  self.noDecimalTan_pNoDecimalTrigTable[5] = 699
  self.noDecimalTan_pNoDecimalTrigTable[6] = 874
  self.noDecimalTan_pNoDecimalTrigTable[7] = 1051
  self.noDecimalTan_pNoDecimalTrigTable[8] = 1227
  self.noDecimalTan_pNoDecimalTrigTable[9] = 1405
  self.noDecimalTan_pNoDecimalTrigTable[10] = 1583
  self.noDecimalTan_pNoDecimalTrigTable[11] = 1763
  self.noDecimalTan_pNoDecimalTrigTable[12] = 1943
  self.noDecimalTan_pNoDecimalTrigTable[13] = 2125
  self.noDecimalTan_pNoDecimalTrigTable[14] = 2308
  self.noDecimalTan_pNoDecimalTrigTable[15] = 2493
  self.noDecimalTan_pNoDecimalTrigTable[16] = 2679
  self.noDecimalTan_pNoDecimalTrigTable[17] = 2867
  self.noDecimalTan_pNoDecimalTrigTable[18] = 3057
  self.noDecimalTan_pNoDecimalTrigTable[19] = 3249
  self.noDecimalTan_pNoDecimalTrigTable[20] = 3443
  self.noDecimalTan_pNoDecimalTrigTable[21] = 3639
  self.noDecimalTan_pNoDecimalTrigTable[22] = 3838
  self.noDecimalTan_pNoDecimalTrigTable[23] = 4040
  self.noDecimalTan_pNoDecimalTrigTable[24] = 4244
  self.noDecimalTan_pNoDecimalTrigTable[25] = 4452
  self.noDecimalTan_pNoDecimalTrigTable[26] = 4663
  self.noDecimalTan_pNoDecimalTrigTable[27] = 4877
  self.noDecimalTan_pNoDecimalTrigTable[28] = 5095
  self.noDecimalTan_pNoDecimalTrigTable[29] = 5317
  self.noDecimalTan_pNoDecimalTrigTable[30] = 5543
  self.noDecimalTan_pNoDecimalTrigTable[31] = 5773
  self.noDecimalTan_pNoDecimalTrigTable[32] = 6008
  self.noDecimalTan_pNoDecimalTrigTable[33] = 6248
  self.noDecimalTan_pNoDecimalTrigTable[34] = 6494
  self.noDecimalTan_pNoDecimalTrigTable[35] = 6745
  self.noDecimalTan_pNoDecimalTrigTable[36] = 7002
  self.noDecimalTan_pNoDecimalTrigTable[37] = 7265
  self.noDecimalTan_pNoDecimalTrigTable[38] = 7535
  self.noDecimalTan_pNoDecimalTrigTable[39] = 7812
  self.noDecimalTan_pNoDecimalTrigTable[40] = 8097
  self.noDecimalTan_pNoDecimalTrigTable[41] = 8390
  self.noDecimalTan_pNoDecimalTrigTable[42] = 8692
  self.noDecimalTan_pNoDecimalTrigTable[43] = 9004
  self.noDecimalTan_pNoDecimalTrigTable[44] = 9325
  self.noDecimalTan_pNoDecimalTrigTable[45] = 9656
  self.noDecimalTan_pNoDecimalTrigTable[46] = 9999
  self.noDecimalTan_pNoDecimalTrigTable[47] = 10355
  self.noDecimalTan_pNoDecimalTrigTable[48] = 10723
  self.noDecimalTan_pNoDecimalTrigTable[49] = 11106
  self.noDecimalTan_pNoDecimalTrigTable[50] = 11503
  self.noDecimalTan_pNoDecimalTrigTable[51] = 11917
  self.noDecimalTan_pNoDecimalTrigTable[52] = 12348
  self.noDecimalTan_pNoDecimalTrigTable[53] = 12799
  self.noDecimalTan_pNoDecimalTrigTable[54] = 13270
  self.noDecimalTan_pNoDecimalTrigTable[55] = 13763
  self.noDecimalTan_pNoDecimalTrigTable[56] = 14281
  self.noDecimalTan_pNoDecimalTrigTable[57] = 14825
  self.noDecimalTan_pNoDecimalTrigTable[58] = 15398
  self.noDecimalTan_pNoDecimalTrigTable[59] = 16003
  self.noDecimalTan_pNoDecimalTrigTable[60] = 16642
  self.noDecimalTan_pNoDecimalTrigTable[61] = 17320
  self.noDecimalTan_pNoDecimalTrigTable[62] = 18040
  self.noDecimalTan_pNoDecimalTrigTable[63] = 18807
  self.noDecimalTan_pNoDecimalTrigTable[64] = 19626
  self.noDecimalTan_pNoDecimalTrigTable[65] = 20503
  self.noDecimalTan_pNoDecimalTrigTable[66] = 21445
  self.noDecimalTan_pNoDecimalTrigTable[67] = 22460
  self.noDecimalTan_pNoDecimalTrigTable[68] = 23558
  self.noDecimalTan_pNoDecimalTrigTable[69] = 24750
  self.noDecimalTan_pNoDecimalTrigTable[70] = 26050
  self.noDecimalTan_pNoDecimalTrigTable[71] = 27474
  self.noDecimalTan_pNoDecimalTrigTable[72] = 29042
  self.noDecimalTan_pNoDecimalTrigTable[73] = 30776
  self.noDecimalTan_pNoDecimalTrigTable[74] = 32708
  self.noDecimalTan_pNoDecimalTrigTable[75] = 34874
  self.noDecimalTan_pNoDecimalTrigTable[76] = 37320
  self.noDecimalTan_pNoDecimalTrigTable[77] = 40107
  self.noDecimalTan_pNoDecimalTrigTable[78] = 43314
  self.noDecimalTan_pNoDecimalTrigTable[79] = 47046
  self.noDecimalTan_pNoDecimalTrigTable[80] = 51445
  self.noDecimalTan_pNoDecimalTrigTable[81] = 56712
  self.noDecimalTan_pNoDecimalTrigTable[82] = 63137
  self.noDecimalTan_pNoDecimalTrigTable[83] = 71153
  self.noDecimalTan_pNoDecimalTrigTable[84] = 81443
  self.noDecimalTan_pNoDecimalTrigTable[85] = 95143
  self.noDecimalTan_pNoDecimalTrigTable[86] = 114300
  self.noDecimalTan_pNoDecimalTrigTable[87] = 143006
  self.noDecimalTan_pNoDecimalTrigTable[88] = 190811
  self.noDecimalTan_pNoDecimalTrigTable[89] = 286362
  self.noDecimalTan_pNoDecimalTrigTable[90] = 572899
  self.noDecimalTan_pNoDecimalTrigTable[91] = MAX_VALUE
  self.noDecimalTan_pNoDecimalTrigTable[92] = -(572899)
  self.noDecimalTan_pNoDecimalTrigTable[93] = -(286362)
  self.noDecimalTan_pNoDecimalTrigTable[94] = -(190811)
  self.noDecimalTan_pNoDecimalTrigTable[95] = -(143006)
  self.noDecimalTan_pNoDecimalTrigTable[96] = -(114300)
  self.noDecimalTan_pNoDecimalTrigTable[97] = -(95143)
  self.noDecimalTan_pNoDecimalTrigTable[98] = -(81443)
  self.noDecimalTan_pNoDecimalTrigTable[99] = -(71153)
  self.noDecimalTan_pNoDecimalTrigTable[100] = -(63137)
  self.noDecimalTan_pNoDecimalTrigTable[101] = -(56712)
  self.noDecimalTan_pNoDecimalTrigTable[102] = -(51445)
  self.noDecimalTan_pNoDecimalTrigTable[103] = -(47046)
  self.noDecimalTan_pNoDecimalTrigTable[104] = -(43314)
  self.noDecimalTan_pNoDecimalTrigTable[105] = -(40107)
  self.noDecimalTan_pNoDecimalTrigTable[106] = -(37320)
  self.noDecimalTan_pNoDecimalTrigTable[107] = -(34874)
  self.noDecimalTan_pNoDecimalTrigTable[108] = -(32708)
  self.noDecimalTan_pNoDecimalTrigTable[109] = -(30776)
  self.noDecimalTan_pNoDecimalTrigTable[110] = -(29042)
  self.noDecimalTan_pNoDecimalTrigTable[111] = -(27474)
  self.noDecimalTan_pNoDecimalTrigTable[112] = -(26050)
  self.noDecimalTan_pNoDecimalTrigTable[113] = -(24750)
  self.noDecimalTan_pNoDecimalTrigTable[114] = -(23558)
  self.noDecimalTan_pNoDecimalTrigTable[115] = -(22460)
  self.noDecimalTan_pNoDecimalTrigTable[116] = -(21445)
  self.noDecimalTan_pNoDecimalTrigTable[117] = -(20503)
  self.noDecimalTan_pNoDecimalTrigTable[118] = -(19626)
  self.noDecimalTan_pNoDecimalTrigTable[119] = -(18807)
  self.noDecimalTan_pNoDecimalTrigTable[120] = -(18040)
  self.noDecimalTan_pNoDecimalTrigTable[121] = -(17320)
  self.noDecimalTan_pNoDecimalTrigTable[122] = -(16642)
  self.noDecimalTan_pNoDecimalTrigTable[123] = -(16003)
  self.noDecimalTan_pNoDecimalTrigTable[124] = -(15398)
  self.noDecimalTan_pNoDecimalTrigTable[125] = -(14825)
  self.noDecimalTan_pNoDecimalTrigTable[126] = -(14281)
  self.noDecimalTan_pNoDecimalTrigTable[127] = -(13763)
  self.noDecimalTan_pNoDecimalTrigTable[128] = -(13270)
  self.noDecimalTan_pNoDecimalTrigTable[129] = -(12799)
  self.noDecimalTan_pNoDecimalTrigTable[130] = -(12348)
  self.noDecimalTan_pNoDecimalTrigTable[131] = -(11917)
  self.noDecimalTan_pNoDecimalTrigTable[132] = -(11503)
  self.noDecimalTan_pNoDecimalTrigTable[133] = -(11106)
  self.noDecimalTan_pNoDecimalTrigTable[134] = -(10723)
  self.noDecimalTan_pNoDecimalTrigTable[135] = -(10355)
  self.noDecimalTan_pNoDecimalTrigTable[136] = -(10000)
  self.noDecimalTan_pNoDecimalTrigTable[137] = -(9656)
  self.noDecimalTan_pNoDecimalTrigTable[138] = -(9325)
  self.noDecimalTan_pNoDecimalTrigTable[139] = -(9004)
  self.noDecimalTan_pNoDecimalTrigTable[140] = -(8692)
  self.noDecimalTan_pNoDecimalTrigTable[141] = -(8390)
  self.noDecimalTan_pNoDecimalTrigTable[142] = -(8097)
  self.noDecimalTan_pNoDecimalTrigTable[143] = -(7812)
  self.noDecimalTan_pNoDecimalTrigTable[144] = -(7535)
  self.noDecimalTan_pNoDecimalTrigTable[145] = -(7265)
  self.noDecimalTan_pNoDecimalTrigTable[146] = -(7002)
  self.noDecimalTan_pNoDecimalTrigTable[147] = -(6745)
  self.noDecimalTan_pNoDecimalTrigTable[148] = -(6494)
  self.noDecimalTan_pNoDecimalTrigTable[149] = -(6248)
  self.noDecimalTan_pNoDecimalTrigTable[150] = -(6008)
  self.noDecimalTan_pNoDecimalTrigTable[151] = -(5773)
  self.noDecimalTan_pNoDecimalTrigTable[152] = -(5543)
  self.noDecimalTan_pNoDecimalTrigTable[153] = -(5317)
  self.noDecimalTan_pNoDecimalTrigTable[154] = -(5095)
  self.noDecimalTan_pNoDecimalTrigTable[155] = -(4877)
  self.noDecimalTan_pNoDecimalTrigTable[156] = -(4663)
  self.noDecimalTan_pNoDecimalTrigTable[157] = -(4452)
  self.noDecimalTan_pNoDecimalTrigTable[158] = -(4244)
  self.noDecimalTan_pNoDecimalTrigTable[159] = -(4040)
  self.noDecimalTan_pNoDecimalTrigTable[160] = -(3838)
  self.noDecimalTan_pNoDecimalTrigTable[161] = -(3639)
  self.noDecimalTan_pNoDecimalTrigTable[162] = -(3443)
  self.noDecimalTan_pNoDecimalTrigTable[163] = -(3249)
  self.noDecimalTan_pNoDecimalTrigTable[164] = -(3057)
  self.noDecimalTan_pNoDecimalTrigTable[165] = -(2867)
  self.noDecimalTan_pNoDecimalTrigTable[166] = -(2679)
  self.noDecimalTan_pNoDecimalTrigTable[167] = -(2493)
  self.noDecimalTan_pNoDecimalTrigTable[168] = -(2308)
  self.noDecimalTan_pNoDecimalTrigTable[169] = -(2125)
  self.noDecimalTan_pNoDecimalTrigTable[170] = -(1943)
  self.noDecimalTan_pNoDecimalTrigTable[171] = -(1763)
  self.noDecimalTan_pNoDecimalTrigTable[172] = -(1583)
  self.noDecimalTan_pNoDecimalTrigTable[173] = -(1405)
  self.noDecimalTan_pNoDecimalTrigTable[174] = -(1227)
  self.noDecimalTan_pNoDecimalTrigTable[175] = -(1051)
  self.noDecimalTan_pNoDecimalTrigTable[176] = -(874)
  self.noDecimalTan_pNoDecimalTrigTable[177] = -(699)
  self.noDecimalTan_pNoDecimalTrigTable[178] = -(524)
  self.noDecimalTan_pNoDecimalTrigTable[179] = -(349)
  self.noDecimalTan_pNoDecimalTrigTable[180] = -(174)
  self.noDecimalTan_pNoDecimalTrigTable[181] = 0
  self.noDecimalTan_pNoDecimalTrigTable[182] = 174
  self.noDecimalTan_pNoDecimalTrigTable[183] = 349
  self.noDecimalTan_pNoDecimalTrigTable[184] = 524
  self.noDecimalTan_pNoDecimalTrigTable[185] = 699
  self.noDecimalTan_pNoDecimalTrigTable[186] = 874
  self.noDecimalTan_pNoDecimalTrigTable[187] = 1051
  self.noDecimalTan_pNoDecimalTrigTable[188] = 1227
  self.noDecimalTan_pNoDecimalTrigTable[189] = 1405
  self.noDecimalTan_pNoDecimalTrigTable[190] = 1583
  self.noDecimalTan_pNoDecimalTrigTable[191] = 1763
  self.noDecimalTan_pNoDecimalTrigTable[192] = 1943
  self.noDecimalTan_pNoDecimalTrigTable[193] = 2125
  self.noDecimalTan_pNoDecimalTrigTable[194] = 2308
  self.noDecimalTan_pNoDecimalTrigTable[195] = 2493
  self.noDecimalTan_pNoDecimalTrigTable[196] = 2679
  self.noDecimalTan_pNoDecimalTrigTable[197] = 2867
  self.noDecimalTan_pNoDecimalTrigTable[198] = 3057
  self.noDecimalTan_pNoDecimalTrigTable[199] = 3249
  self.noDecimalTan_pNoDecimalTrigTable[200] = 3443
  self.noDecimalTan_pNoDecimalTrigTable[201] = 3639
  self.noDecimalTan_pNoDecimalTrigTable[202] = 3838
  self.noDecimalTan_pNoDecimalTrigTable[203] = 4040
  self.noDecimalTan_pNoDecimalTrigTable[204] = 4244
  self.noDecimalTan_pNoDecimalTrigTable[205] = 4452
  self.noDecimalTan_pNoDecimalTrigTable[206] = 4663
  self.noDecimalTan_pNoDecimalTrigTable[207] = 4877
  self.noDecimalTan_pNoDecimalTrigTable[208] = 5095
  self.noDecimalTan_pNoDecimalTrigTable[209] = 5317
  self.noDecimalTan_pNoDecimalTrigTable[210] = 5543
  self.noDecimalTan_pNoDecimalTrigTable[211] = 5773
  self.noDecimalTan_pNoDecimalTrigTable[212] = 6008
  self.noDecimalTan_pNoDecimalTrigTable[213] = 6248
  self.noDecimalTan_pNoDecimalTrigTable[214] = 6494
  self.noDecimalTan_pNoDecimalTrigTable[215] = 6745
  self.noDecimalTan_pNoDecimalTrigTable[216] = 7002
  self.noDecimalTan_pNoDecimalTrigTable[217] = 7265
  self.noDecimalTan_pNoDecimalTrigTable[218] = 7535
  self.noDecimalTan_pNoDecimalTrigTable[219] = 7812
  self.noDecimalTan_pNoDecimalTrigTable[220] = 8097
  self.noDecimalTan_pNoDecimalTrigTable[221] = 8390
  self.noDecimalTan_pNoDecimalTrigTable[222] = 8692
  self.noDecimalTan_pNoDecimalTrigTable[223] = 9004
  self.noDecimalTan_pNoDecimalTrigTable[224] = 9325
  self.noDecimalTan_pNoDecimalTrigTable[225] = 9656
  self.noDecimalTan_pNoDecimalTrigTable[226] = 9999
  self.noDecimalTan_pNoDecimalTrigTable[227] = 10355
  self.noDecimalTan_pNoDecimalTrigTable[228] = 10723
  self.noDecimalTan_pNoDecimalTrigTable[229] = 11106
  self.noDecimalTan_pNoDecimalTrigTable[230] = 11503
  self.noDecimalTan_pNoDecimalTrigTable[231] = 11917
  self.noDecimalTan_pNoDecimalTrigTable[232] = 12348
  self.noDecimalTan_pNoDecimalTrigTable[233] = 12799
  self.noDecimalTan_pNoDecimalTrigTable[234] = 13270
  self.noDecimalTan_pNoDecimalTrigTable[235] = 13763
  self.noDecimalTan_pNoDecimalTrigTable[236] = 14281
  self.noDecimalTan_pNoDecimalTrigTable[237] = 14825
  self.noDecimalTan_pNoDecimalTrigTable[238] = 15398
  self.noDecimalTan_pNoDecimalTrigTable[239] = 16003
  self.noDecimalTan_pNoDecimalTrigTable[240] = 16642
  self.noDecimalTan_pNoDecimalTrigTable[241] = 17320
  self.noDecimalTan_pNoDecimalTrigTable[242] = 18040
  self.noDecimalTan_pNoDecimalTrigTable[243] = 18807
  self.noDecimalTan_pNoDecimalTrigTable[244] = 19626
  self.noDecimalTan_pNoDecimalTrigTable[245] = 20503
  self.noDecimalTan_pNoDecimalTrigTable[246] = 21445
  self.noDecimalTan_pNoDecimalTrigTable[247] = 22460
  self.noDecimalTan_pNoDecimalTrigTable[248] = 23558
  self.noDecimalTan_pNoDecimalTrigTable[249] = 24750
  self.noDecimalTan_pNoDecimalTrigTable[250] = 26050
  self.noDecimalTan_pNoDecimalTrigTable[251] = 27474
  self.noDecimalTan_pNoDecimalTrigTable[252] = 29042
  self.noDecimalTan_pNoDecimalTrigTable[253] = 30776
  self.noDecimalTan_pNoDecimalTrigTable[254] = 32708
  self.noDecimalTan_pNoDecimalTrigTable[255] = 34874
  self.noDecimalTan_pNoDecimalTrigTable[256] = 37320
  self.noDecimalTan_pNoDecimalTrigTable[257] = 40107
  self.noDecimalTan_pNoDecimalTrigTable[258] = 43314
  self.noDecimalTan_pNoDecimalTrigTable[259] = 47046
  self.noDecimalTan_pNoDecimalTrigTable[260] = 51445
  self.noDecimalTan_pNoDecimalTrigTable[261] = 56712
  self.noDecimalTan_pNoDecimalTrigTable[262] = 63137
  self.noDecimalTan_pNoDecimalTrigTable[263] = 71153
  self.noDecimalTan_pNoDecimalTrigTable[264] = 81443
  self.noDecimalTan_pNoDecimalTrigTable[265] = 95143
  self.noDecimalTan_pNoDecimalTrigTable[266] = 114300
  self.noDecimalTan_pNoDecimalTrigTable[267] = 143006
  self.noDecimalTan_pNoDecimalTrigTable[268] = 190811
  self.noDecimalTan_pNoDecimalTrigTable[269] = 286362
  self.noDecimalTan_pNoDecimalTrigTable[270] = 572899
  self.noDecimalTan_pNoDecimalTrigTable[271] = MAX_VALUE
  self.noDecimalTan_pNoDecimalTrigTable[272] = -(572899)
  self.noDecimalTan_pNoDecimalTrigTable[273] = -(286362)
  self.noDecimalTan_pNoDecimalTrigTable[274] = -(190811)
  self.noDecimalTan_pNoDecimalTrigTable[275] = -(143006)
  self.noDecimalTan_pNoDecimalTrigTable[276] = -(114300)
  self.noDecimalTan_pNoDecimalTrigTable[277] = -(95143)
  self.noDecimalTan_pNoDecimalTrigTable[278] = -(81443)
  self.noDecimalTan_pNoDecimalTrigTable[279] = -(71153)
  self.noDecimalTan_pNoDecimalTrigTable[280] = -(63137)
  self.noDecimalTan_pNoDecimalTrigTable[281] = -(56712)
  self.noDecimalTan_pNoDecimalTrigTable[282] = -(51445)
  self.noDecimalTan_pNoDecimalTrigTable[283] = -(47046)
  self.noDecimalTan_pNoDecimalTrigTable[284] = -(43314)
  self.noDecimalTan_pNoDecimalTrigTable[285] = -(40107)
  self.noDecimalTan_pNoDecimalTrigTable[286] = -(37320)
  self.noDecimalTan_pNoDecimalTrigTable[287] = -(34874)
  self.noDecimalTan_pNoDecimalTrigTable[288] = -(32708)
  self.noDecimalTan_pNoDecimalTrigTable[289] = -(30776)
  self.noDecimalTan_pNoDecimalTrigTable[290] = -(29042)
  self.noDecimalTan_pNoDecimalTrigTable[291] = -(27474)
  self.noDecimalTan_pNoDecimalTrigTable[292] = -(26050)
  self.noDecimalTan_pNoDecimalTrigTable[293] = -(24750)
  self.noDecimalTan_pNoDecimalTrigTable[294] = -(23558)
  self.noDecimalTan_pNoDecimalTrigTable[295] = -(22460)
  self.noDecimalTan_pNoDecimalTrigTable[296] = -(21445)
  self.noDecimalTan_pNoDecimalTrigTable[297] = -(20503)
  self.noDecimalTan_pNoDecimalTrigTable[298] = -(19626)
  self.noDecimalTan_pNoDecimalTrigTable[299] = -(18807)
  self.noDecimalTan_pNoDecimalTrigTable[300] = -(18040)
  self.noDecimalTan_pNoDecimalTrigTable[301] = -(17320)
  self.noDecimalTan_pNoDecimalTrigTable[302] = -(16642)
  self.noDecimalTan_pNoDecimalTrigTable[303] = -(16003)
  self.noDecimalTan_pNoDecimalTrigTable[304] = -(15398)
  self.noDecimalTan_pNoDecimalTrigTable[305] = -(14825)
  self.noDecimalTan_pNoDecimalTrigTable[306] = -(14281)
  self.noDecimalTan_pNoDecimalTrigTable[307] = -(13763)
  self.noDecimalTan_pNoDecimalTrigTable[308] = -(13270)
  self.noDecimalTan_pNoDecimalTrigTable[309] = -(12799)
  self.noDecimalTan_pNoDecimalTrigTable[310] = -(12348)
  self.noDecimalTan_pNoDecimalTrigTable[311] = -(11917)
  self.noDecimalTan_pNoDecimalTrigTable[312] = -(11503)
  self.noDecimalTan_pNoDecimalTrigTable[313] = -(11106)
  self.noDecimalTan_pNoDecimalTrigTable[314] = -(10723)
  self.noDecimalTan_pNoDecimalTrigTable[315] = -(10355)
  self.noDecimalTan_pNoDecimalTrigTable[316] = -(10000)
  self.noDecimalTan_pNoDecimalTrigTable[317] = -(9656)
  self.noDecimalTan_pNoDecimalTrigTable[318] = -(9325)
  self.noDecimalTan_pNoDecimalTrigTable[319] = -(9004)
  self.noDecimalTan_pNoDecimalTrigTable[320] = -(8692)
  self.noDecimalTan_pNoDecimalTrigTable[321] = -(8390)
  self.noDecimalTan_pNoDecimalTrigTable[322] = -(8097)
  self.noDecimalTan_pNoDecimalTrigTable[323] = -(7812)
  self.noDecimalTan_pNoDecimalTrigTable[324] = -(7535)
  self.noDecimalTan_pNoDecimalTrigTable[325] = -(7265)
  self.noDecimalTan_pNoDecimalTrigTable[326] = -(7002)
  self.noDecimalTan_pNoDecimalTrigTable[327] = -(6745)
  self.noDecimalTan_pNoDecimalTrigTable[328] = -(6494)
  self.noDecimalTan_pNoDecimalTrigTable[329] = -(6248)
  self.noDecimalTan_pNoDecimalTrigTable[330] = -(6008)
  self.noDecimalTan_pNoDecimalTrigTable[331] = -(5773)
  self.noDecimalTan_pNoDecimalTrigTable[332] = -(5543)
  self.noDecimalTan_pNoDecimalTrigTable[333] = -(5317)
  self.noDecimalTan_pNoDecimalTrigTable[334] = -(5095)
  self.noDecimalTan_pNoDecimalTrigTable[335] = -(4877)
  self.noDecimalTan_pNoDecimalTrigTable[336] = -(4663)
  self.noDecimalTan_pNoDecimalTrigTable[337] = -(4452)
  self.noDecimalTan_pNoDecimalTrigTable[338] = -(4244)
  self.noDecimalTan_pNoDecimalTrigTable[339] = -(4040)
  self.noDecimalTan_pNoDecimalTrigTable[340] = -(3838)
  self.noDecimalTan_pNoDecimalTrigTable[341] = -(3639)
  self.noDecimalTan_pNoDecimalTrigTable[342] = -(3443)
  self.noDecimalTan_pNoDecimalTrigTable[343] = -(3249)
  self.noDecimalTan_pNoDecimalTrigTable[344] = -(3057)
  self.noDecimalTan_pNoDecimalTrigTable[345] = -(2867)
  self.noDecimalTan_pNoDecimalTrigTable[346] = -(2679)
  self.noDecimalTan_pNoDecimalTrigTable[347] = -(2493)
  self.noDecimalTan_pNoDecimalTrigTable[348] = -(2308)
  self.noDecimalTan_pNoDecimalTrigTable[349] = -(2125)
  self.noDecimalTan_pNoDecimalTrigTable[350] = -(1943)
  self.noDecimalTan_pNoDecimalTrigTable[351] = -(1763)
  self.noDecimalTan_pNoDecimalTrigTable[352] = -(1583)
  self.noDecimalTan_pNoDecimalTrigTable[353] = -(1405)
  self.noDecimalTan_pNoDecimalTrigTable[354] = -(1227)
  self.noDecimalTan_pNoDecimalTrigTable[355] = -(1051)
  self.noDecimalTan_pNoDecimalTrigTable[356] = -(874)
  self.noDecimalTan_pNoDecimalTrigTable[357] = -(699)
  self.noDecimalTan_pNoDecimalTrigTable[358] = -(524)
  self.noDecimalTan_pNoDecimalTrigTable[359] = -(349)
  self.noDecimalTan_pNoDecimalTrigTable[360] = -(174)
  self.noDecimalTan_pNoDecimalTrigTable[1] = -(174)
  return self
NoDecimalTrigTable.new = (...) ->
  self = setmetatable({}, NoDecimalTrigTable)
  NoDecimalTrigTable._jinit(self, ...)
  return self
NoDecimalTrigTable.sin = (angle) =>
  return self.noDecimalSin_pNoDecimalTrigTable[angle + 1]
NoDecimalTrigTable.cos = (angle) =>
  return self.noDecimalCos_pNoDecimalTrigTable[angle + 1]
NoDecimalTrigTable.tan = (angle) =>
  return self.noDecimalTan_pNoDecimalTrigTable[angle + 1]
NoDecimalTrigTable.antiTan = (dx, dy) =>
  MAX_VALUE = (require('java.lang.Integer').MAX_VALUE)
  MIN_VALUE = (require('java.lang.Integer').MIN_VALUE)
  ratio = (MAX_VALUE - 1)
  if not rawequal(dy, 0)
    dxl = (dx)
    ratio = java_ldiv(self.SCALE * dxl, dy)
    if dx <= 0 and dy < 0
      ratio = self.mathUtil_pNoDecimalTrigTable\abslong(ratio)
  if (dx >= 0 and dy < 0)
    for index = 180, 90 + 1, -1
      if ratio <= self.noDecimalTan_pNoDecimalTrigTable[index + 1]
        if ratio > self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1]
          return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
        elseif rawequal(self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1], MAX_VALUE) and ratio > MIN_VALUE
          return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
  elseif (dx < 0 and dy <= 0)
    for index = 270, 180 + 1, -1
      if ratio < self.noDecimalTan_pNoDecimalTrigTable[index + 1] and ratio >= self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1]
        return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
  elseif (dx < 0 and dy > 0)
    for index = ((self.noDecimalTan_pNoDecimalTrigTable.n or (#self.noDecimalTan_pNoDecimalTrigTable)) - 1), 270 + 1, -1
      if ratio < self.noDecimalTan_pNoDecimalTrigTable[index + 1]
        if ratio >= self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1]
          return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
        elseif rawequal(self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1], MAX_VALUE) and ratio >= MIN_VALUE
          return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
  elseif (dx >= 0 and dy >= 0)
    for index = 90, 0 + 1, -1
      if ratio < self.noDecimalTan_pNoDecimalTrigTable[index + 1] and ratio >= self.noDecimalTan_pNoDecimalTrigTable[index - 1 + 1]
        return ((((index) + 0x8000 & 0xFFFF) - 0x8000))
  stringBuffer = StringMaker.new()
  stringBuffer\append('Invalid Ratio: ')
  stringBuffer\appendlong(ratio)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(PositionStrings.getInstance().DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(PositionStrings.getInstance().DX_LABEL)
  stringBuffer\appendint(dy)
  error(require('java.lang.Exception').new(require('allbinary_java').to_string(stringBuffer)), 0)
  return
NoDecimalTrigTable.antiTanDebug = (screenX, screenY, targetX, targetY) =>
  METHOD_NAME = 'antiTanDebug'
  TARGET_ANGLE = ' Targeting angle: '
  stringMaker = StringMaker.new()
  PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append('screenX: ')\appendint(screenX)\append(' screenY: ')\appendint(screenY)\append(' targetX: ')\appendint(targetX)\append(' targetY: ')\appendint(targetY)), self, METHOD_NAME)
  targetX2 = (((-(targetX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  targetY2 = (((-(targetY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  screenX2 = (((-(screenX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  screenY2 = (((-(screenY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  dx = java_typed_array('I', java_new_array(0, 4))
  dx[1] = ((((screenX - targetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dx[2] = ((((screenX - targetX2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dx[3] = ((((screenX2 - targetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dx[4] = ((((screenX2 - targetX2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dy = java_typed_array('I', java_new_array(0, 4))
  dy[1] = ((((screenY - targetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dy[2] = ((((screenY - targetY2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dy[3] = ((((screenY2 - targetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  dy[4] = ((((screenY2 - targetY2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  angleOfTarget = 0
  angleFactory = AngleFactory.getInstance()
  angle = nil
  for index = 0, (dx.n or (#dx)) - 1
    for index2 = 0, (dy.n or (#dy)) - 1
      angleOfTarget = self\antiTan(dx[index + 1], dy[index2 + 1])
      angle = angleFactory\getAt(angleOfTarget)
      stringMaker\delete(0, stringMaker\length())
      PreLogUtil.put(require('allbinary_java').to_string(stringMaker\append(CommonLabels.getInstance().INDEX_LABEL)\appendint(index)\append(' index2: ')\appendint(index2)\append(PositionStrings.getInstance().DX_LABEL)\appendint(dx[index + 1])\append(PositionStrings.getInstance().DY_LABEL)\appendint(dy[index2 + 1])\append(TARGET_ANGLE)\appendshort(angleOfTarget)\append(CommonSeps.getInstance().EQUALS)\appendshort(angle\getValue())), self, METHOD_NAME)
  angleOfTarget = self\antiTan(dx[1], dy[1])
  return angleOfTarget
NoDecimalTrigTable.instance_f = NoDecimalTrigTable.new()
return NoDecimalTrigTable

