Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68EB2606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA9MSxmJ
Received: by kanga.kvack.org (Postfix)
	id 923D06B05B7; Thu,  3 Dec 2026 06:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D42A6B05B8; Thu,  3 Dec 2026 06:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C38D6B05B9; Thu,  3 Dec 2026 06:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 522786B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:38:07 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BC277C0696
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:06 +0000 (UTC)
X-FDA: 85502472972.03.E64F753
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 041601C0004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:38:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KA9MSxmJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297885;
	b=5dcui852/y7eePBl28bgiN/ztts2e9W1n7TDDCU06U1XmHthSLCBWMqa+BkY3deWU0DsUX
	U3/+3RrdjfTGW58lxDOKqHnqEI1YnxnC3XJTuMCMCB0Nyy/a4UQ/9GN8O4Z1+i5XhEBvQV
	HfRNr+UP/fPOB8ch6ilbAVmaof0ppT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	b=kC61wK2k0yo1jwTh510TMxqiJOqP6WdiWhWsmhhWZkIWQIsUdqL93zIb9nZYSi8n8PYmRr
	1idzHm3CgOxe+HtIsip2gKdUwy5bMptE/HeK5FU7hN/6y1BCTuk1DI2Y4cLn+xc7ENannW
	wl9Pj64FbSXEgTaUPmAXZDprfMdS35k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KA9MSxmJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73A7C620E6;
	Thu,  3 Dec 2026 11:38:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB2A1F000C1;
	Thu,  3 Dec 2026 11:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297884;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KA9MSxmJM+Am3oA0drXsGjZXcLsUpKeKsTn9kRDImFCjbsrhZnaVus51dBp3tzskT
	 UvjyA7mInSeT8fRMu9q85fulbQfs3ef/l1+v/MzYpIuLmwPRpYnnXbv8OB59vstaB3
	 s3lMI3VYubquh9xPwt+RPxt4r+kVp6rq8Iu6eER9SZauZgPLFpYQjk7RchOlLtrsHN
	 PfE+4l1cvvPIJO2/c70jiigN5PnmKI40FambFT+rVHJ4Ucr03Tig8LmoBjqxQiQf0O
	 qjFHdgvSiWpEZV0fpwBTTDQBv0NVBdDkB/IQ8odD02SnwP4kJHOnueA0/GVoVK8ruN
	 1AQ8zDhXu4UMA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:24 +0100
Subject: [PATCH v2 01/35] mm/hugetlb: charge the copy made at fork to the
 parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-1-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3280; i=david@kernel.org;
 h=from:subject:message-id; bh=+7rHZt5Lp/kATTqgAUeZmPufIa5ERVyde6DjI+MDFQg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQyr7dqT5/4nJurLe+C234685J7gK1cW/P7vtNHPPI
 Z+f2l7HO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZgItzfDP5vXB5cevJr/jO3V
 Lq+nF1bmflr7p+m970Hd7Qef3DYT0LdgZJgYF7w8M1gxk91Kpeeg4KLQqlqWugXLm1b531j0I+P
 YBy4A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: hkhyfsota86db838s5ogtbdrg5qet9ck
X-Rspamd-Queue-Id: 041601C0004
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796297884-25197
X-HE-Meta: U2FsdGVkX1/Ns4EKw8Ax6pDbXN/uAnxyETtHvd31SPiylS8l2H54/Vb680ypSM7lF/Jc/IY3pvJ48Ko6aCBgb2LDvHQfMmwNmQoBOy3U9waVsA9WvKTVZm4Bnf3ftp56K8CzGgDzNQ0OmjWP73jGK+7kgToufv7dvyMITXxFMhtvEQ5laBA+z2By+KfbdxuYBvIEDieGRJxu8kDwD+LkQK8gPdLLJ2+Gj73P7htWP/ZGtQ2v8zdePYfoN5gvzVS2b6yEZXKrlaahNvgh4v2HwZ6WtHUHZ+ykqDcraj4HR99AQHPgh5zROdSYWEvjJKwTrbPT/lHoP/L6G6bhOdaK7xo5DAdu74Ywgx/ZFt+IzMSEe9MQUEXRiJHLebPkVWTIqTWQNMCGOaZzeORlokQKApsOyEbsxpcrWXIolUbCZkJupFGqZavQk03BXzucsnzs5LxVgPSFFmr7yd3IzFX64zMtd82SDKZLIbPnkq9Vxa3maPCG6lF2jDUQBXA1KSA5/zeQRhboMFRmt2EaDN8fl98GdNPD3ykfE09kFs4ggzhRtmLbrJWf9QT5tlV7FVx9hJyvWkdTRhgqxqqi34wn6sD8zxBdW1/UAziJ6mKTwoX4bms5U5/bjGZ4OjxFoGJ0dvLLOw/o4DTjCl6m37QSveRRCAPI8tCqJBuS5dmPBD1SaOrtfOkFQFpt1a2vBUpsc3L9N/GB1bZoGJDDMmwO9S4giKLOKRQKSFtyoD9B1SsJlgPpIAV8jFpipIhUOQQT/Jx2xPROXuk8w9txDMvc/v/0iccPTWL4KwXwALNMXcC4j0+eTAr45LnCspxjGdMA7siv2++5ss9qClNCGgAcYXr5UK1MjDXpYVbY0FSL4kEMZwL1OmdBJXW41bbtx4APH66fRJ/I/bsht1u9lfMT6KWKVOO75gP9nMgYMVhdIaIraiOnvUi129ivGG9qOIL6vw7C7NkNx9yGcX6FbqJ
 LW4sv0GA
 TwKKDUg4ClZ/ByISf8UCPNu+8ZrVBdc1mxyeZ+h4cj7QikK66hzo97UkCeN8bOh2o8N6fw9an5dNFOQmsifrjHPIYHLIUS29Ps/dyDlb0Wzz+TyFDYDto5I56n/Cl4kfOvlNqPWUMoec2dMdtVqGeACa+VXO2Hace8BzUeNjDRvHJckmi1rxiCux4JaV/xhhYtASlnbtYJDuKKoZS/nsdwtC5cU8jGJRhRwz/eUuHvLJT4LF5OKEjcKX66r3UNvEon7NL//LSWHfVpM0HdKVtQbDBzqbpZH2B1hVlY/eAICR3yvLPRsAAB3lh0Dr7Z7YHQfkY3+QrfLXrY2DLTX+SYcSUTterR4ll0TcvSYopL3rkiIeQRdiHZw3+Xr86haWYDo0170kflvwTwEYjFyjtJ8k7/RjTjX2ZySJPZhytKBVVHR0LSzdoGncG6aTXdOWRlh+JJtutELqJMqLMNMG2uv61BzeTu4DUpXTesnadkvPsWWqmBdKr91stjo6UMiz8eDoSv1v4E/6LcMumqeZhP2UcISlMU742uEdK6r2UMhiO0RX15puWys4tR9R+XZ5uv/7Ya6SlOUp7bpEUtlSduQ8Ci7NXI8kb8Lkx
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


