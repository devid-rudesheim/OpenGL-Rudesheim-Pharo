Class {
	#name : 'AttributeSourceOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'buffer',
		'offset',
		'stride',
		'elementType',
		'vertexCount',
		'normalization'
	],
	#category : 'Rudesheim-OpenGL-Private-Views',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Views'
}

{ #category : 'instance creation' }
AttributeSourceOpenGLRudesheim class >> buffer: aBufferOpenGLRudesheim
offset: anOffsetInteger
stride: aStrideInteger
elementType: aTypeObject
vertexCount: aCountInteger [
	^ self basicNew
		setBuffer:	aBufferOpenGLRudesheim
		offset:	anOffsetInteger
		stride:	aStrideInteger
		elementType:	aTypeObject
		vertexCount:	aCountInteger;
		yourself.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> buffer [
	^ buffer.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> defaultNormalization [
	^ 0.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> elementType [
	^ elementType.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> normalization [
	^ normalization
		ifNil:
		[
			normalization := self defaultNormalization.
		].
]

{ #category : 'converting' }
AttributeSourceOpenGLRudesheim >> normalized [
	|
		source
	|

	source := self copy.

	source
		setNormalization:	1.

	^ source.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> offset [
	^ offset.
]

{ #category : 'drawing' }
AttributeSourceOpenGLRudesheim >> pointAt: aLocationInteger
size: aComponentCountInteger [
	Rudesheim OpenGL Native Functions
		bindBuffer:	34962
		name:	self buffer name.

	Rudesheim OpenGL Native Functions
		enableVertexAttributeArray:	aLocationInteger.

	Rudesheim OpenGL Native Functions
		vertexAttributePointer:	aLocationInteger
		size:	aComponentCountInteger
		type:	self elementType typeCode
		normalized:	self normalization
		stride:	self stride
		offset:
		(
			ExternalAddress
				fromAddress:	self offset
		).
]

{ #category : 'initialization' }
AttributeSourceOpenGLRudesheim >> setBuffer: aBufferOpenGLRudesheim
offset: anOffsetInteger
stride: aStrideInteger
elementType: aTypeObject
vertexCount: aCountInteger [
	buffer := aBufferOpenGLRudesheim.
	offset := anOffsetInteger.
	stride := aStrideInteger.
	elementType := aTypeObject.
	vertexCount := aCountInteger.
]

{ #category : 'initialization' }
AttributeSourceOpenGLRudesheim >> setNormalization: aFlagInteger [
	normalization := aFlagInteger.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> stride [
	^ stride.
]

{ #category : 'accessing' }
AttributeSourceOpenGLRudesheim >> vertexCount [
	^ vertexCount.
]
