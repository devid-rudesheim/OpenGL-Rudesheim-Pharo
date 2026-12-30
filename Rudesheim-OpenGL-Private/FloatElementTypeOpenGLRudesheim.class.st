Class {
	#name : 'FloatElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TElementTypeOpenGLRudesheim + TShaderTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait + TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
FloatElementTypeOpenGLRudesheim class >> byteSize [
	^ 4.
]

{ #category : 'accessing' }
FloatElementTypeOpenGLRudesheim class >> glslName [
	^ 'float'.
]

{ #category : 'accessing' }
FloatElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 1.
]

{ #category : 'accessing' }
FloatElementTypeOpenGLRudesheim class >> typeCode [
	^ 5126.
]

{ #category : 'accessing' }
FloatElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformFloats:count:values:.
]

{ #category : 'writing' }
FloatElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		float32AtOffset:	anOffsetInteger
		put:	aNumber asFloat.
]
