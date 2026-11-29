#import "../common/common.typ": mainColor
#import "../common/commonSlide.typ": hint, slide

#slide([Additional materials])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == Additional materials <extra>
]


#slide("Overview")[
  #set list(
    marker: (
      [
        #v(-0.3em)
        #image("../img/part1/icon-park-outline--chip.svg", width: 1.3em)
      ],
    ),
    marker-align: left + horizon,
  )

  #set text(1.2em)
  #show link: set text(fill: mainColor)
  #v(2em)
  - #link(label("desc"))[Descriptor retrieval optimization]
  - #link(label("license"))[License]
]

#slide([Descriptor retrieval optimization])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == Descriptor retrieval optimization <desc>
]

#slide("Retrieving descriptors (1/4)")[
  #grid(
    columns: (45%, 55%),
    inset: 0.5em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      #set text(size: 1.05em)
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - DescAvail",
        image("../img/part3/free-DescAvail.drawio.svg", width: 110%),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (2/4)")[
  #grid(
    columns: (45%, 55%),
    inset: 0.5em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      #set text(size: 1.05em)
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
      + The current value of *DescAvail* is copied
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - Descriptor retrieval",
        image("../img/part3/free-CopyDesc.drawio.svg", width: 110%),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (3/4)")[
  #grid(
    columns: (45%, 55%),
    inset: 0.5em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      #set text(size: 1.05em)
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
      + The current value of *DescAvail* is copied
      + *CAS*: modify the *DescAvail* with the next descriptor (accessible by the next pointer)
        - *hazard pointers* are used to prevent ABA
        - If the list was empty a new Descriptor is allocated instead. Change still operated via *CAS*
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - DescAvail overwrite",
        image("../img/part3/free-CAS_DescAvail.drawio.svg", width: 109%),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (4/4)")[
  #grid(
    columns: (45%, 55%),
    inset: 0.5em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      #set text(size: 1.05em)
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
      + The current value of *DescAvail* is copied
      + *CAS*: modify the *DescAvail* with the next descriptor (accessible by the next pointer)
        - *hazard pointers* are used to prevent ABA
        - If the list was empty a new Descriptor is allocated instead. Change still operated via *CAS*
      + *Deallocating* follow the reverse procedure
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - Final result of Desc retrieval",
        image("../img/part3/free-DescAvail_Final.drawio.svg", width: 110%),
      )
      #v(50%)
    ],
  )
]

#slide([License])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == License <license>
]

#slide("License")[
  *Sources*

  The presented material is the result of the reading of the following papers and materials:
  - #link("https://dl.acm.org/doi/10.1145/996841.996848")[Scalable lock-free dynamic memory allocation], by *Maged M. Michael*
  - #link("https://dl.acm.org/doi/10.1145/378995.379232")[Hoard: a scalable memory allocator for multithreaded applications], by *Emery D. Berger, Kathryn S. McKinley, Robert D. Blumofe* and *Paul R. Wilson*
  - #link("https://web.archive.org/web/20040603090642/http://www.dent.med.uni-muenchen.de/~wmglo/malloc-slides.html")[Dynamic memory allocator implementations in Linux system libraries], by *Wolfram Gloger* - archived in the WayBackMachine

  *Images*

  The results' graphs were taken from #link("https://dl.acm.org/doi/10.1145/996841.996848")[Scalable lock-free dynamic memory allocation] paper. The icons are from:
  - #link("https://github.com/Templarian/MaterialDesign")[*Pictogrammers - Material Design Icons*], licensed under #link("https://github.com/Templarian/MaterialDesign/blob/master/LICENSE")[Apache 2.0]
  - #link("https://github.com/bytedance/IconPark")[*bytedance - IconPark*], licensed under #link("https://github.com/bytedance/IconPark/blob/master/LICENSE")[Apache 2.0]

  *License*

  This presentation, created for *educational purposes*, explained the various topics, but rights of the original material goes to their respective owners.

  Where applicable, the materials contained in this presentation are released under the #link("https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode.txt")[CC BY-NC-SA] license.
]
