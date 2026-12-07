Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5FCD606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hdF0Gw1J
Received: by kanga.kvack.org (Postfix)
	id 967446B05B7; Mon,  7 Dec 2026 14:59:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F1F56B05B9; Mon,  7 Dec 2026 14:59:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76B3B6B05BA; Mon,  7 Dec 2026 14:59:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4B6F06B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:59:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C54FE409DC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:11 +0000 (UTC)
X-FDA: 85518250902.09.C835E90
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	by imf29.hostedemail.com (Postfix) with ESMTP id B3BE512000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:09 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hdF0Gw1J;
	spf=pass (imf29.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.138 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673550;
	b=EEmL5z5Wspv9fZlXO7gvo9XeIXgtmCEJXoGM+Z7pHsmtQljTb6lO5XbLnUKUPlFJ9vQcd3
	CFQuFPRVrQJ5q+jdylVqppe6lTcXICAtYj2QVbax8GqBhj7RbB5ivOUMqI+dUO3AGCkjxF
	8qQaL0S3etc/Hvu5OhdJ1RIA7i7xEf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWteH0wyMJIE8QHETXLgVTnhMRUHqgwCOftI0ETWKJ8=;
	b=PV19IaMpTEO+xi1/c/w7e7krdE7sAjKKOOMPjS+8Ly+MEOf2zQeM+q55EstxT5TtcilN8B
	sXrJipwU2N/j1Pp4Dbffe3BVdZ38+7M2m+WYbNyB/qHA/VFqMU3Vw/IV23YaQMsAPUh5/W
	udlDdAXZT/VZ3S7iNNydHbul0eDtZZw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hdF0Gw1J;
	spf=pass (imf29.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.138 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dk6T0Pu5GhXvbRQxotZwdwJiQjllhbMg2ZvFuq3q9Vg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673548; v=1; x=1797278348;
 b=hdF0Gw1JcliSDyFlbp1oo678PKZPENDeGXmEY9+0mvver6+F5J8kCm9w2IfW6MRbPD0GSH+H
 Tbe0xTznPfdjzB87dmRPUmCn97ci7e6TzDkVCg8YabyOHHlCkPtLbDoMOSkSJq8ThrqgC9lfmyK
 BE45whJxUC9gZ0idWR58tIbI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id e7c4f6f3afcc2ec6;
	Mon, 07 Dec 2026 19:59:08 +0000
X-Mizu-Trace-ID: e7c4f6f3afcc2ec6
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v2 3/3] mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Mon,  7 Dec 2026 11:58:07 -0800
Message-ID: <20261207195856.2262491-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B3BE512000A
X-Stat-Signature: 68pjgs5jic78jwd9er53b9u5rufmfb7f
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796673549-830944
X-HE-Meta: U2FsdGVkX1+OYUcGhsQu1BdnJw8aCCxRT6M3MwjWfB/ertErdZtDgswEJqAMBj8dpH7XcbBDHSUvPeARQU9lQ460+yWg6YtQuVDbOAOn/azY5e1OCvaqTAac4gy745EmtKaQ8xW4OT+nek1SOytNJmAEpsXzwWQcMjidd3oZdsrGz/+KXLdRS4fsKITNUtGE8ofpu7xkfLOLUSdQuQsfrCOynalseaQSqsKyNYMQpO1o+D32eyR8TNE56QXq6MzqRIg5z5jTXsFdSmJPYOvxbFa1VAlgczP0upgEIdi+VegJ1hQmXTt26TrEC8zJnpep4P35RPol8k1fNodQ2Hkkq4BrO7a/J+FuWxkA9jkTeBxblDejWjbmZWOVru3NVtN34aJ9CR+QIGjku1+O5vTjqlaPO+fnEhemv7K9IwdwQrD4/jTVGBzDEAS86r4KLcCOLGckrqr5pxerAVsfYUFKM/SZ72xPtV9cLM8umHVgZ8B29ZRS/+AFsgMTMHZvP8Ik81tE9gYdSOl1zcw15quFVea5cOFM2eVvVfZ3cBX0lKuaQnge7YCmyZbHtb0Bc/fFey3SaLS+sKyTYYclzsKvI5pNl/Y00KFGKPuTa1Hno06WEpP4UZdugeH+kxxZd0PFpHOr2c81pXshM1AFVAHtcgjt3M2kuF8LOHKQwro5nhNNyHACrPqd75DhPJYMstZ7RnJ5PEYfOsqnMLto2Gc6JZIPUdQJ4ijO04udrbSo0hBg+T0Ns0IXCOeKheCsqOQspgCjEIxeEo+zTUEYVmZzqWeSBXQhr2od5r2rd10B2ltzJ0Ky0EQ5lTeCWYswab7E/u14arnOoCs04zVFVeHAYS/yg4dJGe/n0WbjP6CcdGThdwyS6j7W5xqu3IdD/HFC0vRqZqcQmOeOI/sncKCsndJvkMADYBMoM4Xgs22i3JSB7kHpDY7laOj82LDGXlvH83hUgB/2ce70SNcT3oB
 kVEj4ZxO
 07ZS8l7VQbcIxM36joV0B3FYTajuyDPOHf0SMoAOCR6PFahwrwC4eOoIYF+HT2nGby5mLk51Pyt9f0PMdy+jP1YqZpQRikVjxWLLaLmv8n9lbTWDBs4WjPUQO/bwXuIKVWsZofW3326jWsGEjJ8QlTrHDYRJswSxntJPTReGd2ippIsDJgrgJWmuyubTJZ0fvRhy+OMvfFMUx5BDeAPHdceAm0QnfwOmW2gyLsR6jSHtkTCnazrrMKW+PCnU/1AFjIvn/Xk4PyKeAQHs+cdkaRccJE012IAIxyEIMFSf74GHL3m/ceLtlwj0aEe61rXYG7RWVhmd9mYIxo0xYlznCR3JcXND0/qnU9CxqPYlA1LZ2cygGoEnhllFb58gMob7qoNdFKre3khEmzSuP0732kbnu9fSYeHxVc0KSEaAcyyYXsjqTd/Zmwrqx+RB/lmS7I90S1X7tvvLQjKvnzp2ExZ26fvmOCIdrCBhHT1rBE1S5bNXmFokIY6HguEkiloq4TP7EZC72LyFxjXxK988HstKxCCT5BZIKtKR4EOuBdFysgMu66Oi0GIVNMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
under writeback when invalidating. With large folios one writeback bio
can hold hundreds of megabytes, none of which leaves writeback until all
of it completes, so DONTNEED right after writing a new 256 MiB file on
XFS left all of it cached.

After starting writeback, set PG_dropbehind on the unmapped clean folios
still under writeback, so that writeback completion drops them as it
does for RWF_DONTCACHE writes. Set it under the i_pages lock and only on
clean folios: a folio dirtied later is then accounted in
WB_DONTCACHE_DIRTY by the dirtying itself, while for a folio already
dirty it can't be told whether that accounting has happened yet.

Skip the folio extending past EOF, which an appender calling DONTNEED
after each write would otherwise have to read back. Only do this for
regular files on filesystems that support RWF_DONTCACHE, which are
prepared to drop folios at writeback completion. Folios whose writeback
completes in interrupt context, such as overwrites of allocated blocks,
are not dropped then and stay cached until they are next read or
reclaimed.

On XFS and ext4, new files written with write() or through a shared
mapping were then dropped within a second of DONTNEED, apart from the
EOF folio. Writing 300 files of 75-79 MiB through a shared mapping on
XFS, with DONTNEED after each, grew the page cache by 19 to 23 GiB
before and by 3 to 4 MiB with this.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/fadvise.c  | 42 ++++++++++++++++++++++++++++++++++++++++++
 mm/filemap.c  | 10 ++++++++++
 mm/internal.h |  2 ++
 3 files changed, 54 insertions(+)

diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff21..3cc85731233d1e 100644
--- a/mm/fadvise.c
+++ b/mm/fadvise.c
@@ -13,6 +13,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/folio_batch.h>
 #include <linux/backing-dev.h>
 #include <linux/fadvise.h>
 #include <linux/writeback.h>
@@ -28,6 +29,42 @@
  * deactivate the pages and clear PG_Referenced.
  */
 
+/*
+ * Folios under writeback cannot be invalidated. Mark the unmapped ones
+ * dropbehind so that writeback completion drops them, as for RWF_DONTCACHE.
+ */
+static void fadvise_mark_dropbehind(struct address_space *mapping,
+				    pgoff_t start, pgoff_t end)
+{
+	loff_t isize = i_size_read(mapping->host);
+	struct folio_batch fbatch;
+	pgoff_t index = start;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios_tag(mapping, &index, end,
+				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+
+			/* Don't mark the EOF folio, appenders write it again */
+			if (folio->index < start ||
+			    folio_next_index(folio) - 1 > end ||
+			    folio_next_pos(folio) > isize)
+				continue;
+			if (folio_test_dropbehind(folio) ||
+			    !folio_trylock(folio))
+				continue;
+			if (folio->mapping == mapping && !folio_mapped(folio) &&
+			    folio_test_writeback(folio))
+				filemap_mark_dropbehind(mapping, folio);
+			folio_unlock(folio);
+		}
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+}
+
 int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 {
 	struct inode *inode;
@@ -143,6 +180,11 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 		if (end_index >= start_index) {
 			unsigned long nr_failed = 0;
 
+			if (S_ISREG(inode->i_mode) &&
+			    (file->f_op->fop_flags & FOP_DONTCACHE))
+				fadvise_mark_dropbehind(mapping, start_index,
+							end_index);
+
 			/*
 			 * It's common to FADV_DONTNEED right after
 			 * the read or write that instantiates the
diff --git a/mm/filemap.c b/mm/filemap.c
index fc97c41ed98afe..0b99954a1f6e8e 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1655,6 +1655,16 @@ static bool filemap_clear_dropbehind(struct address_space *mapping,
 	return cleared;
 }
 
+void filemap_mark_dropbehind(struct address_space *mapping, struct folio *folio)
+{
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	xa_lock_irq(&mapping->i_pages);
+	if (!folio_test_dirty(folio))
+		folio_set_dropbehind(folio);
+	xa_unlock_irq(&mapping->i_pages);
+}
+
 /* A lookup without FGP_DONTCACHE keeps a clean folio cached */
 static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
 					    struct folio *folio, fgf_t fgp_flags)
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a96e..50d57ed212818b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -626,6 +626,8 @@ static inline void hugetlb_folio_restore_rsv_on_unmap(struct vm_area_struct *vma
 #endif
 int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
+void filemap_mark_dropbehind(struct address_space *mapping,
+			     struct folio *folio);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
-- 
2.53.1-Meta


