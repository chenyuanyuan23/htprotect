#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint htprotect.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'htprotect'
  s.version          = '0.0.5'
  s.summary          = 'A new Flutter plugin project.'
  s.description      = <<-DESC
A new Flutter plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.author           = { '' => '' }
  s.source           = { :path => '.' }
  s.source_files = 'htprotect/Sources/htprotect/**/*.{h,m}'
  s.public_header_files = 'htprotect/Sources/htprotect/include/*.h'
  s.dependency 'Flutter'
  s.vendored_frameworks = "htprotect/Frameworks/RiskPerception.xcframework"
  s.platform = :ios, '12.0'
  s.frameworks = "AdSupport", "AVFoundation", "CoreTelephony", "SystemConfiguration"
  s.libraries = "c++.1"

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end
