Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01BA7606A6AE
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+aZlFIg
Received: by kanga.kvack.org (Postfix)
	id 2230A6B05C2; Thu,  3 Dec 2026 06:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D3096B05C3; Thu,  3 Dec 2026 06:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C1906B05C4; Thu,  3 Dec 2026 06:39:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA1166B05C2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3C2FD12066F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:36 +0000 (UTC)
X-FDA: 85502476752.28.9F21FD1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6EFDE1C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+aZlFIg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297974;
	b=F8swYukrDl07RlTT9cQ36nvdGLOBrJ4HPw65Ec+7x8LAas74pYmUv/XfX4rUCl0aB6VrVB
	Xi90QDJ1NdmjWWD7XU/VKi55VEZ74xoqL0H0EG/OcCw95waRJTPNOOiJ8v4qeZvmejVQEu
	IO1p7p9TTNVPyhJwuugpmZ9x6T753aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yUvQk6qwJT1wFH5Jz8tMczsZi0wMmp6Hj4kHCTahm40=;
	b=1042vJ/ewEclt3Zh4p7rlJvSYzJXBc+mr5Ukq2ar6PMKgETp5uROqHDKxsLGLowh585QDs
	Sce8xWP4hD4ZcWvm8PMjy3ddkA04yzfCjW4EkMEUPNFFj+ixkSzN7WvazfuoelBQdIAQAs
	AcH9pGZX3hOl0KEiwH3+HL+VmKwjkZA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+aZlFIg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AABC44111D;
	Thu,  3 Dec 2026 11:39:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751031F00898;
	Thu,  3 Dec 2026 11:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297973;
	bh=yUvQk6qwJT1wFH5Jz8tMczsZi0wMmp6Hj4kHCTahm40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H+aZlFIgFbGuk6DYREm9rH8YJRWxT6KvDnyTdj0Bu/TABAfvTO2H4Hl0MgA6D7FG8
	 uU3PedyHkM0OWN1aWh7ThhknYefyO+lb0BX8TQudmT+pr6smXWZstfpIPprLu7/06t
	 DNhPwQfSPzAg2sUCC51dWBYkRH1MVWQ/dqqWV3JIr20C36P+7ekBVZCkW7c6KZdi9C
	 ZBaYl+ey9tWvEzRl6UuCdjTcFnAmdI5IC7yhzarGcCd59RJLeMEg4IPlSoa5Ub7pq3
	 jbSoNSGAwlG6Ys1iAuK7xPUbJeQGYO65li2u0jCrvdWHQimz1JVDfqROdKoaASAMxH
	 h+OZrUL8uR6ZA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:30 +0100
Subject: [PATCH v2 07/35] mm/hugetlb: always mark new page cache folios
 migratable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4096; i=david@kernel.org;
 h=from:subject:message-id; bh=5YsqrIJExRkIYUACTunrH/pCGkN9bLOfPb6x2tkfXEg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6q25U8vTuXwOJj++5Gq0IPe+hdZPrvnuN7+aqaUe
 atCx/JvRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNpv83wP+SvzUZh3famCVkW
 qdrmO6N+r39ynuXWNccTCa9iElz3nWP4pxul+VtyIfeJBGMWlTlVD8ND+fae1yh6xeSTLSF2seU
 bCwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 7krghajstssmjwdyaktirgc63n4rh91y
X-Rspamd-Queue-Id: 6EFDE1C0003
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796297974-975171
X-HE-Meta: U2FsdGVkX1/tUCXFJrKNm69bwZ21fYEwYy+YhzK1GV1HgosBLyoHHFNdUskD6KKfd+PH56HIbKio9KAoD98hKhwDsXo9VGdwTZobUJ4KP9hCGTI9hUVQ5J5MYmS0oO7FGkJ3j8Cbjz1WYyd+AEwUeL0/dYlrbS5BgUU0uKBqSdQowCRDw8WoWVqdsSpiZBD1nVXSe312eRP95Q5nXhRRyPHIMF4SDXdQRfl92Zr1BJSr1U0WDHCm+0877tnKAC0kzB+Oe4BBu5W1Wv0GTCaMHTCes1+P5gkRRqcaRKMjCeqDwriI6OscJP6sdNH6NamMe/haXvnqiJBkPyrejYv/iPQzF4xEgi2QPvmxi46qxKhqPRKWzZN16PDu52LgQBkgY5KedJixccVhZf6XD/8BeLgBO++fcF76XUVGfur/37IDsYPWas8w9stBuvrO6Z0X7xnXoH5RegH9i76gOXS8ESEDlTO0ztOVSZ3+D5ESHoLX8zhj3DkBVMm9/2DhgBShr0sW2xFY4HPrbBj84AKm2n/+1/R0c8U+KLCe05pMNuH3mWqI3acWou7lEZoqAc6SAgzs5PL//eCc1tIJDdCOTgOu0lbO8KWMjLbexEVFJLZWJUSdG3z96mGK7jXOKCrlMXTjm4vYdAvBeKApdZlwiZ4Uyuk3zbvcBWEh5LFJG5TB3fUlsxqNa1a7zdKireY7T/WmKX9WI6hwy4Gk/sUP8wFd1OLEprr9LUifgFcS38pe6tISphPb3Z6Pdv/9I2SFP3z+sCprZ4ciIqIFDjtNjhuB1XuVzJeYzoyvcZDCiNi6vVPz4ToZXlukNKUQ04OyMkvaoyozK4aDZ6OeVBUa+7UE7WynLUE39Yu8yNHYd45XC4N26ICWpiXgcDJBnmwygrXTFhcOkjh6O3LBS9WxK4loAz7lael4/4eyQAIOVJLZdkwWHT5QwBIYS5wLE+x/MnoYrYHUZVedYeYcNbz
 BtAkc5Vy
 yKNYsixoLh7WSHOiVmkt5xibE908W2GrvcGkxzu85a7zGzAwKymrkbdopNgL79A1rqyy0jfSXuYnBGzNzibheRIfjSskOcN+BM+0dFknSoQ/xVLstZqM2jvP/P7Veb6c4/5X7VL8hYki2CT1tDrRiJNxnkUSKFnmXmaGqNKsiScGFNRHHG+sKm5hrfqRESdDM6Ku+DNGdjrnIkfAwZ2q4LqSHFTkMLNuIvv+4KV3VNk08N/kMj4wWgYdGtoD88cNG9j5fWvxBAC3RGIx3NjagLnSBwEc7xJMdV6qd5hTxJMdUM1tUJ6UsMfnigsOWYBHrXO8rKBVnNNNZfjdzyMFweXUc7s1NM/ARzzZeNPSf1a+tr1aHafgXHhyCYb8sVZe70HM9hxeqIxY6Nk/3cW2LduskqeYWgfv/XOptyFqvtac2yMQqOu3G82b3W2TXMPNnz7y8emB0709+Ygrd7FGLQF5ZrYY1g1BKEAEvGNr81Bl1qPfm6gzl5Xubf9+K+QY59ICU/J5QXjBJVxpN8JKwEA/s2gN2MAVEemJ0GGDuQsaPa50=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlb_no_page() and hugetlb_mfill_atomic_pte() only set
hugetlb_migratable for a new folio once they installed the PTE.

If they back out after adding the new folio to the page cache, for
example because the PTE changed or is no longer empty, the folio will
stay in the page cache without the migratable flag set.

Later faults will find it as an existing folio and never reset the flag.
Such a folio can never be isolated for migration, which breaks memory
offlining, alloc_contig_range(), longterm pinning and memory failure
handling.

Worse, if the folio is not longterm pinnable, because it resides in
ZONE_MOVABLE or CMA, memfd_pin_folios() and the longterm GUP path retry
forever on -EAGAIN. memfd_pin_folios() cannot even be killed, which will
be fixed independently.

Let's fix it by setting hugetlb folios migratable whenever (1) a new
anon folio gets mapped; or (2) a new folio was added to the page cache,
like hugetlbfs_fallocate() already does.

This has low urgency.

Fixes: cb6acd01e2e4 ("hugetlbfs: fix races and page leaks during migration")
Cc: stable@vger.kernel.org
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f64c3293fd109..662cb87fe740a 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5972,12 +5972,11 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 {
 	const bool pagecache_folio = vmf->vma->vm_flags & VM_MAYSHARE;
 	u32 hash = hugetlb_fault_mutex_hash(mapping, vmf->pgoff);
-	bool new_folio, new_anon_folio = false;
+	bool folio_locked = true, new_anon_folio = false;
 	struct vm_area_struct *vma = vmf->vma;
 	struct mm_struct *mm = vma->vm_mm;
 	struct hstate *h = hstate_vma(vma);
 	vm_fault_t ret = VM_FAULT_SIGBUS;
-	bool folio_locked = true;
 	struct folio *folio;
 	pte_t new_pte;
 
@@ -5997,7 +5996,6 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 * Use page lock to guard against racing truncation
 	 * before we get page_table_lock.
 	 */
-	new_folio = false;
 	folio = filemap_lock_hugetlb_folio(h, mapping, vmf->pgoff);
 	if (IS_ERR(folio)) {
 		if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false))
@@ -6067,7 +6065,6 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 		}
 		folio_zero_user(folio, vmf->real_address);
 		__folio_mark_uptodate(folio);
-		new_folio = true;
 
 		if (pagecache_folio) {
 			int err = hugetlb_add_to_page_cache(folio, mapping,
@@ -6088,6 +6085,7 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 				goto out;
 			}
 			filemap_invalidate_unlock_shared(mapping);
+			folio_set_hugetlb_migratable(folio);
 		} else {
 			new_anon_folio = true;
 			folio_lock(folio);
@@ -6170,11 +6168,10 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	}
 
 	/*
-	 * Only set hugetlb_migratable in newly allocated pages.  Existing pages
-	 * found in the pagecache may not have hugetlb_migratable if they have
-	 * been isolated for migration.
+	 * We must set hugetlb folios migratable whenever (1) a new anon folio
+	 * gets mapped; or (2) a new folio was added to the pagecache.
 	 */
-	if (new_folio)
+	if (new_anon_folio)
 		folio_set_hugetlb_migratable(folio);
 
 	if (folio_locked)
@@ -6668,6 +6665,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		if (ret)
 			goto out_release_nounlock;
 		folio_in_pagecache = true;
+		folio_set_hugetlb_migratable(folio);
 	}
 
 	ptl = huge_pte_lock(h, dst_mm, dst_pte);
@@ -6716,7 +6714,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
-	if (!is_continue)
+	if (!folio_in_pagecache)
 		folio_set_hugetlb_migratable(folio);
 	if (vm_shared || is_continue)
 		folio_unlock(folio);

-- 
2.56.1


