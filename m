Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 314D1606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:44:05 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 521B66B07A4; Thu, 10 Dec 2026 06:44:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F8F36B07A5; Thu, 10 Dec 2026 06:44:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4360F6B07A6; Thu, 10 Dec 2026 06:44:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1C9FC6B07A4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:44:04 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 90D0C406BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:44:03 +0000 (UTC)
X-FDA: 85527889566.14.12C87FB
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by imf22.hostedemail.com (Postfix) with ESMTP id EE45CC0007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:43:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	spf=pass (imf22.hostedemail.com: domain of donghui@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=donghui@xiaomi.com;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903042;
	b=vCeB/Gu0FgFoDLtgsG3yrFii5NJZtnxIPFw2pdQ8gzUztlnZ7Dfy9lwPYtexn2NzRAId9g
	m8fJtS0pSFYH9haREDFUYZwk3Mkmcwetm9ro6AgAturrdQU2nx0qViyDFyikPPzoU3QtUn
	QF5/OqwcuPUPqvZT2P9R2li0ZRfxZE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0T0mEPjbLd/xd9XFRpCpvpTvql9buPLxAhnaOJR1T50=;
	b=HYMsvdsNDh/B+KwjaLdFu0EdcbCIkQbthu/M20Z5EZVN7d3GP2VApjX07DhloOsBqGX3eB
	+Yg/ZM/Fo+WnQy1r4UkSeb5gF8Thl78hlyPCpJqK0S7VjE8iQxfUZbHcIpb+3DqsGKNsx5
	+Y5ZGO4/YqeYEwfx5y9ENyLnzK8AqUo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	spf=pass (imf22.hostedemail.com: domain of donghui@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=donghui@xiaomi.com;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com
X-CSE-ConnectionGUID: RyHyH7+QR7mEggjMLofEIA==
X-CSE-MsgGUID: leNERDmtTB2YR/dTKDN9+w==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="198570634"
From: Hui Dong <donghui@xiaomi.com>
To: Matthew Wilcox <willy@infradead.org>, Sebastian Andrzej Siewior
	<bigeasy@linutronix.de>, <linux-rt-devel@lists.linux.dev>,
	<linux-fsdevel@vger.kernel.org>
CC: <linux-mm@kvack.org>, Andrew Morton <akpm@linux-foundation.org>,
	<tianxiaobin@xiaomi.com>, <xiaoyaoli@xiaomi.com>, <ningzuobin@xiaomi.com>,
	<ningbo1@xiaomi.com>
Subject: [RFC PATCH v3] mm/filemap: wait for the xarray lock instead of spinning on a frozen folio on PREEMPT_RT
Date: Thu, 10 Dec 2026 19:43:52 +0800
Message-ID: <20261210114352.2936-1-donghui@xiaomi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261208101743.Wu0lGvK9@linutronix.de>
References: <20261208101743.Wu0lGvK9@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJ-MBX06.mioffice.cn (10.237.8.126) To YZ-MBX13.mioffice.cn
 (10.237.88.133)
X-Stat-Signature: f157y1j5j1c3np8kjbemfthwzrd8oo3s
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EE45CC0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796903038-399000
X-HE-Meta: U2FsdGVkX1+dMrG83bqFSEGu9DZMdXTVEsX7v57QBsLFkV8v9BGy893ZdeHUvo0ZiM222Jt/zox6gKvK+jPOUCI/CU4MbC0D9ssoL9UDvGA0casldU1DOOSsRDby9TMwFZJ5IlcWZt3qgysnqrs51eV1IR1OIvRfKIo3F0VGXfU6kDY/oqEoVOtnZ3rlhWKW4Ezz0pDzbVM3Rw14ohlDqd7CDrIL2DUtkepWXXfuFtX3Q/oYeDDB9HjH2TegZiEza0+M45dh+2SFsI8FBbDWVYHmXoY0hgWkQ5frqE2JRhZfokt80qhbtz4pKTbXXESLfgInr961N4JWHDU3qJmzawCtetjUG2Ahoe7IXvmVSQCB9Iqjb86Y5B4XATRQEnABmqbDzYQ7jXyq8vbbp2Uxo+g2/VeFsnjQwVf0c3sc3pcRCFph+q+wZzShz8QM7kCyUCe7VIOJGFIa8dsgXz05YnQ84Q0MvzQwOI16ZuL/arZbmarJwR9p8RbwPFY1xYuc2fxqx0fGdevsRqogwEnGuWVuvRN73kxzooqgYlF4ymT5UyGwRhUNL2alF3l2mQZHdaXCmxH5mXMGmfEr5RDynzsCRaqyM0Yg9QjqA4YZHtM5FLZFgtl8d81M2+IysIGwZQSkZ6lnBowI4lH+Y3wuyjqjctB6gShWuLoloIqIfDitwAvtNPPbN8qwz0IaBha2IGznIXoFKkAsTfLJf7i6sRQVUQRVoZDv1AHWGx3I6Xlv191fRdtO9Bru0NOoMLzmnZ5qVgkizjtzU/6w8vAXw4vp5sgTVD6ioRyk1cvAcXdp0I/7qIE5aM35o0tpJKtBAJSFfY/iFq9beYvPiZJ1yaqpKecJhJbWTZY1zQ2Q+CJLlCqLWBfAzSsphaAzOimX1LUAUb3qYtDxPBPY6LltHPEO060AG8l1cMjNqbsTAFbe1O/8/Bt5wfhaF2mK52MqeQ+zCI4LIw50XBQ3E50
 qfJT0HI2
 0ly1L+QYR4S3XbjH9mPK2Y68AYqw5OapDKOH9x6Y+plwA13smiE1LFHI5SG7K6I0tLNqbYl15TdSa0NVjBhBqwDmC08PtWg/5q6yF7AmL9n+CpfeAkWFqNgnrOv+nAvoX+PZLKWdADJ9t2vacYJqlwlQLkhzXaxZ3HCOQ5Xbo5OCYrhFXPtwWgNbTVqmTUk89h0AEqt6ajZPtJSxPdf5NhGKB0e1nWS0iL6Gq2ybolQuieZM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reclaim and migration freeze a folio's refcount while it is still in
i_pages, under the xarray lock, until it is deleted or replaced.  Without
PREEMPT_RT that window runs with interrupts disabled, so the lockless
lookups that fail folio_try_get() on the frozen folio retry only a few
times.

On PREEMPT_RT, xa_lock_irq() is an rt_mutex that disables neither
interrupts nor preemption, so the window is preemptible.  A SCHED_FIFO
reader can preempt the SCHED_NORMAL holder (reclaim, kswapd) mid-window and
retry on the frozen folio: it never sleeps, so it never joins the rt_mutex
wait list and priority inheritance cannot see it.  A SCHED_FIFO task on
another CPU blocking on the same xarray lock boosts the holder to the
waiter's FIFO priority; the holder and the spinning reader are then
equal-priority FIFO tasks on the same CPU, and SCHED_FIFO does not
round-robin equal priorities, so the holder never runs again.  The reader
also keeps its RCU read side open, which stalls grace periods.

Make a failed folio_try_get() sync with the xarray lock before retrying: the
reader blocks on the rt_mutex, priority inheritance boosts the holder, and
the retry sees the final state of the slot.  This is the same fallback
mnt_get_write_access() uses for mount_lock.  The lock is taken only on
PREEMPT_RT, where blocking replaces spinning, and non-RT kernels compile it
out.  Each lookup annotates the lock up front with might_lock() so lockdep
can catch a lock-order inversion against anything the caller already holds.

These four loops are the only ones in mm/filemap.c that go back to the same
index after a failed folio_try_get(): filemap_get_entry(), find_get_entry(),
filemap_get_folios_contig() and filemap_get_read_batch().
next_uptodate_folio() steps to the next entry instead, so it needs no
change, and ksm_get_folio() has no mapping to wait on.

Tested with a deterministic in-kernel reproducer that forces the race: a
SCHED_FIFO reader is woken inside the freeze -> removal window and looks up
the frozen folio through each of the four loops, while a second SCHED_FIFO
task blocks on the xarray lock and boosts the holder.  Without the patch the
reader spins forever in every loop; with it, every window hit took the wait
path (87k-396k hits per loop), the longest wait was 100 us, and no reader
spun.  A 7.4 hour run under continuous reclaim completed with no stall and
no warning, and a PROVE_LOCKING kernel that took the wait path several
hundred thousand times reported no lock-order problem.

Signed-off-by: Hui Dong <donghui@xiaomi.com>
---
Changes since v2:
- might_lock() is now unconditional and moved ahead of rcu_read_lock(),
  so it also catches lock-order inversions on non-PREEMPT_RT builds.
- The helper is reduced to a bare xas_lock_irq()/xas_unlock_irq() pair and
  renamed filemap_lock_xa_lock(); the xas_reset()/RCU-section dance and
  the preemptible() wrapper are gone.
- Everything is now compiled only under IS_ENABLED(CONFIG_PREEMPT_RT), and
  non-RT kernels compile it out.
- Commit message rewritten to spell out that the preemptor is a SCHED_FIFO
  task and that the task boosting kswapd is a FIFO task on a different CPU.

One thing left as-is per your call, just noting it for the record:
filemap_get_folios() and filemap_get_folios_contig() are exported, so an
out-of-tree caller could in principle reach these loops from an atomic
context and now sleep on the xarray lock where it previously just retried.

__folio_freeze_split_file() already takes xas_lock_irq() before
folio_ref_freeze() and keeps the folio frozen until the page cache entries
are updated, so it needs no change.
---
 mm/filemap.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7b..9d15f8dec 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1913,6 +1913,28 @@ EXPORT_SYMBOL(page_cache_prev_miss);
  * folio_put().
  */
 
+/*
+ * PREEMPT_RT: whoever freezes a page cache folio (step A above) holds the
+ * xarray lock until the folio is deleted or replaced and unfrozen.  Without
+ * PREEMPT_RT that lock disables interrupts, so the lookup loops below that
+ * retry on a frozen folio end quickly.  With PREEMPT_RT the holder can be
+ * preempted by the very task that then retries here, and a retry loop that
+ * never sleeps is invisible to priority inheritance: the holder may never
+ * run again.
+ *
+ * So on PREEMPT_RT, when folio_try_get() fails, lock the xarray once before
+ * retrying: the reader blocks on the rt_mutex, priority inheritance boosts
+ * the holder, and the retry sees the final state of the slot.  The lock is
+ * rare, so the loops tell lockdep up front with might_lock().
+ */
+static inline void filemap_lock_xa_lock(struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
+		xas_lock_irq(xas);
+		xas_unlock_irq(xas);
+	}
+}
+
 /*
  * filemap_get_entry - Get a page cache entry.
  * @mapping: the address_space to search
@@ -1930,6 +1952,7 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	XA_STATE(xas, &mapping->i_pages, index);
 	struct folio *folio;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 repeat:
 	xas_reset(&xas);
@@ -1943,8 +1966,10 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	if (!folio || xa_is_value(folio))
 		goto out;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(&xas);
 		goto repeat;
+	}
 
 	if (unlikely(folio != xas_reload(&xas))) {
 		folio_put(folio);
@@ -2109,6 +2134,7 @@ static inline struct folio *find_get_entry(struct xa_state *xas, pgoff_t max,
 {
 	struct folio *folio;
 
+	might_lock(&xas->xa->xa_lock);
 retry:
 	if (mark == XA_PRESENT)
 		folio = xas_find(xas, max);
@@ -2125,8 +2151,10 @@ static inline struct folio *find_get_entry(struct xa_state *xas, pgoff_t max,
 	if (!folio || xa_is_value(folio))
 		return folio;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(xas);
 		goto reset;
+	}
 
 	if (unlikely(folio != xas_reload(xas))) {
 		folio_put(folio);
@@ -2308,6 +2336,7 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 	if (*start > end)
 		return 0;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2323,8 +2352,10 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 		if (xa_is_sibling(folio))
 			break;
 
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;
@@ -2504,6 +2535,7 @@ static void filemap_get_read_batch(struct address_space *mapping,
 	if (index > max)
 		return;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2512,8 +2544,10 @@ static void filemap_get_read_batch(struct address_space *mapping,
 			break;
 		if (xa_is_sibling(folio))
 			break;
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.25.1


