Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5F12606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mg8DWIM6
Received: by kanga.kvack.org (Postfix)
	id 570B16B05B4; Mon,  7 Dec 2026 14:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 521446B05B5; Mon,  7 Dec 2026 14:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45E656B05B7; Mon,  7 Dec 2026 14:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D00166B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:59:04 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 664A6A8894
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:04 +0000 (UTC)
X-FDA: 85518250608.21.85F9B92
Received: from mta0.migadu.com (out-116.mta0.migadu.com [91.218.175.116])
	by imf05.hostedemail.com (Postfix) with ESMTP id 651DA10000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mg8DWIM6;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.116 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673542;
	b=TDBxHh62RbYoNn4dYfGGAKgy3rDjbElOYkDaNUKTYojZUkwf5KXOw6+AG9MXjn1L4M1raN
	YU9dxrcw4OBVzECLvBkmVGzjh9qhQtF9ewduzDRGcGKc3Eilxl4Lr7fm6A69vPReN+24BD
	xo4tV69EJX9XCGffJ66USGeE1ABh/uw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hv4WTY7LaIFTKwHMhSlDwI3mW/YFxxUwFTlImyLY6QU=;
	b=HgSFYJpvyPp5i+myEhvXJIoUIfFEZ8qtgvkvO/f3lAiQEHRf8NhL6K/f4KDNPu9BQKHbhm
	bBy73zJXN3d31WrWQUFtpw9XEo60YDBQk1rTwrmV9nbsKmw9P67wiWvWKumlS6lrbotVF5
	jBO1sXGoQkj3VfPbZCl0pwm9G0AO7q8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mg8DWIM6;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.116 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RDX+NswDIa/C+7b8gwCBmnvkTF4IUDsEPIbqdbQ4mDo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673541; v=1; x=1797278341;
 b=mg8DWIM6CFOvasP+ZyXN0ZCJNj9y35aIRtRF2bRFE7jXbJqk2HBQp+UBMTQlS8BDf4+zTugq
 SIcGAxUiA4X01Hpl8JBR5RKRdYIj3ka49MXx7B/LDd89ounS5sypfiKV4IlHGxJy7meo7RRAQj1
 T+zxzhPrnm0ZIQK74nWcxghc=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 53f51ee39f3ce987;
	Mon, 07 Dec 2026 19:59:00 +0000
X-Mizu-Trace-ID: 53f51ee39f3ce987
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
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean folios
Date: Mon,  7 Dec 2026 11:58:05 -0800
Message-ID: <20261207195856.2262491-2-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pm13dwf569wpx8x39menh96icjbam1b3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 651DA10000D
X-HE-Tag: 1796673542-683988
X-HE-Meta: U2FsdGVkX18vtf959dsP7M8KG81tU1N5I6CvvOonuA+bU3+4H1lrAWXIcWeUpytOEG7Pf84dLrWsm5hGLrMmpNl8M/eI8VgCsL9p3Uh1zNCrBEYhVm9oVpBzd7MuMxK1Ubr3ZoBu7rvKpxz3rgFUFnQDq1ZYhwrSaJH0qSOnSqAPbQRms0A1l+hkHVjXu+8LnyEtmWdagLL/MAd08IBj1iZR6WKZsnBCyYY3Kht5GosEuYN3A6KVxucsRhXYzFuhnZTdA0VAm8s8RQ7BE6Ds6Cj6Snwk63vrkhuYZB4lv9fGoTMxV3f4YnqyorqABPLbg6xDsNOoBpuJnZNoD2rUFcIZMDJh61nxxgMgagoggIbqzlXrTV35Wu/L8wdL0E95fvDbumbUzkQFuND8ck2AZNws+PO2UQDY2OwIAUFIyOdto6qwkTarERnN+NxJ/qC1SKww5/8I/FAD9RIFMj4eS63hrgplDyUVpDYzZiJWyP9gkfBOlnrd7DplNRdgiQFAex39awMFQkekaB9AdE0NT5jokud4EMSs9AVoVR98yuvc/vcJLcCMHbKJhMvLaJ0AQtW4Rxu2CJVIJjMs3w2As5SO+UZ3Ju890M71GhH2zZuNrZ5vMxBa/Ifoj/H8gOJX779+Zym8MYDdOooxzWDZqSI8taVi3GbCkNNyN4RgtPZCAl6gcsjKISQmjnvuhhWANTrN9KLwUtawNDkLm/0vvSjFbrGVrAJBcuI2ljQJrfv9m4Ls7KUS7xcPZ8YAc35PieZl93b0JyKzyiqPkE6rupKQMISL3qQuNzQd0d/kbxDPEKhlJGOP1VeYgbLYfIV6mHkkg60zIZH2q3fgELH0dAZfD7KyF4yo06MYm/VWfMgnH6cI0+yEM+ESi1Kwu6tdjn7ZeOJbtDRAT+/VE3DddbCVQzyc5iD31r0kp4hcoO2DaaKF5qv7U0vWjGBk7apmqnDcWN9vtg2d4eHOdPy
 T70p+moS
 hihTE9aY1nAWdJSYDzhV5Rsdtm5y+gQ71N+neI3gweTnqK9fqp60T3FyoPJAjOyrme9bXFQZMNg+IHSrH3Y99qaJg5o73/Ukn0nr+5tEEWDwl1LTR5RrpFe08EKebi35cw1kanAziBhmcI+NH6Dd3e8JDu8rAFyy/lkZTXmC6SvJ1Ka31S+TH3ax64YCjA3/t05tT9OF4kcxUqmgtnjFu16lHqNYS7CQ9Qojc3/5Ri+PLWGpbaLgji9M5++dynPFYH48gRN6L+iZUzhDjLkfmr0NF1hvXF/kde50UOcTs3rL4xtAwRr5eq3GzLUa3rhu464cqWEW8bCSpwjfDMb8EiHjXTT1CS4D3FbwwoEEXGdFPclu9Vz1JHZ3W5CnMaLo3vpQ0fDrm8gp0SaaCD1/raM3dgn+o7zDVO83iwWzVNCPKlJPXUE3O9oTeqPLp9Y50ijiMvibh6ArNbMWXkIWPLGqukJUsa61GyNiq8oG3/3YgakopMAiT3L2zo3tow0JgUCw4mPbhzCK3m/bIAOM0TbmYc0a0dNg2EfGSjurmLcVoQqBZwKpG/IIXu5MskoKsXn7qug3UpcR490s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lookups without FGP_DONTCACHE clear PG_dropbehind, without the folio
lock unless FGP_LOCK is passed, and decrement WB_DONTCACHE_DIRTY if the
folio is dirty. filemap_end_dropbehind() clears it holding only the
folio lock. But dirtiers set PG_dirty before taking the i_pages lock to
account the folio, some without the folio lock, so for a dirty folio it
can't be told whether it has been counted yet. The counter drifts, and
RWF_DONTCACHE writes then ask the flusher for the wrong number of pages.

Clear the flag only on clean folios, holding the folio lock and the
i_pages lock, and leave the counter alone. A racing dirtier has then
either set PG_dirty first, and the flag stays, or accounts the folio
after the flag is gone.

Lookups without FGP_LOCK leave the flag alone on a folio they can't
lock. A buffered write or a fault on a folio still dirty from an
RWF_DONTCACHE write no longer keeps it cached: unless still mapped, it
is dropped after writeback, as it already is when only read with read().

With RWF_DONTCACHE writes, plain writes and faults on the same files
for five minutes, WB_DONTCACHE_DIRTY was left at -20 to -282 pages
after sync and umount on ext4 with data=journal and on XFS. With this
change it was 0.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 57 +++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index b529d7511cbd10..2e8ad06bb271fd 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1635,6 +1635,42 @@ int folio_wait_private_2_killable(struct folio *folio)
 }
 EXPORT_SYMBOL(folio_wait_private_2_killable);
 
+/*
+ * PG_dropbehind may only change on a locked folio that is clean under the
+ * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
+ * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
+ */
+static bool filemap_clear_dropbehind(struct address_space *mapping,
+				     struct folio *folio)
+{
+	unsigned long flags;
+	bool cleared = false;
+
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	if (!folio_test_dirty(folio))
+		cleared = folio_test_clear_dropbehind(folio);
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+	return cleared;
+}
+
+/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
+static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
+					    struct folio *folio, fgf_t fgp_flags)
+{
+	bool locked = fgp_flags & FGP_LOCK;
+
+	if ((fgp_flags & FGP_DONTCACHE) || !folio_test_dropbehind(folio) ||
+	    folio_test_dirty(folio))
+		return;
+	if (!locked && !folio_trylock(folio))
+		return;
+	filemap_clear_dropbehind(mapping, folio);
+	if (!locked)
+		folio_unlock(folio);
+}
+
 static void filemap_end_dropbehind(struct folio *folio)
 {
 	struct address_space *mapping = folio->mapping;
@@ -1643,9 +1679,11 @@ static void filemap_end_dropbehind(struct folio *folio)
 
 	if (folio_test_writeback(folio) || folio_test_dirty(folio))
 		return;
-	if (!folio_test_clear_dropbehind(folio))
+	if (!mapping) {
+		folio_clear_dropbehind(folio);
 		return;
-	if (mapping && !folio_mapped(folio))
+	}
+	if (filemap_clear_dropbehind(mapping, folio) && !folio_mapped(folio))
 		folio_unmap_invalidate(mapping, folio, 0);
 }
 
@@ -2105,20 +2143,7 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 
 	if (!folio)
 		return ERR_PTR(-ENOENT);
-	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
-			struct inode *inode = mapping->host;
-			struct bdi_writeback *wb;
-			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
-
-			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-			unlocked_inode_to_wb_end(inode, &cookie);
-		}
-	}
+	filemap_lookup_clear_dropbehind(mapping, folio, fgp_flags);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.53.1-Meta


