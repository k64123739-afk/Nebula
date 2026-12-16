NavigationView {
            List(pkgs) { p in
                HStack(spacing: 12) {
                    Image(systemName: p.icon).font(.title2).frame(width: 40, height: 40)
                        .background(Color.purple.opacity(0.3)).clipShape(RoundedRectangle(cornerRadius: 9))
                    VStack(alignment: .leading) {
                        Text(p.name).bold()
                        Text(p.desc).font(.caption).foregroundColor(.gray)
                    }
                    Spacer()
                    Button(installed.contains(p.id) ? "Installed" : "Get") { installed.insert(p.id) }
                        .buttonStyle(.bordered)
                }
            }
            .navigationTitle("Sileo")
        }
    }
}
