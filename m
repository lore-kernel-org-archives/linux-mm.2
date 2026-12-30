Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33E46606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVKBvk84
Received: by kanga.kvack.org (Postfix)
	id CB5286B05CB; Wed, 30 Dec 2026 14:45:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6AB16B05CC; Wed, 30 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B53386B05CD; Wed, 30 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 51C8B6B05CB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:36 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B638C160BCD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:35 +0000 (UTC)
X-FDA: 85601679030.06.AE120DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1029620013
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:33 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nVKBvk84;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659934;
	b=PQ4DzhlvuHWt9IDBz+uVGDvfFTULdHNB18hr54WkY/dFnEcUDsEI/Ob6A72S8dufZrzEZN
	hze5z/nmPoSzEUpQMFB4DwB57DMEgvrqi+N6eJGTxJWkuWbewkotEE+gKlQBQ3GXi11HQ0
	V1FEFG4XcY7D1DZHhwMlP9W7bgKNF0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jvsHI0lhIzkP1PUUbRt6wTuxccEd94mUl06Kh3SbuRs=;
	b=KvhF4mp83DvMdY3ly1h7oL8tENq9oACEyX3Rd25QFA1B059nbhBj6Asang/o716lXoKkmt
	zcRnrqtyZq6tsyLjIe/np4Z8SZKlPdAcJNr2VIE1c9VVq1LTtJav6MZmm85wEHI73yjo6D
	BIepWlgw7LQMkSYx9tEiT5mtuxObbWg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nVKBvk84;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5182619EB;
	Wed, 30 Dec 2026 19:45:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF4F1F000DA;
	Wed, 30 Dec 2026 19:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659933;
	bh=jvsHI0lhIzkP1PUUbRt6wTuxccEd94mUl06Kh3SbuRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nVKBvk84WCrCdhNSgkBCBVtY/C0CvpPxlMScDkqIVnh6yBgY/AOCFb0zMlBDaPi4s
	 y2PANf1lO8Qk33Kr6MOvcf1ti5T3br+5W6qsMBUsgn8jQVfaH3ztgHhLt5b0vZVEAT
	 jIP8Zt7nVg2RyuhZfw0YlL8Oeq08WbToCDi3ueHDL1b3QXuclBoEVVKqalmn97Om9Y
	 MafOFZBZ055ArheQKiW3B/oCTSWbZgwj4sFWgNO9h3LxE57shJnIWs+ILxRnAyGeoo
	 rrQjfBQmhpkW9lDjDSQvn7SUo0Pg2Zlrqw/5iQ/p1EsDGjZYTiZRCMtLIF8d1zpqgL
	 uFzl00CW0fFUQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:29 +0200
Subject: [PATCH 15/39] mm/filemap: remove unused replace_page_cache_folio()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-15-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 3rr65n9f1z9auh18s91fcig14casxeww
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1029620013
X-Rspamd-Server: rspam01
X-HE-Tag: 1798659933-857390
X-HE-Meta: U2FsdGVkX1/wzjje8U1aNIaWFCWC8RqMizsIJx3aPmJ+8HHSxR5dcoLz1tQCuDds3fzgylv6NZygfAWJLgvQwpAdwNMiUWfScTehkU0++pbLUlM7158u5Nuq+4EcinGk/WPXTGiVIv2+RmHWDkXvf/Nx2xupeQi7uNHneZo2vG1JV6GRdlAVsz7/6dJe4UV/bNjN127+u0NpsqIDmfa/AituPwOTsiXr4UtrW8a0MF1c5hfp8AvvZJ1Mq0G0uM0GK1mECNe2E9fQhKPKS8VG0f12k6Ae/LSnRMuhURB/+V3wTObL9RER9mA7SxoRFjJZsb5SZVe2HA2ltMz5rIpah2BJdi/1KYFCrIK2eiA77bS+k/8GEt/ZA66aQDYMz9Ak4ilF1FUSmnEG2zubEQ2qmJqlacjhZpBNXgqpSkZlidU7P49YPcmLN572apNNik302dImQuBanXdAoKmCavSZO2OffuC7ix1DchF8PUetBd22+RtHDYmdo3vwmwDH9avbn1R0eBWmEzDndGNf0ruCWdABpEmlOAii+a6qWkdipY6o9xwj3RwC5Hh+4E7RsDxJcrc175MmKIPlk/0/HnmVG5eOEVVXggnrY8WDnkhSPTboa04yhFyROqmADqtzlxz3Sw62whNUeQEItX/fa3O8irzSTMwcmhdxeoF+K3EAO8L3hqEWhHGOz//sblxWCUIvaKgHeIDWKMPKylZYU4cnYFFu+FDYS+j+qP/QkbR1Mgo0cQJr9mIbJD80+cjVoPVUz8b84DEn7JxTRPoszqwGSjHBKxZ71vMZnU05p8WkOa9kmvURqujUGEgW3zOpVSEB1AR7FaiLQFCuDzLOvW8LEjH3loSmM6PPrF7zBm/AnZyvDSOaWQuWZazmzFLss6r+LQaoeSlb//1QIo/B+L427OMA3KGrWCoSXjLnLITzW3TIjoH8ktURBx3YNlhRLMCu/4zmTFiLTfOKZSl7XLa
 nMRMY/4S
 eXcGZv19CFTwNbsfo5O4isW9Q5++m320G/xsDdEFOavgizYaow6rplZKNYKX7OsTJ3Adr4b2zvAdOtc/5tw/6xIFYQXUpxPz27ttna/pMsWrGwcsfsofZ2Zq1hxX85lJFxEB7HngC3bQntGmXuPzkGKVXKW1IGTxbbn6oLc9WtPqCjxG7cyDf32xcEIYb6U7cAK3hQnyUaAHPG42sbDaa0MbHm2CWDs0/w3I9riPzihIJZSR2sPPQOJ3wWOmB3NXGEzb68ukGz4rmZft9yz2P44T0fAnuM30YWskuc04M8Q4da1AVJnR4n5bzCQ1TsB2vhELdj5tRp5xwu5PV9lb5Y5jw2iDAP7d3ic7ieS3ekaBp2Wk0qdSBGDAK4UEdf2PoBddeduVQt6GXoH9zOt0OvO6SIZSVFJl2nd0ugu5h9I/i10xLEtxzI7G+ndmt3NGy1JwhW20g1RxHLPTnp1u5ZvMthq6Xd9TafXoZevug+l1kQyULkRGyjWed0sgxINuTb7IKJ+Jn8bBB5TCk+mfZCMmWAI3lHzrDe89UXvuO38szwG4c9WLtvF3OX4GjhIiLkqvYDTL49AzQrdVNURS3LXGzKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

replace_page_cache_folio() has had no callers since commit 80beb226de50b
("fuse: don't move pipe buffers into the page cache") removed the last
call.

Remove the function, its export and its declaration.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/pagemap.h |  1 -
 mm/filemap.c            | 50 -------------------------------------------------
 2 files changed, 51 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc8..ce9e56454bbf9 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1293,7 +1293,6 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		pgoff_t index, gfp_t gfp);
 void filemap_remove_folio(struct folio *folio);
 void __filemap_remove_folio(struct folio *folio, void *shadow);
-void replace_page_cache_folio(struct folio *old, struct folio *new);
 void delete_from_page_cache_batch(struct address_space *mapping,
 				  struct folio_batch *fbatch);
 bool filemap_release_folio(struct folio *folio, gfp_t gfp);
diff --git a/mm/filemap.c b/mm/filemap.c
index 2606f61b6c330..1145bf20a0267 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -799,56 +799,6 @@ int file_write_and_wait_range(struct file *file, loff_t lstart, loff_t lend)
 }
 EXPORT_SYMBOL(file_write_and_wait_range);
 
-/**
- * replace_page_cache_folio - replace a pagecache folio with a new one
- * @old:	folio to be replaced
- * @new:	folio to replace with
- *
- * This function replaces a folio in the pagecache with a new one.  On
- * success it acquires the pagecache reference for the new folio and
- * drops it for the old folio.  Both the old and new folios must be
- * locked.  This function does not add the new folio to the LRU, the
- * caller must do that.
- *
- * The remove + add is atomic.  This function cannot fail.
- */
-void replace_page_cache_folio(struct folio *old, struct folio *new)
-{
-	struct address_space *mapping = old->mapping;
-	void (*free_folio)(struct folio *) = mapping->a_ops->free_folio;
-	pgoff_t offset = old->index;
-	XA_STATE(xas, &mapping->i_pages, offset);
-
-	VM_BUG_ON_FOLIO(!folio_test_locked(old), old);
-	VM_BUG_ON_FOLIO(!folio_test_locked(new), new);
-	VM_BUG_ON_FOLIO(new->mapping, new);
-
-	folio_get(new);
-	new->mapping = mapping;
-	new->index = offset;
-
-	mem_cgroup_replace_folio(old, new);
-
-	xas_lock_irq(&xas);
-	xas_store(&xas, new);
-
-	old->mapping = NULL;
-	/* hugetlb pages do not participate in page cache accounting. */
-	if (!folio_test_hugetlb(old))
-		lruvec_stat_sub_folio(old, NR_FILE_PAGES);
-	if (!folio_test_hugetlb(new))
-		lruvec_stat_add_folio(new, NR_FILE_PAGES);
-	if (folio_test_swapbacked(old))
-		lruvec_stat_sub_folio(old, NR_SHMEM);
-	if (folio_test_swapbacked(new))
-		lruvec_stat_add_folio(new, NR_SHMEM);
-	xas_unlock_irq(&xas);
-	if (free_folio)
-		free_folio(old);
-	folio_put(old);
-}
-EXPORT_SYMBOL_GPL(replace_page_cache_folio);
-
 noinline int __filemap_add_folio(struct address_space *mapping,
 		struct folio *folio, pgoff_t index, gfp_t gfp, void **shadowp)
 {

-- 
2.53.0


