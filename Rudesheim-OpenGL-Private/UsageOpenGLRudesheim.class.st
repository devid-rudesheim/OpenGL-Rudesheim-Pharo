Class {
	#name : 'UsageOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'code'
	],
	#category : 'Rudesheim-OpenGL-Private-Defines',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Defines'
}

{ #category : 'accessing' }
UsageOpenGLRudesheim class >> DynamicDraw [
	^ self
		code:	35048.
]

{ #category : 'accessing' }
UsageOpenGLRudesheim class >> StaticDraw [
	^ self
		code:	35044.
]

{ #category : 'instance creation' }
UsageOpenGLRudesheim class >> code: aCodeInteger [
	^ self basicNew
		setCode:	aCodeInteger;
		yourself.
]

{ #category : 'accessing' }
UsageOpenGLRudesheim >> code [
	^ code.
]

{ #category : 'initialization' }
UsageOpenGLRudesheim >> setCode: aCodeInteger [
	code := aCodeInteger.
]
