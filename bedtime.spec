Name:           bedtime
Version:        1.0
Release:        1%{?dist}
Summary:        Rappel de coucher pour GNOME/Linux
License:        MIT
BuildArch:      noarch
Source0:        %{name}-%{version}.tar.gz

Requires:       zenity
Requires:       cronie

%description
Affiche une boîte de dialogue zenity à l'heure du coucher configurée.
Supporte un snooze de 10 minutes. Déclenché par cron.

%prep
%autosetup

%build
# Rien à compiler

%install
mkdir -p %{buildroot}%{_bindir}
install -m 755 src/bedtime.sh    %{buildroot}%{_bindir}/bedtime
install -m 755 src/bedtime-setup.sh %{buildroot}%{_bindir}/bedtime-setup

%files
%{_bindir}/bedtime
%{_bindir}/bedtime-setup

%post
# Lancer la configuration interactive si un terminal est disponible
if [ -t 0 ]; then
    /usr/bin/bedtime-setup
else
    echo ""
    echo "==> Bedtime installé. Lancez 'bedtime-setup' pour configurer l'heure du coucher."
    echo ""
fi

%preun
# Supprimer l'entrée cron au désinstallation
if [ $1 -eq 0 ]; then
    (crontab -l 2>/dev/null | grep -v '/usr/bin/bedtime') | crontab - 2>/dev/null || true
fi

%changelog
* Sat Mar 28 2026 Seb <seb@localhost> - 1.0-1
- Version initiale
