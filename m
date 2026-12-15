Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 715D5606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gip5/maO
Received: by kanga.kvack.org (Postfix)
	id 88A2C6B05B4; Tue, 15 Dec 2026 01:57:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 862286B05B5; Tue, 15 Dec 2026 01:57:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79F7C6B05B6; Tue, 15 Dec 2026 01:57:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 58DA36B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:57:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E15D9A85F1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:57:11 +0000 (UTC)
X-FDA: 85545310662.21.52B3C32
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 49480100012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:57:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Gip5/maO";
	spf=pass (imf14.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797317829;
	b=XJiA/p/1ndMf1vdEYp/8hLQhbC3t2XqNge7oGm3l/dBlRBQSjDBOOB14LTAeJSYrGeemhP
	G/3YRmiPHbQTKuDtMGSMXvol3pHUggCKSdkd876ByOfhiCG21oJMVcyfq/bXXYKq/9C6tc
	5yak2Q41nxzoDk4LIAR3K+QSYck8mGU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797317829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b3NSr+cQQVG4wk2g43in8T1NEWlKrCrWI5pUOqh14gM=;
	b=aOdZwvG4fvOq2bupYNT+TScr1KecvRHIsjqKkxQcJNNGwSsKfUFdzEZZl5qL+2LqznAlsY
	CpftwMw3qY8AzOpH33K3coQdpwz7qqgZWljT8DFlED1rw0tGT/rDm5tjizk6wt3Zx8uVCK
	0vJqO3Pp4wwW6APuKuhYAbPNQ2v3Pb0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Gip5/maO";
	spf=pass (imf14.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 93A061692;
	Mon, 14 Dec 2026 22:57:05 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7F3B63F86F;
	Mon, 14 Dec 2026 22:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317828; bh=fgryoeXxMQIqy0EA6G2N2ZK6jwwPj4nroC6kRMD3iXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gip5/maOPCUWxWiWjLBHlS/SvEs2uzMculYBFQIDZmMFjB+lwBe/17a6u/eaY1Ipf
	 VvE0M5k+qu2nSt2yYx4DEaIghczNbg5YpnrIbATwfogmrmCP7T8udPweeM6BAaF4q3
	 cF508cWj9FLcTh/wdHxWa8Rv1g3eCfDC0x05SCLw=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing file folios
Date: Tue, 15 Dec 2026 12:26:36 +0530
Message-ID: <20261215065636.3559103-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065636.3559103-1-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 49480100012
X-Rspam-User:
X-Stat-Signature: fwm5byuikuzc47c76bkn9ux85cgcmfe7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797317829-683456
X-HE-Meta: U2FsdGVkX19cbIfCuJ1p0zrqob2NFf+sWcWmi8Zuyw2sbMM8G1QGPJ5CjtELhJ77mh+zRXZkGROfF2MJKPiSHTg/VuReI6TMdocGBwIuE30IHhm3am0N6xx+SgesWbwPG0b0Yfy1LqQEfgD2GnZkMqKQ+OVLLGEs+5nbhdV7ieKZ/sbTaT+nQmH5CmF7xHQfxsW8wmhU/GSzY1aX+WtjyGbQuPFwyglNtNTJMqBvDGe5Hw6OCX6g8lX9mAibWk3G1FmjUqLhBuBbozi08bqJHZgDj9gw9L7NDpmF+cJUHnJ/zWFP+Y9absSNGBLqYMBp6d0NT8w4DMc9Ue4kkgncCUbCIv5qU0NDsk1M6aQXo16b7l9Nf4ZlnwsjfkYGejt2CCavLaBYudZBpBzGwHnBX7pBQDN5ubkqrdTjdbd7PmBUgxbn6wbXH8yO4U9qX1lvf9BCmFPASqZTv0FzIZM4luc07mNtggFkkw3LvfeYwEBNuoVdtD/XCkrOxLjaS46PBe/3td9FP4ZpFFHANOgRjbYo0o2M0AsMnyFwIchaGfMo8xpKk5lL5MNzs7T37xWYMijj3snVEGHtX37M+JUlZGLKjm5DVo3gCmc7cQL9fYRwg+w3grpKDaATmZ2j86wf/bA+kAdjjguQHMYm5trs8TcbCWxJRDwq8ENov2A+mievEdvvhX9MLI2MUUR6DMRHfvo/9vrvJVLqHRvWEO6+7wsYdedfdi7TW9A05LABJycbl1CbkoXnV98m0P8sGB659Mc1AqjjEjXu4Owx1QLdkhIuUvZNSWkv2jo/rWp0INbbXNKdaX2Sl802hwjKxSYMMvfWicgsjoTHs66FkuvFy50CpIzFAyeS3y1PAU/S4g6U1oPTCnps5/u/ZBJq1sR6ynkjrODemW86eA1hBfZgUb6xuNGTq16ov9twGX7sM+V5CPrfuE930q1uCDYYOuNSy7/8ZCux2ZOB5jk4grT
 iYQvo/vA
 f024Vm4VSQPG9p93y7i5VPtpn7HazE5r5/1QmQdqrlQXrB75yyWIytOlzWVQoO5CsFtVXapSN+2l+byIPKuqQNVtAPLPu4jDI3DWFhk7THDyELxZl1Z/VHtJCiM7pTMPx9nBdu0Pnx9YdOskALHaLcJQZL8PLpthMfbRjTBQuDcIrcb2tqfN35osBqxZIYL62yWUEbMwEX+WORWuCj7aATYCwlw94BdzsiSRS3Lfbm1SV01zs9da/JVwmqO90LFmpL2jgfnRxkTbCL9JoP0fYOHutn6Gtrspt2nwa9q73nhvYjxD6TgAfRvgJz7eCmmODKjj4atvoL8Q/V0NpTDOojJuHA5W5XA5Ru4AhPGY7L+42ukF+qDTa2Q1ZnNoLInEy37sg4QqCP3AE5HXxOZIdVA0jEs/jk+26PCn/w4TiWZUgSriTdLR6S39Ym9iFSWT0Nt96fW5Ax7DFqE3T/EECMbd9iCENwoCmUdIc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A file fault racing with an invalidate would normally find the
folio in page cache. But then, an overlapping invalidate could
remove the now-unmapped folio from the page cache while the
first invalidation's TLB flush is still pending. A fault can then
install a new folio before the pending TLB flush gets completed.

Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
takes care of CoW paths. Extend the pending-flush checks to
non CoW file-backed PTE and PMD installation.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 mm/memory.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index b0d84acd5e22..94db0d0681a1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (arch_needs_pgtable_deposit())
 		deposit_prealloc_pte(vmf);
 
+	/*
+	 * Concurrent zapping might have dropped the PTL but not flushed
+	 * the TLB yet. Flush before installing a new folio.
+	 */
+	if (mm_tlb_flush_pending(vma->vm_mm))
+		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
+
 	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
 
 	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
@@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
 	}
 	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
-- 
2.43.0


