Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6D17606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7VR3MxG
Received: by kanga.kvack.org (Postfix)
	id A75BE6B05BE; Thu, 17 Dec 2026 07:18:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4D9C6B05BF; Thu, 17 Dec 2026 07:18:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93C116B05C0; Thu, 17 Dec 2026 07:18:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 617A96B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:18:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BB8EA802A3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:30 +0000 (UTC)
X-FDA: 85553377980.22.167839A
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf18.hostedemail.com (Postfix) with ESMTP id CAD261C0011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:28 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t7VR3MxG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509908;
	b=tUwTKMBDxjawcVddrPAuvaVRNuz+tegIvoIz50ICoy0WiGZWY8EYa9RrCTtU7bLA9qSzKA
	BQqPN313pdtmHPuYchBde42oZcEhqG7mpnx128Hhh9hkENbfHcXWHlvRaycj26VFEN5JNj
	yrvrr8EXl4/rVXP6b/v6EBqS+doYWXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
	b=AueXwbVFy1mGWe4Ep1T8Bf1LT/GlYeZi+WkqXCEEOtof/qw5Q0dXXVN0OWQhhQ+3w9fQl+
	jP3bVq2V7u4WaTOuVejppBkB0NFdX9eG+q89c7wrG/+j73pMwgv+7cgXkTkAqHLlYY22Ca
	ib8AZpXHGoOBcKl8RCjcaX5MMoe0FFE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t7VR3MxG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so651889a12.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509908; x=1798114708; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
        b=t7VR3MxGS2Xx8dowwAGDu+yDN6Z3VMMkboWshHiRdYyC54/Mz+vcgNVTZ0BDGPu5BO
         H9Xk240M9gsk69MtlqO1KpQPLzKRvx8zxsLfxS0fApocb794BImINEip+vJed5wlFBAc
         SisZTlIeA/J4svNEyFCgghZEdlH2rU+yx1YHai+FzIac4Pnm7y/L3ndgmu5d6vtYVUdW
         63DLLTnQzaRVJFZgg9KQuhTni5Nl8jnKn9DygtXCVZYmxzoiqbWgYDumSfb8EVy0KJa+
         8ueiGgjYiFXA9Vv2NknU71qrlgQkE10p9MgsCiDdnOVJt0JivR1nREHDvK/9T0nDbTYV
         9a0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509908; x=1798114708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
        b=Vje/hiDxDF/+oKI2FR+xdzTnrMJGJwJZCK4KSF1VMurXIVg9GvaUovjd8CmqrA7p0S
         b2BVExGQaYVopTsfd7maZpS2euEKQfdLmSiT2LakiwbChmFAsp3v+ATtJj56I3jFF/xB
         xAmTuR5FpoHXH42nmCBT6V0ATR2BDyd2ylnwi2vgQM2hlSQJpfj5JHSi9kxxkf6acE9u
         J0PP9EbaGkfk8kDqv2xtvImexWxruk5eu/hiLsyPws1I2AyuKj+SiHuk2c1gbw8nIzuM
         Rve1Sc/u2NXDwJbKbv2mO+vfzbylFVZnL7y22wb1MlOsd6rMAB5zdRR8uDWr0xeXKzxw
         p6PQ==
X-Forwarded-Encrypted: i=1; AL+hErHtP6qUh7s484RJPTvC8wrxpm9XKmDLQopMDKXDNTDi9/Ng3QOCVdIsAtlslHZAUkW+S6lqEnu3Fw==@kvack.org
X-Gm-Message-State: AB4q+uEIltwAudVMptnkOkHo9yrptOuaLQPHxkkm8s78nYCqvaID+5t3
	q92iRvOQAoy96yjXh2lAYJd89myutIXwk36qPBSlsJuZvwmBviCZzJsi
X-Gm-Gg: AZFdTZfBZU6zNA+M8zvpOLbddoE6LtGYPm08lELoOVw2T4B1nrvj26Znss5yrtvbGkp
	vfDeEr+189Io24HDx1zCXYSOG9U/cC/GyZsCv2lYGtkeo1pRIB1VEMHUp65wUtk5nebRplcgi5N
	k6244mp+NUbwzXB/T52Nh0nTvd2uMD16qw8f2HDEbWR4/Vo62kM0XWrtcmpNgdFlPyLcCMnmQ9i
	fW5Ji7TNjpEHfTZMYvVxM2hA1fAeaB5C7kPXfqPopupeX4sDerDfI9wtx5eIaOGwieMFIhEv5VU
	j6Pq3IbHV8tRZAT1UofG5zYh/hIbpsjm5im66JsrKNKj6ehkDhfPaMxKuipgpjTFysSH8E/YmtE
	vgDZE8DQ0uhGX3QWPaqLw14lS4Yvr49yZgm0+Pb9PQflaTuK6eBnXQdS+tDmmuTcxm3/DQAodlX
	eF05Qjm5kdps8i70t/8gdQOnYoniOwnaJPVDNiuG1FUK8fz7OzWy7m9B6pieayQMn1V7bWFKvOS
	ono/I6PB5dvsDD94fI08WY5tdim6/Yxkpwy4n0mRAiWJbElsMIdLeRWqIJWUSgYvJAbEtFK+tra
	jaE+CUU7OzVH0kz2vRkLWh3JIX060bqgW9HnLHzHOCk=
X-Received: by 2002:a05:6a21:e08a:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-429e89a6c18mr1813988637.30.1797509907606;
        Thu, 17 Dec 2026 04:18:27 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:27 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:06 +0800
Subject: [PATCH RFC 5/5] mm: thp: partial: fix some pte leaks of partial
 folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-partial-huge-v1-5-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2
X-Rspamd-Queue-Id: CAD261C0011
X-Stat-Signature: wbhe3oiwqj5go8g9cx3m56aeukdozmm6
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797509908-607692
X-HE-Meta: U2FsdGVkX1/3zMBDcN9aG3K8pm/8lNxOTIGooPa0PdtKar03tQrGD1X8niocznfAtIN7Gbcv9lwxbM67GdB/WtRpClh33laymBjAxfh2YQBNXI/FpcOnps2s4AZ4+le6IMqf4uqkMz1Xkc+p+6QJnrYI4AXFV0euWIFB8vBGZs2nyZxVERu7HgEDqwSdybCOxBGBnksrxlDaMTSlcTylNYGZUYAP1gXM2dak4vHNFv0NA0PEMM5YvySd1h/hwz4i1RijfWZv4ayDyJjwTiXwoI8dKLZaaW6HFTeEyzZvTFZFgaLWd7A1RQShem48ogBjPOIZuNTlwwiZnPjkhH1pcVI2fP0xfVfdhvqnkvnBPm0KX2hZvPEcnqU1L+yv/LOFYqRhFj7nb6gUNFFpWQlZihpa6hqnIedb1ByDqtnCWTIu1RuB9IbV7+sDEcnvPuk3IVVxeztgk8H4bzL+rAW6goJUqSbadnuzIlE/H3Ic29LAvS9B8hvZ1PUvpBHV7oEz7EgJ7wXkzkAfBdpPMhUCDYn5NNZaLLIkxy7VOw4ji3Qoo6WlaPeBT9v1YVmakP/CZWRF/H+ga4LE6StCaufuMlAhCZA4Unm8FMCcIi1cgnrYliAuh9B7CROO89CbV+m8JIV7jEkqKp4oDnoGj2/HDTfhfxjvEW5bJ5mNRpy590W53AOt8AuW9XnpySi7Z4NAGn65MmuDQyMgEv9kfGCE0+scpPnP7oqfDNdpWhLQT69ilRO0TCmjYXfwl/RJPxE7bckxBQSMbf/fbaPs4Ot46OCxOPgIyAQoAqSmOf8xYMycyxcVNOD9d2+VWbVmkzy1Z9WpxbA7m3TPctOoG2zw3j21W5bZplTjVKZg0abjlIJgzPOSR/lRbh7jZXEM2C7ePz7oD/7zSy6ncvc/d2hIiynguolPUbikauGwjXUJXRSCtDnrdaiZpUOw3onv11PeNyr2+1CCSDy2boaBaSt
 AJfUuBMU
 rhj4twTUy/7gbvnv+fQE2JHvee8m9HhjdrnibjgzzJxtLCfw+N8C7VmZiUekWfIJxnAM1/GHMHku6ODpgZTJEqPMjFKA6AUHC+K9E/lYEwkT85jcn6IJI4F38CnWi+LetH1qqSNqxHnCAcAPtjjlK7QyEqLTlRjjtmm/sJ55+kaH1YlXjfwCoHfHD/+i4ilgQCP+6kC2ULE+f8oPT64r4lAs/gWYoMbaGjq18MiZcmqVpwjYcDxwYMnvZTKe02uqgmOwjQ/uNJgm7tF6/UMLg5D3jtHE7wh8oICraHmZq9re+sL0OULVrDrjQxvxo/B6NBJMLYjt8lupd3fSVvTVdYsubHnf3NJpPaVFB97w/f8QALE84gpkwSp2G/BVaZk2eNTsWQgWxQlSBLT7fy7HJvx1ykKUxUavrGgNZ5FZoSnmTOTxBUghVCtFUGuQEmOLm0nSv3lLiIoWC5hecIcrlWmoEmUNnT/NFDIdWmHuBsSXN2VWqzD8rno7D8C3jXacc8Vuyvq/gx9S9ReXLaDGi3oB+/RUHIcPUuKRCZYFmKvuxxe+N1a8ZGB2ZF7l0HZ2Q+lrSdw+0P6x1wqehBEsrPXqECICg2w2PUyLZ4T0NjYpJtKhfu5s3cYgADbonEjgC38WV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix pte leaks as follows:
  1. zero page leak in a racing read fault
  2. dead loop in the non-index0 pte swap fault
  3. support remap for partial pte moves

These partial pte leaks could cause a CPU dead loop in the partial page
fault.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 mm/huge_memory.c | 25 ++++++++++++++++++++++---
 mm/memory.c      | 28 +++++++++++++++++++++++-----
 mm/mremap.c      | 11 +++++++++++
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 2fffa1b471bb..fb3ebeceb877 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5800,6 +5800,7 @@ vm_fault_t partial_meta_transfer_huge(struct vm_fault *vmf, struct folio *folio,
 		ClearPageAnonExclusive(folio_page(folio, j));
 
 	folio_clear_partial_thp(folio);
+	WARN_ON_ONCE(folio_ref_count(folio) != HPAGE_PMD_NR);
 	/* Adjust refcount: 512 PTE refs → 1 PMD ref */
 	folio_ref_sub(folio, HPAGE_PMD_NR - 1);
 
@@ -5843,7 +5844,7 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 	struct page *page;
 	pte_t entry;
 	pte_t *pte_base, *index_pte;
-	pte_t pte0;
+	pte_t pte0, cur_pte;
 	spinlock_t *ptl;
 	swp_entry_t swp_entry;
 	int index, faulted;
@@ -5890,8 +5891,26 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 		return is_swap ? 0 : VM_FAULT_FALLBACK;
 	}
 
-	/* Target PTE already present — nothing to do */
-	if (pte_present(ptep_get(pte_base + index))) {
+	cur_pte = ptep_get(pte_base + index);
+	if (pte_present(cur_pte)) {
+		/*
+		 * PTE present but not writable — need to fall back to
+		 * normal fault path for COW (do_wp_page) handling.
+		 * Clear partial PMD so subsequent faults go through
+		 * the normal PTE path directly.
+		 */
+		if (!pte_write(cur_pte) || (vmf->flags & FAULT_FLAG_UNSHARE)) {
+			WARN_ONCE(1, "partial_meta_fault: read-only PTE, "
+				  "flags=0x%x pte=0x%lx addr=0x%lx\n",
+				  vmf->flags,
+				  (unsigned long)pte_val(cur_pte),
+				  vmf->address);
+			pte_unmap_unlock(pte_base, ptl);
+			clear_partial_huge_pmd_lock(mm, vma, vmf->pmd,
+						    pmd_start, false);
+			return VM_FAULT_FALLBACK;
+		}
+		/* PTE already present and writable — spurious fault */
 		pte_unmap_unlock(pte_base, ptl);
 		return 0;
 	}
diff --git a/mm/memory.c b/mm/memory.c
index 094dd709bc0f..1031ba50ddcb 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5640,6 +5640,23 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 				vmf->address, &vmf->ptl);
 		if (!vmf->pte)
 			goto unlock;
+
+#ifdef CONFIG_PARTIAL_THP
+		/*
+		 * Re-check PMD partial flag under pte_lock, same as the private
+		 * page path below. create_partial_huge_pmd sets pmd_partial_thp
+		 * atomically (under pmd_lock) together with pte0, but only fills
+		 * pte0 — the other sub-page PTEs stay none. Without this check a
+		 * concurrent read fault that entered while the pmd was still
+		 * none could install a read-only zero page into a partial-THP
+		 * PTE table, which later forces a spurious partial teardown on
+		 * the first write. Bail out and let the fault be re-routed to
+		 * partial_meta_fault.
+		 */
+		if (pmd_partial_thp(*vmf->pmd))
+			goto unlock;
+#endif
+
 		if (vmf_pte_changed(vmf)) {
 			update_mmu_tlb(vma, vmf->address, vmf->pte);
 			goto unlock;
@@ -6737,14 +6754,15 @@ static vm_fault_t handle_pte_fault(struct vm_fault *vmf)
 		 */
 		vmf->pte = NULL;
 		vmf->flags &= ~FAULT_FLAG_ORIG_PTE_VALID;
-#ifdef CONFIG_PARTIAL_THP
-	} else if (pmd_partial_thp(*vmf->pmd)) {
-		if (!partial_meta_fault(vmf, false))
-			return 0;
-#endif
 	} else {
 		pmd_t dummy_pmdval;
 
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*vmf->pmd))
+			if (!partial_meta_fault(vmf, false))
+				return 0;
+#endif
+
 		/*
 		 * A regular pmd is established and it can't morph into a huge
 		 * pmd by anon khugepaged, since that takes mmap_lock in write
diff --git a/mm/mremap.c b/mm/mremap.c
index 70b7264aa6bf..fc855a470e08 100644
--- a/mm/mremap.c
+++ b/mm/mremap.c
@@ -845,6 +845,17 @@ unsigned long move_page_tables(struct pagetable_move_control *pmc)
 		if (!new_pmd)
 			break;
 again:
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*old_pmd)) {
+			/*
+			 * the partial-THP huge page being demoted by an
+			 * mremap move, clear the partial pmd
+			 */
+			split_partial_thp_pmd(mm, pmc->old, old_pmd,
+					      pmc->old_addr);
+			/* Fall through: now a normal PMD of order-0 pages. */
+		} else
+#endif
 		if (pmd_is_huge(*old_pmd)) {
 			if (extent == HPAGE_PMD_SIZE &&
 			    move_pgt_entry(pmc, HPAGE_PMD, old_pmd, new_pmd))

-- 
2.34.1


