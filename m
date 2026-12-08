Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51918606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqJzUfVB
Received: by kanga.kvack.org (Postfix)
	id 4A8706B05F5; Tue,  8 Dec 2026 09:50:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47FE96B05F6; Tue,  8 Dec 2026 09:50:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 398186B05F7; Tue,  8 Dec 2026 09:50:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 083976B05F5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:50:37 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 09F33140B44
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:37 +0000 (UTC)
X-FDA: 85521102114.08.6B3DCB6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2EBFFC0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:35 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oqJzUfVB;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741435;
	b=lrVolhey3U5UUvSgds9Sx8LhlRbVc9Pe2ERjGiZDG4p2CaGSwWGVLyc9VGHQMN23fRRVnv
	em4Cw1Ti/nGKxVMmRCrNQtQ8XqnBwdfpTJnHGkI5ZfQptQQTqqIQsEJwEKxUL0gqqu9yLk
	2OSjOvmWaeVSHL8TeH+UZ6GM9f2ZBro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	b=FoIzQGEUEftTyIo7wEA95jPVPRtXE+pmWtn4TPpY29BGBUThxdfOdNDeAQQyi3At72lIT9
	O9xVjA+SiPVRuFGPf0AMTs7+l3yCVaI86URtT5rCbuYUaWNJLP/OBWkD7wyjTO0aPRqEuy
	ZVURTgX2cT2U3PAAJzRMnjcaNbjhpqI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oqJzUfVB;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67DA041238;
	Tue,  8 Dec 2026 14:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DAA1F0092B;
	Tue,  8 Dec 2026 14:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741434;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oqJzUfVBihKPaz4aEYTSn1NsyJLjCFwM2hM9/qORRGKKSPf3I0u3n8O0FiVjIneE1
	 JwxkIiXMoKeRZMF7is4IRHDCotX0ZS/EcAh0wapXx2U7+V0eE9bl/wz9oDgVBGj5Ss
	 ISaZtQKBfWKww12qCEix3062plxbXZNqH33wyqkl9pS1sV/W/7xLmi0RT8s+Cfd0/b
	 3NcaT7qGg07hAUElX8PB7TwrxHHKGBYZ484mLZQ1Y4q5vitNxOx3IVEmXwzVQhHwke
	 TxXd4unrpioVhnOdNPpF7s5UHxc+ESir0SBvrIGWu3hsjaeB10FwX3H/UhEPymj0ND
	 ERH0s6jLia5PA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:53 +0100
Subject: [PATCH v3 01/33] mm/hugetlb: charge the copy made at fork to the
 parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-1-c58829b0625c@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3280; i=david@kernel.org;
 h=from:subject:message-id; bh=+7rHZt5Lp/kATTqgAUeZmPufIa5ERVyde6DjI+MDFQg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMX35at8fjNTiXma8LQ5s/1vrRJJy5jOlqXl+etTX
 09SxuKmjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACay7B7DXzH73Qbel3OdmMSb
 jzUf5BE/s1mI50Zn/7892iJNrSrqmgz/0xl+KHFMn7JRlPVL2+WvJrJRN3csNNHMMGOS9GG2vVz
 HCwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2EBFFC0010
X-Stat-Signature: 1z94xfc8ima1rqn4j6ywn5bemrc7f85z
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741435-509939
X-HE-Meta: U2FsdGVkX19ZQhX5vGDLkjpOrN2PHKCRXMJNZIDgYk3td06rw1dNNAipOlbPJu6VdEozS55oVC0hZvfFfNz7J+mPoLqg+padssRpAXrfVFS2oQkO9ssWC03ustfcXecnhY6Ji3w8HFk6GPX6wO8MrcBkRt1PwZCJOU4/Yg+JeJiKRkHEspAYKgS3NVNyurtaFylkgUzJ8Sgw3CuxkqucMrnb1+MTsEjecew1c/Q7lIZLHx/KpdqEd6/kNavA8N66r5niBwRc1QQAUVYxgfcQvjdyaMoHuMWL2/Vl1ta9ZEQjvV/4YoaSNEnSzJ7Wo8NTyd5pOs5yPnC+vuWo9I7wQXgL+aOdAc0RmUjKnu9Jbw58kwQ3YXp0eSDWYgG3XtmYJ08dHrrRGMETpnb6u/WsoTo3N6yLmYTl2m/PkC1AKpHKY3HU56hKZbBSkJAOzqC2xfgnqdZHuQYoysnDlEtNtQwxGkWPPtj2whUlokLDifvkrsjm8nAV1zSqtId4M2bimAfOtqKV/4ghCNnxA0T1LU9GsOKiRCoBTbuw00540E+yniA889SHqeUvytrGWz7KPCni4pIbsvBYoTcfa5LEXAcVxXk6AFXjLlzDBYOFFMNTimHS29fwLX/3tbMm9EJYmylJYVEccL1kmnAt+qIrvhfAVxRvKD4GgWl4ZiUt7SjRqBZACNYlEZJyYgJtbG1QT8n5PAIzomPHICVocEKo0vGcQY0rQdD8WJm4FEeWqxoS+5YUyJdwOarzxisZeedUGLp2eahAZMxV8E4XcKLWpLB7FnihLNSoZ7hsO8okrRrz79PPl79xmf1R6TWFDJbjbjxz77PaU3LHpXn6RLwO31g8kmJOhc4qUnbtH+grWJbltteEWkDjR2fP4ET1ey1iDiXRyVYfK34iMxq/twREM4UKs+4DqkMaEtpzkDAI/91t+Fk3KPgCNnyve4he6UxX3G10iGuLjp0RR9teq1n
 3CJT8o9u
 iQdCI2DUJrUajYh6CJSjdhUXtIfxwb3rbw1RCBVI865uVcH4EhiSonl4kab7br1vE9BqKL6izm6kNgKa8pQF9NlSqGr1BoKT1Q9k/QB+CBHv81xnLN3dCA3YmqwBp+xLozZVrDrwxfiRSsDh5QdHj2NZ/aet6RNC876mBp5lmpm2kLby55dHZWU9CA/hcnAzo8GC5nw7F8HSSMipUCIHKDtR743tkQ5c1LGD9pS2PqPHGi+IMCAo6z5eeXJdK5W4kFEPUn/UUMPSZL9fQYU/a5LS3naDuvzpmQtsBhFuJykLpBfZSub6RBEg5IJFbiJKOQVWfreFmOAAMVdk/9Rh0h3tGaXPeDzmJmukuOl85XrtwGHrgpK0P+KtpEdp+W6pA/+qd/ThJwHYV7FfGkOpVcB40qw8wXucgKy0M+VHYPlAeRYLN1EqI8/RifNVJcirhJSWiqrj/tpCeG/gy6UKBh26LpsQ69X9W3n1KTttSTLF7NpvZo4eN7LHRKL7wRsVKQd7c+Ivl1VqQ5PovmvqO5EVZIs1IePWMZ9ioyfKn/Q/VRXcI0dBDG8mOkEjDREyiZqGoUlsxi4nLKhuqmOcFDkYFf9qlS3aNpRAC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When copying page tables during fork(), the child is not yet assigned to
the right memcg. When copying possibly pinned anon hugetlb folios, we
must charge them to the parent's memcg, otherwise we can end up
allocating more hugetlb folios than allowed.

Let's fix it by charging the copy to the parent's mm, like we do when
copying small folios in copy_present_page(), introducing a new helper
function alloc_hugetlb_folio_for_fork().

This is a hotfix for v7.4.

Fixes: c2deb1356d82 ("mm/hugetlb: charge folios to the target mm's memcg")
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index d0e66fb306221..f46c85fc0cd0b 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3103,8 +3103,9 @@ typedef enum {
  * allocation).  New call sites should (probably) never set it to true!!
  * When it's set, the allocation will bypass all vma level reservations.
  */
-struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
-				    unsigned long addr, bool cow_from_owner)
+static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
+		unsigned long addr, bool cow_from_owner,
+		struct mm_struct *memcg_mm)
 {
 	struct hugepage_subpool *spool = subpool_vma(vma);
 	struct hstate *h = hstate_vma(vma);
@@ -3187,7 +3188,7 @@ struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
 		.nodemask = nodemask,
 	};
 
-	folio = hugetlb_alloc_folio(h, &mpoli, vma->vm_mm, alloc_flags);
+	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 
@@ -3249,6 +3250,23 @@ struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
 	return ERR_PTR(ret);
 }
 
+struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
+		unsigned long addr, bool cow_from_owner)
+{
+	return __alloc_hugetlb_folio(vma, addr, cow_from_owner, vma->vm_mm);
+}
+
+/*
+ * Allocate a folio for a copy in the child VMA during fork(), charged to the
+ * parent's mm: the child is not in its memory cgroup yet.
+ */
+static struct folio *alloc_hugetlb_folio_for_fork(struct vm_area_struct *dst_vma,
+		unsigned long addr, struct mm_struct *src_mm)
+{
+	return __alloc_hugetlb_folio(dst_vma, addr, /* cow_from_owner = */ false,
+				     src_mm);
+}
+
 static __init void *alloc_bootmem(struct hstate *h, int nid, bool node_exact)
 {
 	if (hugetlb_early_cma(h))
@@ -5110,7 +5128,7 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 				spin_unlock(src_ptl);
 				spin_unlock(dst_ptl);
 				/* Do not use reserve as it's private owned */
-				new_folio = alloc_hugetlb_folio(dst_vma, addr, false);
+				new_folio = alloc_hugetlb_folio_for_fork(dst_vma, addr, src);
 				if (IS_ERR(new_folio)) {
 					folio_put(pte_folio);
 					ret = PTR_ERR(new_folio);

-- 
2.56.1


