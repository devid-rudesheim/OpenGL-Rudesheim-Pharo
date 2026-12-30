Class {
	#name : 'WrappedContextOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
WrappedContextOpenGLRudesheimTest >> testReleaseKeepsTheContext [
	|
		wrapped
		target
	|

	wrapped := Rudesheim OpenGL Context current.
	wrapped releaseRudesheim.
	target := self newTarget.

	target
		clearColor:	Color green
		depth:	1.

	self
		assertFirstPixelOf:	target
		is:	Color green.
]
