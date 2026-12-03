Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98BF2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bhj5zK+l
Received: by kanga.kvack.org (Postfix)
	id BE61C6B05BD; Thu,  3 Dec 2026 06:38:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B954B6B05BE; Thu,  3 Dec 2026 06:38:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A839F6B05BF; Thu,  3 Dec 2026 06:38:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 726AF6B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:38:53 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 14ACD1C3DB6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:53 +0000 (UTC)
X-FDA: 85502474946.18.BFD4D37
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 40A69140003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:51 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bhj5zK+l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297931;
	b=VkuPuFAy8cGGa9s9ROGD12bkHGaNt+9L3WVzO+t1p8ERbd2c/grQSLCIeZO5SS2/2mERbc
	IovISVRN0oJCoBhUBWNDDxHa0lkkcKf+z7YdM+N8eXC7XQklJGQatL0c9gP69bLCML1Fdi
	BAdcho8DqkdotnqDmvxXsxydA3rczO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297931;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SJsU1bOUzt+YsVESQvQbLGMrKW/Fii2kv8ZPCYbi0q4=;
	b=xmBTbwPSBJdppmH1H7M8SjlkoANrTKa0r0A/xH3ZLgAtT3v6PZf4EXsAeJb2JLyH8DKtAU
	FTDahvETIm8baEKP9I3vqfX4k7Pi8uNF4KmkWi8D6/lcLIz7PBd2P7sdmoY2KTAsRfkwWt
	GAGliak/qsI3PDpavDog2rHisKRqUkY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bhj5zK+l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87EF843AA4;
	Thu,  3 Dec 2026 11:38:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8663E1F000C1;
	Thu,  3 Dec 2026 11:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297930;
	bh=SJsU1bOUzt+YsVESQvQbLGMrKW/Fii2kv8ZPCYbi0q4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Bhj5zK+lTT7LP1YT3TaA8iKFoDR+JgKFDgqXPdrjucuyJf9jZTlxJBMsd8g7b0cxq
	 r6C1u83NBPijlimjBxXefYb8Q/vRWHRD2OvRCos4+BR2iWjfxLQrfarIOz3QKSZvm8
	 GDaTZCYIQhPAwk7qjnrJRmWP8UQq8+d1VZr3+9df4mpy7e8hiwXU8Xo+fzmy3AH3/U
	 vaAb4AC4f1mcbEnzojuyDorKeDGcqGcbedG8yfvH26ASyQSgYbYB777m6IDtftRQZF
	 ENzJ3Sj+VurhVbzOXGzTg3YDSuxoEumXe/oLyWXl+6qMj43NWAxwY/cbTC+LVjX2HH
	 yIj5Do1nMgSDg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:27 +0100
Subject: [PATCH v2 04/35] mm/hugetlb: return the reservation to the subpool
 on error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4816; i=david@kernel.org;
 h=from:subject:message-id; bh=kqd2PNPya5CwzSgL0g8RYUQ/zHdNuWyR40cjBMBGDSc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rUvfoPqznkBUTNTeMzd7zBn9bQolImsMJ+XmDR1
 1+GVw52lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMJGJwgz/lPdvfGGhl+rsZnJU
 nCnESjQu6tKeNyW+a5qSNwhOexAsysjwLjJsURVvCFtTTOCXGrbwt3wp+nd6zTjdzz7UnpF4t5M
 FAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: ip4mnfjm17usesczcohk8ker1c5skhgq
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 40A69140003
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796297931-744583
X-HE-Meta: U2FsdGVkX18kuGMKCRwW/s42ommuey9V7W8Wn4ZESVjqqmJEeuIllsBnng/eXU5m2UaC3MqGTe6c1TjnMFXMcdfzuDlrt+bIhfSHMRB49bpU56fbY7smVdhC7wk0qROE1jGXnYYnJBvBOy23MywPtEDtODQbIxHw/O9gWZTsqIHQMdhdF32UJ+rUeaXSHav73FRhJOgh3F8YUUX+X4c2wiXaxkNXjJH4nB3DIV3XYP+qsHxGIvDxcElq4zA4Oish09jP9fNm6t/wujlRdfsjaAF8RCzmpva5Hy6kynGraRp3Es1y3aHE8xvPj+XeVRm1/zwMIJqWFQankuO3rIlEpgb4xGgali8Ns8K+SruhHRGZrdkcw/+RvbOXJjNVl4jekV8JCd9nRO3Hwl0jbRGeSMStjYQTRsUUxoIrHeNZk+LB/2uuG+a4e4RJy6qp3EGH2kp8yVhXvCahtqL2XJBOPtmoJmXGYNi/4I1AYiIGBHHq9u0SkcrjsBdILgdUhQwe6ka8gyKkKEvNwTqA69cK0KoNMVzABe1rK8WQC/poO6sSICwtHgXbfR/X6xf/PI2M/CGIGbRuUcdFJPdUEjDK/cfpe87+D9eLvG9xTEmzN+yhMiJqmo6bwMc3a4gNCmU1NHWKt1LuApdRF7ErfMZhPnUu3pO+FR1puMAejFV6cUz+X7oTRjshW8LoFEoGReYj48y1cvPwr3PEhL1e6bTqvzA+pgA9cTU/lrczFzKsyS3QO13apzm9f4QQJnEkwEcNBgjbgTRzzqB2ev6xw0Eu6gNte0WeTNGYklrNGpcochf2aqWlgscS/qr7qLVftNE0xjppNmg5/Y3Bx4/aIK1QevEVZNClf592HGA8z3RdX9cz3Y3YDMqgwF7EDI/9MWeRdpJUA/hSFGh0UY75cnCLYen74+Y/7PP92IdiJBahQTRVk/RNZUNLyLR2Dhzx5Qzpqo3xzB9YeN+/Y2nqEP+
 PRzLGh7h
 SiuTyWGhYRFqTsOy1QYQC9XNzbPmYwY74YgHq+KOizJsJcGXPB/t6qM3DOnV6kYYFcon+YaRF0nbPB7AgQBWoX5NLKU+SoeXr83lKH/uNMNQgRVSGCajNd0Zqd/2WArg72/FTJbHmVnLK60t8H5ZqYNE7GYy6dvxbx466RFUXxH6scKr8I+QOT1DicSnm0ikO8R8fP4SUf8gGDjfL2a8WGSQDfhIJ8tGsNTB5jQ2GijG/fCVKLd1ORhdEjBwxi3hfZoGtJqPr+AvP3KTP1M5e5RiG4wJethzB3mp66eWb1JyI9GaM6Nb8PYixY+rTY0XK/CqHePwlAGyPJ4M+pJhSADZCnub3/FFjQyomIJQ1YGDM4yjFVy3gO+qLNmEMiDJ25K1GvvhhEuPfvnZzAzyvf4ZZUoz8bhMrKtRB5Ybp4yZzq1TT6hSw8mQztscanEFARP3hBcByeStfcEBt84PMukj9tEW+SP8cvN41ql4V3LfvLp6/GAppufQX9OIUwS5/BpdLHmWMh04YvwPJ4ZHF0zspAVSuFaL3BOBbmhkaJTkgKGU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet on a min_size= mount, alloc_hugetlb_folio() can take the
reservation from the subpool minimum, and we perform the reservation for
the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() is supposed to undo the reservation in the
reserve map, and free_huge_folio() is supposed to return the reservation
to the subpool, like we do for CoW mappings already.

However, as the folio consumed a global reservation, it has
HPG_restore_reserve set. So restore_reserve_on_error() keeps the
reservation in the reserve map, and free_huge_folio() restores the global
reservation instead of returning it to the subpool.

Consequently, the reservation from the subpool minimum is stuck at that
index until truncation. As vma_commit_reservation() does not charge the
hugetlb cgroup reservation, a later fault at that index will consume it
without a cgroup charge.

Reproduced with a failing UFFDIO_COPY on a min_size= mount, followed by
a fault at the same index, inside a hugetlb cgroup:

	hugetlb.2MB.rsvd.current: 0 instead of 2097152

Let's fix it by clearing HPG_restore_reserve in shared mappings as well.
On success, adding the folio to the page cache clears the flag.

Note that we have to clear the flag before vma_commit_reservation()
now, such that the race handling can set it again when we raced with
another reservation.

This has low urgency, as it only affects the subpool minimum and the
hugetlb cgroup reservation accounting on min_size= mounts.

Fixes: 1c5ecae3a93f ("hugetlbfs: add minimum size accounting to subpools")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 Documentation/mm/hugetlbfs_reserv.rst |  4 ++--
 mm/hugetlb.c                          | 24 +++++++++++++++---------
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/Documentation/mm/hugetlbfs_reserv.rst b/Documentation/mm/hugetlbfs_reserv.rst
index 4711029bd067d..7c13f79603eee 100644
--- a/Documentation/mm/hugetlbfs_reserv.rst
+++ b/Documentation/mm/hugetlbfs_reserv.rst
@@ -257,8 +257,8 @@ compensate.  See the section
 :ref:`Reservation Map Helper Routines <resv_map_helpers>` for more
 information on these routines.
 
-For CoW mappings, alloc_hugetlb_folio() calls
-folio_clear_hugetlb_restore_reserve() if the reservation came from the subpool.
+alloc_hugetlb_folio() calls folio_clear_hugetlb_restore_reserve() if the
+reservation came from the subpool.
 This makes free_huge_folio() return the reservation to the subpool on error.
 
 
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index fbe79ae4c0f3c..025aae6d0b72e 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2722,7 +2722,9 @@ static long vma_del_reservation(struct hstate *h,
  * In case 2, simply undo reserve map modifications done by alloc_hugetlb_folio.
  *
  * For CoW mappings, allocations using a subpool reservation leave the
- * flag clear and the reserve map unchanged.  free_huge_folio returns the
+ * flag clear and the reserve map unchanged.  The same applies to shared
+ * mappings, except that case 2 removes the reservation from the reserve map,
+ * unless updating the reserve map fails.  free_huge_folio returns the
  * reservation to the subpool.
  */
 void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
@@ -3200,6 +3202,18 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 
 	hugetlb_set_folio_subpool(folio, spool);
 
+	/*
+	 * On error, let folio freeing code return the reservation to the
+	 * subpool, unless we consumed a reservation from the reserve map.
+	 *
+	 * In private mappings, the reserve map might not exist or already
+	 * account for another folio at this index. In shared mappings,
+	 * restore_reserve_on_error() will remove the reservation we are about
+	 * to add to the reserve map, unless updating the reserve map fails.
+	 */
+	if (map_chg != MAP_CHG_REUSE)
+		folio_clear_hugetlb_restore_reserve(folio);
+
 	if (map_chg != MAP_CHG_ENFORCED) {
 		/* commit() is only needed if the map_chg is not enforced */
 		retval = vma_commit_reservation(h, vma, addr);
@@ -3230,14 +3244,6 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 		}
 	}
 
-	/*
-	 * Return subpool reservations to the subpool on error. A CoW mapping
-	 * might not have a reserve map, or it might already account for
-	 * another folio at this index.
-	 */
-	if (map_chg != MAP_CHG_REUSE && vma_is_cow_mapping(vma))
-		folio_clear_hugetlb_restore_reserve(folio);
-
 	return folio;
 
 out_subpool_put:

-- 
2.56.1


