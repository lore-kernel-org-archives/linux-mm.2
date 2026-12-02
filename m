Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 051AD606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqM7fi1U
Received: by kanga.kvack.org (Postfix)
	id 2871D6B0644; Wed,  2 Dec 2026 09:26:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2388B6B0646; Wed,  2 Dec 2026 09:26:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 125BA6B0647; Wed,  2 Dec 2026 09:26:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 66AB46B0644
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:26:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC98480338
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:26:06 +0000 (UTC)
X-FDA: 85499267532.17.28771D8
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	by imf26.hostedemail.com (Postfix) with ESMTP id DA97B140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:26:04 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FqM7fi1U;
	spf=pass (imf26.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221565;
	b=vka7IqUyVtVvOMDnAGS3jibjFD21tCiKgz87yhizsQL7hFo61f7aMt8Wa/DHNBQ0sZHvA+
	HOGChU2uAmTSGYz7hRMKMPUt6a0RFmiECoVH1+ztI4aZCDOGvjkoRunma6ou+5TUWNtgs1
	bCmb1su4x1LE/SkRlVwD4vWf2MtWbu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RMtAeSZveH3VHgQ53RF0HVq4dIpkaNpN9R8OsxG7l1k=;
	b=c1aRILdzyYoLuENMmo41Fw2z7NPx4374liAYEZQsoNUHXQj2OoNHH21wCThel1vXdXvywW
	VTKKGmdYgFimqqCN/YaK6xbxxq1ZKZFpYnMZuQx6pMl6VWDyoreEs49UL8qk1FccepcFqR
	Fdp3OcC5ovJiTtRNvC96eNm5RSRFVkw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FqM7fi1U;
	spf=pass (imf26.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fCz9fDr406n0L0HmvdRPjZRliaEX2AZFk4mpornjfO0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221563; v=1; x=1796826363;
 b=FqM7fi1UQyn/4wg2uDr1L9TujXi0E4Hf5n4x5AHvX1rSIVVI5Ydov/tR3QNG/F7gdGcw/ARh
 47LI4isXaiLOoFTOAYJsYU2KKuqxipW7zRukVGVtT7/NjtoQIYXNCSeEXuYSuz/iRwqG5gb+dGm
 gn4wYIZ7qxfcpG+pyMqW+DmE=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 405b6214515c38cb;
	Wed, 02 Dec 2026 14:25:54 +0000
X-Mizu-Trace-ID: 405b6214515c38cb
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
Subject: [PATCH 4/4] mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Wed,  2 Dec 2026 06:24:39 -0800
Message-ID: <20261202142513.2951661-5-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DA97B140003
X-Stat-Signature: 4xp7t93xfc6kbkwnzrfdpi3c34jtajcy
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796221564-635380
X-HE-Meta: U2FsdGVkX19903rhS7H1gU2OWQO9f07citKtFIGCu0Wd0NpEwnTjFHRfHJZYblVViV3PQmUZ+DbKLAOl0PEq9Qs4S80XMnKhOlPyocmeZki04qKbPsfMTiTlYGuOXtn7lbVH9MIhzH79cpZHmOzaBf+snPJrSKqTNNi2LauI21sOvl8ZInmTPrFodmAW80M5i1z9OhSL3eLKplrRwkSHwh014Or5ESzv++wBQXnVVZMg6nn6gjj71+qa26gX+LHJ4L8eGJ5J8wKWo+QqG65z3cIaL9QmBGnU49RrtnGSDctFcUguzvsiUjTwEMZfTmgU1LZ3t4kPrTkkhN0eOagrzePdXtIynsulVDDlpz2rzwYEcaHuhmFNWjtLDSaPAEinC+0cKthTdrU28zByZBWdaaGgg959lRrshO4VCllcxTLKboUItPgoONhNdMt87NqlU82rKxagAuanWbjH3YgikS8kUKkiWoq2rU7hZY/fTO10g0hVHBC9AW44EAATKChioZMDeTxj4emdG5yHvJXlqqJDRDVyFbO17tLGzC01vzhAMVR4OJTjghQiadGvGNST6WWK3IJfGuqiyt/i56sQv+POK1/RhYVmzAODjmLBW/VvFt7CS/Eke8ORvmLu1aV1i6NAhu9YffX9zXnB4sM3K+hZRftIHvzSgspviY/dc0LZyjDoeMcHLLqLLq87cTY927RMak6Rhk+onrKOFCqm8K2EbK7zrAks2cfXL90m2ilNmI5tf2lzk4CWZF0lMFyFgl9dj9He9UZTKxe57Mna92Q3MyuAQD5RGN15WKtbS/jRNzj6G8+fUSGZLIGiAB9HF8FWo+myV0c2FqoujJKwtFyQ5OWyWFZ0dOEMhgy02/3FLQLz5dFtHG3a3rSFmRETYQfwi2dQnaMZezkBGEOr9K5YckiFuhv1eBAgO4befV5FKB92/zMh/p3aYP5gThxH72s1Cs5n8ae0b1rBpG6
 SxPBboA+
 SNmFzcYrkAl6xyPqs6cc6ZAtLMY2DZ4R+NQYlgAbFkUYYE5EKNc8jRwc2wEO24WJq+PV1Hw0qumn/JA7NrOsz6Cp6WiaiEu9ZT23RxBlHxaP1SFaZQzC7ZIhQiYtAeiBaO4E2Ntrtyo+1pAJDJ0QC3VgXdqIImqbaSi09MpF2VlifEj1v4K0bJ+qM52vnh/A1cOFMBjMFKL9v6vb8nKRcV7R9LpHPuSUF20AjDvXiLpPapVHwvYiT8aE7WIN4RkZB7F+lqpzLHVh07C0seIsiQzT0KcfYdtFraWs2hXVrOpOdIfLWYWxfAa+NAla/2mof0UWDXTpVu4aGJVZUw7TizaqeBLrdya+aQWST2pLC/uk0AtkoIhTDxDSTXK+ng+IBikON3io4BXm5cQrIzTWdris8HL+3iLxgeL9tqSaKLlomsWXVqyx1Rylphygs5xKiOC/Wu+75+5/RRx8DxXUj/wRQad4DQOts3W6nhh5t1oG4pL1i6eg8Q4b/W+wuwBM1Wtfvm08Gv/6Jjbo7EBsAjW8pO/XXvKSIZGbPqxgd7V+joQebF2zeF3N9HQ==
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
of it completes, so on XFS DONTNEED right after writing a new 256 MiB
file left all of it cached. Syncing first avoids this but blocks the
caller, and RWF_DONTCACHE does not help writers using a shared mapping.

Mark the unmapped dirty folios in the range dropbehind before starting
writeback, and the unmapped writeback folios after it, so that writeback
completion drops them as it does for RWF_DONTCACHE writes. Marking the
dirty ones before submission lets their writeback complete in task
context, where they can be dropped. Folios that were already under
writeback and complete in interrupt context stay cached.

Skip the folio extending past EOF, which an appender calling DONTNEED
after each write would otherwise have to read back. Only do this for
regular files on filesystems that support RWF_DONTCACHE: those are
prepared to drop folios at writeback completion, and unlike block
devices, regular files rarely dirty an unmapped folio without its lock,
which would race with the WB_DONTCACHE_DIRTY accounting.

On XFS and ext4, new files and overwrites, written with write() or
through a shared mapping, were then dropped within a second, apart from
the EOF folio; before, most stayed cached.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/fadvise.c        | 60 +++++++++++++++++++++++++++++++++++++++++----
 mm/internal.h       |  1 +
 mm/page-writeback.c | 23 +++++++++++++++++
 3 files changed, 79 insertions(+), 5 deletions(-)

diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff21..6e7b86f072fe84 100644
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
@@ -28,6 +29,43 @@
  * deactivate the pages and clear PG_Referenced.
  */
 
+/*
+ * Folios under writeback cannot be invalidated. Mark the unmapped dirty and
+ * writeback ones dropbehind so that writeback completion drops them, as for
+ * RWF_DONTCACHE writes. Only filesystems that support those can do that.
+ */
+static void fadvise_mark_dropbehind(struct address_space *mapping,
+		pgoff_t start, pgoff_t end, xa_mark_t tag)
+{
+	loff_t isize = i_size_read(mapping->host);
+	struct folio_batch fbatch;
+	pgoff_t index = start;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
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
+			    (folio_test_dirty(folio) ||
+			     folio_test_writeback(folio)))
+				folio_mark_dropbehind(folio);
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
@@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 	pgoff_t start_index;
 	pgoff_t end_index;
 	unsigned long nrpages;
+	bool dropbehind;
 
 	inode = file_inode(file);
 	if (S_ISFIFO(inode->i_mode))
@@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_DONTNEED:
-		filemap_flush_range(mapping, offset, endbyte);
-
 		/*
 		 * First and last FULL page! Partial pages are deliberately
 		 * preserved on the expectation that it is better to preserve
@@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 			 * file cache which is not what was asked.
 			 */
 			if (end_index == 0)
-				break;
-
-			end_index--;
+				start_index = 1;
+			else
+				end_index--;
 		}
 
+		dropbehind = end_index >= start_index &&
+			     S_ISREG(inode->i_mode) &&
+			     (file->f_op->fop_flags & FOP_DONTCACHE);
+		if (dropbehind)
+			fadvise_mark_dropbehind(mapping, start_index, end_index,
+						PAGECACHE_TAG_DIRTY);
+
+		filemap_flush_range(mapping, offset, endbyte);
+
 		if (end_index >= start_index) {
 			unsigned long nr_failed = 0;
 
+			if (dropbehind)
+				fadvise_mark_dropbehind(mapping, start_index,
+						end_index, PAGECACHE_TAG_WRITEBACK);
+
 			/*
 			 * It's common to FADV_DONTNEED right after
 			 * the read or write that instantiates the
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a96e..7a64b5c27f3064 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -626,6 +626,7 @@ static inline void hugetlb_folio_restore_rsv_on_unmap(struct vm_area_struct *vma
 #endif
 int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
+void folio_mark_dropbehind(struct folio *folio);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 5939f781fc5402..13f4408f068d5e 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -2654,6 +2654,29 @@ void folio_account_cleaned(struct folio *folio, struct bdi_writeback *wb)
 	task_io_account_cancelled_write(nr * PAGE_SIZE);
 }
 
+/*
+ * Mark a locked page cache folio dropbehind, and account it in
+ * WB_DONTCACHE_DIRTY if it is dirty.
+ */
+void folio_mark_dropbehind(struct folio *folio)
+{
+	struct address_space *mapping = folio->mapping;
+	struct inode *inode = mapping->host;
+	struct wb_lock_cookie cookie = {};
+	struct bdi_writeback *wb;
+
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	if (folio_test_dropbehind(folio))
+		return;
+
+	wb = unlocked_inode_to_wb_begin(inode, &cookie);
+	folio_set_dropbehind(folio);
+	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
+		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
+	unlocked_inode_to_wb_end(inode, &cookie);
+}
+
 /*
  * Mark the folio dirty, and set it dirty in the page cache.
  *
-- 
2.53.1-Meta


