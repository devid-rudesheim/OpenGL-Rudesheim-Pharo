Class {
	#name : 'DoubleElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TElementTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
DoubleElementTypeOpenGLRudesheim class >> byteSize [
	^ 8.
]

{ #category : 'accessing' }
DoubleElementTypeOpenGLRudesheim class >> typeCode [
	^ 5130.
]

{ #category : 'writing' }
DoubleElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		float64AtOffset:	anOffsetInteger
		put:	aNumber asFloat.
]
