Name:           tt9-dictionary-ru-ru
Version:        %{?dictionary_version}%{!?dictionary_version:1.0.0}
Release:        1
Summary:        Russian predictive keypad dictionary for Sailfish OS
License:        See bundled upstream dictionary notices
URL:            https://github.com/sailfishos/tt9
Source0:        ru-RU.sqlite
Source1:        ruWordlistReadme.txt
BuildArch:      noarch
Requires:       tt9-layouts

# Use a payload supported by older RPM installations.
%global _binary_payload w9.gzdio

%description
Russian predictive text dictionary for the Sailfish OS keypad.
Uses the ru-RU.layout provided by tt9-layouts.

%install
install -Dm0644 %{SOURCE0} %{buildroot}%{_datadir}/keypad/ru-RU.sqlite
install -Dm0644 %{SOURCE1} %{buildroot}%{_datadir}/licenses/%{name}/ruWordlistReadme.txt

%files
%{_datadir}/keypad/ru-RU.sqlite
%license %{_datadir}/licenses/%{name}/ruWordlistReadme.txt
