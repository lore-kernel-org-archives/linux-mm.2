Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3637606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8SXXIPM
Received: by kanga.kvack.org (Postfix)
	id 7E63C6B05D3; Thu,  3 Dec 2026 12:03:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BDF56B05D4; Thu,  3 Dec 2026 12:03:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65DB56B05D5; Thu,  3 Dec 2026 12:03:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 315B16B05D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AE9321207BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:47 +0000 (UTC)
X-FDA: 85503293694.15.62215C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8EE924001A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:45 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q8SXXIPM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf12.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317425;
	b=nl9bscAhhN7Piq8nKCRH5UVwLpm7M/SolYeZmIjrR3u8YPbNpQiY6jJPw9d+PTI+l4CiWx
	SlhK+ipkXFTBNPu6124pdUr8kbj18aP/X0X/auAwhxhTs8SLwLXBjqUPMotAF4BCKUET3F
	AZM6nm3GXRt6l3ofd24XT1QxSTYnkpg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317425;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=Fpx/Xgjb3SuGD+ZUsfXhEbqdCeE7opvTocC7v/kZ72a2mR65zio6PwQJqv6Tvs4Z2AfJtV
	uARZTurP/N+mSsw2J1CWTw3zwWQW0nrlOzgDAiMnZ0rNH5PRvxsI8M5pUBMH8pxrzJKkF4
	8JuTqk3TcpgdYCJUJwd4FZamBqOAqTc=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q8SXXIPM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf12.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A62462C18;
	Thu,  3 Dec 2026 17:03:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317424;
	b=g8U/aZO5wt9ugpHcuJ5B0M8T/rpnW+cRJdMzuTy4b/HkfHkz08OComg2RJq80CV2nrwM
	 9QPCkX76u2YQsVpayMD571mO+5Rt1KoWgXMAim/Bi3yh+jWS/YhnvU637fNSVYIIGQXah
	 BGaQHx3HZ4qmfoxxltrN3mtUrVbY1d0JYGS7G37K8mQ9OKzCzl3jSPZ6U9GsC527LEqVc
	 ddnCdPTh7JFd7tI0urImsSM1/Sw4CUudtPWKdba0T9YPLrLA3X5DURohP2H6WYi+Lhg/p
	 A8N4SdO2xmKCMxxaoq9NwvMWoq2yq+AA/5qa5mfdc1yfGE+GvqP2paOB78rFNKZopeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	b=hToNpJVgBxPq2T7+m898+nVEs3XhjPcfBjPGSL4tSBnBa/YyXjY4+tAYwRXftey9KtKX
	 6gpRj8Glo3j7vOlLpZ2ceY6lAtU82kEwOEl89QrvKH39VDve+TgkAcjGy6YGJ/DxxNsUQ
	 w0Hm/iCq2YopGXY/DuuSlHdebhWQHKhkJwI0vUx4j0Vk+DHpzqrHd5xIcFNIsmjFxhKxW
	 zvO9TK/GAUkXqU0zW/HTgDgCitWmgFilu6AoHOYiDKfRIGdGS6tLMaKEDAGOaVKu/b6Wa
	 fNBk7J9mwHY562bI3dpf6Xdn/QeVXp00n+CWQ3DKyW68wDysYpflLfDf3j1SWCykksg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B1B41F0092F;
	Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317424;
	bh=iCeCGqkumO6xibRcjMnjbDE5QHgubrVAJPdXroQ49DI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q8SXXIPMVQxz8Uc306l0QsSh1TXrCYjTL/HEbo2ECD8j4zuTBGNpjW6KfK0VRVETE
	 2YQNh9oIe2BIx8zpXY8lPsO4JtKwbEA7vOAHqEOuoLglmyRT2BQ4VJ62MiLUNflCV9
	 wHQkmnPXJblvm1pbLNtn7F3d9CB3sbJUT6Qx99ikc9x3rp8PIuBWhTtb77+Kja/8Fr
	 P+c+F09vwemfg1l3zphuYyp1pbgvsN0gGtS5sQtkQksf5zXUb1oFycuyBZ9UguZRlo
	 /JdoL/0qg54LWvwKEvdBMlNZ9QdsqfnKo8JtVl9QO92qri8A86hz5DApNvkagzJSed
	 ldwOlUFK02kRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 679344FA6F;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:45 +0800
Subject: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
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
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=4183;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=hamC6WMp4qrAY6deqY/3MLtX0Ot/IeERZ53Gbf/1J/s=;
 b=4SldrhI8T1aD4+TbhXeG+NvoPER1ahJIWItwvrntO3bSxTdDDMUYXPJZ3ry3WDygSYxMx49QE
 Qeq3z05yhYAB3F80sMgsFGeE9FggEU+4Dzi0Q5Ji1nX4fik/pPUdShV
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 8EE924001A
X-Stat-Signature: 7zsrby4oojzqbjkj7zk7sefe93uupaay
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796317425-287273
X-HE-Meta: U2FsdGVkX18v8po9cfTf+enYk2YikXHazLq08CpRql4p9rUzABbyBKra2oVWfYQaGvcxLmD3zcnnGjIStgyV5r45Yu7xX8bgHwRZjrT+DZ10HyRoY3a+AyGz1dY7OOSFgYzsLc84vvQoHqLy6CsLPakz0oVqsqCN04wlDZx4zTR1tZHGP5YEY0Bpo0gmvy16VSvjBhLRdVQUkTgF2B3ez81s8n6C/v3d/yw63gSRwoXnLxoXFNd08qWK7fRa5pt5spVM0BIMIAGRI+jGxEoTW2NF0w7Z9isbQFGNRytiVLFgGUZcC/pvviemUHZuGXQzmikDcdFvyFQtVj+jhvxVBA7XwGxINrEA024zkXgUUzB8cxGJdFsIWBR2EsNFo75qzX9BR4wzuaywxCPgoBiRaVpHp+J7x8pN9kpptOPp2wuSHVpxsa+zc372bly/r7Em9PnpJuhtbYZM7/O6nyYbFrF85xsZyyUoSKr8uZsNsWbzr5ir8cuT5AyjMmh8rlnaOIVoCQ7Rkq6H6htIMGCK2ayZyUOrPBSGNyOQUTzDHRRmlBw0GUmVtvXl1ipAe8lW8akBwfWDEAvstA4Qwg+iEne4+5iDUNQ8w98tAIBsNI7iBAfPvfjBxk9qQ4zp1HHpZfXK55QwRmAiMf8a0gBfKUG/vYjvpeQboLM2yRArMoJQaITPSXHRY159YBsLRqAjUm0HB8ekWvDxInFcNnn65GnxB6sQiC2xCOZHOQJfQKrs+uLUYcMdUco6gcsLhGR8xKUvzmD/eyBLf7++YY+d1WyIEq/zFveEL0AHZi0j1SrYKf3UMMw1ZLMEz57p2tqwXMXWs5Z4n0oxeh/lXrTCdv8DE+YW1RTL1RzQ/yojLc+O+Ul3cpvK2ZsX4EeR1sCsZmp64x5/T+07yux1YMzLjz/whtgWeEEqgjq2F2FiDp4UCbd1/LCK+MTloby7Ux1t93TGig9z8Jja6M4i6Q4
 wr+IuvVq
 eL0XE6FhrEavLAeyhSFBknXTHudFb2TVs18mr09GlzAzkBm3kuJb2bwF/OdNPGLoEgsrdprR+gvbM21Ggda5kwIKF+sL5fscQVDpdaXhxl+Ywv8Dtjwgzx74fwOKJFwbOrVgOQqssrBrU1Qa7JXz9BZ96mHX6NlyiepNYMVFMJGBEaYT/nqCNRa8QqBbJjK3jBUrjszuiiP6qHHec8134tNtmP5VHMLwQMwYXV9orQEzgJDa8QsmUV86eHrsUrFoPKaSYOi5kIg2XqTRoFTdMxIIXy5V3L/30UKHM+fgSoiiiY94uM8Xgh8Pq4Ju8D4/VA4lOJPb0t/kAgT3A2G5WOTQD5fw+sj0yLHE799u41eSAFywofRiOnLcXjq3yR9MMtnxrlb3ODPLCIPyK8tSPtiMV/yLbw5EX/XYe72FphgBy9L52xwAmhkU5arfTAT7ZIPtvwN8TwQ6kWdiHNjOcDMqtBcmMW1bhak1ICesJIMZWTIe4XcWKzDOLkhmeL5vWID5M/4WWxAeSKrXvVqFBJLaRrp4jzhCd830fVMmY4CMVWVbUqq6OQJEVKeULPPW3cjeeZTSANi2q1qndTJRLkudtq/jTHLiOcZX2wFVOgyr7qjFCBn/huNKa0y0muF9hVvFhD8QnfOsGCHHZshzSsti4WB+yQqDfPUkq5fjVVW0jaugCCFixUkRMloFeWsuH6UPLouVruCovikJl7Ayhas83f79EDG/6FubviAglCKfK5RZVTCIOaSOeqDqUACXWrdQhC0+qPzvMighGbONBkz+OhdJwvqjEKQMKtBqc5L03mtgFAiNmOUok0Q==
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
index 227f1c759668..28ffaf921e9f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -368,6 +368,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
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
@@ -442,12 +474,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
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
@@ -552,18 +582,10 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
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



