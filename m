Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAD7D606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTyNMREM
Received: by kanga.kvack.org (Postfix)
	id 536686B069B; Tue,  1 Dec 2026 15:20:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50DB46B069C; Tue,  1 Dec 2026 15:20:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D5E06B069D; Tue,  1 Dec 2026 15:20:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 190CB6B069B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:20:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A7C191A0EFE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:59 +0000 (UTC)
X-FDA: 85496530518.04.6E81278
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7B0EA4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTyNMREM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156397;
	b=pTdaFKvvzc8xgRhf3WZEQtZuuQdSd4lV+Xzefq0ZJeGd7n/c8xpHow1uJvQxQVYT5NRjjl
	+5ywek0yCq693Cs9yk2ppPIpOJmYH11IRXpqkNob9gIDae3JOjpT6tWWCSucQ6HSOd6p2A
	1u+lkdmvOsZcoNaJDwuZ9JbDwR3AaUc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156397;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=cgwITyJ6E42Ru2ntOyleiLA7YWUfenS9ICy8dGAR1rtHqcD2kJd4BYqAcZ3dhbeVMMiiNK
	a8s09vqhzUw6PdF+4EpBcykmgefenTSAKsPQLCfIwU3njtqXLnqENGk0ntODZJRwNRgJ9g
	8YOqM+Nnrb2UbCXdWrdVhX9EPU0KnL8=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTyNMREM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D834D4556E;
	Tue,  1 Dec 2026 20:19:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156396;
	b=yfmGMcNF1mxw5ERJkDGV5fbF2urmufNpN78r5zlhi4rkzKMyZ3EHP2OZTU78ZWFqKy9Z
	 LJlcY3hke1VcjTsHHkMkoyEJP/PyJZ2NZ0kJvCzLjKl/YznUbOsP8kBFd2bw5mTIM/iWo
	 JdJplNbaUwZkHT82eZwYlj0s6XVB1H1ZTSrYohGm+MYcyrDFIakfev6bVB5gmIZC6fkId
	 B8X5fR8rjWTFIjxuaKwz8w82Jd7PYKVsOkLZNAgcm9tu8wiA5Dj6NciXgfMXPCBFsLkqD
	 CaFCOizmaPw+LPehEkWYR3UaA39KN84waBtr04yxjSSe7GQH/cTiLPHj7b9urDRUlVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=JZsg6cT1+q2TixaQDscXw5VJ6fxPo3Zr0k7vkEFBADVVtUnOPLKdrrHEd5M77pQEWvpw
	 L7PUSeId0BW4G1sbonPTZVD+q7uFLjLyDKy7lYYgfPp8cUXibwcUslXiu/IlqEFyGlOcE
	 1E84rLNtL+Due4lXHqlcgQA7ZtMivDoHmvks0PP6wb4SOmA2nd7qkXJYHconGo6SEHAXC
	 e3UrsPXQYjFmXYnAIiMb5EXApHgM8dE24DeRD7zA5n0mY70PjrsybKoPmi0dj0+wcLQZH
	 qucQkFpy/0nWCdOHy0p+cs1XFBkgC5dvmhvvH3uyZOZUr45JlSIIpZvLaaEDQb1l/Lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DB3E1F0089C;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156396;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NTyNMREMI5ZiVmw8If2LznhwIAVoVGvB8jRsbAHRvcCvPRf8GzR4EEJz4KuSbZRY8
	 LwS0fIsAaEp7DQG8gdkAbjLLeDtdMo9m7tblW8e/AXXsbe26+OHcV9PNwqvk71nDxS
	 blzoH911gubgQnsyWGrTGh1TyVANgNWg9aZdsZT9pP6tiVuNf8ln5nox43aQjSx+jw
	 ooQvEjwfzt85QWF4W2f2H1Y4P2FJsLm4616CdZUfgI+Ner811qh2iLUMfUnVWe3sFd
	 BU5QcsKIrr28uOwHCyrlfbcTdNCkzCBSa5njxiO5zbZxODMqZ3o97uwTQA2V/t4s5n
	 SyEoUwlQg8MCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF88F4F0D1;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:56 +0800
Subject: [PATCH v7 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-16-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2343;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=9CLt9iLw7SH+cKPJ11VJ0FnylHCqZNlcuXuK+ieLD9s=;
 b=mnfBBdix1p2HmhaCwu5ge1zxCJi2SLWvPu+xYDa80j/B73EWdAQW5tQZyXf4WhgeAkv0EdbY+
 ZYmxi8iboyGCZ0fVrpbaDDRmpvtznffw7Nn7LpxVBjl+C8GTsZS1Xjc
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 7B0EA4000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ftxdqse1kznuhi7mhipzhc614ruz5ck7
X-HE-Tag: 1796156397-859569
X-HE-Meta: U2FsdGVkX1/rKhZvP3bCSX5Bux/Ot8KHRShbH7Acc7CNd/AVtLFRDlmUobdpF1zpUKvzVY+8DXQPFR4jFbwVEKpop0Z4ABH0d3I/lf5gyyFAdpIZG5EThnh53siZDeKI+teyKs1GeR6Nv/ZpR1oc8cm4FYa0FlsNs9MPJcJ0uhbydG9kOI3gtt+yliWUyWJApNaQtGjBxmhYIZt8bBpMnu+Wk2s+pymrJCbjtisjJ95qwCOxPkqrrN6X9aWMXJKWwd/Yapc2ARGOJPGE/qCGLJF18xy6Bd5vw3kCW6s2pmGgfzN4n3pZnNO9mJYMMi/UemRfB/P0QbJ+02pQQrTWnDpAMIV7h0SmGj7s6dkQJabP4/F320Y27+rRkFeA9kaBQJw1MblZtoaAiNIAvrle7AHFaFGOzN/wchKLFRTEHh1GXFiQ9sheoQIoXmYLIZXsii7mSDDDVFvIGuHyunJ6q+UlQeZ6XYFga/b3lugcYKKBm1LTR0Y62yxp5I2EDGdplJQOUhDzJtCVqrhxqkw0NoP4pgV9A31ZWLMj7E9TkBz+MWhOu20t5u/1gdl8SVETdyQ87HZFOVueXFeR/vKea0bIVQAdomhyg531GtjHbGvTcQIg7Jcy/BWbnjJuZFTNH/QJOf1aNiis8fSBM9b+pR7vuOzSsy4LUu8E/H270g358nMhLzU7SZSkcEdu1cNvmisMXO1HRABVoAx9Tg5T84A26GnTfl1WJ/4LWh2Hx/GjjbrKXedi9aT7PLwqVyPxbVJrAtqcOQA8MG/XDIXc+6iqK1b/QSuQEyabWFko2T6Eg2GfZxjNoduJbXwcBVhYLjUYUu70QiGYj2rdYUUYgNGJezV7GcgOtPuOGVUgYO0ULE4ZxeqxEsW5Y4AK8VPgDXctH9L5kNB/zVOeTbyE+pzd3xTSgoIzbILz8XbQNWtjuz18eI7s7slyQrvTzh0MgX9TtIzM9zYff6wTGGB
 onWwY+nB
 wWC22/1EPXtkaLfkhyZBfsvCqRIPAXHupbKeUfVO3+mP2A5JTPrZ2Qw4/OhJT6SE/CHHY/UdMEG64KJTGUFJXXxulC8TSk1w4DpHaFK6KYtvSOUxWaoojggi7fTa4knb9/bFiswGJuUwEx14S0naWkd9+ddSSOA/Av/+vMsSEmdMt0dI89wm9BjSk5X5bxKjmjIyqAhMYAqUc44QkntSQEKuv4yAEg6e77ZVU0DpWHGqhfq6Qp1cmCbql3QR8OsfWayuYd5V9gctfzIfiySvNKkPfjvWe7d+Ad/qZ6D8kGSRGuxnT9tnw3+yLiU/lU1GWBAMo/VF3Wv01CKS1GV++eikOWyfYjoFBfVIa2eJcZlZMn9KF6QUXz51fQzkKC9h0HQFHBtDv9N150flXhubJlKHDYlpWmsKcN5HEBcSBlTfByN4y23oEgwNlB1Qe44tR5TVxQepEAfRpx8ESq5EgeUDzi/Tn1sjrf9vUkSQC6j8PQIv1wL89PT8IVuhM5Mab1A24qXAH07RIhcGBtGTx6vMqXffbNys/NnlpuSJrTT4PUJXaXMpt5uRe52wACj4W7+uMDGwikslcTt6/1p02bn6OwCpo4LLqwLWmVUIQBg68pHSJI77XRx1cFywe0YJ7oWCw3xbVHFe4tcMKgohiGdhpIjVslzuGOzYH6LWml5c2XIVMdys1GRZdy4P4nbpHxfrX1hmG2fWmYdBArLK05msjLoq+3tlqUUyhiJqlz4O/LJjhGQiO4PYQX8FVFegAbOldL4xZMAhyqeqbR/IS6+xWYvGaDpzf9ey5xav0wVEilhbgc9C0bYGMZban9cWICj5sh5UITgfpuXx0VBf7SKPe8Kb8wpXICm8V7QAjz+15B9o1zT9nRz90CI9NfokysvJR1AOBWxWqGL3z/ABT//p6JSsswW9lBDksXY5/20c9GQPX/WrshYYI+FJKZ1QWanO0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/huge_memory.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 7c535d3bc501..fc4ae1efed17 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);

-- 
2.56.1



