#import "../common/commonSlide.typ": hint, slide

#slide([Freeing blocks])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == How to free a block? <free>
]

#slide("Freeing a block (1/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + horizon
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Pointer structure",
        image("../img/part3/free-Pointer_struct.drawio.svg", width: 60%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      - *Heap* is *not unlimited*
        - *Blocks* need to be *freed*
      - *Free* function takes pointer of allocated block, returning it to its superblock
      - Every block has *hidden section of 8 bytes*:
        - Has the address of the *descriptor* of its *superblock*
        - Malloc return an *address incremented by 8 bytes*
    ],
  )
]

#slide("Freeing a block (2/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Descriptor recovery",
        image("../img/part3/free-descriptor_recovered.drawio.svg", width: 56%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
    ],
  )
]

#slide("Freeing a block (3/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Anchor copy",
        image("../img/part3/free-Anchor_recovered.drawio.svg", width: 117%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
    ],
  )
]

#slide("Freeing a block (4/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - current block index retrieval",
        image("../img/part3/free-Avail_mod.drawio.svg", width: 118%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
    ],
  )
]

#slide("Freeing a block (5/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Current state retrieval",
        image("../img/part3/free-State_check.drawio.svg", width: 118%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
      + *State* checked:
        - *Full* reverts to *Partial*
        - *Partial*, check if *Empty* // If non-assigned blocks = maxcount -1 (-1 is the current block being freed)
    ],
  )
]

#slide("Freeing a block (6/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Count incrementation",
        image("../img/part3/free-Increment_avail.drawio.svg", width: 118%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
      + *State* checked:
        - *Full* reverts to *Partial*
        - *Partial*, check if *Empty* // If non-assigned blocks = maxcount -1 (-1 is the current block being freed)
      + Superblock still *Partial* $arrow.r$ *number_free_blocks* (*count*) incremented by one
    ],
  )
]

#slide("Freeing a block (7/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Anchor overwrite",
        image("../img/part3/free-CAS_Anchor.drawio.svg", width: 115.5%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
      + *State* checked:
        - *Full* reverts to *Partial*
        - *Partial*, check if *Empty* // If non-assigned blocks = maxcount -1 (-1 is the current block being freed)
      + Superblock still *Partial* $arrow.r$ *number_free_blocks* (*count*) incremented by one
      + *CAS*: write the new Anchor
        - If *not successful*, repeat from point 2
    ],
  )
]

#slide("Freeing a block (8/9)")[
  #grid(
    columns: (54%, 46%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Empty Superblock check",
        image("../img/part3/free-CAS_Empty.drawio.svg", width: 112%),
      )
    ],
    [
      #set text(size: 1.011em)
      #v(-1em)
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
      + *State* checked:
        - *Full* reverts to *Partial*
        - *Partial*, check if *Empty* // If non-assigned blocks = maxcount -1 (-1 is the current block being freed)
      + Superblock still *Partial* $arrow.r$ *number_free_blocks* (*count*) incremented by one
      + *CAS*: write the new Anchor
        - If *not successful*, repeat from point 2
      + *Check* new status:
        - *Empty* $arrow.r$ check *Partial* of the heap processor:
          - *CAS*: set to *null* and queue the descriptor
    ],
  )
]

#slide("Freeing a block (9/9)")[
  #grid(
    columns: (54%, 46%),
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #figure(
        caption: "Free algorithm - Full Superblock check",
        image("../img/part3/free-CAS_Full.drawio.svg", width: 108%),
      )
    ],
    [
      #set enum(start: 4)
      + *State* checked:
        - *Full* reverts to *Partial*
        - *Partial*, check if *Empty* // If non-assigned blocks = maxcount -1 (-1 is the current block being freed)
      + Superblock still *Partial* $arrow.r$ *number_free_blocks* (*count*) incremented by one
      + *CAS*: write the new Anchor
        - If *not successful*, repeat from point 2
      + *Check* new status:
        - *Empty* $arrow.r$ check *Partial* of the heap processor:
          - *CAS*: set to *null* and queue the descriptor
        - *Full* became *Partial*
          - *CAS*: Put superblock as *Partial* in the *Processor Heap*. Put previous one in *Partial list*
    ],
  )
]

#slide("A small note regarding freed superblocks (1/2)")[
  #grid(
    columns: (35%, 65%),
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      - If superblock *Empty* after block is freed, *CAS* of *Partial* field of the Processor Heap may *fail*
        - When block was allocated, superblock in *Partial* slot of the Processor Heap...
        - ...Later moved to *Partial list*...
        - ...Therefore, Partial list may have *Empty* superblocks
    ],
    [
      #v(50%)
      #figure(
        caption: "Partial list problem - Example",
        image("../img/part3/free-free_empty.drawio.svg", width: 95%),
      )
      #v(50%)
    ],
  )
]

#slide("A small note regarding freed superblocks (2/2)")[
  #grid(
    columns: (35%, 65%),
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      - If superblock *Empty* after block is freed, *CAS* of *Partial* field of the Processor Heap may *fail*
        - When block was allocated, superblock in *Partial* slot of the Processor Heap...
        - ...Later moved to *Partial list*...
        - ...Therefore, Partial list may have *Empty* superblocks
      - When the *CAS* fails, whole list scanned to remove empty descriptors
        - Max *half of list* is is *Empty superblocks*: function dequeuing until it finds empty descriptors
        - Allow the system to be *lock-free*
    ],
    [
      #v(50%)
      #figure(
        caption: "Partial list problem - Solution",
        image("../img/part3/free-free_empty_cleaned.drawio.svg", width: 91.3%),
      )
      #v(50%)
    ],
  )
]
