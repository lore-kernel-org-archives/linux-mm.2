Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EC5C606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLNZbebe
Received: by kanga.kvack.org (Postfix)
	id 332306B05B9; Thu,  3 Dec 2026 06:38:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E2376B05BA; Thu,  3 Dec 2026 06:38:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D0AC6B05BB; Thu,  3 Dec 2026 06:38:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC3946B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:38:22 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C63EF8061D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:21 +0000 (UTC)
X-FDA: 85502473602.30.4AE3140
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 045ED1C000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:19 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fLNZbebe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297900;
	b=lYPjUVWPXx9/8Vlz9C5I5nR3W3okK42GhQg+NCYl8J/MU+ax6PAc+S8oSs74qsK7F1Mkw8
	D6eLPFWcvow3TOswxnuxuZFU/CmrKLFRwZhIUHUm/9zisL5eEbBJ9Gsspno6cHuypExXSY
	oIdHtBOsbBEVmm4Z0onaK9RKQI2HC40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y9qTPRSS4g0mV5iF+gVfKVgE1rz7x/Es091wK/poFHo=;
	b=SuAXkiV1fPQVacecTstN0hMqRhEVeVmNY/QvmzSAjXbubmbneUgX4/5NWRUdVJmcijSisD
	hP0hQGNncoX6DIycWUF8UqrJeP0kv2UmfC/90KDA1jyWUgZL1xC7FqqiXnxBLTDu5yVbFO
	v41wcYaLVuV+a/RY5+vhdxPvTOs9fSA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fLNZbebe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8562D621E1;
	Thu,  3 Dec 2026 11:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A561F00893;
	Thu,  3 Dec 2026 11:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297899;
	bh=y9qTPRSS4g0mV5iF+gVfKVgE1rz7x/Es091wK/poFHo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fLNZbebexAkAQn5NC59PY89SMNy+gr3qSZieTmPK0Co95RorJlNPenV6IeTY2kivw
	 2W0lYMIwuoRTgforE1n9lKDstEy9WCGvD0ZkJ0UmnflORqoZm6UuyWrAVl8fQ9hmNp
	 /9ImbuhbfDOl7r+ag5Uo9YkANEE+YGPdRrhBqxp9poEqP1mr2/Y975kVLz+oAWai92
	 rD75aX44dfQ6APDX3ama7vDeBfQyqfe5TMDxH7SZJzEeQEQA4AHG37P2P2hZadLuGJ
	 qkg9nQN9xcHx00MANZ/YFB7W+8hRM6gpLofPiPRYzFZaB7gfDlBaczum7aN3jpw3HQ
	 oKugdTFxHW1yQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:25 +0100
Subject: [PATCH v2 02/35] mm/hugetlb: restore the reservation if
 vma_needs_reservation() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-2-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4250; i=david@kernel.org;
 h=from:subject:message-id; bh=skjPOgGiuWU2rgxOrjk9lmCuRjO9I0JcWbRMXjNo/gk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQyqv5u1bvf1s1s+dS3nyotbEevidt0kM3zl5b+2Wc
 2YnfSzsOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIBS9Ghl4X+aLGdw0be6bd
 eX3v5d22nLvzZO89lOyYdH5OZL1hlwHD/7Cypg2NK6ofTLt2dFvohZAjLZxeESqSfoHLJy4tz9m
 TxQcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 51cpojbci9yjeybjuxzhewyjhtnpobjs
X-Rspamd-Queue-Id: 045ED1C000E
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796297899-524558
X-HE-Meta: U2FsdGVkX19crJz+fqGzo7Os2RzY+SzgOmDLju5RqSSWOiPwHyrgc0j9jeyYfv+PKt0/FcUyMZT5XoAg/nf6r+SQjG7mXe6PAulmby3Lyn51eXdkXKSj9xBKs9q7WMskOld2sUoG0AyhuFL46b3ivIoVosE6dHwqiQ8idplle2h7wA75UZn08Tm5GhyIOslDiybS9iR30juk+/qlUt5LAnd2rpxqJoQR7lqsKGpFc8vawk9MitWjRWee1msEZRdpKONvVXzaxdcryGTZ+UzFk/Z1rmJLQwbUUzbJEn/K8pWE5JzA6MuZeTKlYupkzAKXoYVFRHu/GoE/Zyu7isG9DhXdZVSEJsu2wzf4M82dErunZKwYeh0qd4lOD9DnybF4atAZPVeLNgVmmdi/ScaYvXQpwLic/2L3xpnr1p01SuNPN77wIdnZk5so50jcBhsRDAeKYQ6SX/Wn63H1myG5mpc8GV0krH5vf8PjqlZxtnC5JbVID7POLhCzmwMEmxG+dTX92RjpNG4GS2Baq64coDh5kt4tUk12f/V/CiYkzxIMwACCcsCDCD/nKsvlOXuwLOxld7keREW5q+Q5QqpfKI6jX5etwxAt7FUc8Nlbi0GiEwvAwPr1gwVi8vklimQdn/SoboiIQj5zE68Vvno2zUmcUyBsC+4B/uSNKSW7wMfKovudY/xqLc3pbvuQ05Jjw7xhVgVsPyAOsxZd+z5XKbDrfxp1SuDGo5qiz50mrNhOwP/NGHCQmkkSDbW/kZD8ZfPwf+/31dItcsdYjikRq2ugWYXOFDCjJ4D4jfemvdCnclStWc5683Eerc5oZgjH40dj8F9nAmf3ioMmFr11DSehMnTz4xCwHDuZIxEyagYbVvEJdB7/ZmA+t0Xgn989mgeWbKNpqvfHgUQnLR8v+3rst67dbZ1572zgQ9hlsIcbAvFHN2s1L66MkhQcketNnObZIflalRL9P/SkgR5
 EIgk+STq
 vGrhHqJ53TFjngMKU/oJnpziQejcSk2RPG5TZqIYMTZMAmcar4jiMaQrMvRjszTTgkReQSXS7W6iDDZNb6jp0pT3xQvrHGc9KgFBiD00MJ9y1BtQ99AEwQXSOnGxktIIdbdwI/xdsFO3gv/mjjLdFcorAPzFDobT8iSLKrLvltKEaj8bW3f0gnBO+55DSirEe+4+vgd+vU/IIcTrecIUQEBp9SDXumgibAyW8ClmMwHiyspPFZhq76sXkfNSmjmvAl2lN5PnuXYerbU3bQ//9I/YqBEsPYVd27ETInUuFQDdTyCRBs/rK8aw9gjIx7LzAc8BkgcKhAHrVXxFXgMuj/O1RWqUPlt4yk/ImGu5HcnfkZZVPx6f29kYVyIYJUFFhjW8jJSgaXHh0yzSLbP9SO1t7qnCf+7h6CcuD0yasTxKsBLfB6ogKVRjSCBR2bCM7jsGCfsQXpJemTCvdDsFOh/QVicQDUFH6mNO5KGcbochXVdmP8q3/dbjveFN1ehCuUDm13eImI8WwzLXxry3iO+Yj+uG6B0SiXti3H83SgCki06RerRYY0LphBTVi6mKVYel1XXn0IsJoYyCArSf3dL0XMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, for example because the mapping was created with
MAP_NORESERVE, alloc_hugetlb_folio() is responsible for performing the
hugetlb reservation for the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() will call vma_needs_reservation(), which can
fail to allocate a file_region in corner cases.

In that case, we will leave the reserve map unchanged and free the folio
without HPG_restore_reserve. Consequently, nothing backs the reservation.
The same happens on a min_size= mount if alloc_hugetlb_folio() took the
reservation from the subpool minimum: the folio then has
HPG_restore_reserve, but we clear it when vma_needs_reservation() fails.

When we later try again to allocate+populate the page cache, we will
consume the reservation for that index in the reserve map, although we
never accounted for a reservation. This will underflow resv_huge_pages
and the subpool usage.

Reproduced both cases with fault-injection, failing the file_region
allocation in restore_reserve_on_error() when the first UFFDIO_COPY
attempt into a MAP_SHARED|MAP_NORESERVE mapping fails:

(1) memfd, after the retry:

	HugePages_Rsvd: 0 -> 18446744073709551615

(2) hugetlbfs mount with min_size=, after unmounting:

	HugePages_Rsvd: 0 -> 18446744073709551615

Let's fix it by setting or keeping HPG_restore_reserve for folios in
shared mappings in this unlikely error case, such that free_huge_folio()
will restore the reservation.

Restructure the code to make it at least a little bit easier to
understand.

This has low urgency, as the file_region allocation is very unlikely to
fail.

Fixes: 846be08578ed ("mm/hugetlb: expand restore_reserve_on_error functionality")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f46c85fc0cd0b..bf2265bc6eb71 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2730,21 +2730,27 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 {
 	long rc = vma_needs_reservation(h, vma, address);
 
-	if (folio_test_hugetlb_restore_reserve(folio)) {
-		if (unlikely(rc < 0))
-			/*
-			 * Rare out of memory condition in reserve map
-			 * manipulation.  Clear hugetlb_restore_reserve so
-			 * that global reserve count will not be incremented
-			 * by free_huge_folio.  This will make it appear
-			 * as though the reservation for this folio was
-			 * consumed.  This may prevent the task from
-			 * faulting in the folio at a later time.  This
-			 * is better than inconsistent global huge page
-			 * accounting of reserve counts.
-			 */
+	if (unlikely(rc < 0)) {
+		/*
+		 * Rare out of memory condition in reserve map manipulation.
+		 *
+		 * In shared mappings, the reserve map has the reservation for
+		 * this index, so let folio freeing code restore it.
+		 *
+		 * Otherwise, don't restore the reservation, making it appear
+		 * as though it was consumed. This may prevent the task from
+		 * faulting in the folio at a later time, but is better than
+		 * inconsistent global huge page accounting of reserve counts.
+		 */
+		if (vma->vm_flags & VM_MAYSHARE)
+			folio_set_hugetlb_restore_reserve(folio);
+		else
 			folio_clear_hugetlb_restore_reserve(folio);
-		else if (rc)
+		return;
+	}
+
+	if (folio_test_hugetlb_restore_reserve(folio)) {
+		if (rc)
 			(void)vma_add_reservation(h, vma, address);
 		else
 			vma_end_reservation(h, vma, address);
@@ -2769,11 +2775,6 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 				 * on a subsequent allocation.
 				 */
 				folio_set_hugetlb_restore_reserve(folio);
-		} else if (rc < 0) {
-			/*
-			 * Region cache allocation can fail even if an entry exists.
-			 * Leave the flag and reserve map unchanged.
-			 */
 		} else {
 			/*
 			 * No reservation present, do nothing

-- 
2.56.1


