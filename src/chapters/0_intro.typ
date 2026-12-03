#set heading(outlined: false)
= TABLE OF CONTENTS
#outline(
  title: none,
  indent: level => if level == 0 { 0in } else if level <= 2 { 0.125in } else {
    0.25in
  },
  depth: 3,
)

#set heading(outlined: true)
= LIST OF FIGURES
#outline(target: figure.where(kind: image), title: none)

= LIST OF TABLES
#outline(target: figure.where(kind: table), title: none)
