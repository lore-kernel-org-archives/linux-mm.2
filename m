Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0705606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2r6VZ6D
Received: by kanga.kvack.org (Postfix)
	id 86B1E6B0652; Tue,  1 Dec 2026 15:19:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 847EC6B0653; Tue,  1 Dec 2026 15:19:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 757AE6B0654; Tue,  1 Dec 2026 15:19:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BB926B0652
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CB32E41026
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:56 +0000 (UTC)
X-FDA: 85496530392.13.1D713EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9D00220015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:54 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X2r6VZ6D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156394;
	b=DGi2CVpTGO36EJlDiydQWjfKG2ufxkiXc6MBu9j1gtZbG91+dj7Qqu0YuyZreaw4y3Ff7t
	RNcK+YgQVReFrwi4YVKow4Kf3BxVDtqKThfGfPNZt5XElPT0XqUczFb3bPkz36YZORhJDp
	kau6Iz3rJ3glEO1PXlxbqJ7wvxDEMWM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156394;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YCt9Mjl2wYLFCznV8NAOGsiDJpFJXsD7PhiEAfRz8zg=;
	b=zyCFdVbfJ9Fij6Dj5riP1Yg3/1qBrFgXvp6BGVbmodCfyrH9nmkyQyFaKmL3ysxyEZ/09X
	5HaswZervcxrH1iSgGZHUdvKcBTO2gaLcQq8y3LkiTMGs3tL8zq6Xr97N43UGoTQGFXNUA
	Oxaq3sUlVVIPhe9W5UavbEAuelmik4s=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X2r6VZ6D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DF3C620B0;
	Tue,  1 Dec 2026 20:19:54 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156393;
	b=DJIf8HyDMcZIVAWpKGDsvxbbfbiYS1ncBlIeAi+YUyqfYMFAv4Y9Hln2MNBP5eXg6wmZ
	 UuEO9QxQsCywH0la/s3rgGp3s5ZkmXS1HJ7TDQqPgMeW/mwT+sNEHvpBWKV2Hk1MON5ja
	 vAIsbP9PiTt+nG2r/FveFdk3z/+CYWMWi5OmuJBaIPxn83pvRRxQVcwlWugststSb8Sz6
	 ggobLnUjGUZLLAXq2H3Rkkbshc90HuxQZB3SZbyKK5lXvgNKAKnHIjJcEzS7ncF8bFl6Y
	 NLMwBVjjcdmPB1eIt4CcwhgndHChV/mZBQOJR9EnfZzkbyRiyPAV/XwuLa2TogfbPdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156393;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YCt9Mjl2wYLFCznV8NAOGsiDJpFJXsD7PhiEAfRz8zg=;
	b=lbITl2D7TNPoQOPqmutp6Z/IU+XGfaTCxxJCdftsk+aZzJMarrOfzrDu4hJCOxPg5VkB
	 /sjDnfvK2t4ZNyn3PNNqL42OUAghFI+qIdyhWwLHMZuGG4KWqB45oGbAlSveruXBA80lM
	 kzjxYCex6G8g6iURjdLR5BjYfN7IgCs80RTbg5qW62wuHlJjBjYlYUyQlqI/q/G4ELTNB
	 oiNjJ199+QDEvyyU4D7x0G/g4UMRnt8VZp2/sp0goe1MuBmGvQ7o9GGF0GOO3W8Sya7rp
	 c5XBmPsSdZibWBWDsAhPfhBDfNdmw08hs7jxpmQmGN7xUEGWtwsnAFz6U4zc/bJH4hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2EE91F00898;
	Tue,  1 Dec 2026 20:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156393;
	bh=YCt9Mjl2wYLFCznV8NAOGsiDJpFJXsD7PhiEAfRz8zg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X2r6VZ6DB1S4EHKEDGFlhi3TNXiiKdg9oFELR1zdQkO0MROxUYQ3LGFusmmxkkyR+
	 pHQvLEj27OJObrrF98PMaM4RybP/yE035z0qTlfpkXg7toCkwPfTRH+F85GOGJ/cAV
	 PU5AeL7GcSoqJL1u1L1qaMbzJw9t5XC8m57fG9b4NVAVY4AF9HnReCoXTZMakNBJer
	 osU9VVSrEuVU19+v0IZqH2l5ShBfzwkbs2lnH02WkkW6vdBNhluH7K1vLzWlMb0ZsL
	 QGxgZ+zkN3ZJddq5U33PKhAiCAyIwYaxEG95AtwRi+AxmrYGQMZkO3rnN6xE4GJd06
	 bssL9TokKFuRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F7E14F0CA;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:54 +0800
Subject: [PATCH v7 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=4183;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=Rtt4TZ0m28dwX5GtIjEc/P3wlkAwBd7EBux4f2L1vpo=;
 b=Mt+1NWYbolHdkZBa/vLuqKdv7R8ZKIRUqmC6bh7xgj5NXFQLJl0yX3tju8J3epXH95c3/0wgP
 ZFmTqfsb++PAD431DwOJHhd6xAE2rLvqRqbuDOp4Z4EUY7nmR/5XQxp
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tg64wcxnkcbxb4qpyiheuyus3afym1zu
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9D00220015
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156394-502721
X-HE-Meta: U2FsdGVkX1+ZCNkr8lWP5cSfu24rNb97YOkgAmL9tHCjc/oOPdnZIZ73AsEHmGryaNCSRppdRh2VWxy2zgbZgC/iaDCAmaK9xYJDRIjiaKNJE2C92r//0X/xgpz9T9Lgtz1acD6rCQBgmia8UB8R9DZq7rSHezpOQ1qK7urbYXYzxjoKdu/rtzF1pUIpyBZwd0fuSzdVYbHqI3hCZDhTGNkM0M5IKyl1aJFYw5xdDNucsyZrs0dzCJlM1VzOHLwMnRXWc/B+kiiBX1ZPds/fNUVti4FKySj1e97DmONa1MJ4M1/kSHS9uLG5lD/qEdld2G6fmhncZytyHtj/3KteRPTveFIo8BSSXVN823MVYH78FyyhKIe8qefgmRMGVGyq3CqtjF/dFb6UDDU3oG8dgweDctvaDyEqJUwsB0Bc8c8nyhSz9G0AlTI17DZetbqfXKjOp0bgKegtbahf5Nr8Ow6qQNCnN6SvaLNJI6m3SRFHDCGoGEUii9UfBiI1bpNVeu/0jzVgRno4rKAt4sEWuUAlDsO1ES33XVVeZnoM1nWtbHrVWkdaZq+5CH17rqyALEKcSUkohchVPcba1gwZ6Toia9s/1ODsPcwBqF61mjfifNkufA1N3XdWvpA7JGq43filrb6kRZrzdbM0AxRRIxv2UM45k9qrp/06t4FU4Moaahn8WE9zGqBNmW3paAmiWeal8OmO0a5VZQ8CypL1mhjmjTn3shK2EkcEW718Noi234//NBCOQnU/NeZQ8+gdcGvX/yfDq+q+lhImzb6NaeC9pWAVUnr211+Li8vcZS7TFkUMTBbdE2059eLfphTv31JRlZS9v1lltiqC6tnn39Cn6WUnHCYrMXCsZQJUvwV9aNdVXt8+haIIILNzWxFdtexiqxBs4IYwBm5y9i0eDysp2ISh3uy1ZZGHpykpPJSC+bkb1ctmM1VbchXaUUTGX/ocSJwc9cAj1l9lV6+
 +8+TnwiF
 uQLuSCOFTshZ6JU27Bcrtz593dMPNyGHE4Bb7PAImyOFaMadU7NrGjXWyoFilHzrP00Xt3fCld01yFzScuSYkEhVk8njis3bsx5VNwJSQpvdYkTXHwjxyngpG8IlbpE/t0/7WZjWetpp27kCnKKI4vIbi7KDZPSkyV7ZSJ9FvLQe8RrINb9AsWPQNQxuhk/1l2g6VQZVqrQP4Reewsme+US4ASpARBHMGhu6akZW7tjZAsOepNllCIuxFLNCUR8mJP/cwdH7CyJTOfJQ35Awzvf2iq1/Ts80HthLb3RB5WSlequRB8hGWOt0aquxybKUok0AtC3TmqEJra6nHfWFN/uei7oHPvBHEMSxPApQkovX/OI5A+PUlP/qoR7DuBjigIsVKg6XIPkgm3zLzCgEGa6HzMzdwQfl0DnGgcx+o2V/omj+6h2EetpqH7mwrwkmVw6rvwnkDWzy9uSu0ihgH11iaLmxIMKThCk9ip5ykm23s+kRFaiRrMY3Ltxph3WzAfMgslY1LFrS04fTX78ZVfJn/eQaCIWVYz6TlP9453UaiJPoz+gMah02Rv25SO8AvlClNszdz2NqUUMY/nIsfGWuXIHr472qNUL2w51FKRDt5UYSruHUaDmKd+VRolrPdDU70mcXGgoynBf84r0z9NcQYQTzaltt5spfdSbTD4PeyTiGroPT4KA6BnBbCa8qiNmMuntljdNmi8wVLzRX9KR45eS+ekrYR12FRLOTk8EcwUWjtkVpXIj+K0HlS6DpgPbRDOebWo1k41s3nVekmfYYXgZ2MVuwuN+oTGy+xCYKF3s476VG8oH2iPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

For the active/inactive LRU, madvise clears PG_referenced so that one more
access is not enough to reactivate a folio, and keeps PG_workingset on a
folio demoted out of the active list so its refault is still accounted as
a workingset refault (PSI).

MGLRU keeps that history in the folio's refs count instead, which now
lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
those bits directly corrupts the count. The two hints want different
things:

- MADV_COLD resets the count in folio_deactivate(), which also requests
  deactivation.
- MADV_PAGEOUT clears non-workingset refs and caps the rest at
  LRU_REFS_WORKINGSET after isolation, before handing the folio to
  reclaim_pages(). The hint marks the folio as cold, so the
  eviction shadow records the capped count and does not inflate the
  eviction/refault counters of the hot tiers that drive aging, while
  folios at or above the workingset threshold keep their PSI
  classification.

PG_young is cleared for both LRUs as before, so the referenced walk does
not count stale history as a recent access.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/madvise.c | 50 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 14 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 66600e82605c..c6c2e8189f4b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -359,6 +359,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
 				     FPB_MERGE_YOUNG_DIRTY);
 }
 
+static void madvise_cold_prep_folio(struct folio *folio)
+{
+	/*
+	 * For the active/inactive LRU, a folio demoted out of the active
+	 * list should have PG_workingset so its refault is still accounted
+	 * as a workingset refault, and the referenced bit always needs to
+	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
+	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolation.
+	 */
+	if (!lru_gen_enabled()) {
+		folio_clear_lru_refs(folio);
+		if (folio_test_active(folio))
+			folio_set_workingset(folio);
+	} else {
+		folio_test_clear_young(folio);
+	}
+}
+
+static void madvise_pageout_prep_folio(struct folio *folio)
+{
+	unsigned int refs = folio_lru_refs(folio);
+
+	/*
+	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
+	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
+	 * should not record its hotness in the high tier counters, but
+	 * the workingset classification is preserved for PSI.
+	 */
+	if (lru_gen_enabled())
+		folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
+}
+
 static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 				unsigned long addr, unsigned long end,
 				struct mm_walk *walk)
@@ -433,12 +465,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
 		}
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
-		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
+				madvise_pageout_prep_folio(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else
@@ -543,18 +573,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			tlb_remove_tlb_entries(tlb, pte, nr, addr);
 		}
 
-		/*
-		 * We are deactivating a folio for accelerating reclaiming.
-		 * VM couldn't reclaim the folio unless we clear PG_young.
-		 * As a side effect, it makes confuse idle-page tracking
-		 * because they will miss recent referenced history.
-		 */
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
-		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+		madvise_cold_prep_folio(folio);
 		if (pageout) {
 			if (folio_isolate_lru(folio)) {
+				madvise_pageout_prep_folio(folio);
 				if (folio_test_unevictable(folio))
 					folio_putback_lru(folio);
 				else

-- 
2.56.1



