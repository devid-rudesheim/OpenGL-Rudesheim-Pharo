Class {
	#name : 'IndexRangeOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'buffer',
		'first',
		'count'
	],
	#category : 'Rudesheim-OpenGL-Private-Views',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Views'
}

{ #category : 'instance creation' }
IndexRangeOpenGLRudesheim class >> buffer: aBufferOpenGLRudesheim
first: aFirstInteger
count: aCountInteger [
	^ self basicNew
		setBuffer:	aBufferOpenGLRudesheim
		first:	aFirstInteger
		count:	aCountInteger;
		yourself.
]

{ #category : 'accessing' }
IndexRangeOpenGLRudesheim >> buffer [
	^ buffer.
]

{ #category : 'accessing' }
IndexRangeOpenGLRudesheim >> count [
	^ count.
]

{ #category : 'accessing' }
IndexRangeOpenGLRudesheim >> first [
	^ first.
]

{ #category : 'drawing' }
IndexRangeOpenGLRudesheim >> openGLDrawRudesheim: aModeInteger [
	Rudesheim OpenGL Native Functions
		bindBuffer:	34963
		name:	self buffer name.

	Rudesheim OpenGL Native Functions
		drawElements:	aModeInteger
		count:	self count
		type:	self buffer elementType indexTypeCode
		offset:
		(
			ExternalAddress
				fromAddress:	self first * self buffer elementType byteSize
		).
]

{ #category : 'drawing' }
IndexRangeOpenGLRudesheim >> openGLVertexCountRudesheim [
	^ self buffer openGLVertexCountRudesheim.
]

{ #category : 'initialization' }
IndexRangeOpenGLRudesheim >> setBuffer: aBufferOpenGLRudesheim
first: aFirstInteger
count: aCountInteger [
	buffer := aBufferOpenGLRudesheim.
	first := aFirstInteger.
	count := aCountInteger.
]
