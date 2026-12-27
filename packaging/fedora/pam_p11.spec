Name:           pam_p11
Version:        0.6.1
Release:        1%{?dist}
Summary:        PAM module for PKCS#11 smart card authentication

License:        LGPL-2.1-only
URL:            https://github.com/OpenSC/pam_p11
Source0:        %{url}/releases/download/pam_p11-%{version}/pam_p11-%{version}.tar.gz

BuildRequires:  gcc
BuildRequires:  gettext
BuildRequires:  libp11-devel >= 0.2.4
BuildRequires:  libtool
BuildRequires:  make
BuildRequires:  openssl-devel
BuildRequires:  pam-devel
BuildRequires:  pkgconfig

Requires:       openssl-pkcs11
Requires:       pam
Requires:       p11-kit
Recommends:     opensc

Provides:       libpam-p11 = %{version}-%{release}

%description
pam_p11 is a PAM module that uses a PKCS#11 token to authenticate a local
user. It verifies a proof of private-key possession against a certificate in
~/.eid/authorized_certificates or a public key in ~/.ssh/authorized_keys.

%prep
%autosetup -n pam_p11-%{version}

%build
%configure \
    --disable-static \
    --with-pamdir=%{_libdir}/security
%make_build

%install
%make_install
rm -f %{buildroot}%{_libdir}/security/pam_p11.la
%find_lang pam_p11

%files -f pam_p11.lang
%license COPYING
%doc NEWS README.md
%{_libdir}/security/pam_p11.so

%changelog
* Sat Dec 26 2026 Smartcard Tools Maintainers - 0.6.1-1
- Package pam_p11 0.6.1 for Fedora
