Class {
	#name : 'ParameterOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'elementType',
		'name',
		'count'
	],
	#category : 'Rudesheim-OpenGL-Private-Parameters',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Parameters'
}

{ #category : 'namespace' }
ParameterOpenGLRudesheim class >> Attribute [
	^ AttributeOpenGLRudesheim.
]

{ #category : 'namespace' }
ParameterOpenGLRudesheim class >> Uniform [
	^ UniformOpenGLRudesheim.
]

{ #category : 'instance creation' }
ParameterOpenGLRudesheim class >> elementType: aTypeObject
name: aNameString
count: aCountInteger [
	^ self basicNew
		setElementType:	aTypeObject
		name:	aNameString
		count:	aCountInteger;
		yourself.
]

{ #category : 'drawing' }
ParameterOpenGLRudesheim >> apply: aValueObject
location: aLocationInteger
vertexCount: aCountInteger
units: aTextureOrderedCollection [
	self subclassResponsibility.
]

{ #category : 'converting' }
ParameterOpenGLRudesheim >> asAttribute [
	^ Rudesheim OpenGL Parameter Attribute
		elementType:	self elementType
		name:	self name
		count:	self count.
]

{ #category : 'converting' }
ParameterOpenGLRudesheim >> asUniform [
	^ Rudesheim OpenGL Parameter Uniform
		elementType:	self elementType
		name:	self name
		count:	self count.
]

{ #category : 'accessing' }
ParameterOpenGLRudesheim >> count [
	^ count.
]

{ #category : 'declaring' }
ParameterOpenGLRudesheim >> declarationWith: aQualifierString [
	^ String
		streamContents:
		[ :stream |
			stream << aQualifierString << ' ' << self elementType glslName << ' ' << self name.

			self count = 1
				ifFalse:
				[
					stream
						<< '[';
						<< self count printString;
						<< ']'.
				].

			stream
				<< ';';
				lf.
		].
]

{ #category : 'drawing' }
ParameterOpenGLRudesheim >> disableAt: aLocationInteger [
	self subclassResponsibility.
]

{ #category : 'accessing' }
ParameterOpenGLRudesheim >> elementType [
	^ elementType.
]

{ #category : 'declaring' }
ParameterOpenGLRudesheim >> fragmentDeclaration [
	^ self subclassResponsibility.
]

{ #category : 'declaring' }
ParameterOpenGLRudesheim >> locationIn: aProgramInteger [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
ParameterOpenGLRudesheim >> name [
	^ name.
]

{ #category : 'initialization' }
ParameterOpenGLRudesheim >> setElementType: aTypeObject
name: aNameString
count: aCountInteger [
	elementType := aTypeObject.
	name := aNameString.
	count := aCountInteger.
]

{ #category : 'declaring' }
ParameterOpenGLRudesheim >> vertexDeclaration [
	^ self subclassResponsibility.
]
