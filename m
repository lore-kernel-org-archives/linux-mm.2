Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A64E606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn4Uo6C2
Received: by kanga.kvack.org (Postfix)
	id 9F1706B069C; Tue,  1 Dec 2026 15:20:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C8E06B069E; Tue,  1 Dec 2026 15:20:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81BF26B06A0; Tue,  1 Dec 2026 15:20:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8C5AE6B069C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:20:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 07C2FC1099
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:20:00 +0000 (UTC)
X-FDA: 85496530560.02.7596E7F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id C4AA81A0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:57 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jn4Uo6C2;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156398;
	b=AtFWH+zW8DwTlFNnhyB9SX5cbJyXmQChfyG32U50usKnXii2X23sJZsyxG37AW42hHrsGr
	u7TwhqXqgj4k4lz+fe/5rXdttgXL56vP7+t7clqsDbGmOz3w2zWCrg1ad3o6UNptvqEATs
	NVcbd6S73L5SDW0yd2yC3BNfNJt73iU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156398;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MxWTXppdwhY4xO2Ly0ttjTucFEhvQsVlupLdTrm2HXE=;
	b=6nBBuXfWpqdjaO59BbLLROaLSrzciOY3AmKCqFk+c97Ju+bv7uygc3L/3u0oVitU2gtrig
	FAf1DvoL+QYpww+n1blQ5Rx2qNWLulleTc4pg42WhAx4E92W+dK/NrfTMdK7YR142yvaqJ
	u69ALu/MS5rginO6BQ/5g/OibGNED9Y=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jn4Uo6C2;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D811E4548F;
	Tue,  1 Dec 2026 20:19:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156396;
	b=eHIiTd6b7yh8szJ6rA2SAqrs5D89BIuGKv1QbR/fsIgZjT53v833wSYBgzSbrh67swar
	 qj/AicMa87uF1zlySDGxrO9YpPZAbBCwvZN9tAHLYZ4TagbAEiMlJXyqlAU6F9mNz1s6q
	 4mbmAjMZ525tuLIohrzpGGvkstdao+JDWrE9VNBkv7ab61n4F/b6kfVK9vhxlOr3QtHUv
	 vtbIsu9eHBHXelDg3+dMFnZK+a9pF32bePQVyvAxWiUpy8cnxASd342xDLsp3XSLw3vwo
	 87hQaDLuOFbueA+yLuP3PWxvMLIKJ/5YTUYudopZuy6cRsmGTJL4pZOWLoPPDJdsYMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MxWTXppdwhY4xO2Ly0ttjTucFEhvQsVlupLdTrm2HXE=;
	b=Cj7+IxUuyFhn0hhoAojugM+MA1IuZ+3sD3Cj5nd0GlME+upQPOWtJzhpoxi1Ngtnfnpi
	 FckvSO7wqdsiU82el6tp+UOQDUBTBD5eU3ByhgchssS7VT7YVD0/1CaeC+znf71fyBDR0
	 h2AyCDMw9q/hguDNDF0ycR/WuP9JsiM+yDslK7GXn9cviFJOhC2JCoBAlgtOQVf+WA68f
	 vg95IChydjila/hV+MImGTcNXgFQYYsYm3A8RKOpyMAaYJKK3jSPxXxKOwtQwcyX+I0Fg
	 i8HZ5+B1SoxYk67DgjJI24xMHV4W1CVNVuDUYGF0k/ClzQrIM4EZ0sZ8L8WGfP7C4uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC6891F00936;
	Tue,  1 Dec 2026 20:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156396;
	bh=MxWTXppdwhY4xO2Ly0ttjTucFEhvQsVlupLdTrm2HXE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jn4Uo6C2DPpDlYJ0SBc/qvRAThR+wbLTHlrJmCEa9sIci9vU0SsvSCl2bnu+8Cmmt
	 YLG03C+1hX+60MZDGElv9dZRcNI/HgvkOBa6tWCaooctSeA1UeCuGYAvBSNrS2gMyJ
	 f2CZsK/6Y6quZPCSpKmV4As8U4Hc9tFg8YBo4utkWb8NsaEbGsa+OeW98rYwQzH0Yz
	 64S03QShbAcCJ3d7qDcovqfp+Oe4fsMjZMzk1lZ8/9nj0ciqc9SHItz7d0Bwsvb+34
	 JnAHzMxSfgg07eEAVSU0B3cdE6YdvlEeS4q8FEgLrC+RGbiuP6QetTN45JwzoXV1AF
	 j9uLchvaqihHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 978FA4F0CD;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:55 +0800
Subject: [PATCH v7 15/19] mm: factor out folio_mark_accessed_vma()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-15-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2672;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=hHYPfUTNOUA7EleJiuibaOBo5DAptiRfP30RuNnZS/U=;
 b=34E5dbmRVzm+7EpxlV6abvKM3SEU02HBpKAFHg/AisiR34O6cNcC2squ55xsDdbJd+cS1vUBT
 fVzmZnrMd+zBrGv+rZNuNsef1n8pa77TsQ/IYlGEbeyT5yd1DBM9uNE
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gnb5t39338b3edqocoosdbgheq8gqrry
X-Rspamd-Queue-Id: C4AA81A0013
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156397-850006
X-HE-Meta: U2FsdGVkX19wcea3xxlsr81wru3sW4csdWqaQYqQ8T3u+Ee4kXIZO1UN8ShmYoHTtTTrng+4nApMoOMBtBFrBROceSybpkRHwIRBe0VTxAAlF/wizSaH0q57VPCjvpTKsGnxPfHo5/1sZnpqNCJnS/y+6drVh+GNVLu4ESo9k7p+twleK55fRSS123Vuvn1jGeuerj8DLPxZC7fdOvCB4K/F+ab2r/SqKLD5/DxPlwY7yBfaCms6uxWGPH159Jhu8NzZjjAvCaKKV0BLhmM5nME16uZySSIJfweJvNEaypv1tZ742qG1RVCMrEXPBeM+stBWKIW8gz074ib+j7hzWHkMsP74PrewUn5WaR3K563z6oFOyFj5hFliRTH5tB8FLHQ9UcvBGn3IxMjCuBBxCydA5sHEaJS7Uu4oFMlcB8jFewXUZZNximBPxVhhkkrvXlyWmEVpYHutc4qTACEHZ5iQEKAniHaeY7fiG/QdQI/0P0jyk1KyLtsx/jiQdnSDdp8BBWwq7I56Ru6ndDgl9VNMbIFjNTmplsrw0krKFjT8aUdYDwTztznRth/nUB435zEwZJwoqkCeQLFmXsJwkpPB+24dwRGE3e2uAsVUHtZsaqIwB/7PnBqvAWmlvN6veMv9+qeaIF3oxHNiRglF6UbuimCeDPLOhIhbZNNJGASpspjJLLgEIHktBoX/W5loMIZ3pFz0Hncr4NjXPjsd0ZBNB1pMC/7uJf8FtLbpHRHNh25Hjj6nwL6ZLFD7ZA2Bo2T9nzldank9BLP+uIav6CxU/aPf0atKc3sUevDEOWmIhhwaxLCsvch9C1UT0F0S8hVhKvmao8GS3gSx0zUMJzzsN/nO4yh0OxnhmoEnf2jrhxMoBdbGcvg9+BVe0O8SYq1dl8LGVXqzlfv1yqskEIONBacTJI6+EzCV3jmf6tdoew0xIw/XEqpDujwbMSc9/SjdOel6DAXo7IeP6bI
 JuRteehw
 bmdoC0s/oPsPv8GlTNUDwlRhWhEb5g4Rk2nJdDf+3Xa2mEE1be7VThhL5lupNESfx7YpO24qOantZIjy//2GpAAfuRbzonv16bxC0OPpOft41Jl+SP2rfHMLYIXFF1oLqxgtvKPPe7ygkkPzUEQ3g1WhWew/Tm0h0Gjziek2MmAHbWy7oFgrunp7s8IwwyR5nsiRizpQR1cXrNc57+ryvo6V/vG+3aSVSV4nqIHZew2dUhA+u8gBBQN7bkYhnGcwZHdFIHHnA6o0/bLMvOCA55vsrU5go1VCsTkFuMRPlwaihPmB864ZaPSTjzKK7fhgL0qJlSSmdu2YqhmYuE7tceHgG5Xe+9lKTbhtnYvJNZjgNWRPlwFaN+48F9LmqtgAakIwS5ovxZJOfuHg6GS54w/rXn7Dgoysugr7/hotwOJeOSefnH23IZuuYk9vS5sm+1pbEdZHmD6qiFQdigAyYp4yBWRV2Ul0awKl+Dssh0q9yZOnnxsHUu9rJ8nCj6Z8mGgyUL00YOElotYMdXoiF0PbPrO+pDH3u7cmbYTfsgNd0GOuQ9lqsUrW3F3jn7XZ/JMf4OR0f1jIP4sodaswCQa1tgPgOUY3YrG5Edek0HVhzIMPDSxQzb80jfBT7bcf402Cxim34G/5T+UD1RHWhmUggFVmCwDm+U78E8cgp2lyH3EzYHkUppVeqGDEg2j1rVopPPuSgfnm1ke4kEpl7bVyZCVgq8zyY/+CmiQNLqkQtmxODT+4q5DFg8QRVvQ8gL4lh0ySVZ3pdAxsH7R1AViifEydHnYCxoiwdoAGOYTPk5xQDN1o37EyEfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://lore.kernel.org/linux-mm/awXABa3dYhEN0YEt@KASONG-MC4/ [1]
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++++++++++
 mm/huge_memory.c          |  5 ++---
 mm/memory.c               |  4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index d3f0c29ac340..65bf16503b8b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -797,6 +797,18 @@ static inline bool vma_has_recency(const struct vm_area_struct *vma)
 
 	return true;
 }
+
+/*
+ * Mark a folio accessed if the VMA has recency: accesses to a VM_SEQ_READ,
+ * VM_RAND_READ or FMODE_NOREUSE mapping do not predict reuse, so bumping
+ * the folio's LRU refs for them may even hurt the performance.
+ */
+static inline void folio_mark_accessed_vma(struct folio *folio,
+					   const struct vm_area_struct *vma)
+{
+	if (likely(vma_has_recency(vma)))
+		folio_mark_accessed(folio);
+}
 #endif
 
 /**
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4fc888ddfb69..7c535d3bc501 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2525,9 +2525,8 @@ static void zap_huge_pmd_folio(struct mmu_gather *tlb, struct vm_area_struct *vm
 			    mapping_can_writeback(vma->vm_file->f_mapping))
 				delay_rmap = tlb_can_delay_rmap();
 		}
-		if (is_present && pmd_young(pmdval) &&
-		    likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (is_present && pmd_young(pmdval))
+			folio_mark_accessed_vma(folio, vma);
 	}
 
 	if (!is_present && !is_device_private)
diff --git a/mm/memory.c b/mm/memory.c
index 82e1ec8e44e7..a6b15a4b7ca9 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1761,8 +1761,8 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 				*force_flush = true;
 			}
 		}
-		if (pte_young(ptent) && likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (pte_young(ptent))
+			folio_mark_accessed_vma(folio, vma);
 		rss[mm_counter(folio)] -= nr;
 	} else {
 		/* We don't need up-to-date accessed/dirty bits. */

-- 
2.56.1



