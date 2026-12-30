Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67AD6606A685
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 02:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aDZ8katp
Received: by kanga.kvack.org (Postfix)
	id 6697D6B05B1; Tue, 29 Dec 2026 21:53:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 640A06B05B2; Tue, 29 Dec 2026 21:53:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52FA16B05B3; Tue, 29 Dec 2026 21:53:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0A5D6B05B1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:53:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2288240AF1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:53:27 +0000 (UTC)
X-FDA: 85599128454.18.E71643B
Received: from out-35.mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	by imf12.hostedemail.com (Postfix) with ESMTP id DBE594000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:53:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aDZ8katp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798599205;
	b=67KJcTnkMyP0sLHCaIOddHcJR5hB79Za0Y3w6HYwBjtii67LJNbUbczJMDvHc/O9N1GcpA
	B7yBMOzNbEQM707nTIaOIOXmWdnz4I5wUqZS3P16D7kGZn5nH0IkMfXV3SmnU/+s79hvF0
	c/bR2D6ewoGc1h29ghhQjrYrWEb/NVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798599205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=127Qcnc2GMuVm186btPBmgqWn4TRuRKFlMDCin8Z1gs=;
	b=OVPFsEb/7fiB/4YynKQ3XuyLEX0Gh/3z3gAqZDtnVhx1a170ht9jIZ6z5UaZVKasZVpO2r
	w0W4VYdxDY8C/wi20HCAb2gFoLkxgZvPESmyV/odvQZ/in6xmeozhV9Peqx5yM0csFglfX
	4/R4Givtx6noX46fEnRSliy//GVNSQo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aDZ8katp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+rnOoCpUolp/MVIWdKQdyy+mZ4kei1wddTj/ABG1+mI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599203; v=1; x=1799204003;
 b=aDZ8katpK56ISDy0XeIlM08aTQY7zn2ECJCJnniSzUcbEpdY3eg5sLbCNONyU5VVI61tt+Hc
 QW9aW9FuSHB7CNUIkAQ3Ij2Cxy6stOoMvn2PZjREdNLtjwO9RnpYzfeEo/KH8N7ToYoY23WvuDD
 A+ot7LBm4Z1n8R66mutW89hA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 997404e714429680;
	Wed, 30 Dec 2026 02:53:23 +0000
X-Mizu-Trace-ID: 997404e714429680
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 30 Dec 2026 10:53:09 +0800
Subject: [PATCH v3 1/2] mm/filemap: read ahead downwards on descending
 VM_HUGEPAGE faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261022-bug-mm-mmap-readahead-descending-v3-1-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Vishal Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.12.0
X-Rspamd-Queue-Id: DBE594000F
X-Stat-Signature: nx7q37ei9pqoosoy4gp83dnqn14uhd5u
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798599204-236015
X-HE-Meta: U2FsdGVkX195cCeQwwrHbINfsXJpGcbb4AqLmiKd1vOjcPJbyYWJhWZGQtiISjNo9dSVkhYkJeTkK2RB5vMW1u/j49l6n2rgaP7WiInEihcTKZZL1e3l21UzJ/uz7Oi2T3F9UHsAG4t2J2alJnsHa/EXOnhkZHhzRqddIQRaCxTQWYOpYK3SRGJm/i1cCa3+ER62tL0vBjyaeOHGzW6VgYXy46d/LOQAPw6dAl6s04pv5S77vcP59ugPGudOD/PRBDgTwQ8zhntoysvvwVBEEYv4/M+Q13PVwLbQCFXcO+LnPg77GN1Fz069vV/FyCo6K68Z21N9C7Zzt4nLaV/4nhZPurRqVsXWAcOA1kvFVg9qtLnZsfP1YtW3bkRB+nUPFnj3LZE0vurapm3fKqXpDO/M/L8oyXR+EP4tEDn0KQ26Se1BUdtNmYLxfyja3S4caZ03xPdUEDRfuFhvEA5XV/TPjY1NHC9LxvfQQ7xH7KsjAtVz/oAB5cgQvx41NYDvqjjrHnFokqHUNFEE/LwhB8kGq9onIDUqlQTlqhgPnz2kvHAKruDkc2mbOlL4Vc59zd/auFU+e6aBscLQ4Q8lvXc+Vsjh2HKUtSuZ95B2OQhiLxqThkY8JHpPCxfryOW24yf8RE5FPI5X7nbi0eVSVW0hhIb6DjrZCP8BgXNhe6IIph654i3NFqDUSNK9S6TXo3zJfmYgRnLiDRWaoheJvhbyzgLxS4GctA2XgzubBEgxXZiGDbesC2keYJhgA9RH148+0PPhWo5+ckorjxRZfRl4SWGOh0DEsZPqOtTTx7/V25WFyQWS3yWOWbv7CnJ30YjMdvIeZta5kOIggeYCPTxeMyDrV0msfNu8jwq91lAG3fsEnJbAgu1nyP2KHmD4k5YoP18qnc1bHhVe0bJ/yOcNKUhSP0glZkNIpLpTBvkhXiOZH3XcNbH7vQu1Teba2ptNOYXC0K4qegpjmyq
 xHXLyU4q
 lkAnStrWWqiFBvLQhsX3tBABVq8EAsuPME1BsplL6swl8Jl6roa03K+RDV28SG7148xJ/kMO8iJa/NTquDgfxdlxAuWsQEYfD5x3NWR9K6eQvJRFNbEsjzMB/KJn3g8CL2JRKb8+WfSsv9Ncuegh9CVBdCpuFKBZ1hm/rK72K8NlfucpJsmgSZChVmTDunaF/Psv+8SpXbmc5NS7ba7nWAbFrpPwOIOT5D1LXMVW3+a4Gw43LR+ipDY8eVrdd31wbI8s8JkykpxmxQTibfxQ+bBiQRVuIjqH8SaKXrJlNpZRjPvlHXaJQKEVV+13zIzShZWdcFhTmHP5Zq9zBoUZCH23zmgHppBlmQl5l1wRaEg9c83vw2CF1S1DNjOVDelbfrJi99xz0nUBqR+0vJL+7LB6OZBcNZbRlCtXvXsGnqLuoIBFbI/4qoPNLUafnuTUQfNJtnp2XFnNyWJThoXEU8KFUnPDpPtwuYNI+ammGJLM/Xak7/iY5+WtygIV9Z305RZgn6I7hoHXgxUJIqOTDE7AE32KaanxAWP0Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a VM_HUGEPAGE file mapping, a synchronous fault reads the PMD-sized
folio that holds the faulting address and the one above it.
do_sync_mmap_readahead() counts each such fault in mmap_miss and stops
reading ahead once the count passes MMAP_LOTSAMISS. filemap_map_pages()
lowers the count for faults served from the page cache, but only when it
maps them with PTEs.

A reader that moves towards lower offsets never finds its next folio
cached: the folio above is the one it just read. Every folio is a miss
and, mapped with a PMD, none is a hit, so after about a hundred folios
mmap_miss passes the limit and every page after that is read on its own.

Take a fault as part of such a stream when it hits the last page of a
folio, the folio above is cached and the one below is not. Read the
faulting folio and then the one below it, in a call of its own, so that
failing to add the lower one does not split the faulting one. Mark the
lower folio with PG_readahead and have the fault that reaches its last
page read the next one down. Random reads hit the last page of a folio
once in 512 times, and keep counting in mmap_miss.

Reading one byte from each page of a 2 GiB file, last page first, in a
MADV_HUGEPAGE mapping with a cold page cache and read_ahead_kb 8192
(median of three runs before, six after):

                    before     after   change
  time (s)           17.58      0.38   -97.9%
  major faults      473188         2  -100.0%

Fixes: 0b9c0aeba938 ("mm/filemap: count only the faulting address as a mmap hit")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/filemap.c | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 96 insertions(+), 13 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index e23d36b6145ba..39f993845b7e7 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -33,6 +33,7 @@
 #include <linux/writeback.h>
 #include <linux/backing-dev.h>
 #include <linux/backing-file.h>
+#include <linux/blk-cgroup.h>
 #include <linux/folio_batch.h>
 #include <linux/security.h>
 #include <linux/cpuset.h>
@@ -3364,6 +3365,73 @@ static int lock_folio_maybe_drop_mmap(struct vm_fault *vmf, struct folio *folio,
 	return 1;
 }
 
+/*
+ * Whether a miss at @index, right below @nr cached pages and right above
+ * @nr uncached ones, comes from a stream that runs towards lower offsets.
+ */
+static bool filemap_descending(struct address_space *mapping, pgoff_t index,
+			       unsigned long nr)
+{
+	void *entry;
+
+	if (index < nr)
+		return false;
+	rcu_read_lock();
+	entry = xa_load(&mapping->i_pages, index + nr);
+	rcu_read_unlock();
+	if (!entry || xa_is_value(entry))
+		return false;
+	return !filemap_range_has_page(mapping,
+				       (loff_t)(index - nr) << PAGE_SHIFT,
+				       ((loff_t)index << PAGE_SHIFT) - 1);
+}
+
+/*
+ * Cap max THP order at 2MB: this is the common PMD-sized hugepage size, and it
+ * avoids memory pressure from very large forced readahead when
+ * mapping_max_folio_order() is high (for example, 128MB with 64K base pages on
+ * arm64).
+ */
+static unsigned int filemap_thp_order(const struct address_space *mapping)
+{
+	return min_t(unsigned int, mapping_max_folio_order(mapping),
+		     get_order(SZ_2M));
+}
+
+/*
+ * Read the folio of @order below @index, and mark it so that the fault that
+ * reaches it reads the next one below.
+ */
+static void filemap_ra_below(struct readahead_control *ractl, pgoff_t index,
+			     unsigned int order)
+{
+	struct file_ra_state *ra = ractl->ra;
+
+	ra->size = 1UL << order;
+	ra->async_size = ra->size;
+	ra->order = order;
+	ractl->_index = index - ra->size;
+	page_cache_ra_order(ractl, ra);
+}
+
+/*
+ * Whether the fault on marked @folio comes from a VM_HUGEPAGE stream that runs
+ * towards lower offsets. Leave the cases in which page_cache_async_ra() does
+ * not read ahead to it.
+ */
+static bool filemap_ra_marker_descending(struct vm_fault *vmf,
+					 struct folio *folio)
+{
+	struct address_space *mapping = vmf->vma->vm_file->f_mapping;
+
+	return vma_test(vmf->vma, VMA_HUGEPAGE_BIT) &&
+	       folio_test_large(folio) &&
+	       folio_order(folio) == filemap_thp_order(mapping) &&
+	       vmf->pgoff == folio_next_index(folio) - 1 &&
+	       !folio_test_writeback(folio) && !blk_cgroup_congested() &&
+	       filemap_descending(mapping, folio->index, folio_nr_pages(folio));
+}
+
 /*
  * Synchronous readahead happens when we don't even find a page in the page
  * cache at all.  We don't want to perform IO under the mmap sem, so if we have
@@ -3386,17 +3454,9 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 	/* Use the readahead code, even if readahead is disabled */
 	if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
 	    vma_test(vma, VMA_HUGEPAGE_BIT)) {
-		/*
-		 * Cap max THP order at 2MB: this is the common PMD-sized
-		 * hugepage size, and it avoids memory pressure from very
-		 * large forced readahead when mapping_max_folio_order() is
-		 * high (for example, 128MB with 64K base pages on arm64).
-		 */
 		if (mapping_large_folio_support(mapping)) {
 			force_thp_readahead = true;
-			thp_order = min_t(unsigned int,
-					  mapping_max_folio_order(mapping),
-					  get_order(SZ_2M));
+			thp_order = filemap_thp_order(mapping);
 		}
 	}
 
@@ -3435,20 +3495,35 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 
 	if (force_thp_readahead) {
 		unsigned long folio_nr_pages = 1UL << thp_order;
+		const pgoff_t index = vmf->pgoff & ~(folio_nr_pages - 1);
 		const bool random_read = vma_test(vma, VMA_RAND_READ_BIT);
+		/*
+		 * A stream that runs towards lower offsets enters each folio
+		 * through its last page. Random reads seldom hit that page.
+		 */
+		const bool descending = !random_read &&
+			vmf->pgoff == index + folio_nr_pages - 1 &&
+			filemap_descending(mapping, index, folio_nr_pages);
 
 		fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-		ractl._index &= ~(folio_nr_pages - 1);
+		ractl._index = index;
 		ra->size = folio_nr_pages;
 		/*
 		 * Fetch two folios so we get the chance to actually
 		 * readahead, unless we've been told not to.
 		 */
-		if (!random_read)
+		if (!random_read && !descending)
 			ra->size *= 2;
-		ra->async_size = folio_nr_pages;
+		ra->async_size = descending ? 0 : folio_nr_pages;
 		ra->order = thp_order;
 		page_cache_ra_order(&ractl, ra);
+		/*
+		 * For a stream that runs towards lower offsets, the second
+		 * folio is the one below. Read it on its own, so that failing
+		 * to add it does not split the faulting one.
+		 */
+		if (descending)
+			filemap_ra_below(&ractl, index, thp_order);
 		return fpin;
 	}
 
@@ -3527,8 +3602,16 @@ static struct file *do_async_mmap_readahead(struct vm_fault *vmf,
 	}
 
 	if (folio_test_readahead(folio)) {
+		bool descending = filemap_ra_marker_descending(vmf, folio);
+
 		fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-		page_cache_async_ra(&ractl, folio, ra->ra_pages);
+		if (descending) {
+			folio_clear_readahead(folio);
+			filemap_ra_below(&ractl, folio->index,
+					 folio_order(folio));
+		} else {
+			page_cache_async_ra(&ractl, folio, ra->ra_pages);
+		}
 	}
 	return fpin;
 }

-- 
2.39.5


