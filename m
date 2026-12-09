Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77479606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O/gI/TuE
Received: by kanga.kvack.org (Postfix)
	id 9D6DF6B05B0; Wed,  9 Dec 2026 07:12:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 987626B05B1; Wed,  9 Dec 2026 07:12:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 876F06B05B2; Wed,  9 Dec 2026 07:12:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 61E936B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:12:19 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E94651C3ACD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:12:18 +0000 (UTC)
X-FDA: 85524331956.05.CE55005
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf17.hostedemail.com (Postfix) with ESMTP id D8FDD40010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:12:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="O/gI/TuE";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of wangxuewen_ky@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=wangxuewen_ky@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796818337;
	b=7hR/Ni/hx0tN74HM+xkeHoCDmksWteKf7YIXAUzAIknm6c63WhSTZ5BfKL9eGDdE0zgRZM
	E52dA5LoL0QePsy2AYUb00RCzrZLyc2Hg+1UJ6sXSEHo2QHcswj3J7x8HoPYNPFMw5zzzv
	cxiAtKVGH1UXTQXRwDzeBC1XqrYtt30=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796818337;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5Ej0IaJ7N0YxHk1MoGZNwJ5FdKO1jSxjBzw/ikLvyTA=;
	b=mgvRr8peDziiQgt8EuvXjt2jVOekF6q4PN9hhR+/N6h2QzDeZ7p5AOZWDdslsQKTnlBOuQ
	pZp1pQxhrwqyY8ut08vol40svt3KSrbAi0q43Q2f5bOHBZtFiASPYgoEBFjvCNr9oVRmZR
	DeeMLNfMn4CFZD//PtFdXAdp+8o2vN4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="O/gI/TuE";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of wangxuewen_ky@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=wangxuewen_ky@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5E
	j0IaJ7N0YxHk1MoGZNwJ5FdKO1jSxjBzw/ikLvyTA=; b=O/gI/TuErhBI1XunAO
	CM2kNDZQdFUtiNF/jIllqMOzCeB1XIlFuJLuvGeIlEmQ+p6aSAJd4JRD8bS/4NjV
	eHPIL9CO6DpLnlu+KnsHFF+8CiBSy9Ja9L3kqYCDmVcrJGt57/LGYNxMZf5TWy42
	9REQiiCyhD/iSAYiKNUqqWPk4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDngqJzRRlrNcYpKw--.45950S2;
	Wed, 09 Dec 2026 20:11:33 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: akpm@linux-foundation.org,
	liam@infradead.org,
	ljs@kernel.org
Cc: vbabka@kernel.org,
	jannh@google.com,
	pfalcato@suse.de,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>
Subject: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
Date: Wed,  9 Dec 2026 20:11:28 +0800
Message-Id: <20261209121128.2132438-1-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDngqJzRRlrNcYpKw--.45950S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF13tr4xKF47KrW7uF1xZrb_yoWrtry3pF
	WkCrs8t3y8GFW3tF13Ar12qr13A393GF4rJFW7W34fA3Z8X3WY9r4Syw1Uur47ArykuF1x
	Xay5tr1kuFyUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjmhrUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC8BWPeGsZRXW7tAAA3f
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D8FDD40010
X-Stat-Signature: jjd3o8k33qqbfrg8eyupdg5cwy345se8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796818333-501750
X-HE-Meta: U2FsdGVkX1/QpR6UkdFRo/b8JvLiGgCfcGa6ou7KvVpFSmY4wQVy1pIok1S1oayf3YScef0mnwHrhl69DbvJ/YXrQQYw8+xPlUHpdwKfg9DcG+FhwqzE5AK3ZO3hbLN8vThpvkBNKgkSNfg4Q3Sf8ryqwDCsX1Sl5AWfg8r4/pNyumgYAjxptPlma9kJRbR3qfwjCfqjkDn8Y/7ExgeLuaCvBhEyKe7rihyLKEo2tcMVoy/z+Vcar6KU/WGa5wvhoBKRqzpTQRyBzTeGgF4H+nL+m00Ilb6pPUar8t5o7dVecp40Kp7C2haXlONbd3qCC9guwuTmpwjh/hpPa+b9HlIEBHBU5+liHszfNH//ggBB5dYuwaY2q+oIcQQC3JCh1HAJEq/27KWGofpwgpy1QASuh++2mbHkN7iNh1MmAaspZKbp+J7TwE+0ppnbvlCWLusy8GYYGwd9XQpL8LpcGJNC8JIX9IOc7fBjGzZ2+T4HIaKXFxM3oqlXEStnxgA8X0S44+J3HsWnaaJYTi7ALEsnikNl6qcPtVLm/+QQOXhxds9KoRKYxRChV0QfVISCktSzERp/RiBbfWpXk2Vrrfic1ZJgeEb1Rr0rMmisYAb1QOwe9qcKi4Lw3HCZri1ZnCotW5iajWYeEsPHxsH59v1yGvUsEznpme8wTJlPEx9auw0brvY2kXMs7D38YCP3Gmv4mVxVLOclbyde9VZRVT+CDxyKLlWX3GoEgOVOuMYaUFy2DUxb/kscyKaisugRNU47Eocd6e7einb+aT+o8oHpcK25qkea58X+kZtLVJs/pfl99X94yyd3FXobbAH7tlxpL5/ADSqKwRcl+bGnHXmvs2sI5jbiR+E4ZViUkjY4iA1MOVsVRg5I47uYtDTuWzPAkeatbpG0Ggpi8r6vE10CLLqISxYsSw0vryg+PPF2PIhoaBOqB5wDEOmM9ycqToIfPG0LngRdtq6Q9d3
 n7ifcR24
 WpTESY7yVWbUB5n+t51I81wkEl+tztJ+LExlLx2LRTITpPRDrSK5BHLvsqnrx9nu9Yj6cOIChyQugN2nk4oarnViyvsPsyukpAxFbmiYBcpSUvucCjGNn712t3KxyX7AfHk00ljiEkjRrVnudZpGVUq5hY0Ee7l0BRog2howPnry8O6ppOYBQ0N0T7g4KrfAXg2YPQ8F66FmvivXuDcYL9ySlmq/5oDdV1PfWAKDWVTL4z34G1iKvuQYbFPg59gtVDLFWi8b0qg97ZF5RYkUwA86QUUk1dx+oMxxNYnQFOTWx+AsYxN2N1W545V94WcvsfY4WGYGSzNP00xmh9VddF8Y15IPtHQvqY9BB4d5BlSGhJMpiNqvHpl0ZVEkPaRzmCku5yF5Oct+d41L5Gtcse+85ixGA2WVmoaZm8dy6m5XziP5Jg5og/Sj/sfg8H5VJOgJUxqPph3t90G8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xuewen Wang <wangxuewen@kylinos.cn>

Page-table holes currently query the page cache one index at a time,
repeating lookups and reference operations within large folios.

Use find_get_entries() to batch these lookups and fill each folio span
once. For shmem swap entries, continue batching adjacent indices. If a
gap may cover a multi-index swap entry, release the batch and use scalar
lookups for the remaining range. Release referenced folios through
folios_put() without draining per-CPU LRU queues.

Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
CPU time change versus the unpatched baseline (negative is faster).

                                      Xeon     Kunpeng
  Resident large folios, tmpfs        -98.55%    -98.91%
  Resident large folios, ext4         -90.48%    -93.01%
  Order-0, cold swap                  -15.53%    -30.25%
  Large-folio prep, cold swap          +0.38%    -58.63%
  Order-0, swap cache retained         -9.65%     +0.55%
  Large-folio prep, cache retained     +0.42%     +0.01%

Resident-file results query page-table holes. Large-folio preparation
means >90% compound pages before swap-out; reclaim may split them.
Warm swap retains swap-cache pages; cold swap evicts them with guest
memory pressure and verifies zero residency bits during measurement.

Medians of boot medians, 11 samples of 128 calls after three warmups.
Regular and warm-swap cases: eight and four boots per variant,
respectively; cold swap: sixteen on Xeon and eight on Kunpeng.

Functional, folio-split and concurrent swap/truncate/punch/regrow checks
passed on both platforms. Separate x86 Generic KASAN and helper
ASan/UBSan checks passed. x86/arm64 builds were warning-free and
i386 mincore.o compiled.

 mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 73 insertions(+), 2 deletions(-)

diff --git a/mm/mincore.c b/mm/mincore.c
index 3ed3ce06adf2..41b0fa69fd63 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -9,6 +9,7 @@
  * The mincore() system call.
  */
 #include <linux/pagemap.h>
+#include <linux/folio_batch.h>
 #include <linux/gfp.h>
 #include <linux/pagewalk.h>
 #include <linux/mman.h>
@@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
 	return nr;
 }
 
+/* Only used for page-table holes; single-page PTE lookups stay scalar. */
+static noinline_for_stack unsigned long
+mincore_file_range(struct address_space *mapping, pgoff_t first,
+		   unsigned long nr, unsigned char *vec)
+{
+	struct folio_batch fbatch;
+	pgoff_t indices[FOLIO_BATCH_SIZE];
+	pgoff_t index = first, last = first + nr - 1;
+
+	memset(vec, 0, nr);
+	folio_batch_init(&fbatch);
+	while (index <= last) {
+		pgoff_t batch_start = index;
+		unsigned int i;
+		unsigned long done = nr;
+
+		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
+			break;
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+			unsigned long offset = indices[i] - first;
+			unsigned long pages, count;
+			unsigned char present;
+
+			if (xa_is_value(folio)) {
+				if (!shmem_mapping(mapping))
+					continue;
+				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
+				/* A gap may belong to a multi-index swap entry. */
+				if (i + 1 < folio_batch_count(&fbatch)) {
+					if (indices[i + 1] == indices[i] + 1)
+						continue;
+				} else if (index == indices[i] + 1) {
+					continue;
+				}
+				done = offset + 1;
+				break;
+			}
+			pages = folio_nr_pages(folio);
+			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
+			present = folio_test_uptodate(folio);
+			if (count == 1)
+				vec[offset] = present;
+			else
+				memset(vec + offset, present, count);
+		}
+		folio_batch_remove_exceptionals(&fbatch);
+		folios_put(&fbatch);
+		/* Swap entries can cover multiple indices: retain scalar lookup. */
+		if (done != nr)
+			return done;
+		/* A folio ending at ULONG_MAX wraps the next index to zero. */
+		if (index <= batch_start)
+			break;
+	}
+	return nr;
+}
+
 static int mincore_unmapped_range(unsigned long addr, unsigned long end,
 				   __always_unused int depth,
 				   struct mm_walk *walk)
 {
-	walk->private += __mincore_unmapped_range(addr, end,
-						  walk->vma, walk->private);
+	struct vm_area_struct *vma = walk->vma;
+	unsigned long nr = (end - addr) >> PAGE_SHIFT;
+
+	if (vma->vm_file && nr > 1) {
+		unsigned long done;
+
+		done = mincore_file_range(vma->vm_file->f_mapping,
+					  linear_page_index(vma, addr), nr, walk->private);
+		walk->private += done;
+		addr += done << PAGE_SHIFT;
+	}
+	if (addr < end)
+		walk->private += __mincore_unmapped_range(addr, end,
+							  vma, walk->private);
 	return 0;
 }
 
-- 
2.25.1


