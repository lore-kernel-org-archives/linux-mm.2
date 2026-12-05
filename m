Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75ABE606A68F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HrAKTlkC
Received: by kanga.kvack.org (Postfix)
	id 2B8056B00EF; Fri,  4 Dec 2026 20:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26AAC6B05B1; Fri,  4 Dec 2026 20:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1596A6B05CA; Fri,  4 Dec 2026 20:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE3126B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:33:02 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9CEC9A819E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:33:01 +0000 (UTC)
X-FDA: 85508205762.02.01096F0
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf20.hostedemail.com (Postfix) with ESMTP id 471571C0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:32:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HrAKTlkC;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf20.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796434380;
	b=lhBbk8REWnDrVe0hk8vGAMCI0Q6ibuoULSHjjNWqsxQ6itc5yvtlPi2JN/JJ/fXDDhHVWS
	RzbngPtMm0Qg1W6e7GU6GOJAB1+SVS43w1iPvPtGmb8qpq9RkPzYBNj2j6JuBukf2mi7WY
	JS3HeZvxNZ5pV7tp87gIg/uHjge0Nmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796434380;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
	b=GmQ86SiSzn5IrEYJqm/v4G8eSyOgm9+lCHQ7FZIuv7SswNToLu2xHykX1ggIEeJCff/dDf
	ILB2s2xe0WrmtTIucoFrXLBK2FgxSfQFeEB+pjFnYD6VzaJnLLv5Ucs71rTh0AxJ1ztTrI
	2s89omYyUMzYZZ3CgOecbKsu/0pDbhc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HrAKTlkC;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf20.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1096902a91.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 17:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796434378; x=1797039178; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
        b=HrAKTlkCViS2jkBoK1v6H+svmsVTlq5XMcaZ7HWp83CCOmS6P3sfYO7uoHyKcr/sEJ
         b+NdAVHULTpD3qjee9NmwNELFZA7iBb67H264KoCjBD6y77ND8Zi0dZC/i4daYOvapmS
         lT/mQ99oiMAMfnHCbr/LESbhqdYrvGFNH74aNL1PeP0cvY1BW50zqH+3n5FpDPbnewUV
         glUeUXf82GKK987wIPxauLpwhILdEDhV/+rVfNIroNNM5A+6l9f1f0yQsFUJfK+14tWA
         LPq8jSx6NBoFtkQczCM3vRoxKXj/Uwq6G6wQCvXGZm0Ol6QNcnPxuLwWRCLMxuYKGDFo
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434378; x=1797039178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
        b=1EV+L0FF4mty4Y1w+VRyn6+2b4hiiFh/3jXXsYEelVry+QZ4PRe5lTot9YtjWHqcCX
         svo3WFhSqmx6L1CAAgB6/8uKhqS+2J97w1sREXpA+LM9rQFMNYnOY1XjHNA5l444XabF
         rhKDzfWVSpdgVxLskm7ke9/RP4p9IrNwhFvYm8AqoRrwAhg4r9lPCFImEHskoN6RS5Ja
         C5BxgpbZMU51lwRWHQfamY3Hrkux/L3LsldMJ7GsNGhE/Plraf/s+Rt4pUdJdYmBLf0L
         bmIW3GYnLmy5IoEiaOnyX4Zfu/xPfvak57ikx0VckAYvbfNxoWs4hKjcGg4M7cVcOCSh
         cZ0A==
X-Forwarded-Encrypted: i=1; AL+hErELVf+t4E+A9RDqbXELeUlxKYDm7EIOglOwDQrz1hnBBckvKErC54nNCrb+/ddk0xbszfWILcpLjg==@kvack.org
X-Gm-Message-State: AB4q+uFI/uIdmXMHvKkjkZPnJ1UIs28uRH2cTB+b6rVnYPCSO1lG7z36
	vQe6HaQppu0Wxn0QdXleCGMU4D0acShEVI7Yyqv1wr4hLF2lo4a3WpefVjpWhhzhcmg=
X-Gm-Gg: AZFdTZec8iU5cq5DHKHqh+QvduF4EOp03wwUVGoKpFbWXBSXosAdr+BqqwTMySRvAhY
	fOcR4ENXsHPeRrTUQX890CUPjaNVdPsenbwBUhgAwPTiaOlncxCwqubFnwe7slJ/jleedqTNLl2
	x8o37hNHEa1SgVAtYLUDtlc/bKyRDLOUHL/i1p2HXP/UAi6ybCatd66daivyt+CNvAk2bDp8K9h
	k/VsZOTjhapJvKWFr9F18IyiSJk19FdszKF59/ldj1xjcqraovii+EdVBjliEdzMyq17HVsJrcY
	CjN+b1uMUk/KIvg1RgfPnFGmDsX7dwz14dMRaSOUTbFNWeWx4JAc9S6GggQGCgvgIGAlcFtgFr9
	4K67IqMCkDD72mYxyG8+/mh0O1EpN4eKRO1dx6SziI2ePT9lggkQcbrDaGS7Cv0ux1srJLmAUtw
	+CYqdK/45nU9/GZg6G0RP5XJ6akwoLaJ49Y/zfwPp1yr14Tecc/+p4rWCX/eTRpI4lQRlTxIZlv
	nobtYA+EPXbtjfb3MLX8P0+ssRcRk0bZCPzLgVLddqaI1By6WcZztL2QdhBO87cY7z578hvcCer
	xLSJJYGqzZBVTe4icZ3cO77KIxPRshq3U0vY8S0B0fIYLl5008c=
X-Received: by 2002:a17:90a:d64d:b0:3a6:e159:a229 with SMTP id 98e67ed59e1d1-3b5cbd1e2a9mr4965301a91.49.1796434377736;
        Fri, 04 Dec 2026 17:32:57 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db3470sm2542642b3a.33.2026.12.04.17.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:32:56 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Joao Martins <joao.m.martins@oracle.com>,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
Date: Sat,  5 Dec 2026 09:32:46 +0800
Message-ID: <20261205013246.18791-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7yptjk7wpgbep34mbbbb7xdu5bhe5b6a
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 471571C0003
X-HE-Tag: 1796434379-664438
X-HE-Meta: U2FsdGVkX1/mFSplo8v3xp56MWftdc41IFqcU/eMyvlpIDZky6lUiJd+cC7Fs4LcttNnlI18JCfIJ0uWRLcenIvg8Hm5hVQuzTBgwccrj4cM0BS1ULDvvR/n1igEPriLQcQHzF/rustPXvVxdc4WCchFqQXgDB5baCQK/ntdS/1ctjsI4owGfJqb3eQf+aIiVo/PtAF5a6CwIOQTh8bp1/vP9DAFSyEwcEM49i1LSnFds8uCaGHcYQ0Gwr1davNxBLmycAGq64cgUfhEapF8CFZlvZlBp373aSgpgbM7sZ2ZNhKslaTHhQxyeK1QAKED3yAElSEVWAIEmvzfZ1yNZrUUSkpxYTCYh0PCv7bNQKxwmE6oR4el7D08CzYv+6pJELEBNFnxs6FUE8xf37U5ZVSo/qqMy1R9amn0KVsFakx6AEwymBMH8e2KQvYDQUlp4TysNQhw+8ilgideV872gWtyIKXAhqOcCT4qMrBmZ1BUzGmYUIXYpKKZZAML74gwGEKV7Qj815srPEOwOj9simgM07xPi6lnXa/L95HmGHM8zZWPhmcm/3GsMfvgL9pAAplAOBLscdCuMghNCY9rsDxluJm16ws+LjkZGpQVK8zoXsKVVxC5+kXkByCzfJs+0WhfBaFShLXkXD42385WSm2O7Gx5LczUBHCzOdx5IQRxjHzIIUPfcAfdHRIST4ijfA9cjLy500ZY2zo87TdyoXLew6ZkoX1Je0RT3ggJItwzz0AVU+CyL/vKKo7GyCtLn7//PlF1GWGdNQL0MbT4Qk5PoQ97mAoy++p+PB1nkLDF8MULAYF+jW271w6so1BXv5T6KO/MJhbWH5jJWeUjdFUSvE34ww3fRt5JP4wQ7XVlilZAHHiyE5zia3EUEtoKwmkk9w+Lky1EvD3k6iDFB6VC90u1WUCbTPDE+tAzi7euSWp8P4qY1IW4Jhj3M01oE93g8Qxm1gvsY9SwWdm
 Wb6Lz+iv
 /eF8ApPLFq+qdbNBE1lPBu3U1SPua1JhsndRH8xhaO1vrIqvGfeyBlPMl+5GVwwK/N6Nevs9DVQyp+y2QD8aPerjF06fcYIiybc7xDIMkmfkzgesmPsJGCCB0ZbF/iM0zgh0S3weOXsyvp7bRjFc9vvw8k584b46VomwzYvj/viJqAuPR52Mz7sPGlR9BVjiAraaTnjxuKrqsRRqlsmNsZzjKMCpwjSKjGMs54J9rJJ85vaFB8E4qj0id0W2tDC4ZiGcdX/3qNzPl+8fAKeiOQwb98i5j40cPRcFTVUOoLGSkkG1LSZLwb/1mT2D064sz29NlfbHTeYPngjPQuBwvj8jZhNdimhRSuYZ4GbVNKorbg+BhIvR2oIHWMeDF8B4jQIt16H8Zkb/Av+crln5VTL/m93IwuxvMfsZcBAJLxWdC9bou8Iiguv61U9KuetAHVlPx7IJyTY83HkL6NYzovBSqqErhcP6a9pyJRtti4bR2GVkwlqiboF1OSyCpSNQnmnr0uKYol6d8j84u4cthi0pBNWckzh0QTVX+qZmW7CIx72bakRba5aYyGjBpE4MblWQQkLIO2IzEJ+rRXlf71ywEI3VDqR2uoNt79NVsAg9C+vJWDUe8bcpa0ZwA4XcUrgGfhUuZ8chhV+UXrf2ohOjTSgo9c4cGAyBELa9qBjb4ULE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_clear_hugetlb_hwpoison() skips moving HWPoison state from the head
to raw tail pages while HPG_vmemmap_optimized is set.  Batched restore
clears that flag after updating each folio's page tables, but defers the
TLB flush until the entire batch has been processed.

A free folio can be selected for the batch before memory failure marks it
HWPoison.  If hwpoison_filter() later rejects the event after restore has
cleared HPG_vmemmap_optimized but before the final TLB flush, the cleanup
path can write a raw tail page through a stale shared mapping:

CPU 0                         CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    hugetlb_update_hwpoison()
                              hugetlb_vmemmap_restore_folios()
                                __hugetlb_vmemmap_restore_folio()
                                  /* Restore without a TLB flush. */
                                  folio_clear_hugetlb_vmemmap_optimized()
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_test_hugetlb_vmemmap_optimized() -> false
      folio_free_raw_hwp(..., true)
        /* May use a stale shared TLB mapping. */
        SetPageHWPoison(raw tail) <-- writes to shared tail page
                                flush_tlb_all()

The raw-tail write can fault on a read-only shared mapping or corrupt
metadata shared by other HugeTLB folios.

Serialize HWPoison cleanup against vmemmap restore with
vmemmap_remap_rwsem.  Hold the read side across both single-folio and
batched restore through the final TLB flush, and take the write side while
checking the optimized state and moving HWPoison to raw tail pages.  The
state can then become clear only after stale shared translations are gone.

Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
Cc: stable@vger.kernel.org
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Take vmemmap_remap_rwsem for write in try_memory_failure_hugetlb()
  instead of folio_clear_hugetlb_hwpoison() to avoid sleeping in atomic
  context and recursive locking on the free path (reported by sashiko-bot)
- Skip taking vmemmap_remap_rwsem in hugetlb_vmemmap_restore_folios()
  when the folio list is empty (suggested by sashiko-bot)

v1: https://lore.kernel.org/20261204122056.85384-1-songmuchun@bytedance.com/
---
 mm/hugetlb_vmemmap.c | 11 ++++++++++-
 mm/memory-failure.c  |  3 ++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..18b9ad149347 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -382,6 +382,9 @@ static int vmemmap_optimize_folio(const struct folio *folio,
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
+ * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
+ * the lock must remain held until the final TLB flush.
+ *
  * Return: %0 on success, negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
@@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	rwsem_assert_held(&vmemmap_remap_rwsem);
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
 
-	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
 }
 
@@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long fl
  */
 int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return __hugetlb_vmemmap_restore_folio(folio, 0);
 }
 
@@ -458,6 +463,10 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	long ret = 0;
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	if (list_empty(folio_list))
+		return 0;
+
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..4f313881e65c 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2138,7 +2138,8 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		scoped_guard(vmemmap_remap)
+			folio_clear_hugetlb_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);

base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0


