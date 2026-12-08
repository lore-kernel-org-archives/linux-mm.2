Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D52D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=CQ9j86eh
Received: by kanga.kvack.org (Postfix)
	id BDB7B6B05B1; Tue,  8 Dec 2026 05:30:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8C716B05B3; Tue,  8 Dec 2026 05:30:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA21A6B05B5; Tue,  8 Dec 2026 05:30:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 15F9E6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:22 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 17081A8A41
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:30:21 +0000 (UTC)
X-FDA: 85520446242.11.A0A8748
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
	by imf09.hostedemail.com (Postfix) with ESMTP id ED530140008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:30:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=CQ9j86eh;
	spf=pass (imf09.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru;
	dmarc=pass (policy=reject) header.from=ideco.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796725819;
	b=ShCTXAvGYQfoxYR+gyuLQQjZwWAGRlaV4vtSV4R/ed6n2tTfrbY+v8ITaJJTn1LnR38oUv
	32ElEesSkzA1oLYe2/ToVzzp97PpH0fC3k7jQj6mwuHEEye3u825G3EuYqO4q+lZFDu7QQ
	m6YUdujqJlfyOhJWXZ6SYN4lekEXiag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796725819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=rgM6W8Fy3qs6ipGo1d/0sWOvScvNp7mmi2kQTUbVRH4=;
	b=HksEsb2Y68R5BsYpzvwMdH3rvZQTEPUq0BQXqrbeoGAY04DZGVsiDb3iUmZCKycCp/1sL4
	jrV1L/mPb7VjLkbPfVfkf3753paXyVGBGXM8gHnH0LM7gEXKMYvYqEx/CB9UrWYCErq06f
	AM0bsH88iwugn2uWbiXtfAQ173T/XYI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=CQ9j86eh;
	spf=pass (imf09.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru;
	dmarc=pass (policy=reject) header.from=ideco.ru
Received: from [169.254.254.254] (localhost [127.0.0.1])
	by smtp.ideco.ru (Postfix) with ESMTP id 1DCD920261E4;
	Tue, 08 Dec 2026 15:30:17 +0500 (+05)
Received: from home.mcr.net (unknown [5.165.224.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.ideco.ru (Postfix) with ESMTPSA id D163220261E2;
	Tue, 08 Dec 2026 15:30:15 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru D163220261E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
	t=1796725816; bh=rgM6W8Fy3qs6ipGo1d/0sWOvScvNp7mmi2kQTUbVRH4=;
	h=From:To:Cc:Subject:Date;
	b=CQ9j86ehG7/jnHQAv5Uny3r819kZ8sNyd5RNh8AbssToR779Y6Gic1LBDw5OF9r3F
	 /8gMQnHMmL41u0sil2SVFBwiQ8F7OlIqTImLNmSZNQ8gRTnSd0MdLU36zIDY8pCJpx
	 nm61JlK5RvOf5FXBj5BStukCsEFlC9juyyC3q3u4ZCTAe8U1ZtxwfOA/gMcGSsbULK
	 U/Me0YGTuCjZhsuTAb4pRKnqNe/WpTsIsnbPhCL1VFYl/qS0gYLkTM+O9oPlNHQZzx
	 mCMA8iSPrcEcCcj91oK/d3yrMvQDsFxIvBLyGYNXq/mONOfR8sdXUB0VTckX34O4Gi
	 udq2rC11O1sEA==
From: Andrey Mokrushin <a.mokrushin@ideco.ru>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH v2] lib/test_hmm: don't allocate device memory chunks under mmap_lock
Date: Tue,  8 Dec 2026 15:30:12 +0500
Message-ID: <20261208103012.368377-1-a.mokrushin@ideco.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 65qa8b4fxgonxk4skz9bi4exy8gdoez5
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ED530140008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796725818-46758
X-HE-Meta: U2FsdGVkX19RKygykq2mxmDs8oFS8uOVniACDaDbj+GMkBNk5OA8jzzhdVZC84lx8x4tr7S3q8IEAticceBoxcCAoawrASb7qficSqiAz/jzs4IvYV4yY9rDG5Bo5Lp+HEfWl7RdAlVg3ZUqp8qsIeJPmuwveCndhPiqhTiGZK/5Lz0aTvQt3zDIBqQFuxYfuxsRcYCRFJB+KIe8EfwWUWVlO4hYgnUtN/elZtnTihCA0c8/XE4Cha2YrpJUsnIDq6lucVHBUykCA92CcA8lg3KI8YNxZEMoGQaumRz7ThNbjFDpudPazZr94h2u6VceM8b7RxAdELp0k8hjDGvs3yOMlpv//09VOwjYy5eGCcb7xbhSNN1RWWbens3QdeIQeuGRiRIKcTx6vix2y0zbuXVFRPgkIvAvJBhHhJIwHR2RRvYzdTcJi/qF24zUcsMe1y+I9nXGEGNy1D0pvjNshgA+e9JqzhuA/Jj9/7/ujU4gO3yM8E1HvViVknTUhqGulks7uFrSaGjtZDrlZDPQZA0VT4Y2ihhRrz9ujF0Eaxyeop0kdI37wHr0DdK52+6hHruoKMMIiZV4J8If2jhJ2M0gXFtPieZ6tOEQNemvcC/XAqzesRb3H4lFrKRxjnyoq1w0hXvT4eImonZ+8vYf5i3E1lu9Vouqx+0fUjhvk1jnXIJUbTfp7NT8uFBVQR09M6H47A/6ZXOUzjfxwDBrUBdCFpAdOtiTV4g6ByxcNDFRjpB88z9sWHPdvns1wkHOr4aAzsyOHvqLPz/52k4YXA1IYip5wPxXjDWCK/Iqh9tS4KwgDEYGmTcol0bOzCPFYZLWmhPVEBo+d0aa+YVkCzH1XzR3mcLwvU/DVXX1/ksSi04htqzFUYkyBkefc5WtD1Kv6XQ3WgivT3FWnsWVhNq7Ss/CswsAOYWhbCUEsCVTIgD9OuLvtVP9xr6p54NcmYHfDbNWo8dLk5IMBdn
 zGcioNfN
 d4s2gbeFo5s87ZODZsSiCL4HVE6BFuYMqjDqsQm6KWCDuGulBdDZ6k/WbR1tXhxChFFNOJD2dc+d05yKvKIVquS9wwJWMKziNWhacI7kfrs7P+1BgUKCnsUaWTSb4Rrwn8XG0m/vt/d/eofy1rIdUohzd15mhFjNOA/wx+7JkixSvMELBCSPA7ZI0J8X+HimVefxPAWtGCeh3ygMeTF6tFW4P1+addjXtCO7nADYPtFeTEJvsk6i7B1GnKfqFQSmQqny5DY+PjJjjyKN6vpVPx0ef5BiNfOAnXQOpWFag2xyZ6akF4MO0UC5x6QqetgcpMNyXZ6/y10pEwKZNNKtWzUxCou5PTYH/AdkRw1vGupwetBbduz2vW/GVeDEHXE6h4ORiu7kewEk7u/NzX8q92LfUWNzWnFqSNktkADiZ3NQOiF2paaJWZBcDOU3rT/zxxYEq6H2l5Zvv836oz87NpVgSNi/z1rW5KJBRWVP+ERMbXTbZ/vnVhNahRkviQlCNNz7pdlpz0sdNgE/KTL0NNRPFD3H2mB2m8BRtmTlRGx0+CPQl1C/tqOrtVKjoA2l9LnNBWZHsuVtPos96aolZmk0mnrRXM5aAOqFRuOAEcPiajxbjfOKQsavi2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
and, when the device runs out of free pages, dmirror_devmem_alloc_page()
allocates a new chunk with memremap_pages(), which takes
cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
Lockdep reports it while running hmm-tests after a task has been moved
into a cpuset with a different set of memory nodes:

  WARNING: possible circular locking dependency detected
  hmm-tests is trying to acquire lock:
   (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
  but task is already holding lock:
   (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]

  Chain exists of:
    &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock

The deadlock is real if a CPU hotplug writer is waiting on
cpu_hotplug_lock at the same time.

Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
free list to dmirror_migrate_to_device() instead, which allocates the
missing chunk after dropping mmap_lock and retries the current range.
Pages that were already migrated are skipped on the retry, as they are
no longer system memory.

A new chunk may bring no free huge pages: HPAGE_PMD_SIZE may be larger
than DEVMEM_CHUNK_SIZE, and a DEVICE_COHERENT device has a single fixed
range that is already in use. Then split huge pages into base pages on
the retry, as the old code did when allocating a huge page failed. Take
the base pages for a split all at once under the device lock, so the
split is never left half done.

Found by Linux Verification Center (linuxtesting.org).

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
---
Changes in v2:
- When a new chunk brings no free huge pages, split huge pages into base
  pages on the retry, instead of retrying forever (HPAGE_PMD_SIZE larger
  than DEVMEM_CHUNK_SIZE) or leaving them unmigrated (DEVICE_COHERENT).
- Take the base pages for a split all at once under the device lock.
  v1 checked for free pages and took them later, so it could race with
  another user of the device and leave a split half done.
  Both reported by Sashiko.
- Link to v1: https://lore.kernel.org/r/20261202061535.38176-1-a.mokrushin@ideco.ru

The analysis of the lockdep report, the fix and the changelog were drafted
with an AI coding assistant (Claude Code); it was also used to run the
tests below. I reviewed the change, checked the results and take
responsibility for the patch.

Tested on mm-unstable 6e088131615 in QEMU with 2 NUMA nodes and lockdep:
cpuset.mems of a cgroup holding a task is changed, then hmm-tests is run.
  without the patch: the circular locking report above, 2 of 2 runs;
  with the patch: no lockdep reports, 2 of 2 runs; hmm-tests 39 passed,
  0 failed, 39 skipped (no DEVICE_COHERENT).
DEVICE_COHERENT, with two 256M ranges reserved by memmap= and passed as
spm_addr_dev0/1: with the patch 69 passed and 9 failed (snapshot,
hmm_gup_test, hmm_cow_in_device, migrate_multiple and others), with no
oops and no lockdep reports. Without the patch the same 9 fail plus
migrate_mixed, and the kernel hits a NULL pointer dereference in
dmirror_migrate_to_device(). v1 (on mm-unstable 890dc639d8a) failed 8
more than the base (migrate, migrate_fault, migrate_release,
anon_write_child and migrate_anon_huge_*).
Not tested with HPAGE_PMD_SIZE larger than DEVMEM_CHUNK_SIZE.

 lib/test_hmm.c | 200 +++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 168 insertions(+), 32 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 8ab6b3ea0e5..15c4659825a 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -664,7 +664,7 @@ static int dmirror_write(struct dmirror *dmirror, struct hmm_dmirror_cmd *cmd)
 }
 
 static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
-				  struct page **ppage, bool is_large)
+				  bool is_large)
 {
 	struct dmirror_chunk *devmem;
 	struct resource *res = NULL;
@@ -760,29 +760,9 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
 		pfn++;
 	}
 
-	ret = 0;
-	if (ppage) {
-		if (is_large) {
-			if (!mdevice->free_folios) {
-				ret = -ENOMEM;
-				goto err_unlock;
-			}
-			*ppage = folio_page(mdevice->free_folios, 0);
-			mdevice->free_folios = (*ppage)->zone_device_data;
-			mdevice->calloc += HPAGE_PMD_NR;
-		} else if (mdevice->free_pages) {
-			*ppage = mdevice->free_pages;
-			mdevice->free_pages = (*ppage)->zone_device_data;
-			mdevice->calloc++;
-		} else {
-			ret = -ENOMEM;
-			goto err_unlock;
-		}
-	}
-err_unlock:
 	spin_unlock(&mdevice->lock);
 
-	return ret;
+	return 0;
 
 err_release:
 	mutex_unlock(&mdevice->devmem_lock);
@@ -795,8 +775,50 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
 	return ret;
 }
 
+#define DMIRROR_NEED_PAGES	BIT(0)
+#define DMIRROR_NEED_FOLIOS	BIT(1)
+
+/*
+ * Allocate the device memory that dmirror_migrate_alloc_and_copy() ran out of,
+ * without holding mmap_lock. Returns true if the range should be retried.
+ *
+ * A chunk may bring no free huge pages: HPAGE_PMD_SIZE may be larger than
+ * DEVMEM_CHUNK_SIZE, and a DEVICE_COHERENT device has a single fixed range
+ * that is already in use. Then *no_large is set and huge pages are split into
+ * base pages on the retry. It is set at most once, and every other retry
+ * follows a successful chunk allocation, so the retries are bounded.
+ */
+static bool dmirror_add_chunks(struct dmirror_device *mdevice,
+			       unsigned int need, bool *no_large)
+{
+	bool retry = false;
+
+	if (need & DMIRROR_NEED_FOLIOS) {
+		bool have_folios = false;
+
+		if (!dmirror_allocate_chunk(mdevice, true)) {
+			spin_lock(&mdevice->lock);
+			have_folios = mdevice->free_folios;
+			spin_unlock(&mdevice->lock);
+		}
+		if (!have_folios)
+			*no_large = true;
+		retry = true;
+	}
+	if ((need & DMIRROR_NEED_PAGES) && !dmirror_allocate_chunk(mdevice, false))
+		retry = true;
+	return retry;
+}
+
+/*
+ * Called with the mmap_lock of the mirrored mm held, so it must not allocate
+ * a new chunk: memremap_pages() takes cpu_hotplug_lock, which nests outside
+ * of mmap_lock (e.g. cpuset_attach() -> mpol_rebind_mm()). If the free list
+ * is empty, *empty is set and the caller allocates a chunk after dropping
+ * mmap_lock.
+ */
 static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
-					      bool is_large)
+					      bool is_large, bool *empty)
 {
 	struct page *dpage = NULL;
 	struct page *rpage = NULL;
@@ -828,8 +850,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
 		spin_unlock(&mdevice->lock);
 	} else {
 		spin_unlock(&mdevice->lock);
-		if (dmirror_allocate_chunk(mdevice, &dpage, is_large))
-			goto error;
+		*empty = true;
+		goto error;
 	}
 
 	if (rpage && order)
@@ -847,8 +869,75 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
 	return NULL;
 }
 
+/*
+ * Take @nr free device pages to split a huge page into, all or none: a partial
+ * split would leave some subpages of a compound entry without a destination.
+ * The pages are linked through BACKING_PAGE(page)->zone_device_data, which the
+ * caller overwrites as it walks the list. Returns NULL if there are not enough
+ * free device pages and ERR_PTR(-ENOMEM) if the backing pages can't be
+ * allocated. Like dmirror_devmem_alloc_page(), never allocates a chunk.
+ */
+static struct page *dmirror_devmem_alloc_pages(struct dmirror *dmirror,
+					       unsigned long nr)
+{
+	struct dmirror_device *mdevice = dmirror->mdevice;
+	struct page *first, *last = NULL, *dpage, *rpage, *next;
+	LIST_HEAD(rpages);
+	unsigned long i;
+
+	if (dmirror_is_private_zone(mdevice)) {
+		for (i = 0; i < nr; i++) {
+			rpage = alloc_page(GFP_HIGHUSER);
+			if (!rpage) {
+				first = ERR_PTR(-ENOMEM);
+				goto free_rpages;
+			}
+			list_add(&rpage->lru, &rpages);
+		}
+	}
+
+	spin_lock(&mdevice->lock);
+	first = mdevice->free_pages;
+	for (i = 0, dpage = first; i < nr && dpage; i++) {
+		last = dpage;
+		dpage = dpage->zone_device_data;
+	}
+	if (i < nr) {
+		spin_unlock(&mdevice->lock);
+		first = NULL;
+		goto free_rpages;
+	}
+	mdevice->free_pages = dpage;
+	mdevice->calloc += nr;
+	spin_unlock(&mdevice->lock);
+	last->zone_device_data = NULL;
+
+	for (dpage = first; dpage; dpage = next) {
+		next = dpage->zone_device_data;
+		zone_device_folio_init(page_folio(dpage), page_pgmap(dpage), 0);
+		rpage = list_first_entry_or_null(&rpages, struct page, lru);
+		if (rpage) {
+			list_del(&rpage->lru);
+			dpage->zone_device_data = rpage;
+		} else {
+			rpage = dpage;
+		}
+		/* rpage is BACKING_PAGE(dpage) */
+		rpage->zone_device_data = next;
+	}
+	return first;
+
+free_rpages:
+	list_for_each_entry_safe(rpage, next, &rpages, lru) {
+		list_del(&rpage->lru);
+		__free_page(rpage);
+	}
+	return first;
+}
+
 static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
-					   struct dmirror *dmirror)
+					   struct dmirror *dmirror, bool no_large,
+					   unsigned int *need_chunk)
 {
 	const unsigned long *src = args->src;
 	unsigned long *dst = args->dst;
@@ -861,6 +950,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 		bool is_large = *src & MIGRATE_PFN_COMPOUND;
 		int write = (*src & MIGRATE_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
 		unsigned long nr = 1;
+		bool fail_alloc = false;
 
 		if (!(*src & MIGRATE_PFN_MIGRATE))
 			goto next;
@@ -877,9 +967,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 
 		if (dmirror->flags & HMM_DMIRROR_FLAG_FAIL_ALLOC) {
 			dmirror->flags &= ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
+			fail_alloc = true;
 			dpage = NULL;
-		} else
-			dpage = dmirror_devmem_alloc_page(dmirror, is_large);
+		} else if (is_large && no_large) {
+			dpage = NULL;
+		} else {
+			bool empty = false;
+
+			dpage = dmirror_devmem_alloc_page(dmirror, is_large,
+							  &empty);
+			if (empty) {
+				/* Retried after a new chunk is allocated */
+				*need_chunk |= is_large ? DMIRROR_NEED_FOLIOS :
+							  DMIRROR_NEED_PAGES;
+				goto next;
+			}
+		}
 
 		if (!dpage) {
 			struct folio *folio;
@@ -897,9 +1000,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 				nr = folio_nr_pages(folio);
 			}
 
-			for (i = 0; i < nr && addr < args->end; i++) {
-				dpage = dmirror_devmem_alloc_page(dmirror, false);
+			nr = min(nr, (args->end - addr) >> PAGE_SHIFT);
+			dpage = dmirror_devmem_alloc_pages(dmirror, nr);
+			if (IS_ERR_OR_NULL(dpage)) {
+				/* Retried after a new chunk is allocated */
+				if (!dpage)
+					*need_chunk |= DMIRROR_NEED_PAGES;
+				if (fail_alloc)
+					dmirror->flags |= HMM_DMIRROR_FLAG_FAIL_ALLOC;
+				goto next;
+			}
+
+			for (i = 0; i < nr; i++) {
+				struct page *next_dpage;
+
 				rpage = BACKING_PAGE(dpage);
+				next_dpage = rpage->zone_device_data;
 				rpage->zone_device_data = dmirror;
 
 				*dst = migrate_pfn(page_to_pfn(dpage)) | write;
@@ -909,6 +1025,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 					copy_highpage(rpage, src_page);
 				else
 					clear_highpage(rpage);
+				dpage = next_dpage;
 				src++;
 				dst++;
 				addr += PAGE_SIZE;
@@ -1310,6 +1427,8 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	int ret;
 	unsigned long *src_pfns = NULL;
 	unsigned long *dst_pfns = NULL;
+	unsigned int need_chunk;
+	bool no_large = false;
 
 	start = cmd->addr;
 	end = start + size;
@@ -1350,10 +1469,27 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 			goto out;
 
 		pr_debug("Migrating from sys mem to device mem\n");
-		dmirror_migrate_alloc_and_copy(&args, dmirror);
+		need_chunk = 0;
+		dmirror_migrate_alloc_and_copy(&args, dmirror, no_large,
+					       &need_chunk);
 		migrate_vma_pages(&args);
 		dmirror_migrate_finalize_and_map(&args, dmirror);
 		migrate_vma_finalize(&args);
+
+		/*
+		 * Out of free device pages: allocate a chunk without holding
+		 * mmap_lock and retry the rest of this range.
+		 */
+		if (need_chunk) {
+			bool retry;
+
+			mmap_read_unlock(mm);
+			retry = dmirror_add_chunks(dmirror->mdevice, need_chunk,
+						   &no_large);
+			mmap_read_lock(mm);
+			if (retry)
+				next = addr;
+		}
 	}
 	mmap_read_unlock(mm);
 	mmput(mm);
@@ -1899,7 +2035,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
 		goto put_device;
 
 	/* Build a list of free ZONE_DEVICE struct pages */
-	ret = dmirror_allocate_chunk(mdevice, NULL, false);
+	ret = dmirror_allocate_chunk(mdevice, false);
 	if (ret)
 		goto put_device;
 
-- 
2.43.0



