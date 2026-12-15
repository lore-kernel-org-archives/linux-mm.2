Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B65C6606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=Nfc3VKky
Received: by kanga.kvack.org (Postfix)
	id 423236B00EF; Tue, 15 Dec 2026 05:14:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D4126B05B1; Tue, 15 Dec 2026 05:14:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C42A6B05B2; Tue, 15 Dec 2026 05:14:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BF8BD6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:14:23 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8CAECC06A6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:14:22 +0000 (UTC)
X-FDA: 85545807564.16.8D17446
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
	by imf04.hostedemail.com (Postfix) with ESMTP id 67F5540008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:14:20 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=Nfc3VKky;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf04.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797329661;
	b=C1yOD/ADyO6rvzGTw1qpiwNwnZ0JOV41V/I/L9S2nYg9Ifr5Ba7EQDSOPbFsV+7gqZmVh8
	ptjzdE2pM8wTB1JFpUWAgoAAgWSRedt0At7lHU7BrN3VxJ9ZjqnnfbZbouotS7Oz1GMduI
	FWY5w0B9xUzj8Rr+PfMbEcrMHU/KJuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797329661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ZRqu1/nbr+RvI/1MSVY4GEz/Tw4RyXcoCARiKwptCqA=;
	b=Nb+koBdKeTxI3fVrleaZVH0AI69fT8sSPMYcnMzv7tdaQ8elb2qczCirhq3o9Qig8E98va
	oXNP7Stau3w3aNm1cUVFF8avfoj6Bu/pfmokcqmHXhgm+JGfgYiSobHRudh/+fn8y1kL9t
	L+yh7AgXp2R4WFXx3ftwfcX1/rV9JrM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=Nfc3VKky;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf04.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
Received: from [169.254.254.254] (localhost [127.0.0.1])
	by smtp.ideco.ru (Postfix) with ESMTP id E3236203B67B;
	Tue, 15 Dec 2026 15:14:17 +0500 (+05)
Received: from home.mcr.net (unknown [5.165.224.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.ideco.ru (Postfix) with ESMTPSA id 42D28203A309;
	Tue, 15 Dec 2026 15:14:14 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru 42D28203A309
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
	t=1797329655; bh=ZRqu1/nbr+RvI/1MSVY4GEz/Tw4RyXcoCARiKwptCqA=;
	h=From:To:Cc:Subject:Date;
	b=Nfc3VKky+eammy2h0kV0DxhUinJQD9Twn9BLK/skry9qQvxGTAB84Dq19GrvqpCep
	 p/a8GI/fO4l5afKUiJSeZ/qXQuQH9uyhWxa16HOOqkTOCgrLBtcN4iGWZSqU+JuLXx
	 vbewOWg5iHKpyzS+qIFCqX55QPojI3FxrJYkK9Wr8ZjNhKcZCy5eF4cFU9PSLWV+aj
	 c5R734vT7fXK8g2rOAL17dEcSQStGWzPwCY+v9deT8WkcwXtg9ThJUY4rSEclV7v+c
	 2sTiSQ/d8pn6fHX5FxOf6i0cDMNYWGm6Y+XojjlHoraCiN6+08ojDynk6h7YJojkUE
	 Cz/hwIE7KN/ig==
From: Andrey Mokrushin <a.mokrushin@ideco.ru>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH v3] lib/test_hmm: don't allocate device memory chunks under mmap_lock
Date: Tue, 15 Dec 2026 15:14:08 +0500
Message-ID: <20261215101408.79581-1-a.mokrushin@ideco.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: fpi7cnejqhr4u7w3d79s8qjnojugm6ru
X-Rspamd-Queue-Id: 67F5540008
X-HE-Tag: 1797329660-796508
X-HE-Meta: U2FsdGVkX18+QJ6ZXg0kXhQ/vgLq5cjvxTifGw8Z7UclY57mJl3rltt5pY9iryN2Wth021whbtHbuHwBmHmlXrBHeDxiFFzd3J4leggUCa3EHlDtxlhxH9CeTv+13bBBBLXklWfhL6yTI2GBNNSWDzgKGvCwwQVPYnnuZl6qkcG//1r68ZmQXAIKAOFJ8As9q9hxdyD4fAq39f1WrgeMF6FCTOIvlxqHVU6sUY1AVdq7BRRPElzt+NrCIJmhe2KzMB4XgLIjrmlyzgZrQzpPqpc+Nc2Q38K6/d3XK7kpu9K3KwDuwhCpj91/6GObzZDmKM0fEmMC2oJdL4Fn/P4y7/Njfj3zuX1bKFm3yUy/vGGJzDLVkGA+aZoMltiBMgf2nsT2lkl6EbqZ480DzQbmfaU8vy+LzhV5dquiINb0N6T2xpmrDBFa2Ne92GIbp1g11dTkfNK9pMORFDSTdupnwQdKq195JOKSSz5qh0Ije6yT8g0v2bwuLOXyfNOsIExZXXB/1ykrxkuR7jY94amt7Im2nOymg+lTSnzquqCBcAFdXqACEe+mY8a7SANLE37cu/cOFzrE/W/bRHB61Gv8YDCbif6hEiSX3zZFJ7w++BBB4jXsBFn/EN65qTf9/HZNl0DLWJR5YoyoDvrqgnRSSfv+JRDbxYtaNYnjyk0xq0bqiV4o6tVN89ggvPafdSiHB4Gx/BX8OAp/RQW09qViGJWZB34T/8x2+NCmxh5LTbw3+h0+4z1lvTm1JPh8ddAfHDjX1qxuWmpZDU0pLMC+Dzo+ccvGZR83aNRJPCDKEXgUVx2HvpWbTrD6aXjHXNnA+yjNsD3Wnd2boNQPnRza38Y7sOL+bkjgHFtTYfxji6sKM7Cg6RNT05ktkqh1UQ1rX05ckCutZ4iPlunoxEVAn/ZGHdWprQ4CF6uf5bAt6QcI6rux2ObZ41rWPmu6mwGKbYLOTeulmQM7dRfQbBz
 ICPdsgTx
 qggM60OtQ+cNH4Z0qow7ZRI/CW4Ntx2/Ky6fLVcxBd3ivvYEIxsHWwP6XYY4jy0xm7DBFz81rUI3nvI2hbjXJy3xg7lg+krrf+aU+Yo/WPDW9v/HZpqb/X9E6e9gf3SupVK7jw8DaUKFNuEJLWfEGz1J+pliKzLhqoO8WPAHcHpTXLW4EuhAj6lXxwOz2J7esos1FaZ9GSqxSCjI8WGF2UFAQN7PasbUW9pc3qOmuF4I4AwGaf3SjgwpCF6rcppgMOpF3OMgdRS4DNrNusTAvg6uiXDm8CWaXE3N18Iz9eFHErL33wqFLdPVJxoBWb57VtwTjHi7W05p7WDhoC+Q0/ZH/m79y5HVSKolpBwESx+UCrY8XgKUG5yjS2uPlQIU0tF+WvisojeBYLd8CmUzDNLX/XgLaZv3li+FUAZ2SJsqd1PriPg1lOJiqTDPMdmfgWyLepNKyLvkHeEzAwhz7mX6mJUtdoK5VCi3w7PWhvJFS4BxRGNgDjhVdbP9geSIr9QGV3xUWJlNyBoeSSpPUEhIxUQ/SEVDlz4NR5V1yXTCkUDrbG28dIJ/H7jqwEOHo4kca9YwkjFYXPRh6tH41+954gJCjfA0tk+McoJjyp7NFbhnaoLF/Se2JnkfLjhGLCObNCwBBSHhe+J7n0CrXnyn5Ruyb3ehd7SuIP9kmGLsDuFo=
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
Changes in v3:
- Take the device pages off the free list before allocating the backing
  pages, and put them back if that fails, so a short free list no longer
  costs nr page allocations. migration_lock, held by the caller, keeps
  their chunk from being removed in between; assert it.
- Re-arm HMM_DMIRROR_FLAG_FAIL_ALLOC only when the range is retried.
  v2 re-armed it inside the loop, so it leaked into later migrations
  when the backing pages couldn't be allocated or no chunk could be
  added, and a later entry of the same batch could consume it before
  the retry.
  Both reported by Sashiko.
- Rebased on mm-unstable fb6b8653b5d, lib/test_hmm.c is unchanged.
- Link to v2: https://lore.kernel.org/r/20261208103012.368377-1-a.mokrushin@ideco.ru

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

Tested on mm-unstable fb6b8653b5d in QEMU with 2 NUMA nodes and lockdep:
cpuset.mems of a cgroup holding a task is changed, then hmm-tests is run.
  with the patch: no lockdep reports, 2 of 2 runs; hmm-tests 39 passed,
  0 failed, 39 skipped (no DEVICE_COHERENT);
  without the patch (on mm-unstable 6e088131615 with the same
  lib/test_hmm.c): the circular locking report above, 2 of 2 runs.
DEVICE_COHERENT, with two 256M ranges reserved by memmap= and passed as
spm_addr_dev0/1: with the patch 69 passed and 9 failed (snapshot,
hmm_gup_test, hmm_cow_in_device, migrate_multiple and others, the same
as with v2), with no oops and no lockdep reports. Without the patch the
same 9 fail plus migrate_mixed, and the kernel hits a NULL pointer
dereference in dmirror_migrate_to_device().
Not tested with HPAGE_PMD_SIZE larger than DEVMEM_CHUNK_SIZE, nor with
the backing page allocation failing.
 lib/test_hmm.c | 217 +++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 185 insertions(+), 32 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 8ab6b3ea0e5..24d18d471c2 100644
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
@@ -847,8 +869,84 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
 	return NULL;
 }
 
+/*
+ * Take @nr free device pages to split a huge page into, all or none: a partial
+ * split would leave some subpages of a compound entry without a destination.
+ * The pages are linked through BACKING_PAGE(page)->zone_device_data, which the
+ * caller overwrites as it walks the list. Returns NULL if there are not enough
+ * free device pages and ERR_PTR(-ENOMEM) if the backing pages can't be
+ * allocated. Like dmirror_devmem_alloc_page(), never allocates a chunk.
+ *
+ * The device pages are taken off the free list before the backing pages are
+ * allocated, so a short free list costs no allocations. migration_lock keeps
+ * their chunk from being removed until they are returned or used.
+ */
+static struct page *dmirror_devmem_alloc_pages(struct dmirror *dmirror,
+					       unsigned long nr)
+{
+	struct dmirror_device *mdevice = dmirror->mdevice;
+	struct page *first, *last = NULL, *dpage, *rpage, *next;
+	LIST_HEAD(rpages);
+	unsigned long i;
+
+	lockdep_assert_held(&mdevice->migration_lock);
+
+	spin_lock(&mdevice->lock);
+	first = mdevice->free_pages;
+	for (i = 0, dpage = first; i < nr && dpage; i++) {
+		last = dpage;
+		dpage = dpage->zone_device_data;
+	}
+	if (i < nr) {
+		spin_unlock(&mdevice->lock);
+		return NULL;
+	}
+	mdevice->free_pages = dpage;
+	mdevice->calloc += nr;
+	spin_unlock(&mdevice->lock);
+	last->zone_device_data = NULL;
+
+	if (dmirror_is_private_zone(mdevice)) {
+		for (i = 0; i < nr; i++) {
+			rpage = alloc_page(GFP_HIGHUSER);
+			if (!rpage)
+				goto put_dpages;
+			list_add(&rpage->lru, &rpages);
+		}
+	}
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
+put_dpages:
+	list_for_each_entry_safe(rpage, next, &rpages, lru) {
+		list_del(&rpage->lru);
+		__free_page(rpage);
+	}
+	spin_lock(&mdevice->lock);
+	last->zone_device_data = mdevice->free_pages;
+	mdevice->free_pages = first;
+	mdevice->calloc -= nr;
+	spin_unlock(&mdevice->lock);
+	return ERR_PTR(-ENOMEM);
+}
+
 static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
-					   struct dmirror *dmirror)
+					   struct dmirror *dmirror, bool no_large,
+					   unsigned int *need_chunk,
+					   bool *rearm_fail_alloc)
 {
 	const unsigned long *src = args->src;
 	unsigned long *dst = args->dst;
@@ -861,6 +959,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 		bool is_large = *src & MIGRATE_PFN_COMPOUND;
 		int write = (*src & MIGRATE_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
 		unsigned long nr = 1;
+		bool fail_alloc = false;
 
 		if (!(*src & MIGRATE_PFN_MIGRATE))
 			goto next;
@@ -877,9 +976,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 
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
@@ -897,9 +1009,24 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 				nr = folio_nr_pages(folio);
 			}
 
-			for (i = 0; i < nr && addr < args->end; i++) {
-				dpage = dmirror_devmem_alloc_page(dmirror, false);
+			nr = min(nr, (args->end - addr) >> PAGE_SHIFT);
+			dpage = dmirror_devmem_alloc_pages(dmirror, nr);
+			if (IS_ERR_OR_NULL(dpage)) {
+				/* Retried after a new chunk is allocated */
+				if (!dpage) {
+					*need_chunk |= DMIRROR_NEED_PAGES;
+					/* Fail the huge page again on the retry */
+					if (fail_alloc)
+						*rearm_fail_alloc = true;
+				}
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
@@ -909,6 +1036,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 					copy_highpage(rpage, src_page);
 				else
 					clear_highpage(rpage);
+				dpage = next_dpage;
 				src++;
 				dst++;
 				addr += PAGE_SIZE;
@@ -1310,6 +1438,9 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	int ret;
 	unsigned long *src_pfns = NULL;
 	unsigned long *dst_pfns = NULL;
+	unsigned int need_chunk;
+	bool no_large = false;
+	bool rearm_fail_alloc;
 
 	start = cmd->addr;
 	end = start + size;
@@ -1350,10 +1481,32 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 			goto out;
 
 		pr_debug("Migrating from sys mem to device mem\n");
-		dmirror_migrate_alloc_and_copy(&args, dmirror);
+		need_chunk = 0;
+		rearm_fail_alloc = false;
+		dmirror_migrate_alloc_and_copy(&args, dmirror, no_large,
+					       &need_chunk, &rearm_fail_alloc);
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
+			if (retry) {
+				next = addr;
+				if (rearm_fail_alloc)
+					dmirror->flags |=
+						HMM_DMIRROR_FLAG_FAIL_ALLOC;
+			}
+		}
 	}
 	mmap_read_unlock(mm);
 	mmput(mm);
@@ -1899,7 +2052,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
 		goto put_device;
 
 	/* Build a list of free ZONE_DEVICE struct pages */
-	ret = dmirror_allocate_chunk(mdevice, NULL, false);
+	ret = dmirror_allocate_chunk(mdevice, false);
 	if (ret)
 		goto put_device;
 
-- 
2.43.0



