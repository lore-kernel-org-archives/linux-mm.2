Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC47C606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJueHnKn
Received: by kanga.kvack.org (Postfix)
	id 08C246B05FC; Tue,  8 Dec 2026 09:51:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 064446B05FD; Tue,  8 Dec 2026 09:51:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBCA86B05FE; Tue,  8 Dec 2026 09:51:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BD22E6B05FC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:51:23 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1EF131A0BC2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:23 +0000 (UTC)
X-FDA: 85521104046.18.D710D37
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5112D1C001C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:21 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fJueHnKn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741481;
	b=2IuBZKQ7/1awIM+59jXizt92f2iGIC9y5M4BKsAKO5V5Gki9LQIuzWvucX7l6F28rlR4j2
	cSJvI4eX1/QX9u3AENBnKpbc1Gryxdmoif2+IsNLcGGlpFDNDcimEMFh6l8AxXcto4bhFp
	QfHOfzIzmlLf+yvONTfO9sLpjFURuko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741481;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mQbJ1/Y65h4xYAqXmBdQU2rp0YDS9d9/543/E7oSP/A=;
	b=JHg0qxANT5zivu+03RCMl7/aHWd9ML7pJU+e/XKvYbfAvfPrQuMqna/vMqPuRYPWntgulj
	qyizEnNSXigHEq7SxUIPGjy8RKarlRVJsXDpGIJAbAfC2vGFqxE1VzAxf/jAcn0HKPZ/o9
	H9BoGQAl0p3RYj2bLxBzvnveoCdGMQc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fJueHnKn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE9196261E;
	Tue,  8 Dec 2026 14:51:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF601F00A04;
	Tue,  8 Dec 2026 14:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741480;
	bh=mQbJ1/Y65h4xYAqXmBdQU2rp0YDS9d9/543/E7oSP/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fJueHnKndYA/xZfZpEsldwPTWYiYNBgDzM7Mtqmuh5JHRILloGz3ImeFeCJQpLY2y
	 mNy/hdW1b1/u3j/y22bewbw1hf/MEeP0QVbHn6oNyACs8RIIGuLyCjmEQOL1jsDtcZ
	 5DQvtGjYWjs6isgASrqxeJg5bS16Y1Yw0prRzjMRXTJr8y+aI++gjw8CbkkSfw0NWP
	 ka4NeNlOixYrnsv1HA/NRB2BOisMUdxJLc+jn4RVgT0cOeefyslignXupAzWCYLMa7
	 qqp+pF0BOUtv+nmB5TPcVivwh0rJFDs7pinIjputBUj2uJaZW4NR7gcLOnMVQ83MMP
	 pa+59g2f3kBlw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:56 +0100
Subject: [PATCH v3 04/33] mm/hugetlb: return the reservation to the subpool
 on error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-4-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5827; i=david@kernel.org;
 h=from:subject:message-id; bh=Ygfbj3sfG41LqSsOY4mVX46Sm5vRJP9i6IP0LWJgW5U=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVTUg/YGk9Xz+Uvzv2aep01bQvjzpk/pnjFXbHiv
 5d6LOVzRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABM5ac7I8E0i697i56vypx1f
 sn9LAvfH6J3n5dQ0Hr31q7DuOBrGO5fhf0LO83OreDOfpP/Rr0/PDpf4uerilAn9bxnrWx2sUgN
 vcgIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 76him1wazyp9a5er6dmyeexbkiyk74dg
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5112D1C001C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741481-621755
X-HE-Meta: U2FsdGVkX1/GnYJvAjEdNlziU29itnKNOlwyFNGPkRGGxrfKuOWLJ9QSSMGnHzBZLWCTvRo+LeeW6M/yRpXPlvvCyYpW+p/wguRvXZRU9/7/6giqUzHqqEzOV1LEXX96jus6CqQ2A2diGEXTSO4yUCOS71WFn+OPsF4k6kZ8qiOwPRueNpX25wvibeZUmGgkJo0Kd6bqTyMyqjZn5K59PCo3wj8Vls2cDLiiruPRGGk94vMmF/nprOe1FyFMfdskSzJHbfrfT7KCGpGgnhTqn4yzWlU2Unvq3qnwZtxM0MenX3lzo5m2J56c5AptkI8UKobk4A1aAmZD+qwJXrc0bynFLtalXzekiEt2Yi6r7dxetO+do/0VkYVUr8t34j5sFh6IIXJ/B/o1KTlCDOh+pxipHk4nsDgekwIaIwg8pt6abkWlbkzjev+PaegId3OB6EwFAR3Etu5UcxhjQGktYR7EHD6pOT7VinZ+Hf4NK1ovmyF1BgwW5A2Lf9K5OFjykTXhcGyboGwe+7b5BU9w8/AcHGS+KqXc+/dVKDxVdZ903hVKYMh/y06JoMd8U7S3DWdvNXIRB0IMScjDxj6ojQMg6QFEEBK8UG/Jx8qgLVyFMu+WPb7eR8lSL0oQVxIor5K4I+sKrH5LQGU53/tAtV9P3WoJKv1sIGNq6qmqIq96ZZbpOzAsrhBawBPxnhjY//YHgRT8BqrN48+3gSiRMaOAiX8GhxzdAEpXXnKfIsuLB5Jzh7SZzwTcQgKzWIa4FmJNVCusITvfNCzsY+TbQKIsXBMZ0pJIUvmNJ8oCuEnsu1HitiAuzaTNcQePdRWvXh7TfUX+J+v1aa3ufklRowJtkz6vtEqonigxKMlI+7MPOUGuJrjJNq0CriqVlwJyoXUSJSzPSYnlZysMGR6SyggXtvj4M85ZoQ38xUUseDVCpuekbezfaGODOHTDvvMWD4mCg7JGUtb/3M36Jhm
 7ZfEmO9r
 bRFwHiW0Q1Rkm+Scq+0S2NL6uM22QKPI/U147OLaFZMO3AN1QBgz5X4JhR3VG0L+pHvJECWVC0wh79/fykXX8mxMqJxfXc21PGDbAt3RRoP6NqpKfmW5JaiiVqpcsnC+cqwadDatfGVASHAOdHRul2ZWDwKhyLHug/t6JXdgSSOtJ/8+wXOBEi/aZm1xjX2oVGJf0lAA+uOWd/tfenbcp6qg7i9sCDFgspySkjIVjx2EVWkZc9YifPwDQdi3t3W7z6iO5b7/0rBC1IIgUbp+3yOdXQ7xe3oK2gYmzlXHrBqPmYQV3ZzLK5BDHuseFIfc06PBdpcyJiEq7BZoO2hQK9nl8u2vAwaBJ2fp0NEqB64YOSxbS6YznYgKqmjqZpLr2rNSz52s5ZFph+dmkOWn0aZNzliDttmEsEA91dMXrw19D/8o4kSS2SSBAKgzoNQBzEqonrJc6An74Dkk5s+21rUsDHtjb8uebc2LpRwOXcVuHlEk6T6+WOdwC2+In/mkj1kBGWHFSGe9PcYNYCFUVkZwUXS8VscywrNbSoYYzr95Y7/vuwVA7dJWS1g==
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

Fixes: d85f69b0b533 ("mm/hugetlb: alloc_huge_page handle areas hole punched by fallocate")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 Documentation/mm/hugetlbfs_reserv.rst |  4 ++--
 include/linux/hugetlb.h               |  4 ++--
 mm/hugetlb.c                          | 24 +++++++++++++++---------
 3 files changed, 19 insertions(+), 13 deletions(-)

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
 
 
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 0d5414392d870..050d5cdd0dc5e 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -590,8 +590,8 @@ hugetlb_get_unmapped_area(struct file *file, unsigned long addr,
  * HPG_restore_reserve - Set when a hugetlb page consumes a reservation at
  *	allocation time.  Cleared when page is fully instantiated.  Free
  *	routine checks flag to restore a reservation on error paths.
- *	Cleared when allocating for a CoW mapping using a subpool
- *	reservation, which the free routine returns to the subpool.
+ *	Cleared when allocating using a subpool reservation, which the
+ *	free routine returns to the subpool.
  *	Synchronization:  Examined or modified by code that knows it has
  *	the only reference to page.  i.e. After allocation but before use
  *	or when the page is being freed.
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


