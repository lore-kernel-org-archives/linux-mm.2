Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13E97606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OmczG+6G
Received: by kanga.kvack.org (Postfix)
	id C9CC66B05B2; Fri,  4 Dec 2026 21:57:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4DED6B05B3; Fri,  4 Dec 2026 21:57:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3C666B05B4; Fri,  4 Dec 2026 21:57:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 366496B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A035340539
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:57:41 +0000 (UTC)
X-FDA: 85508419122.08.FC4AE11
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5152C20007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:57:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OmczG+6G;
	spf=pass (imf13.hostedemail.com: domain of nico.pache@linux.dev designates 95.215.58.147 as permitted sender) smtp.mailfrom=nico.pache@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796439460;
	b=R6NeFKJhccIXYFcuUhsm4eYzfXGsTtKFPVtMcR9/Wegrr2KRn0ulFdX7yzrY9Ze4J7Yrz5
	A/CgOShqwoAIRJgkTQJdM/+cqldC3B3jEd5YBFBoedyeWtMpjro/x1nNr1jJ7rvHZol86J
	h6ZcZN3BDkoa9hZCo4HGoG7sj9+fcw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796439460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rCyx9zi5wpt5ranmeCTT11K7mm3HZ7ghmbOa3eP8W5k=;
	b=ZNOnKIbLmXeCGzEQBw6YhPjA/4xY9njhU08/O5uJgRs9LoOywt6k2X4pRZvljOCRjWIyuT
	03VAjFDcNU79oq60fZp7T0shBNaaEWiSoXU8Gytst2nT0vXqLKC/c7rIXEsx9qVEMtqiaV
	TDYGI2rij1n63LxBnVajLn18qN+o9ng=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OmczG+6G;
	spf=pass (imf13.hostedemail.com: domain of nico.pache@linux.dev designates 95.215.58.147 as permitted sender) smtp.mailfrom=nico.pache@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+ty/2KPxf+gZ5hwFXStyAWzYmSGpLgNWcCXJbEa2ijY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796439457; v=1; x=1797044257;
 b=OmczG+6GzNztvetTxbnE1uxsOHfocfVD5PZTJwSocwL1a848WiWGvFw7pxtDoO5CsOiu5Wg2
 mUkJr+npPFsxoLPETgstxJk+CwcInGv1UbuW7mKg3+4fva0G6EMGT5juGQjR794iNh91NeI/eLr
 MYdWTJUv33gBYCm7zE9tAGuU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 12e9bacece4fbb37;
	Sat, 05 Dec 2026 02:57:37 +0000
X-Mizu-Trace-ID: 12e9bacece4fbb37
X-Migadu-Flow: FLOW_OUT
From: "Nico Pache (Red Hat)" <nico.pache@linux.dev>
Date: Fri, 04 Dec 2026 19:57:24 -0700
Subject: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNywrCMBBFf0WyNpJMY9K68j9EpGknNj5aSdpQK
 f13k7pQBGE2l3vPmYl4dBY92a0m4jBYb7s2BrFekaop2zNSW8dMgIHkDLZUC3r195OxYwAK2jA
 JWEAhJInIw2EsFt3h+M5+0Bes+uRIi8b6vnPP5V+AtPujjsdoriUvayYKbvj+Ztth3NQYSFKH7
 ANzgB84o5walWOplCqUkN/wPM8vy7H9e/cAAAA=
X-Change-ID: 20261025-b4-ksm_fixv2-2bf062e92946
To: linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Usama Arif <usamaarif642@gmail.com>, 
 aarcange@redhat.com, "Nico Pache (Red Hat)" <nico.pache@linux.dev>
X-Mailer: b4 0.17-dev
X-Stat-Signature: a6sxh73us6btchocs1wwnz91drcqran1
X-Rspam-User:
X-Rspamd-Queue-Id: 5152C20007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796439459-724391
X-HE-Meta: U2FsdGVkX1+ktr9rT2yrGRwQ2P0yrALDZpib9/bE7uJb43mkAI71iGmjAC57MuZSsMkQKUSbAg4jdko1To1RwCLj+BCJoi+dIq4M+ZHe2jM+/jpNdEb5z+lmvYuda6ozYYBLWOXkFqMpfD88hauOF2zF221CUMnHNE71aX2DSHNyngF6g4KlSmfcyj6M/6Bz48T9GBwDA7k/q6DOO+qPaqDah/lZpPEaOehTbqNX7GijsdKb98ctW6tmYmmlW7DC7wPfnsxo2w+dFdq/ke6DIb2nem32v3WQU4FXTvvSHVLYBwmFTO0QKaEuD0vHuXbpif3aI2Xzl1AgVbZNFsBj+Y6EgcOQRCxdg6C7u7m+L/vadvUGXBx9b+oe6jNH/AjUlr/kgSHgR1/CzDy5dmfaf+V4dbtMq0DspiQauZsS+wMv4mvxhaXS0e8SwiEqPx/YSnbmaVxfdAmfxHDcReVbsjPfrEt0rdrBZJUJol5xHFd9OHR9gwE1qQkV2PtEDSrF5S5SRO/sr960gcMjUomErshDDoWewq0Ncd+ZfQ/2uWueo6WiURgqvaoi3Nvr+Jmx6ypcKiyMen7HNDm6dWUt3bA0aP8LDpbRLaPyOHxX/PS+0PxmWTSjXoRZyPKXh3DxR9u7qOcwET9ZyqFlVi0KWnbErxUM+H4n6pBgplVFCRux+EWUGrioqGZhZaN43E6XbuE1gSckOVe3xPzkexw4pr+s2H78IQzrAXwpTb9I8OK20dPIcD2ch+zwoWKnmX0+wNOrztNee5tQUCeLq4zuHiXovlcvIlB2YGUJkaj8fBP53ax0TSH4NWwBQrxnxOg/R0XieUPExX9JWoGmxcaU+/it8RpPpOSK0lLsfiXbadqfX3FAE4DKaRV9x3RPHn0RbEnnkib6Z+SigXWfHYvIIw7rRkf9Nu8gqZMT0dLVEdYyUDXUOpflwyYwjgNxUFAHWv3YSN0e8iEQpYfRHxw
 bD4T8AV1
 SuJeTOHqMZ3eyjvib67V3/ySPqwh7P2CaWvMAtzo7wFkOjU2e4c/lGsvxYNDxJOKviJvvhFx2A8dpAfDwikVikaQAxQtb+oEJk3kWbnvgxuJZQ/HMbjP81AgziN8aqI2QJubxfGBdCLgZXmvogYWLF2MW3keaPQGyNwew6nll4vdiCUujOgcZIur9TqiwPSE2qG0pn79dUnKfaJVG2d/+Y1tOWbwpt+J+CxMrzLrxX9sI6lg1qN/dP2gILoPqlwGeImzIIwKSoFz4Z8N1zR0sxDt9m9Jsb6/IOyQ3my+hA/XINh0VygAb0qSoEXuSz9MwX4nrCsNEuTWHkGTw1tDTG4vUMyLRrWqiCg69DpAYCFpkDD2Cut2lh9ApKlRcQ08FgZ/Qqf4zKyccegNMuGAgM52nuKjmJ9R6y747v9bDONqnd6XIPmmV7LR0dzOWz8tS7AdMu0kkC/9T8NaUU6q4EvJLCBw8UCL8EUP3zsMsKLmXfAbGQI0B72+Knx8iuM6kw+lcO1FiqZ8UgmdsvUa1ZJLFfYjmEE88YPV8tV0Drww2xmrEPR//SjjcI6yWlFi+ZqiA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit b1f202060afe ("mm: remap unused subpages to shared zeropage
when splitting isolated thp"), splitting an anonymous THP remaps all
zero-filled subpages to the shared zeropage via TTU_USE_SHARED_ZEROPAGE.
This flag is set unconditionally for every anonymous folio split,
including splits triggered by KSM.

When KSM is enabled with THP=always, this causes two regressions:

1. use_zero_pages=1: KSM calls try_to_merge_one_page() which triggers
   split_huge_page(). The split remaps all 512 zero-filled subpages to
   the shared zeropage at once, freeing the entire 2MB THP when KSM only
   intended to process a single 4KB page. This bypasses KSM's
   pages_to_scan rate limiting, causing ~1GB to be freed almost
   instantly.

2. use_zero_pages=0: The same split side-effect occurs through the
   stable/unstable tree merge paths. Each pages_to_scan iteration
   triggers an expensive split_huge_page() that silently frees 2MB,
   while the scanner wastes cycles on tree searches for zero-filled
   pages that were already freed as a side-effect.

Introduce current_is_ksmd(), to check if the current task is the KSM
thread. Use it in try_to_map_unused_to_zeropage() to skip zero-page
remapping when the split is triggered by ksmd. Allow remapping during
reclaim running in ksmd's context.

Fixes: b1f202060afe ("mm: remap unused subpages to shared zeropage when splitting isolated thp")
Signed-off-by: Nico Pache (Red Hat) <nico.pache@linux.dev>
---
This patch fixes a bug in KSM where the pages_to_scan limit is
bypassed and the policy (use_zero_pages) is ignored.

Commit b1f202060afe ("mm: remap unused subpages to shared zeropage when
splitting isolated thp") added zero-page remapping when an anonymous
folio is split, including splits triggered by KSM.

Skip zero-page remapping when ksmd triggers the split, while allowing
remapping during reclaim running in ksmd's context.

Changes in v4:
- wrap the check in unlikely() 

V3: https://lore.kernel.org/all/20261122-b4-ksm_fixv2-v3-1-f78ea7779746@linux.dev
V2: https://lore.kernel.org/all/20261025-b4-ksm_fixv2-v2-0-8b61ad0491f1@linux.dev
V1: https://lore.kernel.org/all/20260609114619.144416-1-npache@redhat.com/
RFC: https://lore.kernel.org/all/20260508170509.640851-1-npache@redhat.com/
---
 include/linux/ksm.h | 6 ++++++
 mm/ksm.c            | 5 +++++
 mm/migrate.c        | 8 ++++++++
 3 files changed, 19 insertions(+)

diff --git a/include/linux/ksm.h b/include/linux/ksm.h
index a0d358a1feb6..23c8e9f60118 100644
--- a/include/linux/ksm.h
+++ b/include/linux/ksm.h
@@ -17,6 +17,7 @@
 #ifdef CONFIG_KSM
 int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
 		unsigned long end, int advice, vm_flags_t *vm_flags);
+bool current_is_ksmd(void);
 vma_flags_t ksm_vma_flags(struct mm_struct *mm, const struct file *file,
 			  vma_flags_t vma_flags);
 int ksm_enable_merge_any(struct mm_struct *mm);
@@ -144,6 +145,11 @@ static inline int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
 	return 0;
 }
 
+static inline bool current_is_ksmd(void)
+{
+	return false;
+}
+
 static inline struct folio *ksm_might_need_to_copy(struct folio *folio,
 		struct page *page, struct vm_area_struct *vma, unsigned long addr)
 {
diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..60656b05419a 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2873,6 +2873,11 @@ static int ksm_scan_thread(void *nothing)
 	return 0;
 }
 
+bool current_is_ksmd(void)
+{
+	return kthread_func(current) == ksm_scan_thread;
+}
+
 static bool __ksm_should_add_vma(const struct file *file, vma_flags_t vma_flags)
 {
 	if (vma_flags_test(&vma_flags, VMA_MERGEABLE_BIT))
diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..29cbb8aecc01 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -305,6 +305,14 @@ static bool try_to_map_unused_to_zeropage(struct page_vma_mapped_walk *pvmw,
 	if (PageCompound(page) || PageHWPoison(page))
 		return false;
 
+	/*
+	 * When a split is triggered by KSM, let KSM take care of scanning for
+	 * and deduplicating the shared zeropage. Reclaim in the ksmd context
+	 * should still be able to reclaim zero-filled pages.
+	 */
+	if (unlikely(current_is_ksmd() && !current->reclaim_state))
+		return false;
+
 	VM_BUG_ON_PAGE(!PageAnon(page), page);
 	VM_BUG_ON_PAGE(!PageLocked(page), page);
 	VM_BUG_ON_PAGE(pte_present(old_pte), page);

---
base-commit: 2076c0591c1f232f3c1e6ce047f189bcf59610b4
change-id: 20261025-b4-ksm_fixv2-2bf062e92946

Best regards,
--  
Nico Pache (Red Hat) <nico.pache@linux.dev>


