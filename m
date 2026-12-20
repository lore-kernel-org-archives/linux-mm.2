Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F5AD606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Choqbrj0
Received: by kanga.kvack.org (Postfix)
	id 6CB836B05B2; Sun, 20 Dec 2026 01:03:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67CA16B05B3; Sun, 20 Dec 2026 01:03:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B8F06B05B4; Sun, 20 Dec 2026 01:03:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DCB576B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:06 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2911A1A0FBC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:06 +0000 (UTC)
X-FDA: 85563318372.11.BC4BE43
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8D543100004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:04 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Choqbrj0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746584;
	b=4sl6jm++pURWLGcyKG/Z1xVhpm9f+PAKGyljPBPwGcpgSfNnju0yumtMVBZHtA9YtKVZnR
	9D6YwBTQbIVe02d9Guwln6HKxFUOvZYmZfFStnEKFD+tnj27J09k00LBjtegIO3d0EpQle
	Bbdh8+MuBIg84h3+4CXkl5rw8wBdIgg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rNELPjXDDtioNoHH6T5qF4Cgp3VkJyD8oTVw1RyakyE=;
	b=jq5nlcGOptfiO5McAGrQbpAxOVQGK6X36yU6QUeRac7K05oJAvaght+CVnU99Jay2W+q6e
	/+p5hfAjfj+VhmpA3hUOs3yspdTsOJn0dpBYguDYXPGNq+dH3cKRVDWGEp4KNsoqXkR21J
	i6H8vS7YRFN/8XTg6nxExdReCX7ewUg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Choqbrj0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D86F4443E1;
	Sun, 20 Dec 2026 06:03:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539771F000D9;
	Sun, 20 Dec 2026 06:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746583;
	bh=rNELPjXDDtioNoHH6T5qF4Cgp3VkJyD8oTVw1RyakyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Choqbrj0nbwA+JdYfbofOWMQYONRT0A38D7zif11GX7WmtJIPK1F9sdDun5Vszohg
	 z7MzSKxRp+fInB43sweVaiTJ8VRFxgvzKYEr6QjM47YkupwWf0lfymaV0zBjzHve0A
	 dnGwF8//ys9r/le7iswap+vc5Sn367hfd3FDdg6CUzfLzyo/9Mw6izBfd81TH/EDXr
	 mJ6TfCboZU1yhwNieCliV2ZwvTxLFw17t0bQM6Xep8VuWBr1gTRNud8ddKb498ScSR
	 AY8BfTQ3Q5sXdcoz4f0XJiIRyv0r3AgWE6zsgd7UPUgtywisvv4Uc659OTxgdz+nw9
	 fp+4D+dMDfcJA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 3/6] mm/mglru: simplify folio updates in walk_pmd_range_locked()
Date: Sun, 20 Dec 2026 14:02:42 +0800
Message-Id: <20261220060245.11903-4-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rh1mmqf4ktnn8sm6sg97n9sjhh1jseb8
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8D543100004
X-HE-Tag: 1797746584-822842
X-HE-Meta: U2FsdGVkX1+ocFd8m7TvWN8CfA2A2GlxFSuRBvFGWnhL2tHMZmGT+trlnpU4HinMk4AtUf2trZVQ0+ApZ374g+ghsqwPAaE1KIyKqIPapjtEKUcEQ5thwpAlPIkEjz7ipFbnlBgYh9mwBKOSQLVLPnvE2dQjzo4NgozaAIjCxGjHV96wjNPhHW3iWR5iSG+vaJJOKAmWDqC6q97occJtk/WQibu7KfjZMOqR6KviCBAf+5mr1yR3u4azVunL3aepLHH5GmG1wRrywn8jnTDpT/GTbN7I0l5w2DhZ/xcCfq8BA0Qm7w1hOPYDhXfioxPeg1B4XZCiJ3gfA1XmPt6j/4xMZMyhPBPj/Swhv9RATlb8VMwoTuz+71qOkxDdheLgI1MZPP0QbgK3GP877aSzELXqodk6Oh1tqPsX2iR/A8WrFbiK1UYEBL31RuyBxOgD+LS+RkUtSU1Aqqd2TF/62zNRrqzGnjJhjB81wh8qSfL6Ic7O4BphdQYY+Qlz76wwzPCSZv4SNsqPb8AB2OR0snd/Kmv59HhSS+DjAn9b5B1KSrRgruTwo0KSkaKS62oKwRPXylx1BK33kldCWcmuQHaq/I0dXOQVu+rrR7gArIyQTXgklQgEITU/9Zouwz45KdE1FD9Bl/gO0T/6yKnLKmqTAsbqbEIlN5gn8bPQc7+6zSwYm11iToTcoCovGPbiic1YSdySInKUqsDobC80xeUwe5cm9QIg0UYj8jV8O5W2Ls6XABFMtt7B70ojJmGP6kSKJaQiPz3zt84CpIRg/YCkQzCIn2hWL8oNElf4IVwhJ1xR16dgdzWS1eAGBJ/eUl7HTsl3egWqTsG6T0xRFsIabUm9pbnuJzy7vVqh7snHfG3jwErizX8G5YH9E5eIM0ph0d2mXwnnwWlAJXZ6bv/Ub7wxytmWLkJDXTgup7iwh2Ktz2wg2JEOeUiqE7NTh1TVcSexWZnvaTEp/BI
 HdH5a9+/
 CuXri+XwR0SSiYTswNQvKNADN2SQg41RCTVuGFp4V/7sdDU1BsiXsPx88lIL3ls/kxpaFOCqfaYS6Cq9kXFu6fkb6CwQEJfjXyTX3tz4M6F6Do4g+Co3Tz/hvgXmB66bbyogGaVlm7qjEGYLKUg1GPxYi7j0YqRJDNpbZo1qPk0LVEmUPewCyhExCwp/P1ChcYoHA5we3ZrOHLChFu0p7aWVo4chuA6ag9aVIYoK/AaAl3cJI1q1SjpAPV8srHnOrbRWVodnUj5WJ+oPC1qYp7K9C5ATrWaRyGPy4Rwsi4MhAKw3ERgY/DqRip1cav9xVJI2huiul5FPzB/KFNfsOEUm/EST5A2x5W2zecBW5JZs82WXL2/Hgxg31yS0ukB3d8KBD3DZh6fVO+gg1dcrqOxAfIADjYlCWq7P86Mk5fsPRjlH8xj+KlOpSaiSqsTAVycM8eFcqHOQulm3kQ9UEko0xJKhigpqT6zonRCMfU1liyfrIk2d2WGSro7IDYVSSWCBs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a52dcec56c5b ("mm/mglru: fix PTE-mapped large folios")
introduced the "last" and "dirty" variables to avoid counting
multiple accesses to the same folio during page table walks.

Unlike PTE-mapped large folios, PMD-mapped THPs are normally covered
by a single page table entry. There is little benefit in retaining
this deduplication mechanism in walk_pmd_range_locked().

Although the same folio may be mapped by multiple PMDs, the existing
mechanism does not guarantee a single update in such cases anyway.

Update folios directly upon clearing the PMD young bit and remove
the unnecessary complexity.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 2e04d6587df3..35914b15941c 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3925,10 +3925,8 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 				  struct mm_walk *args, unsigned long *bitmap, unsigned long *first)
 {
 	int i;
-	bool dirty;
 	pmd_t *pmd;
 	spinlock_t *ptl;
-	struct folio *last = NULL;
 	struct lru_gen_mm_walk *walk = args->private;
 	struct mem_cgroup *memcg = lruvec_memcg(walk->lruvec);
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
@@ -3984,23 +3982,13 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 		if (!pmdp_test_and_clear_young_notify(vma, addr, pmd + i))
 			goto next;
 
-		if (last != folio) {
-			walk_update_folio(walk, vma, walk->lruvec, last, dirty);
-
-			last = folio;
-			dirty = false;
-		}
-
-		if (pmd_dirty(pmd[i]))
-			dirty = true;
+		walk_update_folio(walk, vma, walk->lruvec, folio, pmd_dirty(pmd[i]));
 
 		walk->mm_stats[MM_LEAF_YOUNG]++;
 next:
 		i = i > MIN_LRU_BATCH ? 0 : find_next_bit(bitmap, MIN_LRU_BATCH, i) + 1;
 	} while (i <= MIN_LRU_BATCH);
 
-	walk_update_folio(walk, vma, walk->lruvec, last, dirty);
-
 	lazy_mmu_mode_disable();
 	spin_unlock(ptl);
 done:
-- 
2.39.3 (Apple Git-146)


