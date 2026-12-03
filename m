Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28123606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qxKRv3Gk
Received: by kanga.kvack.org (Postfix)
	id 4F55F6B05B7; Thu,  3 Dec 2026 04:27:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CD926B05B8; Thu,  3 Dec 2026 04:27:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BBB66B05B9; Thu,  3 Dec 2026 04:27:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0E5E26B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:27:50 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9ECF3A063B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:27:49 +0000 (UTC)
X-FDA: 85502144658.20.3E11E46
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8B067C000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:27:47 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qxKRv3Gk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.22 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290068;
	b=ABy/mmPjcb912V4wyym9MSgDYsjyOW0lgekrcZFbYyFwfHRtx5NqDkKOcGO0j+hziW6rZC
	hz2y0a5klCAgU97etDDqMNyZDFpgTVlJWfR7TM0z5hFLUrf2OSYlI0G2iizGo3rFIniG+z
	YlFCxfPsU+w61GUPXXytRtQcIl/1ygg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iFc5DVQ7K3sLnhdOg4SFfgz+Hx1gFIuet6p23bJb404=;
	b=W/PdxnyjGHO8KpxqKnfUjE7RNxX9Vy96ouEm1ig5I2WVqgr04a5RECOY3meVMGZHplecHR
	eFWrPZ9xM4McXtzkb5ItFbGu9Mw4q8oN+c0ImqFjSFv9V+oxQVk4QuldQRpj0NbDd17kmN
	20ByiPA469QJn//neaiHKcnFFEd7+5c=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qxKRv3Gk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.22 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6LSjDMM9kpdB/5GZjcTsWqiWVDkvufLFIKJRaBHs97Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290066; v=1; x=1796894866;
 b=qxKRv3Gkz/3NS+Sx/9Hcf56P67eRARdcrzcARMuubvHMQT9IWOyZ/CZEK1fHkE2DCyjnIR3O
 ujVgzucdQmz0A/gJ16Xq9D2/5VGuCUBogyG9W1OvN7NFFzaEPLRVI6NqWcK1Qypg19PWy9GCqEU
 eqYbALHdUV9buTyLjeARIUuc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b7a14e21dd2e7926;
	Thu, 03 Dec 2026 09:27:45 +0000
X-Mizu-Trace-ID: b7a14e21dd2e7926
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run in atomic context
Date: Thu,  3 Dec 2026 17:27:19 +0800
Message-Id: <20261203092728.157806-2-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8B067C000D
X-Stat-Signature: 3p6xk4uz76sk7x9f319huqn5wu9daxar
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796290067-574094
X-HE-Meta: U2FsdGVkX1+jQL+x78wW/1NJkuOeXunVxSTnRATs7B/19fryddYPQBdkMQIZEB/LuGCd7bk02jF6hBGaCzadNu9Srtbountn+DCIMONUVWu+S1oNzN9MM62AbLxj2YaSU7vCrn0410fx1PB7dIRmwVVnne8IsrJqdT9fBY7NC4KN5/hzM/lumPdN2yBjdnfCsj35Z96136VLT+7+B/eIHM8VKjo0xO+7Ct7XFW/F8JtwaRer874SSsxMw8BhlHdwi7BohFHwskrmJR9b8DpxZv/YBOlOS8ZVOtPCakQS1g7S+peZ5AwEpFdffKAS9BVBbXRaTo9U9T7JiuCV4nmNkjF5BHcvbUD988LhdP/WAWkkU/u3A8mpB07XUMFOugzs1xHAgPQtb/EobLfE/CY7tz6eQwv9iJb/vbDbCwP9+QmRlGkve/9r9ROMx94LjjN38kOcIJHNDwN429MNTcScvPLrCqVZYa60bsD3LV1pzTPauInDckQuSmjIGAHS/fjy+PAKfw6MPQJRLzzWbmhRv8084/wl2Vd7T+5J3oPXeXwyFBDbrYWKs+T0l/+TbBqWTmFQLUhzIPy70ozyS00l58BTzb3bn4nSCEbgrBb9o3Gtxh5cThBtaUVVQIRdzEZcVJn35+rdwesPL2jnK99MLh3EdeUcUTeY9BNWtL3pEVhqVKW5ya0YpBt34rMk3EvQtC01X5D1xbZNy43LSyBZ1PNsYQdf/VAj7hzoEyk294oooRsAH440H/fOn8z2Ci1bvVBshpuk72imzLV0RVFvlnVnMKpRI5BIUmBOWBOt9kxQ2zbts8vEv6FRTcK9VjgrWwoyunAYGK/Hfbi/51LShKMPYa+tStJq8/ZDxu9ckxFoAu7jfMdGvZ3gGg+3tDXs/7/R2l/lgppCMGPassEkfBYcVlsyDfrJcRVQR3/EaKLBAFDoR49DfqERpHM1Zhtfo9rk14rJIw2sMEQKefs
 lmL2kga7
 8N91PTKsQLuUGG5gAPYzI26RG7uPi60Ia69uxgtWle4pHwjD6VqkQ5Sm3vqxv1Rjd7MzSp5JsuygaWeibbICE/xv8H0V2upkXyRL0tuYVtmtCigF+j1XVj6nJI38Il3p4qFBWLewhJdiF45eINI08lvBM4Rq/WbSWct+YtJZZBqNrZTA+K3eI9xRWLc9MnRr4RccNmulQ6tao7GP9Mv9ujXTxRUIBQZu6vsYZlmXownq6UVak2S5WMfKI5r9EkFaK45WNvicJFcp2XAJaW664g/WN2Q5zYwL2laZkeyglJidVLPnWvHg85lXxUEBppSjDfiMcjzvJ9Xr81O16wgt9ocDxDSTYs4W6qXq6kZuLlC7XIY6jwueXctaTTzkQ+6KcKthUIqvp7BupkjBJAm74XKPD4Ts1hSb/OhKxHv+J5fzzvYoddb2mhRqKyDclF4xplWDadvpqECwxb+UbPTqLeG+AUYvzPjpeJthOShGO4P6ST69r+Z4AON0tjSDBYpFoydiUprchbueGdLfdBPtEFXx6L3OsVEtppauh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
GFP in __vmalloc_area_node()"). An undo of a partially installed
mapping has to run in atomic context there, and the cond_resched()
in vunmap_pmd_range() cannot schedule.

Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
can_resched argument and skip the cond_resched() when it is false.
The existing callers are on sleepable paths and pass true, so nothing
changes for them.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 include/linux/kmsan.h |  8 ++++++--
 mm/kmsan/hooks.c      | 14 +++++++++-----
 mm/vmalloc.c          | 24 ++++++++++++++----------
 mm/vmalloc.h          |  3 ++-
 4 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/include/linux/kmsan.h b/include/linux/kmsan.h
index 08fb79566235..e071c33abded 100644
--- a/include/linux/kmsan.h
+++ b/include/linux/kmsan.h
@@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
  * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.
  * @start: start of vunmapped range.
  * @end:   end of vunmapped range.
+ * @can_resched: whether the unmap walk may call cond_resched(); pass
+ * false from atomic context.
  *
  * KMSAN unmaps the contiguous metadata ranges created by
  * kmsan_map_kernel_range_noflush().
  */
-void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end);
+void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
+				bool can_resched);
 
 /**
  * kmsan_ioremap_page_range() - Notify KMSAN about a ioremap_page_range() call.
@@ -357,7 +360,8 @@ static inline int __must_check kmsan_vmap_pages_range_noflush(
 }
 
 static inline void kmsan_vunmap_range_noflush(unsigned long start,
-					      unsigned long end)
+					      unsigned long end,
+					      bool can_resched)
 {
 }
 
diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index a706666db097..69008b085658 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -136,10 +136,13 @@ static unsigned long vmalloc_origin(unsigned long addr)
 						 KMSAN_META_ORIGIN);
 }
 
-void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end)
+void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
+				bool can_resched)
 {
-	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end));
-	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end));
+	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
+			       can_resched);
+	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
+			       can_resched);
 	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
 	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 }
@@ -168,8 +171,9 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 		if (origin)
 			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
 	}
-	__vunmap_range_noflush(shadow_start, shadow_end);
-	__vunmap_range_noflush(origin_start, origin_end);
+	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
+	__vunmap_range_noflush(shadow_start, shadow_end, true);
+	__vunmap_range_noflush(origin_start, origin_end, true);
 	flush_tlb_kernel_range(shadow_start, shadow_end);
 	flush_tlb_kernel_range(origin_start, origin_end);
 }
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ee722162da7c..1fe81a7e617b 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -429,7 +429,7 @@ static void vunmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
 }
 
 static void vunmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
-			     pgtbl_mod_mask *mask)
+			     pgtbl_mod_mask *mask, bool can_resched)
 {
 	pmd_t *pmd;
 	unsigned long next;
@@ -451,12 +451,14 @@ static void vunmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
 			continue;
 		vunmap_pte_range(pmd, addr, next, mask);
 
-		cond_resched();
+		/* The undo path may run in atomic context. */
+		if (can_resched)
+			cond_resched();
 	} while (pmd++, addr = next, addr != end);
 }
 
 static void vunmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
-			     pgtbl_mod_mask *mask)
+			     pgtbl_mod_mask *mask, bool can_resched)
 {
 	pud_t *pud;
 	unsigned long next;
@@ -476,12 +478,12 @@ static void vunmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
 		}
 		if (pud_none_or_clear_bad(pud))
 			continue;
-		vunmap_pmd_range(pud, addr, next, mask);
+		vunmap_pmd_range(pud, addr, next, mask, can_resched);
 	} while (pud++, addr = next, addr != end);
 }
 
 static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
-			     pgtbl_mod_mask *mask)
+			     pgtbl_mod_mask *mask, bool can_resched)
 {
 	p4d_t *p4d;
 	unsigned long next;
@@ -496,7 +498,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
 
 		if (p4d_none_or_clear_bad(p4d))
 			continue;
-		vunmap_pud_range(p4d, addr, next, mask);
+		vunmap_pud_range(p4d, addr, next, mask, can_resched);
 	} while (p4d++, addr = next, addr != end);
 }
 
@@ -512,7 +514,8 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
  *
  * This is an internal function only. Do not use outside mm/.
  */
-void __vunmap_range_noflush(unsigned long start, unsigned long end)
+void __vunmap_range_noflush(unsigned long start, unsigned long end,
+			    bool can_resched)
 {
 	unsigned long next;
 	pgd_t *pgd;
@@ -527,7 +530,7 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end)
 			mask |= PGTBL_PGD_MODIFIED;
 		if (pgd_none_or_clear_bad(pgd))
 			continue;
-		vunmap_p4d_range(pgd, addr, next, &mask);
+		vunmap_p4d_range(pgd, addr, next, &mask, can_resched);
 	} while (pgd++, addr = next, addr != end);
 
 	if (mask & ARCH_PAGE_TABLE_SYNC_MASK)
@@ -536,8 +539,9 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end)
 
 void vunmap_range_noflush(unsigned long start, unsigned long end)
 {
-	kmsan_vunmap_range_noflush(start, end);
-	__vunmap_range_noflush(start, end);
+	/* The unmap paths are sleepable, keep the resched point. */
+	kmsan_vunmap_range_noflush(start, end, true);
+	__vunmap_range_noflush(start, end, true);
 }
 
 /**
diff --git a/mm/vmalloc.h b/mm/vmalloc.h
index d8372a4f65c4..4ec114a75f04 100644
--- a/mm/vmalloc.h
+++ b/mm/vmalloc.h
@@ -44,6 +44,7 @@ int __must_check __vmap_pages_range_noflush(unsigned long addr,
 
 void vunmap_range_noflush(unsigned long start, unsigned long end);
 
-void __vunmap_range_noflush(unsigned long start, unsigned long end);
+void __vunmap_range_noflush(unsigned long start, unsigned long end,
+			    bool can_resched);
 
 #endif /* __MM_VMALLOC_H */
-- 
2.25.1


