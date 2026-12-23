#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint native_flutter_proxy.podspec' to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'native_flutter_proxy'
  s.version          = '0.0.1'
  s.summary          = 'device proxy info.'
  s.description      = <<-DESC
device proxy info.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'native_flutter_proxy/Sources/native_flutter_proxy/**/*.swift'
  s.dependency 'Flutter'
  s.frameworks = 'SystemConfiguration'
  s.weak_frameworks = 'Network'
  s.ios.deployment_target = '8.0'

  # Flutter.framework does not contain a i386 slice. Only x86_64 simulators are supported.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'VALID_ARCHS[sdk=iphonesimulator*]' => 'x86_64' }
  s.swift_version = '5.0'
end
