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
  - #link(label("hoard"))[Hoard]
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

#slide([Hoard])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == Hoard <hoard>
]

#slide("Structures (1/x)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      - Structure similar to the *new* allocator:
        - *Superblocks* grouped into *Processor Heaps*
        - Each divided into *blocks*, *LIFO* ordered
        - *Superblocks* are assigned to *Size classes*
      - *Superblocks* are *never freed*
        - *New* allocator returns the memory, except for descriptors
        - *Hoard* never actually free
      - *Superblocks* are always of the same size (S)
        - A multiple of the system page size
      - *Global Heap*
        - Contains Partial superblocks
        - Moved when number of free blocks over a threshold
      - *Each* Processor Heap has metrics:
        - u#sub("i") $arrow.r$ used memory, allocated blocks
        - a#sub("i") $arrow.r$ used memory, total
        - u available also in every superblock
    ],
    [

    ],
  )
]

#slide("Allocation (1/y)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [

    ],
    [
      - If *size > superblock_size/2*
        - Allocate from *free Heap* directly
      - Otherwise:
        + Get the *processor_heap_index* (hash *thread_id*)
        + Acquire lock of *processor_heap_index*
        + Check for *free blocks* in the superblocks
          - If *not*, grab a *superblock from* the *global Heap*
          - *Update* u#sub("i") += grabbed_superblock.u#sub("i")
          - *Update* a#sub("i") += grabbed_superblock.a#sub("i")
        + *Mark* the block as *allocated*
          - *Update* u#sub("i") += block_size
          - *Update* u of the superblock
        + *Free* the lock
        + *Return* a *pointer* to the block
          - A section is reserved for the superblock pointer
    ],
  )
]

#slide("Free (1/z)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      - If *size > superblock_size/2*
        - Return to the free Heap
      - Otherwise:
        + *Recover* the *superblock*
        + *Acquire* lock of *processor_heap_index*
        + *Deallocate* block
          - *Update* u#sub("i") -= block_size
          - *Update* u of the superblock
        + *Check* if superblock needs to go on global Heap
          - If already there. ignore
        + *Free* the lock
    ],
    [

    ],
  )
]

#slide("Problems (1/q)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [

    ],
    [
      - *Producer-Consumer* still problematic
        - One thread allocate (producer)
        - Other threads free (consumer)
      - *Free* needs *lock* of *Processor Heap*
      - *But* also malloc *locks* the same *Processor Heap*
      - The *new* allocator does *not* use *locks*
        - Works on the descriptor, not on the Processor Heap
        - More concurrent that Hoard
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
