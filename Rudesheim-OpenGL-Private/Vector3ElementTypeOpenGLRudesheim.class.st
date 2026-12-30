Class {
	#name : 'Vector3ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TShaderTypeOpenGLRudesheim',
	#classTraits : 'TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
Vector3ElementTypeOpenGLRudesheim class >> glslName [
	^ 'vec3'.
]

{ #category : 'accessing' }
Vector3ElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 3.
]

{ #category : 'accessing' }
Vector3ElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformTriples:count:values:.
]
