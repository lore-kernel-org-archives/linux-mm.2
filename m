Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F52F606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ia5mW5
Received: by kanga.kvack.org (Postfix)
	id 8D9336B05B4; Sun, 29 Nov 2026 05:07:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 889D86B05B5; Sun, 29 Nov 2026 05:07:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 778CC6B05B6; Sun, 29 Nov 2026 05:07:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1C0A46B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:07:02 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8334E1605B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:01 +0000 (UTC)
X-FDA: 85487728242.15.160594C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id B68E4A000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:06:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J+ia5mW5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946819;
	b=AwhajPu001L5mGeu0AE+bT67l/ATIai1liLrJFJILKbx3rYOmc87LkQC0Tlzvfpd3uxSGi
	k0kJErT7kkVJBcdeXifRvzWGgmirwFQBmFkkDNg6SlOtSnoiCagnS4m6v8LemRikHNhp6p
	MbGlC4IIVMSssNgepBaOBsMeF63nrls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=tWc/ojtw/lqba+p1HFkB5nw0PVFE3YMbyhy8tBarzpc=;
	b=sw2u2uSnLOzEDXmbZRIbzlocZCH8u55RWrj83qaZgasyrqRwd+fqZ4wvzV0E7U94GX8SZg
	3XBgpBf7RzTGMFG34WNJKOuZjmKfetjs88YbDABSM5f37G/TiQleQp1HpkPXiuSXqVeZv3
	jdz2VH3jJL9CmqY1NkBM5kkFGoYFtNs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J+ia5mW5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DB5C61137;
	Sun, 29 Nov 2026 10:06:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690F11F00899;
	Sun, 29 Nov 2026 10:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946818;
	bh=tWc/ojtw/lqba+p1HFkB5nw0PVFE3YMbyhy8tBarzpc=;
	h=From:Subject:Date:To:Cc;
	b=J+ia5mW5otAU7MyPzod8/bA5dsLr5kr8wByQpFjIfLb2268Yo+FhqRv5a3RlkMukL
	 zC38WNh+daOhPhTmBotadGioCH2Chry0ySzZknhVZSSdZHNkHqp0htTHLxr6pLiuz1
	 zo7DwyQ9Zb96DFyGyHH/5A8fWSWyUdXDzfDE3mqcYQl0ckXYriyPhwvvzSCySSAeFx
	 GX3w/ae3qqcE2YC7SSGSz3VP21v3jQsA2Ar8FIcn9ATI8yzKPy8nHi5YZ50t+XHWqa
	 uFUVOlQc5m9t+hUnzBhXtPAS+eih0G2zlhVHuG3vqAsJUjgQc+IOjXpk2KjNSRUOPd
	 VQL3Fa6fSqA6g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 00/32] mm: various (urgent?) fixes, part 3
Date: Sun, 29 Nov 2026 11:06:31 +0100
Message-Id: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4asM/9pAJqUKuYqIpMm0nS5UMioF8
 e6l7fLxwTtgUlUMkQ5U2dV0nhCJG0J+pukhTgsiIfjQMrN3d32LjXmuMl5c5znlcC1t6QIawlL
 l54jUD/+27faSvH4fOM8PETI3DnAAAAA=
X-Change-ID: 20261110-fixes_core_3-701ac25d6d72
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 Oleg Nesterov <oleg@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5601; i=david@kernel.org;
 h=from:subject:message-id; bh=RkWNuf9kjvb3RhG8rxHT33CNZ/Egi2UyQmrt5tqJe70=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2rPSJocO+dmy22Vq5GFH5nfZh/LjnziMym4TaGpU
 3olV6dFRwkLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABP5HMzI0DdJTyJr2wGW6CN1
 X39cMhc1SHvz/t7S0kOVL1REs1uF1jJ8j58Ze/vg4t8TpNY2n9sxVfsR54YTmpa6a1m1HISVNk1
 kAQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: hruaczbshgceu49zygydybxb97waoddr
X-Rspamd-Queue-Id: B68E4A000C
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946819-65128
X-HE-Meta: U2FsdGVkX1/kUzSTseecFzuEDjWG5BfOC4490MTqPV4bmAPtBKQASkxJNzORJ85I9bsmCsmI9ZyR9WhKv32la6carI77dc4Ib7z4rvWf9vFTPU9nh0eqYcZak2C2AkhDCltAHJXHYOAAUw8kgffJ2QaiF3heledfa59Tb7Q1pA+z48wm8eInuYRBkKZ2MtTBO+t7JQxlAGq+tjkuumhGq8siarmLdJKNnnUOAU8PX6aGzlBi4yIJNSlW26rXBE/0oPY64VNdnkHhUm9nnseq4oT/U2TA/BBtIKCxAe3GVDGeqoIKXdZWAUJIrsGfMqhBTF4ps4lIHlWSyH9o1ygNDDy4IsWceRyZ5bOETZaZsTj48Jcf/4xbxN+LV/pTtsoZj1otU9tzJFQpH8eqsc9TPYvwqebzqdgufpV0V3p5QJzmupf2zxNIVDZ1lmq+Srw8bBWfz++ZqlcOczw0nmBTIH4qlsS4t1W50t1wXmegZBzPd1dTAzIP3ZVTwOz7TKw/Xe/WL0bcqp0A7Gjpt51tTOUbDFip2yBx7pbVMDc+pnSUPfGdz78Sm4NJeL3NPi9svGK+Dzx7LKSWxXsCr2AiSLymaav14WRH4kYt0iXOSFz4UKLtVep8PRbKHBovU1N9msw/gxxivMfbACv7q66HwlxtXxrZgg73wTQ55S58zr2wbztaT6ZJvy6+re3uWrXKsuxzhYcRovNGecFGD67WxI8aV00fpreQ0/Ixc0dePVxWMuAyfhYJcxc4GA1HTIf91vdyGLtP2ZKdT54X5WmFZzFt8u5Z9l0VUH/Zy8fp/tT4d3qFtTdZQqdrvwe9LWikLB/ud4il5eJ3yCbKm5kIb5vZQ1XaF7SAhnzJUGaNKVRj7fXa1B24QJc+Rg+NniT6iI4Q9mxhFfzzNQrnAYXlxw5Iixc8Ozs6QyuZUAEmtsxG2RYGbR+cOZx3JgD5SaCLTDSqB19vfacuDXb6SBF
 BFYpS5l4
 xo+ZCUc6xV0EQF4Ep4bH0U00oIEBpwfmriT8bmLvkSBu6eU5SCBfnC2D8wlNUejybh95YACrlY+hHDCbyPD0X8RO8ZOWQIK3vpDiSxuBwDnLJGCwNqu5Mhp7/usnt5r3fmzKN6cDWwGNNb0bgJl3NRFhCJK2ChgdhuslSpQuoHhqFOFTaSNHncIVYi/JIgQCnn7tO1PTZtVrKv+ZDe7Wbl3W9jifscZMEaFSVvkKgCgoVSPCUqKARoksTEfpSWpyw8a5Z6F5z8Gf7+zxs/uslkmVC6gMhFdcQml04yAbWK3WmZtTUUzs/f0iQMHOGd5ob+zMyj4ZJFGNSBVFP6wzqfAUZD+4FT45JC0rIIvUxnlqk5asM/z8hWz6Zpl7PtMc9vqFr1Tby+JRAWjBrrfFiUx2a67YH+GpN/5nANP7J0o0nzgr/jpJSZW5xrU9UX1TBEcuIzMHfwf9Nwnqjd4BNUzRoDYPTqwN+xhTglz4jAFoxml9haXvrBrCOV/RqqUh2wPQSprqcNnFE3/c9fKhAgk2h8ujfJCS+7rVpo2aGFxcOSyDzFJaciFgVSESDC96zqa8Fk6uo9ON+mkI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this is actually part 3. I didn't indicate part 2 properly, and it
caused confusion for people monitoring these fixes :)

So, here is another set of fixes for core MM that I will pick up once
reviewed. This time it's mostly shmem, khugepaged and some nasty, nasty
KSM things.

Mostly AI-reported fixes, with some fixes found while redoing some of
them properly.

1 fix has high urgency, 12 have medium urgency and 19 have low urgency.

The last patch is not a fix; for a while I thought it would be one. It's
all confusing. But it's a reasonable locking consistency change in
migration code.

The really critical ones IMHO are:

- "mm/khugepaged: check the VMA before walking page tables when
   collapsing" (high)
- "mm/ksm: copy KSM folios at swap-in without VM_MERGEABLE" (medium)
- "mm/ksm: don't convert a shared anon folio into a KSM folio" (medium)
- "mm/memory: don't clear a PUD leaf as bad in a zap" (medium)
- "mm/migrate_device: don't collect KSM folios" (medium)

I might pick these early to send them to Linus before the merge window.
OTOH, the merge window is just around the corner ... and the KSM things
require systems with KSM enabled.

Most fixes are fairly simple, but I consider the following more involved
and would appreciate some extra careful eyes:

- "mm/ksm: don't convert a shared anon folio into a KSM folio"
- "mm: taint device sections before setting subsections valid"
- "mm/khugepaged: check for uffd outside the i_pages lock"

And I am not 100% sure about the following uffd one. It closes a hole
where UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE behave differently
than page faults while a hole is punched. But I don't see a more elegant
solution than just letting these ioctls fail with -EAGAIN, and I am not
sure about the real impact of the bug and the change:

- "mm/shmem: reject userfaultfd fills during hole punch"

This is based on mm-core/for-next. I did a bunch of testing (selftests,
some targeted reproducers/tests), but more testing will be highly
appreciated.

Again, thanks to everyone helping out with moving the flood of fixes
forward :)

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (10):
      mm/khugepaged: flush file after unlocking folios in collapse_file()
      mm/khugepaged: store new folio before adding it to LRU
      mm/khugepaged: check PMD support with the folios locked
      mm/memory: drop the swap device ref before do_wp_page()
      mm/migrate_device: don't collect secretmem pages
      mm/mempolicy: check access under exec_update_lock
      mm/mempolicy: reject an empty set of allowed nodes
      mm/ksm: look up the folio again in cmp_and_merge_page()
      mm/ksm: copy KSM folios at swap-in without VM_MERGEABLE
      mm/migrate_device: don't collect KSM folios

David Hildenbrand (Arm) (22):
      mm/shmem: count only the swapped pages in the requested range
      mm/shmem: don't skip parts of a split swap entry when punching holes
      mm/shmem: reject userfaultfd fills during hole punch
      mm/shmem: fix commit limit bypass with very large shmem sizes
      mm/shmem: don't pin inodes with eviction held off in the huge shrinker
      mm/shmem: seal the size of SysV and shared anon files
      mm/khugepaged: check the VMA before walking page tables when collapsing
      mm/khugepaged: check for uffd outside the i_pages lock
      mm/khugepaged: don't wait for userfaultfd
      mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
      mm/huge_memory: split huge zero PMDs on unshare faults
      mm/huge_memory: don't map huge PFN entries if the arch restricts PFNs
      mm/memory: don't clear a PUD leaf as bad in a zap
      mm: consistently check MMF_UNSTABLE when populating in CoW mappings
      mm/gup: check for fatal signals in memfd_pin_folios()
      mm/migrate_device: mark folios leaving device memory dirty
      mm: taint device sections before setting subsections valid
      mm/mempolicy: don't wait for mems_allowed_seq in kmalloc_nolock()
      mm/ksm: don't convert a shared anon folio into a KSM folio
      mm/ksm: use a migration counter to detect KSM folio migration
      mm/migrate: fix KSM oddity by checking expected refcount without mappings
      mm/migrate: use consistent folio locking logic

 include/linux/mempolicy.h |   2 +-
 include/linux/mm.h        |  62 ++++++++++++--------
 include/linux/mmzone.h    |   9 +++
 include/linux/oom.h       |  48 ++++++++++++----
 include/linux/shmem_fs.h  |  11 ++++
 ipc/shm.c                 |   2 +
 mm/filemap.c              |   9 +++
 mm/gup.c                  |   5 ++
 mm/huge_memory.c          |  34 ++++++++++-
 mm/khugepaged.c           | 124 ++++++++++++++++++++++++++--------------
 mm/ksm.c                  | 143 ++++++++++++++++++++++++++++++++++++----------
 mm/memory.c               |  46 ++++++++++-----
 mm/memory_hotplug.c       |  34 +++--------
 mm/mempolicy.c            |  38 ++++++++----
 mm/migrate.c              |  73 ++++++++++++-----------
 mm/migrate_device.c       |  34 ++++++++++-
 mm/rmap.c                 |   6 +-
 mm/shmem.c                |  97 ++++++++++++++++++++++++++-----
 mm/slub.c                 |  15 +++--
 mm/sparse-vmemmap.c       |  39 +++++++++----
 mm/userfaultfd.c          |  37 ++++++++++++
 21 files changed, 635 insertions(+), 233 deletions(-)
---
base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
change-id: 20261110-fixes_core_3-701ac25d6d72

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


