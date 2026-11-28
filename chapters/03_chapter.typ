#import "../common/commonSlide.typ": hint, slide

#slide([Freeing blocks])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == How to free a block? <free>
]

#slide("Freeing a block (1/9)")[
  #grid(
    columns: (50%, 50%),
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
        image("../img/part3/free-Pointer_struct.drawio.svg"),
      )
    ],
    [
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
    columns: (50%, 50%),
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
        image("../img/part3/free-descriptor_recovered.drawio.svg"),
      )
    ],
    [
      + *Descriptor* of the superblock recovered
    ],
  )
]

#slide("Freeing a block (3/9)")[
  #grid(
    columns: (50%, 50%),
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
        image("../img/part3/free-Anchor_recovered.drawio.svg"),
      )
    ],
    [
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
    ],
  )
]

#slide("Freeing a block (4/9)")[
  #grid(
    columns: (50%, 50%),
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
        image("../img/part3/free-Avail_mod.drawio.svg"),
      )
    ],
    [
      + *Descriptor* of the superblock recovered
      + *Anchor* copied
      + *First_available_block* (*avail*) set with current block index
        - Previous value stored in *freed block*
    ],
  )
]

#slide("Freeing a block (5/9)")[
  #grid(
    columns: (50%, 50%),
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
        image("../img/part3/free-State_check.drawio.svg"),
      )
    ],
    [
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
    columns: (50%, 50%),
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
        image("../img/part3/free-Increment_avail.drawio.svg"),
      )
    ],
    [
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
    columns: (50%, 50%),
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
        image("../img/part3/free-CAS_Anchor.drawio.svg"),
      )
    ],
    [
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
    columns: (50%, 50%),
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
        image("../img/part3/free-CAS_Empty.drawio.svg"),
      )
    ],
    [
      #v(-0.5em)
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
    columns: (50%, 50%),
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
        image("../img/part3/free-CAS_Full.drawio.svg"),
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
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #v(50%)
      #figure(
        caption: "Partial list problem - Example",
        image("../img/part3/free-free_empty.drawio.svg"),
      )
      #v(50%)
    ],
    [
      - If superblock *Empty* after block is freed, *CAS* of *Partial* field of the Processor Heap may *fail*
        - When block was allocated, superblock in *Partial* slot of the Processor Heap...
        - ...Later moved to *Partial list*...
        - ...Therefore, Partial list may have *Empty* superblocks
    ],
  )
]

#slide("A small note regarding freed superblocks (2/2)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 1) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #v(50%)
      #figure(
        caption: "Partial list problem - Solution",
        image("../img/part3/free-free_empty_cleaned.drawio.svg", width: 90%),
      )
      #v(50%)
    ],
    [
      - If superblock *Empty* after block is freed, *CAS* of *Partial* field of the Processor Heap may *fail*
        - When block was allocated, superblock in *Partial* slot of the Processor Heap...
        - ...Later moved to *Partial list*...
        - ...Therefore, Partial list may have *Empty* superblocks
      - When the *CAS* fails, whole list scanned to remove empty descriptors
        - Max *half of list* is is *Empty superblocks*: function dequeuing until it finds empty descriptors
        - Allow the system to be *lock-free*
    ],
  )
]


#slide("Retrieving descriptors (1/4)")[
  #grid(
    columns: (50%, 50%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - DescAvail",
        image("../img/part3/free-DescAvail.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (2/4)")[
  #grid(
    columns: (50%, 50%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
      - A pointer called *DescAvail* keeps the start of a *LIFO linked list*
        - The list contains superblocks descriptor that may have a superblock associated to it or not
      + The current value of *DescAvail* is copied
    ],
    [
      #v(50%)
      #figure(
        caption: "Retrieving descriptors - Descriptor retrieval",
        image("../img/part3/free-CopyDesc.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (3/4)")[
  #grid(
    columns: (50%, 50%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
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
        image("../img/part3/free-CAS_DescAvail.drawio.svg"),
      )
      #v(50%)
    ],
  )
]

#slide("Retrieving descriptors (4/4)")[
  #grid(
    columns: (50%, 50%),
    inset: 1em,
    align: (x, y) => {
      if (x == 1) {
        center + horizon
      } else {
        left + top
      }
    },
    [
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
        image("../img/part3/free-DescAvail_Final.drawio.svg"),
      )
      #v(50%)
    ],
  )
]
