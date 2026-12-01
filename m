Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D1D8606A6A9
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/vrWTQ+
Received: by kanga.kvack.org (Postfix)
	id 228A66B0691; Tue,  1 Dec 2026 15:19:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 200756B0692; Tue,  1 Dec 2026 15:19:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 115DD6B0693; Tue,  1 Dec 2026 15:19:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E17C46B0691
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:52 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6A0E012104E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:52 +0000 (UTC)
X-FDA: 85496530224.02.7AB4D4E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 5377A180011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:50 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F/vrWTQ+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156390;
	b=ef5Rj7MVlPnbgIzbCpxYtfwc/wnhDhqh0hS9IGcEw6fsZlCY0matjy5x+s8wxISJZNMCYF
	rlxWNXlQhjNRcGTnfZG8J2gTEkv9qTlcZ5/2Ww4Syzt9AwfpJ61C5uU1uSPDiuiG8KPoj4
	XWzCvp+c5Dgha3M4EVgGUDaXOxGjf6E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156390;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	b=sDFrN7FADEVoaECYauQQiMRdKYhofz6SjdleocwEK0g2wspJV7RAZHvzUgSPCQF2tGo06x
	4yzO2LJNyI76KWDyQ0pCy3uOwFoq9BtGDRY/rVkr+vYeh4ikgEpfo4g4wT4WqrRN3gjTOx
	a9uUJDT1+tWB9JI2uc4DsLLQ04t9c9g=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F/vrWTQ+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF0FA62197;
	Tue,  1 Dec 2026 20:19:49 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156388;
	b=tU5Ed2qrO9/Ohwg84gq7YMAWrCc1i8FWAdsIYJG99ufMXVfkiEMfc9PVJXHmgEN6QMtE
	 83KrJvNcYs4CUzL/aht5crRcjpgV+kV7U+C8BNi5fzKP6Ayuy3avvzsctxwirerLWuJ8j
	 MxgtpSDChhFgvM7DTY6rkx3BCk/nM6eCrmMx38Yz8J8hs7XRsnQdlV2HYK3iRH5zz2FOQ
	 IYhSWuW97dlUGuP4F2s1WxEJuMFYzoUClwfW7LmxSVmlfHsm0JtGlwphFPXETC2U+Toqi
	 a/L30Eba29dgZ14i5TAbH1+nK0PxXnfD0O35o0nDsXN5Y6QXRe6ziwx6tLIOZBs/wJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156388;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	b=FdUMppSatPeCTwRXyfqcyisAdQ0v8amQbWeNEkGTjRA2wcsf7LaZrLYBpfcXCNImosrB
	 JbHu7T5yAHKDHV7Gq43IKWpddOHIq7Nxm6Fg3fifrbqBuQYdzR+48dB7EDAOtiDZCiYET
	 U2E6ai7QC4WfngKTOjSgQQ1LDnse7xsOQ37L0xAbH65YH+CTLzHfOsYQUnV4xIKtByiUP
	 dLuLR/uSjFKm+6oKphERERN5krJCS1L+6WYG7XSqnB+S5uk9VU5xrayHOUJnmtxLYqUmu
	 MrBw4A7gQXzGDX0HXOgi7RW8rngV/2gFUsTaJ1eiC2Ulq38grA6NlVDi8X+rlpb/nsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 37CB11F0089B;
	Tue,  1 Dec 2026 20:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156388;
	bh=kOjccge26rcBtMheu3COJ+A8gBAHHLlutX8+XkDJRlQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F/vrWTQ+R9Sv9qkyKeeo31tcQ4upmIfZDyprFbF57dw0oPy9C0Z4M2tufRNJZYo+b
	 p3ijJ/wNRdJaymzrX1BiqNrtVujbWJq2EW0OHFsirv/2HqlfSDglC448B0RY100+dC
	 7IRvSd6QssqLeXBeskQ69JaIF/fAXMhRwzttObuPZ6uF+3DLsmkhhMsbpDzHY8J4mH
	 /nv7JPwATkvTtT0NIlfWojTOdMloTIXqMGz1uEqikJnLibceODuh6zC0X0w914vSWl
	 LZzK5AcSaistfgAZ0amBWgIpirimyzGF3L5IqRoEaRT91VMtWZocgV8XVmB+N8Kz9z
	 L+DfUw/WNdQFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBB8E4F0BF;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:51 +0800
Subject: [PATCH v7 11/19] mm/mglru, smaps: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-11-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=4223;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ncJn+owZT6B+rHb6Ri0WytLZu7qbTAsFNOaDBndj/b4=;
 b=sZv/ugL2gIgnTuAhB3XPzQGBhnuvegO3g9l4T9LkSZ1LcJvT4hLfNuS1ybdyJCek/Q0wJt7w4
 Jhf9ZAo6kjdBzu5i5ljdv7ej22tD7FGZAbrtOxyyEurALYe//pIO2Im
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1174uhqgtf3ns5p1ha8fiqgrzkqm39gg
X-Rspamd-Queue-Id: 5377A180011
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796156390-498552
X-HE-Meta: U2FsdGVkX1/BbC80A0N+z71ASeNzyMn/omBLaE1OjfQUoHiqaRwI9pXO3mC7xCYRGiHSD7utdeK6SuFoaTNdwzsILfCMH+APTnYmcn1tOzj5YN7BxmZvYKyKoakFX3TgpyRLnjO/NFn+HD3qLigtmrqcs6Xt6MYaUYvkF5UANyGqdGhB/6x6SNSiWrh8W4bW5k6xTKkTt+VV/J2g0gP7qclha5rJu/OexZ60QWYL9R027dTz80/GjLyB0CRwnz0t8u6ssuf73SUbcsx9FswmBIQx0gjqvwsW8t5On1RMONEr+Jz5d0/oypBFUqyEJRQWLtJpwzk7MSp9aUR9FBeEQoKoWIqBjokUL4QTy8aCzH814+6epSSlaBJINeMBoz1iqKFNgywWdOPoZ3G9Rtm1TLQDtEtTzq6PemtNyHjQ9YuceVM09LbSmigIwbC5msHRTyFDiPttEFwgKExNgmJs27yNPH7DmgPlWyGiU7i7oVQfHw3Hn7U9p/l/iGBKs7KcTu5q7qNk8138mVLI9KOB9t9IrXM7FTrIvOse66NDeu+kf43TEOe8x2TxiKJhcZvnhc4FO8AEaAlXBfWbUObjAKCD29U8Z7pU4phJtOopR9336vNF/hNt9pzIMAHQ6QLN7m3W6YiyrXRzfNFzlGiGSu6CJidb0FzL3TTO1akyGcZ9Q1c9jL7cRCkP5vJIHE7aSSALchRFqYL0J1kdKuLdTFkDynBN+YtIBa1dhuJ9mAr7DlPvwTsSzAvLxe4Hm0RVq2yhYTQOZbv/MhH+kBnHM077QjHVcl/f7B7NOMTeVPi5+A0sFTQHKkiCTRgSvmBC8uOtX1xjkqRJD1We5tQpGAcySakIYHKOBVcOE6f2X6f46mHlY1bf22a/vowaZJinsJn1bSn9EjE68oXVEEDLmfmOVXV38SPcSytejQ1hZVtF3oIaeJA+B4vPIy/AuIeKoZiEXZfYja6VNe5t6H4
 WBHhrN5B
 YyA5/Q6eeB6HoFoanyWrN1q/JFA9AC43EbKXTKbf4eoA4t8myNCYuFje1O5xyrACkeJFsHFwjwscVrr/+bB4Z/FTs+e1w70vr0lXVzEH3JJfUmw8S8lR1RZ1k7O5Xv77+pU/DFdVAnf/WmpsHmLukkUhNUe271pwj8xQuymGwZ7MxOMKSxzVKqytsL2G7e0RcvTg3YjdGjkoAkh4gORFdNyQZaWxbE5ilRj1nNaiJjaOCQCqkmuNJcaypqVm//f9ZE1z1/K0am8TBzj0u0LOj2BTJxNV6K0hsn9YvwgsDQfNO5UBRkVvba66DkmM81z5ozPA0lbRSa/+XWnsUQzes/OyaNP5xFMP/tTAAnlw0g4+QjLETPeEaBBfWIBZulHudezJUu46N+EkQM+UlLt/vJlYGKNsAY2PnW0ElJ7WOY1up3sXV+gsMkj0ECEobm+ocX1ReoKqoqcasSiFwOVsV5lhKRXJfz0vbfbFm767rLm+6NsjH4AxZZxSXx4p7SONNYNcX0IeQIT5cudEsvVMUxN5A75w9iBk42wMMTaU01+vULuOuBhgz+TIbU92zQ3bPEkZ249eYsSjAtEwP/8AA4z78o1ChwPSNphYXVoTTgynt6LmMzdrh3QJrfdscNKghV+nW5IUsZS/p24xPd06JCzQR/dmxThQKKjzjcd/HH582JYOFGlOP0FO6ZxW8GbfJE4MnkMHuoj36Ktdj7c2YSsLvDjJ9L/hAi4gInkKwwBHA/QdhUpl/Liw6NftPVXcO57yUNcebGIi61MItCT4/ewzTZqA4XAQFK4fZ07thz2oH0YN5GnfoQkDxAlLE9Q1v6jkxX0qG/irolAyR0f5Y3Yh/sg==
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
index 0d1c941790b0..44a347bc65d2 100644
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
index dde3fc6e7c0c..d3f0c29ac340 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -9,6 +9,7 @@
 #include <linux/string.h>
 #include <linux/userfaultfd_k.h>
 #include <linux/leafops.h>
+#include <linux/page_idle.h>
 
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
@@ -524,6 +525,40 @@ static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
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



