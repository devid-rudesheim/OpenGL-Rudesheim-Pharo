Class {
	#name : 'ContextOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'handles',
		'deletions'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'namespace' }
ContextOpenGLRudesheim class >> Wrapped [
	^ WrappedContextOpenGLRudesheim.
]

{ #category : 'instance creation' }
ContextOpenGLRudesheim class >> current [
	"wraps the context that is current now, for example the one of a window"
	^ Rudesheim OpenGL Context Wrapped basicNew
		setHandle:	OSPlatform current rudesheim openGL currentHandle;
		yourself.
]

{ #category : 'instance creation' }
ContextOpenGLRudesheim class >> offscreen [
	^ self basicNew
		setHandle:	OSPlatform current rudesheim openGL newOffscreenHandle;
		yourself.
]

{ #category : 'accessing' }
ContextOpenGLRudesheim >> activate [
	self isReleased
		ifTrue:
		[
			Rudesheim OpenGL Native Error ReleasedObject
				signal:	'the context has been released'.
		].

	OSPlatform current rudesheim openGL
		activate:	self handles first.

	self runDeletions.
]

{ #category : 'initialization' }
ContextOpenGLRudesheim >> clearHandles [
	handles := #(  ).
]

{ #category : 'accessing' }
ContextOpenGLRudesheim >> defaultDeletions [
	^ SharedQueue new.
]

{ #category : 'accessing' }
ContextOpenGLRudesheim >> deletions [
	^ deletions
		ifNil:
		[
			deletions := self defaultDeletions.
		].
]

{ #category : 'releasing' }
ContextOpenGLRudesheim >> destroyHandle: anExternalAddress [
	OSPlatform current rudesheim openGL
		destroy:	anExternalAddress.
]

{ #category : 'accessing' }
ContextOpenGLRudesheim >> handles [
	^ handles.
]

{ #category : 'testing' }
ContextOpenGLRudesheim >> isCurrent [
	"wrappers of one context have the same handle"
	^ OSPlatform current rudesheim openGL currentHandle = self handles first.
]

{ #category : 'testing' }
ContextOpenGLRudesheim >> isReleased [
	^ self handles isEmpty.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLBufferForElementCount: aCountInteger
elementType: aTypeObject [
	^ self
		newGLBufferForElementCount:	aCountInteger
		elementType:	aTypeObject
		usage:	Rudesheim OpenGL Usage DynamicDraw.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLBufferForElementCount: aCountInteger
elementType: aTypeObject
usage: aBufferUsageOpenGLRudesheim [
	|
		elementType
	|

	elementType := aTypeObject openGLElementTypeRudesheim.

	^ Rudesheim OpenGL Buffer
		context:	self
		bytes:
		(
			ByteArray
				new:	aCountInteger * elementType byteSize
		)
		elementType:	elementType
		usage:	aBufferUsageOpenGLRudesheim.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLBufferWith: aDataSequenceableCollection
elementType: aTypeObject [
	^ self
		newGLBufferWith:	aDataSequenceableCollection
		elementType:	aTypeObject
		usage:	Rudesheim OpenGL Usage StaticDraw.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLBufferWith: aDataSequenceableCollection
elementType: aTypeObject
usage: aBufferUsageOpenGLRudesheim [
	|
		elementType
	|

	elementType := aTypeObject openGLElementTypeRudesheim.

	^ Rudesheim OpenGL Buffer
		context:	self
		bytes:
		(
			aDataSequenceableCollection
				openGLBytesRudesheim:	elementType
		)
		elementType:	elementType
		usage:	aBufferUsageOpenGLRudesheim.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLDepthRenderbufferExtent: anExtentPoint [
	^ Rudesheim OpenGL Renderbuffer
		context:	self
		extent:	anExtentPoint.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLFramebufferWithColors: aColorsSequenceableCollection
depth: aDepthSequenceableCollection [
	^ Rudesheim OpenGL Framebuffer
		context:	self
		colors:	aColorsSequenceableCollection
		depth:	aDepthSequenceableCollection.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLProgramVertex: aVertexString
fragment: aFragmentString
uniformTypes: aUniformsSequenceableCollection
attributeTypes: anAttributesSequenceableCollection [
	^ Rudesheim OpenGL Program
		context:	self
		vertex:	aVertexString
		fragment:	aFragmentString
		uniformTypes:	aUniformsSequenceableCollection
		attributeTypes:	anAttributesSequenceableCollection.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> newGLTextureExtent: anExtentPoint [
	^ Rudesheim OpenGL Texture
		context:	self
		extent:	anExtentPoint.
]

{ #category : 'releasing' }
ContextOpenGLRudesheim >> releaseRudesheim [
	self handles
		do:
		[ :each |
			self
				destroyHandle:	each.
		].

	self clearHandles.
]

{ #category : 'releasing' }
ContextOpenGLRudesheim >> runDeletions [
	"the context has to be current"
	[
		self deletions isEmpty.
	]
		whileFalse:
		[
			self deletions next value.
		].
]

{ #category : 'initialization' }
ContextOpenGLRudesheim >> setHandle: anExternalAddress [
	handles :=
	{
		anExternalAddress
	}.

	self activate.
]

{ #category : 'creating' }
ContextOpenGLRudesheim >> windowFramebufferExtent: anExtentPoint [
	^ Rudesheim OpenGL Framebuffer Window
		context:	self
		extent:	anExtentPoint.
]
