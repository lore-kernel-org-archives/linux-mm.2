Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEB43606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoVTjV0Q
Received: by kanga.kvack.org (Postfix)
	id 722066B05CE; Thu,  3 Dec 2026 12:03:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FA5C6B05CF; Thu,  3 Dec 2026 12:03:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C1166B05D0; Thu,  3 Dec 2026 12:03:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EBF996B05CE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:33 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6F2921407F1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:29 +0000 (UTC)
X-FDA: 85503292938.04.4166E08
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 39024180018
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:27 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eoVTjV0Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317407;
	b=Ruso5NZD2eYyrVTj1XgG7cjFZxmZcjejDE3D69v7clsIAM9Eg2sV3J1wkNx8dGi6qA5Pi6
	OpVrrhns+qb4puBVWeJE2zNFvsmKp7h2azSN6RwswKxx1U0RGBFK1h7n2GWTM4S4AAs3Fy
	XvKTOhMza1Re4y+TBChA7R0n6AbCRw4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317407;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PC/D7yrvI9otb3iaAVWaCwsGUj94rzMWFMOMXoyN0o=;
	b=egBdFI3hqZCk52t5kTrwXUq8QDa/+XdurR48MN9DfkSpOfz4/nQJOMI0ZU4PcHRO+2xpcT
	khBbE5Kwy249VALHIj8S/eGpswL2hf7k8rrA9BDSv5L8nqaQah5Dt8KoOpIFvvW4QwZFSZ
	c9joA4yQqlaXQ/lib9RIYnau67ytrik=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eoVTjV0Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 89743442F8;
	Thu,  3 Dec 2026 17:03:26 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317406;
	b=3Isxqa5IKG65qrOuvHnhd86Zq/G4HH1ONMJtFyMakp3S5KkEGDiQ5bkqH752NQ0cf5xH
	 Yh9K+XczOTNhRj0zptv9l649fZcct9sd4M2tdrqeYGM+qnFM5lkF3i421RCXeFzHYft+B
	 1fupbnRNDM2vAqOgwd/c75ozDtQ9janCcVoNhL8px2+tFjefWqP2iEVxKHlsHUqLgduSO
	 wl/yGl0JglODM5akwCF75/dmGdXT4xXiMshhP+XzfqAFTtUn7ntTnvI9sbYJnaMahD9tW
	 No6jm+B+CzJyURSJtMqo7UuIPYA/i5qBihkxuUDftEOPS/nVS6hnD+PVkPD47ow1xjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317406;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1PC/D7yrvI9otb3iaAVWaCwsGUj94rzMWFMOMXoyN0o=;
	b=f2XQoShdH2Zm9MV8Z45vFMzDbNFDmXTaVpRuXsjRyCo/PJq4/2cDjhVUXGzIrKx+BpFG
	 bVEtH5CyAGYcDRnAbOnconmz/Lg+WDau0uHCQp82/ef1X9Lu+I5we4CPe5zJCbYT9BsuQ
	 Y/L8sjjNq9tYihe62NBiD5lKsH8ZchB3IedTNITKL6Ik4mqPE8U6yig5PTeu07pA3kzSD
	 HgiWAdfnxizYQNwUGX7K+n8T9UNpW5JTeoGxrbESdh3EEZmxJ8NRAvIR8fClLQm8cu7GT
	 tzxFfRYIcejgnwxgDmuxjJeN+Ms3+CsmJi0sLbsoJEYEsJdVLH/4CGGbUBlJBG4w2bA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFD851F0092A;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317406;
	bh=1PC/D7yrvI9otb3iaAVWaCwsGUj94rzMWFMOMXoyN0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eoVTjV0Qv4CskGMi7io06EHgBZzrqg6hAIzurq1IQJwmZ1t0p9FYqaxkpHTERp3G1
	 M8CY47qb6iqJO63PyHSEm9DQL/srYhIfbX2rfR6gRenJhoO2L2IYYj3sqrCxBP19Y4
	 2BWJY6hVJpP7HtCR55uHoa7+c9pDmZmEyZCsma5ESgJi4yIfhj3zNMnZI9C/Xq8ytl
	 4vysRcF21r+E8hcq3tcQyF8Y6l89rQ1aJprYzgVzZDnj/CqS0ISQZmoWxRXWkFsk2f
	 SUnq9+WuxMC16jWrSgU2VK13PDEn+nEWmZMdQuc774HX7Nc6L0qi7+sRH1yUyMe3xH
	 pfCxW0EXrK5qQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E15344FA63;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:42 +0800
Subject: [PATCH v8 11/19] mm/mglru, smaps: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-11-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=4214;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=iJQah1DY49Yrcfv7tVrnNTPzCToFQh3lhpNkfMBGLHc=;
 b=mtm+1LDKXHGHGcc+Mw2ldEKuvJiHLjzB7DBK+VlOklNKpqpR4xyiKsI2kGDlIIQrTnCURcKms
 o37Mw/o3RKCDq8Xw5fZBooY1P5wgXVfmDf06AStDMIGp4/oX2KYaEhQ
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 39024180018
X-Stat-Signature: z9fcdfp8hjrpomprep53f66pofzypyzf
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796317407-807137
X-HE-Meta: U2FsdGVkX19IdkItp00H8BpyXRRxPdU0ijW8trrhP6tLx+ypOLI9IzRFLMc5JIa1xdN7F8o9Sk/kzROvJYa9VF7DgMUFsGB2sAdHGPfslBW75N0NXoSmFjHmtcBcYU6ihWVkl3PBD6Je3DHjbSPpU7qaQwUvo6i2UE/nTY70P63yJNM41D+yHsYkUTg4NowL3GLtOiqFNCgq6J4ILD5McOpF/ZX/GHAmXnukTRcAN2ZsJK/BCX6qhZXMvFbu9tNXfW2WxFpjm1r3UQPp8XIB9uF0KayisVG8es52y//aAVoplR2xDNd8b4s+8V0cv2N9OaFpD2zrewAcRBAaIUOl/Zb+XnKTXF4rCTxuTh0Be4n3W5zBnss/NElb77TdaQGb7qjGYqZl121t2clZV1nvQ38dwWOH5y9SDYWkoQ+bjPNT1aD7Vh/m3+M4A5eg9byZBZe9JSrihZVnMnQ8C51z2H6//Sdt7yQfLUsX8cEvffUXzcFnfT9PFc3pwmFEPtHLv8+7G9ntLe3s2LfuMr8Dc8ku0IrRcHpKY3FNqBuizKsBf/oYfTRyqILHM+QpMueqwjcSUzhofs75bpZB4oiwDN7XJyWVtHO3vnl70vFWefzdZvlcuDVbNTxN6NoHQwhn53vw5ldjVIEiiv1V1yiwkSVAfcxI83uJdhFY71yLW1W8VNgIOtzbgLxXIP+Fgw0wLZ6f9X7uzKQdMR6JIfdxjjtNBfHjPBMyflmDLJ0yWkAZyCDDVPc8xzR00ZtmA6VpwjhUCnujddAoi/Pz+xhIVvGeIxXJqk03tm0tcMgDJzTM3xZ0hDePWumLLQohUkzgSIGQyzqj3YVvk5T7Cx//Y3F35N8KX+k0taiucOMXa3uvX9TJeKOmzQhphsVIZALwzG5mD82MSsELMZia4Dp0yAS8Shy4mo+ff644TAAp1D69wtRf8pefxpFGVEN+jB8VojCKbfaaE4/X/DGcMOu
 ypXxVgWr
 VjE56K78+J3T18St5VrZpKCHe00NZTUZhtxh7SJI7QaF6T6QV3FEGOv3/T7vsywtOhhifbenK0L9LYeJ4hHuXT6Dul5M21+hVYPjDSp4QH+rViJ+wSKcVQ2r1Xh63S++np7mGHTF+P5ew6G74th4yTSlx4UtcaSoBWEgtjjOtKO7i5pjnr2SfZ0nZRDAqEyoUPjLvcqN7XFVvsOEqHXGFBEQgzqhyMIcX9FMSEE7OabhC4+OldJN4UVexycg6K7RvCyRI1H/MuIL7/IvvScsyEPdY2w+WH/zWg5wFiJreJFj7S/voX/nAa8SlMYP0/AiI46QuWtT0vb4FQeoiENVz6lPFlFMkdrCrVPD8cnZjF4NLjgKCiO4/Krxc6O0Bh3I1fQnTnOa+IHU2xIETBMD/yrhHA6lBvyIc/xemkbFZjbF1B7VHR6H+aVX1VZJDsh1TN84WZyCaalDZT6rVv8wMmZkQJ1pFKREqK+f0/9dEiTtICu0xkFfezcTBTFtVCRCewcAK7IaIg9EqYDL44sDfP9yuNBMaXDrSVtmOhfNKJjPIztXeDS10vLdjqGUqLraPnOilC3DwHnZ2m6XWgBvM4kosb1Pi5x7tC7hXSHvLza2GMCDPcHm2EvnbBgq0/WOsSvDp7Y18YuLUXoOO89wxyQuRIfrEeaKHeF4IhlFkar6z/Xaxm0ralCVrsgj9VymrKH5RqC3jKFXsgRACIgn8QBEiQWBZusEIcaqqVPVA+IV8I8xlx1Daaiq3Qh4FdNm6+l7Ew28B3N2YsU6T66Sf08dQ1+cTXardEsY3V+tsz4JD6BF4m6g9CQnDsCQo/PhtONXIN+yRfLMYYVnirRv24v0CNQ==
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
index 0f3d1fe0e0f6..799082111e8a 100644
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



