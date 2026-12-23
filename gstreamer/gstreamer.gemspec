# -*- ruby -*-
#
# Copyright (C) 2018-2025  Ruby-GNOME Project Team
#
# This library is free software; you can redistribute it and/or
# modify it under the terms of the GNU Lesser General Public
# License as published by the Free Software Foundation; either
# version 2.1 of the License, or (at your option) any later version.
#
# This library is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# Lesser General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public
# License along with this library; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA

require_relative "../glib2/version"

Gem::Specification.new do |s|
  s.name          = "gstreamer"
  s.summary       = "Ruby/GStreamer is a Ruby binding for GStreamer."
  s.description   = "Ruby/GStreamer is a Ruby binding for GStreamer."
  s.author        = "The Ruby-GNOME Project Team"
  s.email         = "ruby-gnome2-devel-en@lists.sourceforge.net"
  s.homepage      = "https://ruby-gnome.github.io/"
  s.licenses      = ["LGPL-2.1-or-later"]
  s.version       = ruby_glib2_version
  s.extensions    = ["ext/#{s.name}/extconf.rb"]
  s.require_paths = ["lib"]
  s.files = [
    "COPYING.LIB",
    "README.md",
    "Rakefile",
    "#{s.name}.gemspec",
    "extconf.rb",
    "ext/#{s.name}/depend",
  ]
  s.files += Dir.glob("lib/**/*.rb")
  s.files += Dir.glob("ext/#{s.name}/*.{c,h,def,rb}")
  s.files += Dir.glob("sample/**/*")
  s.files += Dir.glob("test/**/*")

  s.add_runtime_dependency("gobject-introspection", "= #{s.version}")

  {
    "gstreamer-1.0" => [
      ["alpine_linux", "gstreamer-dev"],
      ["alt_linux", "gstreamer1.0-devel"],
      ["arch_linux", "gstreamer"],
      ["conda", "gstreamer"],
      ["debian", "libgstreamer1.0-dev"],
      ["homebrew", "gstreamer"],
      ["macports", "gstreamer1"],
      ["msys2", "gstreamer"],
      ["rhel", "pkgconfig(gstreamer-1.0)"]
    ],
    "gstreamer-audio-1.0" => [
      ["alpine_linux", "gst-plugins-base-dev"],
      ["alt_linux", "gst-plugins1.0-devel"],
      ["alt_linux", "liborc-devel"],
      ["arch_linux", "gst-plugins-base"],
      ["conda", "gst-plugins-base"],
      ["debian", "libgstreamer-plugins-base1.0-dev"],
      ["macports", "gstreamer1-gst-plugins-base"],
      ["msys2", "gst-plugins-base"],
      ["rhel", "pkgconfig(gstreamer-audio-1.0)"]
    ]
  }.each_pair do |id, requirements|
    requirements.each do |platform, package|
      s.requirements << "system: #{id}: #{platform}: #{package}"
    end
  end

  s.metadata["msys2_mingw_dependencies"] = "gstreamer"
  s.metadata["source_code_uri"] =
    "https://github.com/ruby-gnome/ruby-gnome/tree/#{s.version}/#{s.name}"
end
