Class {
	#name : 'DrawModeOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'code'
	],
	#category : 'Rudesheim-OpenGL-Private-Defines',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Defines'
}

{ #category : 'accessing' }
DrawModeOpenGLRudesheim class >> LineLoop [
	^ self
		code:	2.
]

{ #category : 'accessing' }
DrawModeOpenGLRudesheim class >> Lines [
	^ self
		code:	1.
]

{ #category : 'accessing' }
DrawModeOpenGLRudesheim class >> Points [
	^ self
		code:	0.
]

{ #category : 'accessing' }
DrawModeOpenGLRudesheim class >> TriangleStrip [
	^ self
		code:	5.
]

{ #category : 'accessing' }
DrawModeOpenGLRudesheim class >> Triangles [
	^ self
		code:	4.
]

{ #category : 'instance creation' }
DrawModeOpenGLRudesheim class >> code: aCodeInteger [
	^ self basicNew
		setCode:	aCodeInteger;
		yourself.
]

{ #category : 'accessing' }
DrawModeOpenGLRudesheim >> code [
	^ code.
]

{ #category : 'initialization' }
DrawModeOpenGLRudesheim >> setCode: aCodeInteger [
	code := aCodeInteger.
]
