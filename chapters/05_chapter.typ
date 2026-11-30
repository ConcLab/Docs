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
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left + horizon
    } else {
      center + horizon
    },
    [
      - #link(label("desc"))[Descriptor retrieval optimization]
      - #link(label("hoard"))[Hoard]
      - #link(label("license"))[License]
    ],
    [
      #v(50%)
      #image("../img/mdi--format-list-bulleted-square.svg", width: 40%)
      #v(50%)
    ],
  )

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

#slide("Structures (1/5)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.04em)
      - Structure similar to the *new* allocator:
        - *Superblocks* grouped into *Processor Heaps*
        - Each divided into *blocks*, *LIFO* ordered
        - *Superblocks* are assigned to *Size classes*
      - *Superblocks* are *never freed*
        - *New* allocator returns the memory, except for descriptors
        - *Hoard* never actually free
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard structures - Heap division",
        image("../img/part5/Hoard_Block.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Structures (2/5)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.04em)
      - Structure similar to the *new* allocator:
        - *Superblocks* grouped into *Processor Heaps*
        - Each divided into *blocks*, *LIFO* ordered
        - *Superblocks* are assigned to *Size classes*
      - *Superblocks* are *never freed*
        - *New* allocator returns the memory, except for descriptors
        - *Hoard* never actually free
      - *Superblocks* are always of the same size (S)
        - A multiple of the system page size
    ],
    [
      #v(50%)
      #hint(
        [
          #align(center)[
            *Note on system page size* \
            Memory is divided in various sections, the *pages*, to easily find required information
          ]

        ],
        txtSize: 1em,
      )
      #v(50%)
    ],
  )
]

#slide("Structures (3/5)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.04em)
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
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard structures - Global Heap",
        image("../img/part5/Hoard_Global_Heap.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Structures (4/5)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.04em)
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
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard structures - Process Heap metrics",
        image("../img/part5/Hoard_Final_Structures.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Structures (5/5)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.04em)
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
      #v(50%)
      #figure(
        caption: "Hoard structures - Superblock metrics",
        image("../img/part5/Hoard_Structure_u_superblocks.drawio.svg", width: 110%),
      )
      #v(50%)
    ],
  )
]

#slide("Allocation (1/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #v(50%)
    ],
    [
      - If *size > superblock_size/2*
        - Allocate from *free Heap* directly
    ],
  )
]

#slide("Allocation (2/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Hashing thread_id",
        image("../img/part5/Hoard_Thread_Id.drawio.svg"),
      )
      #v(50%)
    ],
    [
      - If *size > superblock_size/2*
        - Allocate from *free Heap* directly
      - Otherwise:
        + Get the *processor_heap_index* (hash *thread_id*)
    ],
  )
]

#slide("Allocation (3/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Acquiring lock",
        image("../img/part5/Hoard_Acquire_Lock.drawio.svg"),
      )
      #v(50%)
    ],
    [
      - If *size > superblock_size/2*
        - Allocate from *free Heap* directly
      - Otherwise:
        + Get the *processor_heap_index* (hash *thread_id*)
        + Acquire lock of *processor_heap_index*
    ],
  )
]

#slide("Allocation (4/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Transfering a superblock",
        image("../img/part5/Hoard_New_Superblock.drawio.svg"),
      )
      #v(50%)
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
    ],
  )
]

#slide("Allocation (5/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Block allocation",
        image("../img/part5/Hoard_Alloc.drawio.svg"),
      )
      #v(50%)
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
    ],
  )
]

#slide("Allocation (6/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Releasing lock",
        image("../img/part5/Hoard_Unlock.drawio.svg"),
      )
      #v(50%)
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
    ],
  )
]

#slide("Allocation (7/7)")[
  #grid(
    columns: (55%, 45%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard allocation - Pointer structure",
        image("../img/part5/Hoard_Pointer.drawio.svg"),
      )
      #v(50%)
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
          - A section reserved for superblock pointer
    ],
  )
]

#slide("Free (1/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
      - If *size > superblock_size/2*
        - Return to the free Heap
    ],
    [
      #v(50%)
      #v(50%)
    ],
  )
]

#slide("Free (2/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
      - If *size > superblock_size/2*
        - Return to the free Heap
      - Otherwise:
        + *Recover* the *superblock*
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard free - Recovering superblock",
        image("../img/part5/Hoard_free_superblock.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Free (3/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
      - If *size > superblock_size/2*
        - Return to the free Heap
      - Otherwise:
        + *Recover* the *superblock*
        + *Acquire* lock of *processor_heap_index*
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard free - Acquiring lock",
        image("../img/part5/Hoard_free_lock_processor_heap.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Free (4/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
      - If *size > superblock_size/2*
        - Return to the free Heap
      - Otherwise:
        + *Recover* the *superblock*
        + *Acquire* lock of *processor_heap_index*
        + *Deallocate* block
          - *Update* u#sub("i") -= block_size
          - *Update* u of the superblock
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard free - Deallocation",
        image("../img/part5/Hoard_free_update_u.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Free (5/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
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
    ],
    [
      #v(50%)
      #figure(
        caption: "Hoard free - Move to global Heap check",
        image("../img/part5/Hoard_free_no_move.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Free (6/6)")[
  #grid(
    columns: (40%, 60%),
    align: (x, y) => if (x == 0) {
      left
    } else {
      center + horizon
    },
    [
      #set text(size: 1.1em)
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
      #v(50%)
      #figure(
        caption: "Hoard free - Releasing lock",
        image("../img/part5/Hoard_free_unlock.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Problems")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => if (x == 1) {
      left
    } else {
      center + horizon
    },
    [
      #v(50%)
      #figure(
        caption: "Hoard structures - Global Heap",
        image("../img/part5/Hoard_Global_Heap.drawio.svg"),
      )
      #v(50%)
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

  Where applicable, the materials contained in this presentation are released under the #link("https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode.txt")[CC BY-NC-SA 4.0] license.
]
