Class {
	#name : 'NormalizedViewOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'source'
	],
	#category : 'Rudesheim-OpenGL-Private-Views',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Views'
}

{ #category : 'instance creation' }
NormalizedViewOpenGLRudesheim class >> on: aSourceObject [
	^ self basicNew
		setSource:	aSourceObject;
		yourself.
]

{ #category : 'drawing' }
NormalizedViewOpenGLRudesheim >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^
	(
		self source
			openGLAttributeSourceRudesheim:	aComponentCountInteger
	) normalized.
]

{ #category : 'converting' }
NormalizedViewOpenGLRudesheim >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer cannot be a uniform'.
]

{ #category : 'converting' }
NormalizedViewOpenGLRudesheim >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]

{ #category : 'initialization' }
NormalizedViewOpenGLRudesheim >> setSource: aSourceObject [
	source := aSourceObject.
]

{ #category : 'accessing' }
NormalizedViewOpenGLRudesheim >> source [
	^ source.
]
