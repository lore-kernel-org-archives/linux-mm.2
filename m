Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99B29606A680
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0DZ+geb
Received: by kanga.kvack.org (Postfix)
	id C2B1E6B0610; Tue,  8 Dec 2026 09:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C03AD6B0611; Tue,  8 Dec 2026 09:54:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF1DA6B0612; Tue,  8 Dec 2026 09:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 917906B0610
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:54:09 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2BC4E1406FB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:09 +0000 (UTC)
X-FDA: 85521111018.16.8D06F73
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4C3FF140014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:07 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o0DZ+geb;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741647;
	b=SMrEHmud4fWBn4fj8jN4YYX5rBaJ+6POMqvR98iKuJthb9aCMQcfGibhHe8V7Kx6JebhY8
	HyTWAj5jiYeYYikM3XLwXH3fF59tu3eNE8ff2Yghfn83xxgfEGTb7kcPp5YKep4t3V6bAF
	JvUE3KBW1dheuYnyBxFv3wh53Kv52wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MYpmnMLgf9hzFBXLZPmoM5eVJFj8eM2HlRVsYpHNYcw=;
	b=BBAiwT50hyptDruCMwsymJsKdsCMEvyVNEcvejnG1Kf5jxgPKMa2GU6n+eHwkIcoEiHcL8
	mlCpB3DtiFDtGP8oPuJZxlQkr7OlueKAWCNkBAbIsEC41ZeybC2vJPAMlFhbOz26qsQe2s
	sB1SmlG6Lloqv3PEs3OJ7oeM9iYAHyI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o0DZ+geb;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 925F243FA1;
	Tue,  8 Dec 2026 14:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5B71F0092B;
	Tue,  8 Dec 2026 14:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741646;
	bh=MYpmnMLgf9hzFBXLZPmoM5eVJFj8eM2HlRVsYpHNYcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=o0DZ+gebPceZIYOCqMviPD2dh8KmTSK2WzEPOXFmJ9dw1PMw0zrJGxcQFvZCjr2BT
	 NFpzmirUy7O67+rh8CEQ9uD9C0zMvE9MJjI0AAxkoH+5wSg9uAX3oOs7sQD6A81j5B
	 biT3erI1TO0BPU1AWRsGswQr3XnsjqCuqYsrkwBw3EA00682WMQbHJ6aBis8x6NyeW
	 K5Kr9RmU7ZqPjm7NWjhlJ5Mi4klKfs0Fq/KnMMLe3jwJtmMvH4uNhyKHTL8O3mGKpS
	 yet4I+VlhN4bZWS7MI1eRlET+YocOaKf09QgdjrpxNoTw7ddtpVLp+rFkNQR2d3RT7
	 BOOL1GbL85/sg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:07 +0100
Subject: [PATCH v3 15/33] hugetlbfs: fix deadlock between hole punching and
 memory failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5223; i=david@kernel.org;
 h=from:subject:message-id; bh=QGJ/m50PA4CvI7H9S5sHmNUbvZzurq52VxKtbpztqnA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUmBh+ZdGyiDW/PErXvVyYwlYeI/p62uvA0R3K4z
 T6dpbH6HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykMJjhv8ffuE+xE2XfKMXV
 PJ7KZ73L+BrLT5XAW3kCNtl1R7hzLjD84Y3dPsNphqKifFb4tl7R/9Kq1zpWS69VMOjREMtMXbu
 SFQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 4C3FF140014
X-Rspamd-Server: rspam03
X-Stat-Signature: nxqdgikfqpgzxfyc4gepzbtecphrid8o
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741647-403283
X-HE-Meta: U2FsdGVkX1+ily2yNQ+vEtDy5HlBkTCe9A4GEQPokBbL0u2KXX4g1f3K2SgOHuFYOvQw7L2xAd7mKr83KLwohbYPQPMjLCD+dX7vmGysvdN97tbSKiESL3mbbyW0bbCqv6Puxt0XGb/Y2PhiHkfwuZV2wAUiJlP3ApoVHx5xrY/8JbRnCADuoKFUFlfIeVX6ktFgfJ8sbC8cFvJWfno1GpG1F12dHSMnCY2In0o0aQyh/o6e/Xf8g+EC7HpoyKPPov+ZqDwwcchZJdjua2FKhBDiGSZD5qnVAcuwvb7H+od3InZIPqhYlj1h9IWvSxQ5dRs4+OGu9PJt+0JL1PnF6ycVFPZtkX9njtwpyt+MszQD95rYVeJAfvFGWC/lG7bSNuQhy0BaIvURibriRPUbeVbEJa6PHwG4Ebl6OYUVveaMsYTm3VFwnutpfgduYM3wsCdyAylR6C7MKJ7JiAJJeAFt4It7IVa9KopRDbcQscg2HXzAbi0+VXrumwQHNIq1go47445UQx2jc+ETsffCOwXC1iy7S+GypRFh6JbF0/tpF3Ck6Gye5OuL8qSPYEgbkGLVlrtn6K9/Gp4wAfNaujgCF7r+FiR6NNJn0V8gEHugaznB8ox7/fHE6t+r2f1JEL45nnzxahABQkS44Si/ycQBo4vYNHMPkZmBDJTsCnulzlozxMBrJ2sSFSZPaG0KaEhigPq1uJ3nHqvLDX7Pn6uOvbPlqDcBkM3jsh0jcbJ4vr8WaaXrn2Q1a6bHWmUH9EbsKa1Gt70i1Yp+pbjfzipr8ky6j30vpSMR2txGGeCvrkThnAMEx0Ly0aOV/x74Vm55Ga7TaliqYQsvZkChOnxhhKCYX8ICzw+pgAQNJp2VmD1C887MCxuTJrdoMkEaAXXcLw7W2Jsq/ufRLya8uhd9LJ7J3/rtI2FycIgwYfrEnObm+hRFVWUMInQw4m9bTCcVv+8hjbKyCwbtO1i
 /1/4x/CM
 uTfmgYPOZtDJZQfCKpA30oLk+QEpWPMhj33s7xwvyoI5MKa70M9Xg803T6DzdCQFrcAbo8SYUSephN/+txFNLuRgx4k9MSMIYMGYal0AKixug9Mor0/gSgjS+trPS7Xhbf9pCp/fEd+UP+Idj8Zc+kx7DsAZG1GSR44WOYhFaVayphc2knsJvZHfDbLNVVtIsgGRrdRCeDmpjRvh/wsO67n2sxHC7Q9i041yiMvY75p90RRL2rD1ML4I0XN9KPZeEpdg0hnfWa50PWS76iUu1DWScWRRhc3i2pthynA2JmNwkLVxqe4/u6roRZzIn+vkPRcckRCxvCLp181fdvyKY7K6G5FiQf20WgwdEyeTEjba6z9CDHUl0TduMyACiBATVrujTPwr1qwEtlBy6bi1eJsobhE7z91Gcux13UJ1kvZfK4BPfzPv+wfn8UrXO07A/y+sxKOB4b+mTakZzHl4BGmNO/7kciG6QEoe314bXZD2MvVOT1qraDxFlRHn+c/j/T5u4dqYPmSe635lZfYL2ECTuvJm8Yo6W8RIz88u43s3ui/vcZ0E/P8TkjP2vXVQnU4gy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Punching a hole that isn't aligned to the huge page size can deadlock
against memory_failure() on a mapped folio at the edge of the hole.

hugetlbfs_punch_hole() locks and zeroes the partial folios with
i_mmap_rwsem held for write, following the hugetlbfs locking order
documented in mm/rmap.c: i_mmap_rwsem before the folio lock.

However, try_memory_failure_hugetlb() locks the folio first, and then
collects the processes to kill under i_mmap_rwsem:

    hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
    ======================              ============================
    i_mmap_lock_write()
                                        folio_lock()
    hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
      filemap_lock_hugetlb_folio()        collect_procs_file()
        waits for the folio lock            i_mmap_lock_read()
                                              waits for the writer

In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
*only* one that still takes i_mmap_rwsem before the folio lock. All
other scenarios always take the folio lock before the i_mmap_rwsem.

Only memory failure can deadlock with the hole punch:

* truncation and hole punching of full folios are serialized against it
  through the inode lock
* unmap_ref_private() holds the lock of an anon folio, not of a page
  cache folio that the hole punch zeroes
* migration only tries to take the i_mmap_rwsem.

There is no need to zero the partial folios under i_mmap_rwsem. The lock
only protects the VMA tree and PMD table sharing, nothing about zeroing;
the inode lock and the folio lock are sufficient.

Let's fix it by only holding i_mmap_rwsem while unmapping the full
folios of the hole.

Update the documented locking order in mm/rmap.c and the function
comment above hugetlb_folio_mapping_lock_write().
hugetlb_folio_mapping_lock_write() could now take the lock
unconditionally, but we leave that for a separate change.

The order of the folio lock and i_mmap_rwsem now matches the one for
other folios, which is nice.

This has low urgency, as the race shouldn't really happen all that often
in practice (never seen).

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 6 ++----
 mm/hugetlb.c         | 3 +--
 mm/rmap.c            | 4 ++--
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index dd0cc0384a181..4290e88f23c5b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -689,8 +689,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		return -EPERM;
 	}
 
-	i_mmap_lock_write(mapping);
-
 	/* If range starts before first full page, zero partial page. */
 	if (offset < hole_start)
 		hugetlbfs_zero_partial_page(h, mapping,
@@ -698,10 +696,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/* Unmap users of full pages in the hole. */
 	if (hole_end > hole_start) {
+		i_mmap_lock_write(mapping);
 		if (mapping_mapped(mapping))
 			hugetlb_vmdelete_list(mapping,
 					      hole_start >> PAGE_SHIFT,
 					      hole_end >> PAGE_SHIFT, 0);
+		i_mmap_unlock_write(mapping);
 	}
 
 	/* If range extends beyond last full page, zero partial page. */
@@ -709,8 +709,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		hugetlbfs_zero_partial_page(h, mapping,
 				hole_end, offset + len);
 
-	i_mmap_unlock_write(mapping);
-
 	/* Remove full pages from the file. */
 	if (hole_end > hole_start)
 		remove_inode_hugepages(inode, hole_start, hole_end);
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index c3478c4d3eccd..c0421ae622d55 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1883,8 +1883,7 @@ void init_new_hugetlb_folio(struct folio *folio)
  * Find and lock address space (mapping) in write mode.
  *
  * Upon entry, the folio is locked which means that folio_mapping() is
- * stable.  Due to locking order, we can only trylock_write.  If we can
- * not get the lock, simply return NULL to caller.
+ * stable. If we cannot get the lock immediately, we simply return NULL.
  */
 struct address_space *hugetlb_folio_mapping_lock_write(struct folio *folio)
 {
diff --git a/mm/rmap.c b/mm/rmap.c
index fe354fa6cc43a..f35b671d26514 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -49,8 +49,8 @@
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
  *       mapping->invalidate_lock (when allocating page cache folios)
- *         mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
- *           folio_lock
+ *         folio_lock
+ *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */
 
 #include <linux/mm.h>

-- 
2.56.1


