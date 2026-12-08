gtest_main_dep = dependency('gtest_main', required: true)

test_accuracy = executable(
    'test-accuracy',
    'test_accuracy.cu',
    dependencies: [fp64_emu_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

test('accuracy', test_accuracy, protocol: 'gtest')
