Class {
	#name : 'FunctionsNativeOpenGLRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-OpenGL-Private-Native',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Native'
}

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> activeTexture: anInteger [
	^ self
		ffiCall:	#( void glActiveTexture #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> attachShader: aProgramInteger
shader: aShaderInteger [
	^ self
		ffiCall:	#( void glAttachShader #(uint aProgramInteger #, uint aShaderInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> attributeLocation: aProgramInteger
name: aVariableString [
	^ self
		ffiCall:	#( int glGetAttribLocation #(uint aProgramInteger #, char #* aVariableString) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bindBuffer: aTargetInteger
name: aBufferInteger [
	^ self
		ffiCall:	#( void glBindBuffer #(uint aTargetInteger #, uint aBufferInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bindFramebuffer: aTargetInteger
name: aFramebufferInteger [
	^ self
		ffiCall:	#( void glBindFramebuffer #(uint aTargetInteger #, uint aFramebufferInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bindRenderbuffer: aTargetInteger
name: aRenderbufferInteger [
	^ self
		ffiCall:	#( void glBindRenderbuffer #(uint aTargetInteger #, uint aRenderbufferInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bindTexture: aTargetInteger
name: aTextureInteger [
	^ self
		ffiCall:	#( void glBindTexture #(uint aTargetInteger #, uint aTextureInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> blendSource: aSourceInteger
destination: aDestinationInteger [
	^ self
		ffiCall:	#( void glBlendFunc #(uint aSourceInteger #, uint aDestinationInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bufferData: aTargetInteger
size: aByteInteger
data: aDataByteArray
usage: anUsageInteger [
	^ self
		ffiCall:	#( void glBufferData #(uint aTargetInteger #, long aByteInteger #, void #* aDataByteArray #, uint anUsageInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> bufferSubData: aTargetInteger
offset: anOffsetInteger
size: aByteInteger
data: aDataByteArray [
	^ self
		ffiCall:	#( void glBufferSubData #(uint aTargetInteger #, long anOffsetInteger #, long aByteInteger #, void #* aDataByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> checkFramebufferStatus: anInteger [
	^ self
		ffiCall:	#( uint glCheckFramebufferStatus #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> choosePixelFormat: anAttributeByteArray
format: aFormatByteArray
count: aCountByteArray [
	^ self
		ffiCall:	#( int CGLChoosePixelFormat #(void #* anAttributeByteArray #, void #* aFormatByteArray #, void #* aCountByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> clear: anInteger [
	^ self
		ffiCall:	#( void glClear #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> clearColorRed: aRedNumber
green: aGreenNumber
blue: aBlueNumber
alpha: anAlphaNumber [
	^ self
		ffiCall:	#( void glClearColor #(float aRedNumber #, float aGreenNumber #, float aBlueNumber #, float anAlphaNumber) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> clearDepth: aNumber [
	^ self
		ffiCall:	#( void glClearDepth #(double aNumber) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> compileShader: anInteger [
	^ self
		ffiCall:	#( void glCompileShader #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> createContext: aFormatExternalAddress
share: aShareExternalAddress
handle: aHandleByteArray [
	^ self
		ffiCall:	#( int CGLCreateContext #(void #* aFormatExternalAddress #, void #* aShareExternalAddress #, void #* aHandleByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> createProgram [
	^ self
		ffiCall:	#( uint glCreateProgram #() ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> createShader: anInteger [
	^ self
		ffiCall:	#( uint glCreateShader #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> cullFace: anInteger [
	^ self
		ffiCall:	#( void glCullFace #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> currentContext [
	^ self
		ffiCall:	#( void #* CGLGetCurrentContext #() ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> currentContext: anExternalAddress [
	^ self
		ffiCall:	#( int CGLSetCurrentContext #(void #* anExternalAddress) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteBuffers: aCountInteger
names: aNameByteArray [
	^ self
		ffiCall:	#( void glDeleteBuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteFramebuffers: aCountInteger
names: aNameByteArray [
	^ self
		ffiCall:	#( void glDeleteFramebuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteProgram: anInteger [
	^ self
		ffiCall:	#( void glDeleteProgram #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteRenderbuffers: aCountInteger
names: aNameByteArray [
	^ self
		ffiCall:	#( void glDeleteRenderbuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteShader: anInteger [
	^ self
		ffiCall:	#( void glDeleteShader #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> deleteTextures: aCountInteger
names: aNameByteArray [
	^ self
		ffiCall:	#( void glDeleteTextures #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> depthFunction: anInteger [
	^ self
		ffiCall:	#( void glDepthFunc #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> depthMask: anInteger [
	^ self
		ffiCall:	#( void glDepthMask #(int anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> destroyContext: anExternalAddress [
	^ self
		ffiCall:	#( int CGLDestroyContext #(void #* anExternalAddress) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> destroyPixelFormat: anExternalAddress [
	^ self
		ffiCall:	#( int CGLDestroyPixelFormat #(void #* anExternalAddress) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> disable: anInteger [
	^ self
		ffiCall:	#( void glDisable #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> disableVertexAttributeArray: anInteger [
	^ self
		ffiCall:	#( void glDisableVertexAttribArray #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> drawArrays: aModeInteger
first: aFirstInteger
count: aCountInteger [
	^ self
		ffiCall:	#( void glDrawArrays #(uint aModeInteger #, int aFirstInteger #, int aCountInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> drawBuffers: aCountInteger
attachments: anAttachmentByteArray [
	^ self
		ffiCall:	#( void glDrawBuffers #(int aCountInteger #, void #* anAttachmentByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> drawElements: aModeInteger
count: aCountInteger
type: aTypeInteger
offset: anOffsetExternalAddress [
	^ self
		ffiCall:	#( void glDrawElements #(uint aModeInteger #, int aCountInteger #, uint aTypeInteger #, void #* anOffsetExternalAddress) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> enable: anInteger [
	^ self
		ffiCall:	#( void glEnable #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> enableVertexAttributeArray: anInteger [
	^ self
		ffiCall:	#( void glEnableVertexAttribArray #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> error [
	^ self
		ffiCall:	#( uint glGetError #() ).
]

{ #category : 'accessing' }
FunctionsNativeOpenGLRudesheim class >> ffiLibrary [
	^ Rudesheim OpenGL Native Library.
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> framebufferRenderbuffer: aTargetInteger
attachment: anAttachmentInteger
renderbuffer: aRenderbufferInteger [
	^ self
		ffiCall:	#( void glFramebufferRenderbuffer #(uint aTargetInteger #, uint anAttachmentInteger #, int 36161 #, uint aRenderbufferInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> framebufferTexture: aTargetInteger
attachment: anAttachmentInteger
texture: aTextureInteger [
	^ self
		ffiCall:	#( void glFramebufferTexture2D #(uint aTargetInteger #, uint anAttachmentInteger #, int 3553 #, uint aTextureInteger #, int 0) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> frontFace: anInteger [
	^ self
		ffiCall:	#( void glFrontFace #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> generateBuffers: aCountInteger
into: aNameByteArray [
	^ self
		ffiCall:	#( void glGenBuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> generateFramebuffers: aCountInteger
into: aNameByteArray [
	^ self
		ffiCall:	#( void glGenFramebuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> generateMipmap: anInteger [
	^ self
		ffiCall:	#( void glGenerateMipmap #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> generateRenderbuffers: aCountInteger
into: aNameByteArray [
	^ self
		ffiCall:	#( void glGenRenderbuffers #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> generateTextures: aCountInteger
into: aNameByteArray [
	^ self
		ffiCall:	#( void glGenTextures #(int aCountInteger #, void #* aNameByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> integer: aNameInteger
value: aValueByteArray [
	^ self
		ffiCall:	#( void glGetIntegerv #(uint aNameInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> isBuffer: anInteger [
	^ self
		ffiCall:	#( int glIsBuffer #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> linkProgram: anInteger [
	^ self
		ffiCall:	#( void glLinkProgram #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> program: aProgramInteger
parameter: aNameInteger
value: aValueByteArray [
	^ self
		ffiCall:	#( void glGetProgramiv #(uint aProgramInteger #, uint aNameInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> programInformationLog: aProgramInteger
capacity: aCapacityInteger
into: aLogByteArray [
	^ self
		ffiCall:	#( void glGetProgramInfoLog #(uint aProgramInteger #, int aCapacityInteger #, void #* 0 #, void #* aLogByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> readBuffer: anInteger [
	^ self
		ffiCall:	#( void glReadBuffer #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> readPixelsWidth: aWidthInteger
height: aHeightInteger
into: aPixelByteArray [
	^ self
		ffiCall:	#( void glReadPixels #(int 0 #, int 0 #, int aWidthInteger #, int aHeightInteger #, int 6408 #, int 5121 #, void #* aPixelByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> renderbufferStorage: aTargetInteger
format: aFormatInteger
width: aWidthInteger
height: aHeightInteger [
	^ self
		ffiCall:	#( void glRenderbufferStorage #(uint aTargetInteger #, uint aFormatInteger #, int aWidthInteger #, int aHeightInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> shader: aShaderInteger
parameter: aNameInteger
value: aValueByteArray [
	^ self
		ffiCall:	#( void glGetShaderiv #(uint aShaderInteger #, uint aNameInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> shaderInformationLog: aShaderInteger
capacity: aCapacityInteger
into: aLogByteArray [
	^ self
		ffiCall:	#( void glGetShaderInfoLog #(uint aShaderInteger #, int aCapacityInteger #, void #* 0 #, void #* aLogByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> shaderSource: aShaderInteger
strings: aStringExternalAddress [
	^ self
		ffiCall:	#( void glShaderSource #(uint aShaderInteger #, int 1 #, void #* aStringExternalAddress #, void #* 0) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> textureImageWidth: aWidthInteger
height: aHeightInteger
data: aDataByteArray [
	^ self
		ffiCall:	#( void glTexImage2D #(int 3553 #, int 0 #, int 32856 #, int aWidthInteger #, int aHeightInteger #, int 0 #, int 6408 #, int 5121 #, void #* aDataByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> textureParameter: aTargetInteger
name: aParameterInteger
value: aValueInteger [
	^ self
		ffiCall:	#( void glTexParameteri #(uint aTargetInteger #, uint aParameterInteger #, int aValueInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformFloats: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniform1fv #(int aLocationInteger #, int aCountInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformIntegers: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniform1iv #(int aLocationInteger #, int aCountInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformLocation: aProgramInteger
name: aVariableString [
	^ self
		ffiCall:	#( int glGetUniformLocation #(uint aProgramInteger #, char #* aVariableString) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformMatrices: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniformMatrix4fv #(int aLocationInteger #, int aCountInteger #, int 0 #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformPairs: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniform2fv #(int aLocationInteger #, int aCountInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformQuadruples: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniform4fv #(int aLocationInteger #, int aCountInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> uniformTriples: aLocationInteger
count: aCountInteger
values: aValueByteArray [
	^ self
		ffiCall:	#( void glUniform3fv #(int aLocationInteger #, int aCountInteger #, void #* aValueByteArray) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> useProgram: anInteger [
	^ self
		ffiCall:	#( void glUseProgram #(uint anInteger) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> vertexAttributePointer: aLocationInteger
size: aComponentInteger
type: aTypeInteger
normalized: aNormalizationInteger
stride: aStrideInteger
offset: anOffsetExternalAddress [
	^ self
		ffiCall:	#( void glVertexAttribPointer #(uint aLocationInteger #, int aComponentInteger #, uint aTypeInteger #, int aNormalizationInteger #, int aStrideInteger #, void #* anOffsetExternalAddress) ).
]

{ #category : 'invoking' }
FunctionsNativeOpenGLRudesheim class >> viewportWidth: aWidthInteger
height: aHeightInteger [
	^ self
		ffiCall:	#( void glViewport #(int 0 #, int 0 #, int aWidthInteger #, int aHeightInteger) ).
]
