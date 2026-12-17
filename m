Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AC03606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XOWN2eA9
Received: by kanga.kvack.org (Postfix)
	id 6ECB66B05B6; Thu, 17 Dec 2026 02:04:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69C8F6B05C1; Thu, 17 Dec 2026 02:04:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B36C6B05C2; Thu, 17 Dec 2026 02:04:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3A3156B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:04:24 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B681E120203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:04:23 +0000 (UTC)
X-FDA: 85552586406.16.BFCAAE7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id D39894000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:04:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XOWN2eA9;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491062;
	b=agatPDTIZcaIHTfiGsUfbFvMX2N3Nt6UI8Qi5FtSLRR9sUdjt4fqyVDxSD/zkzaGk8xmcj
	KJq8Z+XovlXxS5PgWcng8LbE+C5+Kc/nn+x4XUIu2ocjZ3v0+hqRpLXdPGKiEjAcw5DOBV
	BCOD3H8NmbU1pKckPCOa/wI1NajRm/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491062;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6CIgk9pq9e/eaXRUWbouP0h0IPxTBZQ2ZYcH+G73xkI=;
	b=Fif3Ct+DqKsTZzsq2dmyCx1E8lcVMoL8mhnw3Gp/6nEOPK2IRc4P1u+iDpWQQwI2Mhn04I
	fo/KDo9WExCky22X0kBoqFU5G3MieLRO4CA+4pr5SoEHqJ90obGh+QIHuir+jN42nnIFOn
	qYQOY1dIlYJIi97fZXgGcJmeKNPsMAg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XOWN2eA9;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5BC645E0C;
	Thu, 17 Dec 2026 07:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86731F00936;
	Thu, 17 Dec 2026 07:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797491060;
	bh=6CIgk9pq9e/eaXRUWbouP0h0IPxTBZQ2ZYcH+G73xkI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XOWN2eA9AaF/2FcCp9rOL+VmmbZCOCFI3aeEUYC2Jr8zJqDvubnNyYSYB7tKt1ioF
	 BWFSfaJAD79y7wP8pXgyAEX2xVUKGWIPvr5yRR/zmZQEmVYgrLfdXcp7pp8MUKZtIe
	 Q2ffIqiYsRj0vJrAaf62itscFUHu7znDD0n5GN9E=
Date: Wed, 16 Dec 2026 23:04:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, Joshua
 Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory
 Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran
 <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, Dan Williams
 <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport
 <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Suren Baghdasaryan
 <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, Hugh
 Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard
 <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, Michael
 Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>,
 Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, Baolin
 Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts
 <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
 <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, Michal
 Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, David Howells
 <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan
 Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, Dave Jiang
 <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, Rakie Kim
 <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, David Rientjes
 <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng
 Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: amoaabed4it7waxzhpp3nxwsj3j1imyk
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D39894000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797491061-625863
X-HE-Meta: U2FsdGVkX1+fnwMtFNDI8wJ9yB9thZtehq32ZyrlqGJazO3EttNAGoqzpNNVJyXsyn4+F9SHP8RjLy50Bj0qtoHBmd9qpK8fHb7nwWJ8J5gi1eXE2FoKNCJ4dPJzsT/hxkzyfSweEvAWB/LKYo9kUUe5/zg+V0EsbORI02xKlbaE8R6XbHy8X5e1FaUdW1b/7rZZe/2NhqIyq/73rdAvRwwiPcl4YmDKIByAqnFxowOOSvFGsjFuMEAUXb6NqxdexHBoErYrEvmji49CApTZWlKIDirGViFAH3pqrD8FmT7zBdZqY09TGg6bA/sTa/XlFI/JcW/G7vOlIP+oUWOPRisEDCAtFBtvyaDTMkAr1ewBL7v3DnAs4lhecvzO0qkYw98klgCNHzyolFenQ7w2CLUCUS9EjFbpqSbZEvQ/G0ziDIBMQOR6AU4hkIJd1yjHgzCKcXOr8mHwDVXorMAL2VpfmCGh8mCGN9c8cj9VS8iIhEswa2103qi52vw4jvvA2cJr1jU8Qq1KfxYpP2SYV7s85dREq5gVsu6hwT2dIMDpDUIisT9Ay9rP2PgHg7qs5o6AjaCCrmmNAIAcUicRbs06/JDhrVUlVZ2aRd89dwJD1EpSgLm0jGLYu88+LFfjslEObSg1IgA5igM0QEmvaBKkop0V0vwFduJdbQwTHMvr02Umfr1qRsVS1e9p1MXJzFGXTgxIS+K1rbm+ZipNl7WFZKmP5OO+MaCj8iAat2lT46jn0ueAevCoA3gM5LlFd/nHMMQCdTR7GYt/UCA4jRb6bRCzzXyeNNAQk/VZNXhVcqcpNd9zAtZrEH34Oc+hq38vjxzuIIWgIzCsB7Y7gKlRA3HemFy6+U9VOGCgpmda4jBOKlbfdQOin8StoMfoSHkqNjqD+CI6VFucPowQxxpAtluD2hIcud5B4q21DRzaZo/NKuLHX/goSfxd5FHNS/ZeBEJKR9/QU1pNwaL
 ijf3r1f3
 PIsmuRAInxB2h9N4Md2teUt+2tzwHZ8irVNHRWWnMLAPlTn956mPTcwaOmaWQtSFJhuIc4HZI4HEvtt/O4f+p/wZOTwNU4xKcuk/FcQtdluVa2c+M7KzMt6i3WLAdP4bHNuv2EiPdvkMNJ8+89g92OgBDhlGR1P8vV+TQY71Az6tp3bPXtypC4xDPSC0L/ARNF7M2JKXcGQMhssQxc8kEeOJSCmXCzDBCelP8BDvyJbWv9VxDba/jiJqOyxxJ+H6+OFo0zVy9KFPLpyrtL960dt7hndj7sqMVhqU1x3i6HU82chl3i/4Yqxz6xj5sIO63Qhs3z7INGXaJY6XN3Xkdoduh8uXjxMiO9+c/036wiFr8I3IzzZZ7cIP9SvxZE2O2NWOF5nX1NGmPDzvFCEXRulhD//ttH8r72VFrmZw0w7W/6N7EBTV+BmkLerIUQlazqlpB7KhqwE2z2WWkN17rCpB0zsnIPBxGXq+sURt4URjbsCIsUfptFuusZWH0D73z8lZ0ppHVGDKYkBotV0F4PEWeg2Jo7sT+UIC28YDknya4459s79bPiDQpNlNdiAa3LtBg/UbBkseLhFxIyJlGEP8OWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:03:00 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> here is another set of fixes for core MM that I will pick up once
> ready. Nothing really urgent, mostly just low-priority things we should
> be fixing.
> 
> Primarily fixes for AI-reported issues, with some fixes found while
> redoing some of them properly. I include 3 patches that I rather consider
> improvements than real fixes.
> 
> There are some nasty migrate_device issues, but they either need OOT
> drivers or are harder to trigger with selected devices:
> 
> - "mm/migrate_device: don't block on folio locks when splitting"
> - "mm/migrate_device: split PMD migration entries of all processes"
> 
> And some nasty GUP corner cases:
> 
> - "mm/gup: don't follow special PMDs and PUDs"
> - "mm/gup: fail memfd_pin_folios() if folios overlap"
> 
> I did a bunch of testing (selftests, some targeted reproducers/tests).
> More testing is always appreciated.

I fed the whole series to testbot.  Seven hours, oh my tokens.

Rock solid.  22 of 28 bugs were reproduced and confirmed fixed.  No
functional regressions detected, no performance regressions measured. 
And it was just brutal - check the first couple of paras of the below
report.  Please add

	Tested-by: Andrew Morton <akpm@linux-foundation.org>
	  Link: <this email>

to all 28.

As usual it found a bunch of unrelated, pre-existing bugs along the
way:

- mm/kasan/init.c: zero_p4d_populate(), zero_pud_populate() and
  kasan_populate_early_shadow() drop -ENOMEM from the level below, so
  kasan_add_zero_shadow() returns 0 and memremap_pages() proceeds with
  no shadow for part of the range.
- debugfs split_huge_pages with new_order=1 on anon THP hits
  VM_WARN_ONCE "Tried to split an unsplittable folio".
- lib/test_hmm.c: two lockdep splats, from memremap_pages() called
  under mmap_lock and devmem_lock in dmirror_allocate_chunk().
- KSM, max_page_sharing=2: a migrated two-mapping KSM folio ended up
  with three mappings.

I'll prepare, review and test patches for these, toss them onto my
bewilderingly large pile of drive-by bugfixes.



Six x86_64 kernels were built (KASAN, lockdep and CONFIG_DEBUG_VM; the
same plus race-widening instrumentation; and a non-debug performance
build), plus a pair of powerpc64le hash-MMU kernels for the one patch
whose bug only shows there.  Tests ran in 64-CPU, 32G guests with
slab_debug.  Each patch's claimed failure was attacked on the unpatched
kernel and checked again with the series.  That took 21 targeted
reproducers and 15 race tests in which the race window was widened by
delays scoped to the test's own tasks, with counters proving that both
sides met.  Nine uninstrumented race runs followed as controls.  Every
KASAN route got a fresh boot.  The guests were set up to reach each
changed path: device-private memory through test_hmm, an emulated
NVDIMM placed high in the physical address space with 1G-aligned
devdax, ACPI DIMM hot-add and eject, iommufd, udmabuf, memfd_secret,
AF_PACKET rings, KSM, UFFDIO_MOVE and uffd-wp markers, 1G hugetlb, swap
on a loop device over tmpfs under memcg pressure, and the kernel page
table dump.

With the series applied, 28 adversarial tests tried to break each fix:
opposing race orders, partial progress, teardown and bounds.  Thirteen
fault-injection runs used failslab, fail_page_alloc and staged one-shot
fault points to fail the added and changed error paths at their real
boundaries.  Each run checked the caller's recovery, not only that the
fault fired.  The mm selftests (run_vmtests.sh, including hmm-tests,
ksm, userfaultfd, hugetlb and THP) ran with and without the series. 
Thirteen performance suites (25 measurements) ran on CPU-pinned guests
with the host idle: GUP-fast and pin-fast, slow GUP of THP and 1G
devdax, blkdiscard and O_DIRECT over mapped pages, HVO, ptdump, device
migration, shmem read and splice, file THP split with reader latency,
anon fault rate, MADV_COLLAPSE, udmabuf, kpageflags, move_pages and
populate.  Each was measured over at least two boots per kernel and
five trials per boot.

Result: no defect found in any of the 28 patches.

Claimed failures reproduced without the series and gone with it:
  [1/28]  ioctl blocked 1.8-11.9 s on a folio lock; 0.4 ms with it
  [2/28]  kernel BUG in remove_migration_pte() after fork
  [3/28]  fault folio split (instrumented); uninstrumented not seen
  [4/28]  unaligned range accepted; -EINVAL with it
  [5/28]  ksm_zero_pages leaked 1024
  [6/28]  stale page flags on device page reuse
  [7/28]  KASAN use-after-free in walk_pgd_range(), then a GPF
  [8/28]  UFFDIO_MOVE moved a KSM zero page; -EBUSY with it
  [9/28]  migrated KSM folio merged into another
  [10/28] GUP followed a special PMD/PUD, refcounts corrupted
  [11/28] vmsplice of memfd_secret pages: 5073 of 14553 succeeded;
          all rejected with it (the oops itself was not reproduced)
  [13/28] populate kept going after SIGKILL: 50005 -EINTR vs 1
  [14/28] khugepaged collapsed memory in a reaped mm
  [16/28] 256 pages of data lost past old EOF in a racing file split
  [17/28] snapshot_page() copied a third page
  [19/28] [20/28] splice and read returned zeros for a filled hole
  [21/28] guard marker dropped
  [23/28] poweroff hung behind offlining; aborted cleanly with it
  [24/28] GPF, KASAN null-ptr-deref in the PUD fault path
  [25/28] page table walk race (instrumented)
  [26/28] mmap_lock write wait not killable
  [27/28] move_pages() of 2^31 pages returned -2147483648; -E2BIG
  [28/28] KASAN slab-use-after-free in cgwb_debug_stats_show()

Not reproduced without the series (tested with it, no problem):
  [12/28] overlap is unreachable through udmabuf (inode lock); the
          iommufd route gave -EBUSY with the series
  [15/28] 120 s UFFDIO_MOVE on powerpc64le hash MMU, 88k moves, clean
          on both
  [18/28] no deadlock in 165 s on either kernel
  [22/28] needs a folio of 4G or more; a hugetlb control passed

Performance: no change beyond noise (within about 3%) in 24 of the 25
measurements.  GUP-fast over a packet ring, whose folios have no
mapping and so hit the check added by [11/28], took about 405 us per
512 pages with the series against 190 or 370 us without (bimodal
without it, cause unknown).  mm selftests: identical results with and
without the series.


