Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 530A5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MEpnqWwp
Received: by kanga.kvack.org (Postfix)
	id 52E5E6B05B3; Tue, 15 Dec 2026 01:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 506C66B05B4; Tue, 15 Dec 2026 01:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 444696B05B5; Tue, 15 Dec 2026 01:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 232286B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:57:06 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 909CB40619
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:57:05 +0000 (UTC)
X-FDA: 85545310410.19.2E98F77
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id D4A7520007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:57:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=MEpnqWwp;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797317824;
	b=oU3V+Zg1GVCHLVxwefTwhUFFCKpyx2Cor7GNjB7LDUHsj9MnooAk5TgQ/FE9ZWQS2wZ0x2
	9oW8kL9L93rtwY/713NAmk5bQA4UG30TVTj3emxs+y1n6kR7dqin2h1pid6cooqJY6Yz+O
	pUR6yT14x65ulzmBhT/J+mpkFIlfYA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797317824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dhv4mj5yjWWbwHcAehDUD5dmhgne9aT3CDPJX1fwOX0=;
	b=ELjjYnPxaGnf71YGMWsV9EE4MgTwI730O/iGV/MB9QR9aayw1CGMWxjA2HS6fLPzhzTsV6
	855qoLI2MP6c8YTB3Q8qnQ6U4YoPkv7BsAzWhXqIX1mxwnRXYmlpp213vVLkAIgH+SzGOJ
	rvdcTQqdub0jQyAXzZRWCd49++XF8tQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=MEpnqWwp;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48CC81692;
	Mon, 14 Dec 2026 22:57:00 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id EAAF43F86F;
	Mon, 14 Dec 2026 22:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317822; bh=l5qpUA1+p5sa4cDwygo+rmByBLqcB2x5yE6BMP6N2fo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MEpnqWwprga3t2kekbtR4Gt31A9YspIt5U2txPxrEf3iq5yllpM0YCiJmWiXmkLiU
	 Gop+8kBX1tzc1AHCayvKhURM/G4sRTDYXJcuOHKtiq/kC8rVf6rO6JR4fnwJ8lDu68
	 OBQGah0sk46ZWGQbPVO9O7meYeJgs/FwkmwHBtPk=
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
	Linu Cherian <linu.cherian@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults
Date: Tue, 15 Dec 2026 12:26:35 +0530
Message-ID: <20261215065636.3559103-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065636.3559103-1-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k5s5fjpmb577ou3bj98pfxydj8cqspi6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D4A7520007
X-HE-Tag: 1797317823-432112
X-HE-Meta: U2FsdGVkX18quC5i8/Mlm0c2T6la7EGj6S9pLE3jQ+dWGn53iAvfd9XEaxx9f1yka87zXdkEGNW52Ek6PaT1V/Q/Q3hsJJQW0PhzaEOh+jZmHXzMrk+185QjPThdLyLDI7fBkOQE7zk4187j2n/CSmPMyh9LWo3W0meiRwFiMqb11DUMKeXQzKm7o24bVZcu7s66LVZ//lCLQJJk5+R3PzV+/TiNRV/Wu28D3VbBL43uHRxYCfwdSHYKcDwI5WAUiM3+eP0TQs9tLcKEJn6t/dZiRsDyy/t1ITtq2sy02qVmjPhI0zn05dSlEsDns991QWyfi01KBQVuxUzvyR0V+S6AdhZW9BEGyeQBguLNUkC3nQbWdNz3YxTuFM+dLfNkv0f1L43DplMjjeeIty1kr4FmtlNQsdCLkpNB5E7YSY8tw/pTFKtKYUI2SRT7/IADgmkHKP/xfAi233Do+aPuKSNEeoHbbl7mYhmDDbshA39T+vwI6C0p2ABRfyqX6we6hEajXKe8FcXsMq7Q6SAXBVeSBIFldtVgbm+2q+XQrDISYx4EEUiCNJpaDYiC1OjgxJIG2NXm/qq8IV9uBpHvkYuHXo24In2wa6xB/+WJSCoJQr1G6FaatZ06iMfoDVEzcOidqjO+VHQChY7tUeT6eIPoMOVYJV+oZ5yYpu2yDqsyc96YGZoU/2aw5ZWPSxhXwLjGOHZksfCB8kVCbOzwqcTPi1ZntDV5NdMHcW/jjOZ5QkDdNtvd37z7AnUsNemgvbyIuy69gGWRk806jL7vVdFAsODOnX/AU52Nl1GLd3a3oicutaDsPd/mCztACfCpLzJkTzslvAd9PP/4i+ybRSnBeVTieK6/rPY7tJTwNIBWfoOQvtwro7WDZv755EgaMpoliR8W+fFj0B+YQVY/Sz/4wD+td5SNhWeGL+gVroatzdgi5F2Y2xyBUsn6xYsTCcOHxNgVo3ZSdJq+GmA
 t+ApzFyI
 AD9EbGAS7J+atNmzBdH4nN4cAlN6aNaUROou7Hf6HcNykYQNdlftgLYz59I79t+qBKycfQNbfln/vja3XHQhRcwWj56mDOecEKzWxIxRs7cHS6bJ2k1eKMZUMr6fth8h/8RC4mR6iMnuQQhRdRrBEcjjE5zyK85MJNXVrdoPSZETcXScWNhEBR1HDmo2iAje6FAripKtmUIvrysd9w92BwwtCpy57T9wAJfktHVHvhTCOK0LB7VydoJa+7s0sbK3631/svNvxLa/plpfbTvWT9I2UUIVtzwwcN3lU/U5uvPiSJJn6q6maSR5RdUhjWjpDq6/iPHGVqF2hBDS3JpXv+cistPTcBXWnQS3eza+gHh9dfTAvNTplPXT0pz+Jn2N5kPHNungOsKTfC8J1Xr81/z88FM/m5GP8s7HXiRQkd59jUtIEMJavj6j+h2xpkdkxId9dh8E3Z7KIpnipm0XEgxhuyZKgCUKzsqMPlpzjzSmT0XHUfZ7AxNxH5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
flushes pending TLB invalidations before installing a CoW folio, but
uses flush_tlb_page. On arm64, that issues an invalidation with
a level 3 TTL hint. This can go wrong if the old entry was at the L2
level (block mapped).

Use flush_tlb_page_any_level for this fault path, which defaults to
flush_tlb_page for other architectures and flush_tlb_range for arm64.

Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
Cc: stable@vger.kernel.org
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/tlbflush.h | 3 +++
 include/linux/pgtable.h           | 4 ++++
 mm/memory.c                       | 2 +-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
index a05520d3a013..d318a1d4cf7b 100644
--- a/arch/arm64/include/asm/tlbflush.h
+++ b/arch/arm64/include/asm/tlbflush.h
@@ -66,6 +66,9 @@
 #define TLBI_TTL_TG_16K		2
 #define TLBI_TTL_TG_64K		3
 
+#define flush_tlb_page_any_level(vma, addr)			\
+	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
+
 static inline unsigned long get_trans_granule(void)
 {
 	switch (PAGE_SIZE) {
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index b920984c4c4b..727967ce2613 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
 #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
 #endif
 
+#ifndef flush_tlb_page_any_level
+#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
+#endif
+
 /*
  * When walking page tables, get the address of the next boundary,
  * or the end address of the range if that comes earlier.  Although no
diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..b0d84acd5e22 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		 * the TLB yet. Flush before installing a new folio.
 		 */
 		if (mm_tlb_flush_pending(vma->vm_mm))
-			flush_tlb_page(vma, addr);
+			flush_tlb_page_any_level(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {
-- 
2.43.0


