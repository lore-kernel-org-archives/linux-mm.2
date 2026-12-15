Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 552E7606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J++qjriz
Received: by kanga.kvack.org (Postfix)
	id 773FA6B05C1; Tue, 15 Dec 2026 11:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 745136B05C2; Tue, 15 Dec 2026 11:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65A186B05C3; Tue, 15 Dec 2026 11:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06DB46B05C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:46:16 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9BB7A802A2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:46:16 +0000 (UTC)
X-FDA: 85546795152.24.921A389
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id D34DC4000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:46:14 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J++qjriz;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353174;
	b=u1aluu38DQx0mhOESpz/2NgwC7UYbkhThSDcQT6uwqWDMSb/GxilDs9R5KdxmgDQS9Io5q
	ObSMyJ/ooSi1nR5cBvPPGzGVAJaQ1QcGfx0CICxJzvNRKEkChhmrAOLrcIz5t9nbLoWQe8
	T8huWAF8OzH/lzu2mc5VW8a35nmM/vs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=US0OUMvpe4AcLGeuhAx3oFzYbNGLWNy/NcbOetUjDOY=;
	b=RfncsVaN9Q0ikp5/iKq6O2HR0oAW1YQYvpWD5EIhii6az1vGdELBlufOYxVe0WZ7uFj7Pt
	Uqhwnh5mztK0yWChdqX3NGCQmSHVausSzzmjGkais7a21d6ZV6CysRYgeTuA0dqJLxaZfM
	8R8KIJz1xtW+10dYZv5b/g3pqzRp/qs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J++qjriz;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 376B060DEB;
	Tue, 15 Dec 2026 16:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F031F00936;
	Tue, 15 Dec 2026 16:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353173;
	bh=US0OUMvpe4AcLGeuhAx3oFzYbNGLWNy/NcbOetUjDOY=;
	h=From:Date:Subject:To:Cc;
	b=J++qjrizNxOxJNtSkF0LfHymq49y55iym9gerQeyMxgKgBe3SzCSko8hDxpjSBXiv
	 8DcWK18J7J70p9LTYrZe4PZy6tTaTyYmIX4VkNP89yOEzZgFmWUCMuCj7lpoQs44SB
	 ZMpJKovOog69+T3t1PoVHnEMbw6Hj/9IWcPvHvQzbsDXalw1IkhxOzCJkIZXcvP5W7
	 +KO1+GrWynW1hWD/38BDicRxpRFoaDATrpZpZFQ/C+YbQmJUO3o5LAZoV8VxDewT3c
	 Dyhkr6UW142giSPLlR/6K4/PNQyPUOnIIWE7scyxueryv6VseaUKcat0cgFKZsoqKO
	 JXSz1VeRhLXtg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 16:46:04 +0000
Subject: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2ZMWxSQlfcwLEoZYKK0ZGoQQ
 7i7kRO4/Yv3N0gkTAlqtYHQwoljgFrZTIEfXRgIuYNagdW2MFaX2POKEwcfhfDpZCBM40QTpre
 bMfdVm1+r1hntIVMwC/W8Hvy9yRSMnF5RPsdtMb/6J7wYNOiKtnSaLoXrzrcHSaDnKcoAzb7vX
 0039gPJAAAA
X-Change-ID: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, ljs@kernel.org, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org, 
 Rik van Riel <riel@surriel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5879; i=ljs@kernel.org;
 h=from:subject:message-id; bh=aKGhp2/XUrqkkKFMrfwjMT5bTBwRMocdNYfaI5lTqOk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIV8y5+vnF+QhPzBTvJ9Qv5tRZHvc9sNLBYxRTXYyDdP
 FvwVodoRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACbCv4Hhn875TX/cxY7yMR3/
 NLujy+7/GwZD5u6Y5h0bN0pNW7dDYgPDXxEZ2/aT207eTTj38Bfbg3liF8KEsr36kiv+fNh2fc+
 aSl4A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D34DC4000A
X-Rspam-User:
X-Stat-Signature: arrfx3j341dkidjgwyc8qi4d1ehtejs7
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797353174-161517
X-HE-Meta: U2FsdGVkX1/Sn5bUbdPoP9VFbzsorhgSQauOP1/W7692zNnnqjYgGlGa8K7DUhoImexGjLQrITdRm/mfv9TqKifZ2Kizkh0vlg9jw0d66/+wpiC4IGs2oYnJbClKpqz/ua5IlGKbvht+g+arDkOJauBJ1K3Rzx3jTq5oTUbSXyQQ0keJvY1TjGskjKgbfhZE5peSZevC50vHuVSPUUGMr1DyXpnn9Y02bkofVGx+zT5yCANwsKRrd+fB4P53YVnLAEeyzF0hLpDt6M9keW8PAo6b9x3sMOuCAHmYK2o8sI8rkqBQx5LsizpNJZdj+OJvAaZxf/5WrwINKiV23qUtGweGLzAORTyWT3oqfxSP0pBUUn+wMVjRSktKHVXOWhxjLIpzpUgQmOKAzpDUT4Y2ibB0X+EDSH9+Nsen6gn/rOT2i9PsnQPfgsRq12RXw/e67oixgDFCV+PbYP9K2OkE5OwOn8zCgj0cGu02XqMsL4aQSNcQtPo1utKhMUQzerFUyzzg8FsDyI+IuTm1iXNaWdvddBBvEiJuurMlNULL/34z8ZQ08SSb8rRjp8JUldDoP57iCWm7z7pLjTQFfyu5I9HGEKk+eM8+C/ZTvR20YNgTapi1wmM2d6lzMKtVHDyoD3Qi0e2sw/TkixM56T3/V8RVr4YLky+ysRpFpJ/Q5AOJ+lmfufR0FqMjjUnLA+7x7JOD9NFf+cInSDkbrkjUjO570W04GoR0ptcg1/v5+Kfdi1U2WFL7NlOUV8v9ghYdPvKFi4j8uHasW0rAGMA2QZf9Jd8h8UTKtuRg9VKLwq+tmZTI11N4qn4pL0MvJEqPdnPXsc/Gm2DScp0c7omk2tXcIIMu8J3ZbtkLkEzOa62LG7GF0b7FSLQpBPD9C/Ei8JftTJ8MaFDIS4+W1roHVubc24ohevzo7APU99KUsl+zlAM9eJPKMbNQnFwGOT5++XKZrq2wDak05rxIk3Z
 un395PD9
 01diSVUMNLnud2pe3L/BADuUZMSAEdXxmNqofzq2ZVZGMY+myCMzw1qrQtep229ZPIrpG9IiegZjPQ3lNdR1wFsOnmEtevnX2ULBvQJUiDWle04JnOBjnHkeqzh9uohFiHS/D5ipFmaE4KQ5ZSCJe9KAjZgwSMUD9LnbTpE8uTDkYn8KnFXvxJbasAzh0g5B+F3d7nMTwVIXfUobLa2bEJNOPTjWIXbj2mN3S4y0lvK2rBLfk1TAL7ufuwZhmyUbPtCuC5zmvT+9BUwHDkIXxJoOB1NleaOfWBE0HlfhTIXDRJBsvHtUmPdtOT7emiTi2BF9MbYxKRNNbkt/gmG2A8Q9yHZ/Iju4hrOH5s7NBRBj/X2Df9fGn8IEbXjO8POWwveOCXNT3c4jgm6JW28054Ryyyd+jNZb1tuOOItYkquRN+ExFqrn2XEqUZrLVwIlAaxbZRZs0XsHcSlP5ZvXkVunljpBWwSYu4cZ4w/7HXSahf0qNVrr35wqkVEM/wpEgBQ/QLEq7zzfRZ97P5g8yywIWCSDCHq0xwQSiB82r5EQ/lCbwBN6/VaH4Fajh2YnznOvAHIOZCDJzb6yxILV/OSxCXpkw5+WxY6grQFmcuJx6g2PWbDMbX0f/IQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A swapped out large shmem folio is stored in the page cache as a single
multi-index entry, which however contains the swap entry of its first page
only.

mincore_page() as a result incorrectly looks up this entry for every page
in the folio's range and checks the swap cache for the first entry only,
thus misreporting residency.

This is an issue as the swap cache may contain only some of the folio's
pages if it is partially swapped in.

For instance, madvise(..., MADV_WILLNEED) could read in only the first page
of a folio, after which mincore() reports the entire range as resident.

Fix this by introducing shmem_swap_entry() and using it in mincore_page().

This function looks up the entry and its order under the i_pages lock and
offsets the swap entry to that of the page at the specified index.

While here, de-duplicate shmem swap sub-entry lookup with
shmem_swapin_folio() in shmem_swap_sub_entry().

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
Cc: stable@vger.kernel.org
Reviewed-by: Rik van Riel <riel@surriel.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Factored out a helper for offsetting into a large swap entry and used it in
  shmem_swapin_folio(), as per Baolin.
* Collected Rik's Reviewed-by, thanks.

v1:
https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
---
 include/linux/shmem_fs.h |  1 +
 mm/mincore.c             |  5 +++-
 mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
 3 files changed, 66 insertions(+), 6 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..fecdc466a614 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
 #endif
 extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 						pgoff_t start, pgoff_t end);
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
 
 /* Flag allocation requirements to shmem_get_folio */
 enum sgp_type {
diff --git a/mm/mincore.c b/mm/mincore.c
index 0fe50f8a7e62..1e4e8ab3bc57 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
 		return 0;
 
 	if (xa_is_value(folio)) {
+		softleaf_t entry;
+
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(radix_to_swp_entry(folio), true);
+		entry = shmem_swap_entry(mapping, index);
+		return mincore_swap(entry, true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);
diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..783e4ac07471 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1238,6 +1238,66 @@ static bool shmem_free_swap(struct address_space *mapping,
 	return nr_pages;
 }
 
+/*
+ * A large swap entry is that of the first page in its range, so if index points
+ * to the middle of it, offset it to get the sub entry.
+ */
+static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
+		int order)
+{
+	pgoff_t offset;
+
+	if (!order)
+		return swap;
+
+	offset = index - round_down(index, 1 << order);
+	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
+}
+
+/* Get raw softleaf entry at specified index, and the order of the entry. */
+static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
+		pgoff_t index, int *order)
+{
+	softleaf_t softleaf = softleaf_mk_none();
+	XA_STATE(xas, &mapping->i_pages, index);
+	void *entry;
+
+	*order = 0;
+
+	xas_lock_irq(&xas);
+	entry = xas_load(&xas);
+	if (xa_is_value(entry)) {
+		softleaf = radix_to_swp_entry(entry);
+		*order = xas_get_order(&xas);
+	}
+	xas_unlock_irq(&xas);
+
+	return softleaf;
+}
+
+/**
+ * shmem_swap_entry() - Look up the softleaf entry backing a page of a
+ * swapped out shmem mapping.
+ * @mapping: The shmem mapping.
+ * @index: The page offset within @mapping.
+ *
+ * Large swapped-out folios comprise single entries in the mapping spanning the
+ * folio's range, so account for this by offsetting into the entry as necessary.
+ *
+ * Return: The swap entry of the page at @index, a swapin-error marker if one is
+ * present there, or an empty entry if it is not swapped out.
+ */
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
+{
+	int order;
+	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	return shmem_swap_sub_entry(entry, index, order);
+}
+
 /*
  * Determine (in bytes) how many of the shmem object's pages mapped by the
  * given offsets are swapped out.
@@ -2538,7 +2598,6 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	struct swap_info_struct *si;
 	struct folio *folio = NULL;
 	int error, nr_pages, order;
-	pgoff_t offset;
 
 	VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
 	index_entry = radix_to_swp_entry(*foliop);
@@ -2562,10 +2621,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	}
 
 	/* index may point to the middle of a large entry, get the sub entry */
-	if (order) {
-		offset = index - round_down(index, 1 << order);
-		swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
-	}
+	swap = shmem_swap_sub_entry(swap, index, order);
 
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


