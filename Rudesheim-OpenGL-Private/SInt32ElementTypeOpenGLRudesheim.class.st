Class {
	#name : 'SInt32ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TElementTypeOpenGLRudesheim + TShaderTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait + TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
SInt32ElementTypeOpenGLRudesheim class >> byteSize [
	^ 4.
]

{ #category : 'accessing' }
SInt32ElementTypeOpenGLRudesheim class >> glslName [
	^ 'int'.
]

{ #category : 'accessing' }
SInt32ElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 1.
]

{ #category : 'accessing' }
SInt32ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5124.
]

{ #category : 'accessing' }
SInt32ElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformIntegers:count:values:.
]

{ #category : 'writing' }
SInt32ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		int32AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]

{ #category : 'writing' }
SInt32ElementTypeOpenGLRudesheim class >> writeComponent: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		int32AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
