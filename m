Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 309EF606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwZMT89Y
Received: by kanga.kvack.org (Postfix)
	id 2E4D06B05BE; Tue,  8 Dec 2026 15:24:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 246CB6B05C0; Tue,  8 Dec 2026 15:24:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E7C56B05C2; Tue,  8 Dec 2026 15:24:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 094696B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8AD071401F0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
X-FDA: 85521944466.16.2AAA85E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7391220013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WwZMT89Y;
	spf=pass (imf13.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761491;
	b=I03ErLIIecXedR4a0MQDfMY/mX20IiMyAzch7aVmRGmR/VRJKia/tDgTzaNe12ZWBu4aWf
	zEYR5zgq8QDfzkEMlDmHGkAC5dbB0VJosZv5HLcHF6Xvb4m3afXfBsh9oGpHwVm8NM3ZiM
	CMlMl0zFwYgxuSKk7r8Sd3CCNOrCpoI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761491;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jDAdnW9W6NAR+kul9duaiRXtgYtHuxhsgWqF9bMA2p0=;
	b=lP+GPZNgOAAFl2d27bFYTDdjM6MMz7rE6cUv4IQUsnDq/1B9aGpZqheEgbb8C7jJc0iucG
	unDx1I6YWxqwuX8U6QjIEgV+k2X9jr2prAjNYZcsI7eJ36rukNZWr5jO8fA3XR4udA2Ij4
	Uq5ON35m6y3UwohXgRpLcvpPBhnORIA=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WwZMT89Y;
	spf=pass (imf13.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B768627AB;
	Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761490;
	b=WHcO73Xk8Ygm1pdutS9aCSuO9sXYbsWTI3/VxA5xHQhKDs+mMDsBAvNFFIoHN8mslhaz
	 5su0Ag7XMHmikHQY0IrU8PrUNUN2YRIxNWZTSwmck4jts/DzNAfNsTIqNQybCmfAhFk2l
	 0C7JL1qhhpvV44zd4lY7M41PMZO/D+Wze6JazbNRFcSHzAG5Cof1k5rrDRQfQvxMyZTB0
	 DY2rrEMpGAIAlKTOrWQzzJ/SiKGGlwCMqmSJlCiXsry6dmzqjjJqZB2+di9j4LG8/WRoi
	 25ksbhcE9xQbkpkYSmHTXpNxZbI1hrqrm94YbUjwCwzgsTVP+PUBGYN6LGNSQ9MTAmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jDAdnW9W6NAR+kul9duaiRXtgYtHuxhsgWqF9bMA2p0=;
	b=kz61o19Mf45lXLtAB3c9pKVzvXoxwVZvy883+FOizVQFnp4ITbxhMgBnLuWButNH8XUC
	 Z7e7NLauKUDwartByF+ncr88qUHp+5HmXfMTEmnF0Zz7AwTuhcUfsy8AT0vgNXOUAVkPm
	 6D4tWDz1o9TImQ9pZ0YwXaEeJo7ujM0IP99/NKwIxOQvtPNkfejRokkcZJzV9TTpIq2En
	 O8Ri/gpJSAQDf34WoVkdW5LRowNEM2IwwjKaUQsl2QS8w8WeuTRh3scY/wxznpR8ncC9j
	 1QT6omhmh3xi09tzh9N6tb0Nip033mGs/A4ua7H92/h10c1lGkrw5xtKQnbbUtWk6qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99D841F00A1E;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761490;
	bh=jDAdnW9W6NAR+kul9duaiRXtgYtHuxhsgWqF9bMA2p0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WwZMT89YTvD7xa3RgiCiVQ2cSZ8QavEhXcM42YPQLXsIJo7+YyE+MVPS5p9nyNpBA
	 p8rpA/RhNSDDNUKBNrc8PwCiWOCV/JtXx7qsKMPYFODp9HMtS0g8rrudKVa6lZh0l9
	 DRSa8xBrCFCdc1wXm1TleS9VonMBevGO94XHnjmmGXTMoyMamAINa6qkXo8pbKj/V4
	 euyIY6BPh8Uktcla+H6Nxeio5Ns7p/iqD+6Vat90lRyqflvX1td1GU2mk/QUco1qjc
	 Tfp7ISQYB7WzAvBSmSd0aXNsiFeiqMvH5D2ViXyQZMMIRtiVVnyIQj1MX32o4pSVya
	 vzJb00TOpRs2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40CB651573;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:41 +0800
Subject: [PATCH v9 11/19] mm/mglru, smaps: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-11-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=4214;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=BSaVOcyfx9+TCk5iiUz/DOmtt5MWELs9CTjhkB5tb9w=;
 b=/VIWWys8AMTcB8tohxxMuiZkbW74dvkSUHTDBi5zFqPxD1801xAHWeBuEE5smMF91Yn1X/dvZ
 KGc1OGW3eqaC/DnFNtn18k81htwY5h+fgP0+33ES0r23dmCO0dIkyDA
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7391220013
X-Stat-Signature: sz6bm3ezb3co4tjufii6bkb834znbom3
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761491-347909
X-HE-Meta: U2FsdGVkX1/tE3JndxFBcJEzs+CXYKIUvUFskU5Sh8deqp5AMMh6cBZburK+pUGalFTSdI5nnpDLNoxwcv1A0s5b0vWQEjWaayChVa12r5H3ZpetFqoZp9vwoUE0LSGxncX+fDtgCaCgJAid5j787qXoyrfIyXm5gO+ZpI9Zd53K8z0Qwe0Z7sp4wViQ4bZIkhqAbbfcZCsWGyVvZj0o7iw4+yW2rGTeQYnXKUwX3xnyX4YckxQloPlJdrCZrSOXMOsjsXzbD9OF13OA761ihwVrF0fBTOxFy3fY2ySKvKG8bGCuEr5OGC8dHId3izPOvhKpdkly3CKo8YCsV8ihWuI+OcPgTgIgoDbLrRl7BuXhraFzLviJED2SNJoiTz+Bd803FUXeqk6vuyuUXccltIu+dQ6GJh06ctsC8FRUZ/FmaXPUgRUin8IA9VpGyw+FmAi33u4SSLgAC6L0U/Ri8bbtZAYsJUQIVjNiNz1VHTTM73zVJZ0zsCHszHy1zphpmFKDnnLtMh79cCDJmwfOrrvhrXWiUbJTpKvZBxJjhCr3QQOHV2dlhogCQpQiFVnUlaDjLhH1Si9ENhMJAfUu6e+zKfbbLnxW4teKnbgWxq3F3Tzc88LneeP9Sr6PkvkiTJuRpR8Y7neUNGXll3ZAIJP/6RIcNVM848pZHEJVaVMgxOhBmpSVtGxhlM4/2nUqOoopJkRSiCbdgS9NgP6vxAHROUGxagewhZC+rR3W5SqsyWnzp6gGdB0hjUi9ZVHgcOtc/2KMMi5xrkYUOuZ25GraidGLk6T908oPjbu4Y1lc5Wc+XwbyulSOHAALcMIs8LQBKoTrzVMu8RdDHNw344DSAktviJVXnTP2pF+fUewdzALr7roKNJDx2vF7H//LvDtx2Giksqk/ChP7uDtCWnhRH16ZL5QYXFcqBClRDKtCedPAo0/A6LQhSlSuzMfSttUV0wNPg55HhqIK229
 avFBqRZd
 2BopM6BhMM+JtFtLBwmfGAgZhj8cJiuQixeShFIZ0LE6iOH1m13a1SvJUDYRjgvJmJg7J/r2ktlPTOhmzeOkDNUYdFMYKzxgUUZJjJ67sZfiaKXbYdkdtxrOKAq8nZW1HplK9KqtM91kVrlGWiEgJYmkgZPNaKh0W84MBLVSsyu1yXCcvDlEhVlfL1wgTfe2yvc4Y+oE4OEltNTucsV2MsmPVh88aD+7Nv2aCom1XX5Zxi8jJvrK6c8JZogeEJaseS+9XKIfvs3fKl4aWMQKMMJC7u1vFX94XtF/oAAlfP6II4xc/cffg6TTJ5fwLxJNUq5qCK7eIoqeDF4sQyF794HndKoOOoYEIGV88MgFESP/ldJDb91Hkcvnob0GzRieF1XOhNFWw/QuuPwJyrcis/8Cs538Wj8jpUKRcZhmiJNhByNoAXZ5UvNynbk+GxN2lDhQeT3c8fRfBQGQP92qmqsgn+rN1MB4LQVEi/09I9OlVc2m0gF0aTFYLaO5kmvh5Zo1Ip7XAiKLqC75RYSHK3VCw4rX+ZnU3hHl2FvSAdSbA1aMUAMuTPAR9P1d+w1FXZlrBwUXM/1oY+GMvqq547pr5qlvbdiAW7RzmihC28tc3HwK/lLo+4tam8Q7Nq1L4PcZKYBYs5Uh79R2XBLKSXHTTCvUO+ubq4T9eVgRYPkG1wISSAzhYIczhRuf+9zii5aOX9OWbMH8qRqQlH3F1+5AHmijpRVlufqVKEHm7aPW3NuMkPW7aunAYDgTLkFPXQtz0NR2KFY9c/um4yBhn5jpBxuodQkFao9NoXLqyFPKxuvaWzKAGnuQbuD3U+9o8nK/HWc5URYZ5BFxltZf1aSYzUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

PG_referenced is only the lowest bit of the folio LRU refs count
(LRU_REFS_FLAGS) now, and MGLRU never kept it stable: promotion used to
clear it, and now it toggles as the count grows. But with the LRU
referenced count as a stable API now, we can use two helpers to provide
in-kernel users a stable and sane reading of the referenced status of
an LRU managed folio.

Add folio_test_lru_refs() and folio_clear_lru_refs(), which cover the
PG_young page-idle hint and use the refs count when MGLRU is enabled and
PG_referenced otherwise, and switch the smaps paths over to them.

Convert smaps as the first user of them. MGLRU now reports every folio
with a nonzero count, so the reading no longer flickers and clearing no
longer results in an ambiguous status.

The classical LRU case is unchanged, and its internals keep using the
raw PG_referenced helpers.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 fs/proc/task_mmu.c        |  8 +++-----
 include/linux/mm_inline.h | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 4de6814b984f..1a3e04c4fd78 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -890,7 +890,7 @@ static void smaps_account(struct mem_size_stats *mss, struct page *page,
 
 	mss->resident += size;
 	/* Accumulate the size in pages that have been accessed. */
-	if (young || folio_test_young(folio) || folio_test_referenced(folio))
+	if (young || folio_test_lru_refs(folio))
 		mss->referenced += size;
 
 	/*
@@ -1693,8 +1693,7 @@ static int clear_refs_pte_range(pmd_t *pmd, unsigned long addr,
 
 		/* Clear accessed and referenced bits. */
 		pmdp_test_and_clear_young(vma, addr, pmd);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 out:
 		spin_unlock(ptl);
 		return 0;
@@ -1722,8 +1721,7 @@ static int clear_refs_pte_range(pmd_t *pmd, unsigned long addr,
 
 		/* Clear accessed and referenced bits. */
 		ptep_test_and_clear_young(vma, addr, pte);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 	}
 	pte_unmap_unlock(pte - 1, ptl);
 	cond_resched();
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 7e3241e6cf74..f63999662f77 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -9,6 +9,7 @@
 #include <linux/string.h>
 #include <linux/userfaultfd_k.h>
 #include <linux/leafops.h>
+#include <linux/page_idle.h>
 
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
@@ -519,6 +520,40 @@ static inline void folio_inc_lru_refs_fast(struct folio *folio)
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
+/**
+ * folio_test_lru_refs - Test if an LRU managed folio has been referenced.
+ * @folio: The folio to test.
+ *
+ * Returns true if the MGLRU refs count is nonzero, or PG_referenced is set,
+ * which is also correct for the non-MGLRU case, or if PG_young is set. Kept
+ * as a separate helper, to avoid splattering the lru_gen_enabled() static key.
+ */
+static inline bool folio_test_lru_refs(const struct folio *folio)
+{
+	if (folio_test_young(folio))
+		return true;
+	if (lru_gen_enabled())
+		return folio_lru_refs(folio) > 0;
+	return folio_test_referenced(folio);
+}
+
+/**
+ * folio_clear_lru_refs - Clear the referenced state of an LRU managed folio.
+ * @folio: The folio to clear.
+ *
+ * Reset the MGLRU refs count to zero, or clear PG_referenced, leaving
+ * PG_workingset alone for the non-MGLRU case, and clear PG_young. Kept as a
+ * separate helper just like folio_test_lru_refs().
+ */
+static inline void folio_clear_lru_refs(struct folio *folio)
+{
+	folio_test_clear_young(folio);
+	if (lru_gen_enabled())
+		folio_set_lru_refs(folio, 0);
+	else
+		folio_clear_referenced(folio);
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {

-- 
2.56.1



