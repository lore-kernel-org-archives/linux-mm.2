Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9742606A68C
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 23:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2O7zxUG2
Received: by kanga.kvack.org (Postfix)
	id 564A66B00EF; Tue, 29 Dec 2026 18:34:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5155D6B05B0; Tue, 29 Dec 2026 18:34:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42AE86B05B1; Tue, 29 Dec 2026 18:34:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1A3E66B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:34:15 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 89BF6160A2B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:34:14 +0000 (UTC)
X-FDA: 85598626428.22.3810D49
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id AFD4B40007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:34:12 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=2O7zxUG2;
	spf=pass (imf07.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798587253;
	b=MCYpXyiOH+eWWmvrxWAxzI+oSq+n7OGdkrZHXGJbpPjcgvOxfTIZN/rViM9L2e6MjpaUwy
	Pz87wT2yoF7G9nwv6oIaITfqDrXaL9wn2v0NX3CucSyGq3NgnX2n/uxvCwvNpSQQSeNE3f
	CvwqElZWHMNgwVhXF3BKbUb903Q9F3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798587253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zTUNhK6SaYbMnkD7nF5+WhGxK3hJrnb2yE/j8Q8H9KY=;
	b=gBxNHjL/l4HI+YK8Kqw1eEQL35BF0X1z6gyTeC/RN5WADz2p839iNKEbf0VZ8oMEuJplrz
	aFQ6V8lHsuW51JPBfQrKjn3RVBdqXYxVEw8Kaf4bkXi4bq2hG2r68mtA4gtxWfJiLxbCT6
	V7VvCHFSIkXyX/rHE2LG/tv1F6YZFDo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=2O7zxUG2;
	spf=pass (imf07.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0E5E438EC;
	Tue, 29 Dec 2026 23:34:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65DEA1F000D9;
	Tue, 29 Dec 2026 23:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798587251;
	bh=zTUNhK6SaYbMnkD7nF5+WhGxK3hJrnb2yE/j8Q8H9KY=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=2O7zxUG2RznZinVd6lkaNZpBNp11NnirQbmvXKlc/WSw7lFRtebQWYY/c+FOhxPwj
	 zixH2PL8kuc9xHYlEmM+VwURAU49QnR61Zj7v2PSE7B29hUy/bG4l86KCBM6bVgG7p
	 nLZMqo7bqO+8lC9kOTSiQaj8hNlljHzBjvqjpRFU=
Date: Tue, 29 Dec 2026 15:34:10 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>, "Matthew Wilcox (Oracle)"
 <willy@infradead.org>, Jan Kara <jack@suse.cz>, Vishal Moola
 <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>, Roman Gushchin
 <roman.gushchin@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
In-Reply-To: <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
	<20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AFD4B40007
X-Rspam-User:
X-Stat-Signature: gupgj99spmuk6jutw7tesa5q41y6bypq
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798587252-591111
X-HE-Meta: U2FsdGVkX18wgNKxfD/Y6V8ZYEJPMPqluGQrXo5kn2o2cN9UlHIMveolAyPyB09UE3sx0n+FL4LuGz59b4WJLaTvLl9QLMw8a5PmE5gAugJL7NiZRFH/nGPkm6Kte6tM5As2itCCaJz9xkWEsHvC92xPvuoOyspcUa49TyP43PXGldtj4HBgXpeWeH/Ca9HrRWpwMmrsxKvGCkusDwZAhXHhA/XlsFoZNKTjatmmqQ0G5/BzWkENhm6yqxNY7TJtfD/x7W2gRkdZGM7i/q45i1i/n548Lw3l+iGrhOhuZJILR7+IDdVz24wLNtZKm2PnZfH7DQh2RMWAjHtaM3lwMHsdXWyb258EvqD6gfPbdibzZ2C4VsOQTAF7SWG9EC9Uv/m16k66UIofbE03npw9uWZPQ7BWYR7sJaPiFaQfhSUM+oerE+RhsGS7KtKQCW1dvJGhK3AX4hn4YnfDoW/KCtlP3/OPCFZW4TrARDPLIsgG+Mj9SlTpnvPvR6fOyWjzrY8G6SSANMRhDKTm97nlZ5fBW6GG3h+WYzFPfsSjV7V7usCCMWpGuG+sZkhIqZKmt0cpyAFPtxef/eszom2Atj4nDhrutlso01lIvVdmFE9+sQeGnlYWEVUbDv1el2zqAW/9rqPdxnpr4gYMavSaK19DAhfuVXvGhQwd7uCQYKo/cURnF3xZaE2QDlzQ1NayqmC5zZtxpVNBnEtnDdOqVRRjtfijRfgekVGazXBjikdraQs5SNDJRYnJ3lXfF+gXaJ4eUZ2TI9Hb+W44nWWiUgq47QDSgFBWkbVLW7jiN6NbdngZEWFdo1C5SsoV5MClmEbpR0kWdMfxIc9yZPFvmoNexTaF33WrWTt/DYdcpRxCGaPQL0PLqCOm3zpznqtBCBzOcBxxGqWVJE/TMINoL2YZKVUcwYEeDVmXeJwTZs69TWzXOxNRffGSq4WV6LOQccVphF+cbLM5i+dntgN
 p6dFh+6l
 0L3RDFvmJIkpZ/dzwlbuGWfcGDbo+QhZI8nEg338VkbjjrBVmtQK1vGr/xPtfXWRVRcz4Tks9ZfyYdUEJim9toKQcUDEgQC1D61SguAvp3PocDnKvk6SQHPGhpDdWVTxGNm7yQ1a2WfE1lutnfwu4r9kEk/W1MBa6kCD1GThWyTTQ9wDWXz/vTOwbpSkRHehAdiFQluAHFe7NkOw9Cayfp1xkCgk4tFMooaDaqyTjTRAq5GgM8xFQymERyH7p61H5o0197AkXGD8amHRt8SyHucuPRXtbmdnts36Ltc33dmcHpIthNSfQlArpagolgIjxVyuk1XC6EGVEsNR7cNxuPbS/UkpQk/4Gp66NN3hCkZwYtzKXjNlF+KfFEODeYfkKtA816LW/XqOgyDXC8ftjXqcjQvohhcLz30sksSLUfThAVwO2OThvAfO7lc6xSKzxe+1M/VlcgvC8pABOHxSSSCOGtAGOT0QlTC/A+8OnHSVkSrxk4mswxF3V32sX4otLLW3dMctm3/BXatKTWmG4HLmpTgWYjSEZzw8evglWDGK+qVC9yOq2SDtVg72yyeI5fqpZG6B1yZgPMXQJC+nPDVf518qnUp6jg4R8I+nCBHmnC4ZYKsKyJcrs8uxSSGLpwzYeTnZSrdmKJLk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(a little fyi status update)

On Sun, 27 Dec 2026 22:46:53 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> We should be very careful with changes to readahead.  It's total
> whack-a-mole - improve one thing and another thing worsens.  

And boy I agree with myself now!  I've done ~7 rounds on this and every
damn thing I tried ended up regressing some other case during testing.

Qiliang, am I correct in believing that we've never adequately handled
this access pattern?  That there's no known previous kernel which did
this well?

Here's what I presently have.  It's the only fix I can thus-far find
which doesn't regress something else.  I don't like that it messes
around with pte-walking to infer access direction.  This is new to
readahead.  swap_readahead kinda does this, but it's constrained and is
more justified with swap.

I'm presently trying to find an adequate solution which avoids adding a
field to the vma to track corner-case readahead mmap access patterns
and which avoids newly introducing page-table-peeking into readahead.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/filemap: read ahead for backwards mmap faults
Date: Tue, 29 Dec 2026 14:13:21 -0800

Qiliang Yuan reports that reading a cold 2 GiB file backwards through
a MADV_HUGEPAGE mapping slowed from 0.53 to 42.23 seconds after commit
0b9c0aeba938 ("mm/filemap: count only the faulting address as a mmap hit").
A single fault can map a whole large folio with a PMD.  Accesses to
the rest of the folio then cause no faults to bring mmap_miss back
down.  Once readahead stops, the reader can take a major fault for
every base page.

MADV_SEQUENTIAL has a longstanding problem with the same walk, which
took 52.42 seconds in Qiliang's test.  Readahead goes forwards into
the part of the file the reader has just visited.  Each read can
bring in as little as one new page.

This patch reads a window ending at the fault if the next window is
cached and mapped in this VMA and the page below the fault is absent
from the page cache.  Keep both windows aligned and inside the VMA.
Limit their size to the lesser of VM_READAHEAD_PAGES and the file's
readahead setting.  Leave asynchronous readahead on the file alone.

Another mapping can populate the page cache, and fault-around
can install PTEs during the fault itself.  Check for
present PTEs across page table boundaries and skip backwards readahead
if fault-around just mapped other pages.  These checks are only hints.
Another thread can populate the same VMA.

For MADV_HUGEPAGE, try this only after mmap_miss has stopped normal
readahead.  Require the upper window to lie in the same hugepage region
so that one fault per hugepage cannot sustain backwards readahead.

In tests of the longer version, cold backwards walks were about 9x
faster with MADV_HUGEPAGE and 18x faster with MADV_SEQUENTIAL.  The
full walks read the same number of bytes as before.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Closes: https://lore.kernel.org/20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev/
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
---
The measurements below are from the version before simplification.
This shorter version has not been run.

The following are medians of three cold backwards walks of a 2 GiB
file in an x86-64 guest with 4 KiB pages and 128 KiB readahead.

                         Seconds             Major faults
                       Before   After       Before   After
  ext4 MADV_SEQUENTIAL  69.01    3.85       524288   16415
  XFS  MADV_SEQUENTIAL  85.51    4.46       524288   16415
  ext4 MADV_HUGEPAGE    62.80    6.95       473188   43528
  XFS  MADV_HUGEPAGE    74.63    8.38       473188   43528

The amount of data read was unchanged on these walks.  In a separate
test another mapping first read the window above an isolated fault.
Both kernels read just 4 KiB at the fault in all 24 trials per kernel.

A backwards walk stopping 31 pages short of the start of the file
read an extra 124 KiB, consistent with reading the rest of the final
window.

In a further 148 trials per kernel, 73 of 74 workload groups had
identical read_bytes counts.  One concurrent ext4 trial read 44 KiB
more with the patch.  The repeat showed no difference.

Concurrent faults during remapping, mprotect(), MADV_DONTNEED and
truncation produced no unexpected signals or stable data errors.
Separate integrity checks verified all 131072 pages of a 512 MiB file
on both filesystems.  Tests under memcg reclaim and block cgroup
congestion completed without kernel warnings.

Instrumentation confirmed the fault-around exclusion and the fallbacks
for a missing PTE table and a nonpresent PTE.  It did not establish
that PTE teardown raced with the lockless read or that a huge PMD
transition occurred during the check.  mm_find_pmd() never returned
NULL in the boundary tests.

 include/linux/mm.h |    1 
 mm/filemap.c       |   83 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 83 insertions(+), 1 deletion(-)

--- a/include/linux/mm.h~mm-filemap-read-ahead-for-backwards-mmap-faults
+++ a/include/linux/mm.h
@@ -745,6 +745,7 @@ struct vm_fault {
 	};
 	enum fault_flag flags;		/* FAULT_FLAG_xxx flags
 					 * XXX: should really be 'const' */
+	bool prefaulted;		/* Fault-around mapped only other pages */
 	pmd_t *pmd;			/* Pointer to pmd entry matching
 					 * the 'address' */
 	pud_t *pud;			/* Pointer to pud entry matching
--- a/mm/filemap.c~mm-filemap-read-ahead-for-backwards-mmap-faults
+++ a/mm/filemap.c
@@ -31,6 +31,7 @@
 #include <linux/error-injection.h>
 #include <linux/hash.h>
 #include <linux/writeback.h>
+#include <linux/blk-cgroup.h>
 #include <linux/backing-dev.h>
 #include <linux/backing-file.h>
 #include <linux/folio_batch.h>
@@ -3364,6 +3365,76 @@ static int lock_folio_maybe_drop_mmap(st
 	return 1;
 }
 
+/* Check the faulting VMA, since another mapping can fill the cache. */
+static bool mmap_window_mapped(struct vm_fault *vmf, unsigned int nr)
+{
+	unsigned long addr = vmf->address + PAGE_SIZE;
+	pmd_t *pmd = vmf->pmd;
+
+	while (nr) {
+		unsigned int i, count;
+		pte_t *pte;
+
+		/* The window may start in or extend into the next table. */
+		if (!pte_index(addr))
+			pmd = mm_find_pmd(vmf->vma->vm_mm, addr);
+		if (!pmd)
+			return false;
+		pte = pte_offset_map(pmd, addr);
+		if (!pte)
+			return false;
+
+		count = min_t(unsigned int, nr, PTRS_PER_PTE - pte_index(addr));
+		for (i = 0; i < count; i++)
+			if (!pte_present(ptep_get_lockless(pte + i)))
+				break;
+		pte_unmap(pte);
+		if (i != count)
+			return false;
+		nr -= count;
+		addr += count * PAGE_SIZE;
+	}
+	return true;
+}
+
+static bool mmap_read_backwards(struct vm_fault *vmf, struct file **fpin)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct file *file = vma->vm_file;
+	struct address_space *mapping = file->f_mapping;
+	struct file_ra_state ra = { .ra_pages = READ_ONCE(file->f_ra.ra_pages) };
+	DEFINE_READAHEAD(ractl, file, &ra, mapping, 0);
+	unsigned int nr = min_t(unsigned int, ra.ra_pages, VM_READAHEAD_PAGES);
+	pgoff_t end = vmf->pgoff + 1;
+
+	/* Fault-around may have installed the very PTEs we'd check. */
+	if (vmf->prefaulted || !end || nr < 2)
+		return false;
+	nr = rounddown_pow_of_two(nr);
+	if (!IS_ALIGNED(end, nr) || end - vma_start_pgoff(vma) < nr ||
+	    vma_end_pgoff(vma) - end < nr || (file->f_mode & FMODE_RANDOM) ||
+	    blk_cgroup_congested())
+		return false;
+
+	/* Look for a hole below the fault and a full window above it. */
+	scoped_guard(rcu) {
+		if (page_cache_prev_miss(mapping, end - 2, 1) != end - 2 ||
+		    page_cache_next_miss(mapping, end, nr) - end != nr)
+			return false;
+	}
+	if (!mmap_window_mapped(vmf, nr))
+		return false;
+
+	/* Leave the file's asynchronous readahead window alone. */
+	ra.start = end - nr;
+	ra.size = nr;
+	ra.order = ilog2(nr);
+	ractl._index = ra.start;
+	*fpin = maybe_unlock_mmap_for_io(vmf, *fpin);
+	page_cache_ra_order(&ractl, &ra);
+	return true;
+}
+
 /*
  * Synchronous readahead happens when we don't even find a page in the page
  * cache at all.  We don't want to perform IO under the mmap sem, so if we have
@@ -3413,6 +3484,8 @@ static struct file *do_sync_mmap_readahe
 			return fpin;
 
 		if (vma_test(vma, VMA_SEQ_READ_BIT)) {
+			if (mmap_read_backwards(vmf, &fpin))
+				return fpin;
 			fpin = maybe_unlock_mmap_for_io(vmf, fpin);
 			page_cache_sync_ra(&ractl, ra->ra_pages);
 			return fpin;
@@ -3429,8 +3502,14 @@ static struct file *do_sync_mmap_readahe
 		 * Do we miss much more than hit in this file? If so,
 		 * stop bothering with read-ahead. It will only hurt.
 		 */
-		if (mmap_miss > MMAP_LOTSAMISS)
+		if (mmap_miss > MMAP_LOTSAMISS) {
+			/* One fault per hugepage need not mean a dense walk. */
+			if (force_thp_readahead &&
+			    !vma_test(vma, VMA_RAND_READ_BIT) &&
+			    !IS_ALIGNED(vmf->pgoff + 1, 1UL << thp_order))
+				mmap_read_backwards(vmf, &fpin);
 			return fpin;
+		}
 	}
 
 	if (force_thp_readahead) {
@@ -4060,6 +4139,8 @@ vm_fault_t filemap_map_pages(struct vm_f
 	} while ((folio = next_uptodate_folio(&xas, mapping, end_pgoff)) != NULL);
 	add_mm_counter(vma->vm_mm, folio_type, rss);
 	pte_unmap_unlock(vmf->pte, vmf->ptl);
+	if (!ret && rss)
+		vmf->prefaulted = true;
 	trace_mm_filemap_map_pages(mapping, start_pgoff, end_pgoff);
 out:
 	rcu_read_unlock();
_


