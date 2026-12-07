Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D019E606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ7xH7ZF
Received: by kanga.kvack.org (Postfix)
	id C9D906B05B5; Mon,  7 Dec 2026 15:16:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4F8A6B05B9; Mon,  7 Dec 2026 15:16:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3CFB6B05C3; Mon,  7 Dec 2026 15:16:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8BA956B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:16:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3ACCEA0468
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:16:41 +0000 (UTC)
X-FDA: 85518295002.01.308DF83
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 61F2B1C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:16:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gQ7xH7ZF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674599;
	b=I/9mpbvLpqixnZFxacsCFVBfjvfVUNLXGfqB09shjlVoZPO45TWo1E4OuBqXQg780eI14M
	VKdZ0iMK7bH2nLQ8DskfhMoCRN2jhwZ6wCHTbqJB2Y9LCDL4hqsrKP0NtE8l6RUW6D7tEL
	lBRKOlaa0o06+71jGAbcutzTTp6XaLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=O1XbmnvQ6fIOOtkDnKER8iFpLv6bFkg0sE5/fwANhtw=;
	b=8IbeRL5IG0m0wtC3zGtXWrK0/VXMJiAW77367owlBzpfeF/G5rwC72wmESUT/yeMRSj3hx
	aTHpKw8BVyiQTRFvEXxlgmO0c7Y6lGeQOdnj/elwTkb4n4MQdMgsGfO1SfLmjzWugZCVof
	gvlxNSRT8EfWAe1iYazzzoPmpM8eOgM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gQ7xH7ZF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 942324234B;
	Mon,  7 Dec 2026 20:16:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DD61F00936;
	Mon,  7 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674598;
	bh=O1XbmnvQ6fIOOtkDnKER8iFpLv6bFkg0sE5/fwANhtw=;
	h=From:Date:Subject:To:Cc;
	b=gQ7xH7ZF01yNJgusfhqD78cH/gMeRd8FV5uAqhSGSVeT1fnb/qD9pbPAoGCXR5LS5
	 M69iSV842fpIaz8pZa18IyZxlkq73BJST3KKK43QpON+Bv67AoVNTDT7E9uR0gznMe
	 VX+5LYCHW3nA5koJxWVy4Qeyda9Xk6rUMUyIFqxGdwEMH018RdBH5U7ZhLnS+YgVkw
	 ceyf2f9s2Lqn8gH4m4FcjYG+vFDkwDpWAPR+D0+dOv8cKk/J2Z1u4jQGdy3nr7YuDk
	 El0rZwqgNYwM8/ahRdpvleyZCK9VPVtuFCEtdNUTK/jcdXoJCglioutC8za2Eyci8g
	 MyxVOxj/S0t5Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:16:27 +0000
Subject: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoK2yuVxE/ahc1sFZJwAnFu
 w/2DvAaGquwYYSGyqeY7BUj+A4wb6muTPLGCBhcePjgnrTIRUVq3pXpk3Rlsq1wIfumg/o8zP1
 rmJN3GTvAQ3mR69+P033/ANVg6uhuAAAA
X-Change-ID: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, ljs@kernel.org, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4490; i=ljs@kernel.org;
 h=from:subject:message-id; bh=z6vLvMyHIDBUk2O8gXyXF0EVWWkLTdfhHLJWZFP5DR4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFRZSZb9zL/n7707J1LJnTuG5fNZ0Sb1zju9xLpqdWc
 f3J1f/sO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjARm3xGhkPcX8y3mfpmXfzK
 v5/VvFSKa3WW2W2n9tSdP3hVFHjFVzMyzJg698OkXwe17LYcFTtqln4hYZFAdi+P0m/uphuWH7M
 esgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: kdqphbaxm9qgnh9oy3otk7sasnbbr3u6
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 61F2B1C0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796674599-646810
X-HE-Meta: U2FsdGVkX1/kv1vkrcZQD0HeNuru9U3Zz4ldNo5JpKk0aOUD8yOZVgprnOczVpQ6/+DPgmmaz2VO1FIL/5szFCbM6zlW2fDjlgx/Mpw9bN1tpyGp5c9kXwwrDZfg0J9B7ibWSIm6kVv7xzcHsdI7mUhFdM6tTu+Ni85VAjBShlYuOa/PzqW3oYe0g0ImmkEdQ1IyHiawY0pDYgydWU30H3uiWufC/E0x5FX3GMG4ZMVwDnQLktq7w5hPgvuu7srdTh9g9OLTTChdjJcYMC+4szBGuqO3z8XbufbIiqp3E6SCOcshzh1kBD1NINhBbFPOGqZt0/ppts0Yz+/Dw+RaiSM+oz9KTAWv/MKRYj/AkA0pNN2ZWY7PIMCKQErjAsAowOowIeIikIENaIIBqwgCKRgv/I4rDM9dtgtLvthJHt/piPrYkKtpwcOl88IWYlbAeNX6jrtyEGwuHbA5I5KpHaV4t6WNTnO1pNwd/jnQ7hrVxI8fhCfzKXn4OSS4Kq6VSua+kIo8n11AHIiYszlavyCIsamasrg/EOIlFMzqSwNrWuIg6mEbwH7y19/FfCKLeQDI1ReDpk10QwE8RJ7DhfM2kRqu58CfLhdK92P2AoJ/kiCv6quhJvN2nUqLpCq/CIM6W2EVpff7XUCqKGudqkSFboWtdtqnynwuo8tFgJUk7AsoZ/eTcmjX4/FZ1S4GynBuY5/dFohYY8WiulO/NsqgUSKCluSZcWHX1C/eACbj+ub6Zf+PmI5ZOOxw9v+pwSUThgaqPm/cxMC/lyhLGxloTnLQIgERfsgU1HdpYWAyXrudrrzHoUz3c2Qo9OxW04LRkU7634PpKDNXGSw21RRS3IxPcVy/oplMyVSU0OuzEU+WRTM+rPJscGTaYT5SZwTVqUbHoDorGp+NLgRURO7IJ9Aov5pB/RSsTGrWfOwoOJgDg+ikrPM+mMsYgTEmMVnHldGmo5gi/pNrp7z
 lGTBcM5E
 Q1lqtxWkU1oUJZV17eDbR8MAZ/SMdMGVIhX9D+nsxrLFRCuRSbF+YdHLjdFopJunWrbtWPaf8dXCX3HGwVMpINN/mtG+7hGuklVOGyDlk4V1RA164TVyTATpw8I2kkRsnvJanVTcLXBMPrkCtw5rNr5m9lW5wBhPOIpMQrC6+y3nwUnggYDPBo/2i24gr8QdE8cfnYp7dGwGgIuNOtaZ7vdoFTryv3bkpcs50bm4fJVtNggcnpq3isE7mb0RU4liO4SR3RL3MFFQqLfgJkMAQpPDqqv38WV4L5T47upSXrCySQEMSpJJveMlmIgbUGIVqp6QMU3RiBAygkj7XX2dFhi1wTo8/vbSBp88aHLmy6WZFM3bEgnrRM9K4c2HBADBTUEsSPidyDjROoOJYYuTVQuWIw7nIg9JMDTVgn8OLXi6CGvoyxhbNOxpjv8wuswIQ+J1dbmCVHXZXpHjvHMr2VSSbJO1nyZR6JZwuYjXvmMQi0tS8c5JcL3jMG9Ki6YD3oDv/s4wGrcUnpkiE4w3cf0pdkRLJt2MsBytBdGbqFdPKNZ9k76m2Dn09bnS3FePZ3mRB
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

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/shmem_fs.h |  1 +
 mm/mincore.c             |  5 ++++-
 mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 53 insertions(+), 1 deletion(-)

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
index a5713109c843..cf2ac194df49 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
 	return nr_pages;
 }
 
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
+	const unsigned long nr_pages = 1UL << order;
+	pgoff_t offset;
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	/* The entry is that of the first page in the range, so offset it. */
+	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
+	return swp_entry(swp_type(entry), offset);
+}
+
 /*
  * Determine (in bytes) how many of the shmem object's pages mapped by the
  * given offsets are swapped out.

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


