Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D59C3606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LoU8Z/bx
Received: by kanga.kvack.org (Postfix)
	id 022D06B05FB; Tue,  1 Dec 2026 12:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F160B6B0643; Tue,  1 Dec 2026 12:07:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E043E6B064F; Tue,  1 Dec 2026 12:07:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6AA096B05FB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:07:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DA36DC0FC1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:32 +0000 (UTC)
X-FDA: 85496045544.29.527A130
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 9F366C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="LoU8Z/bx";
	spf=pass (imf28.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144851;
	b=mwokvf++cooMieaMJOiXhTN8D0ckWPf1K99ZK+6VBWjlPuYmDIC/PP6boVJkubx2A9x2Yp
	ZFjZa6Yl9QD+MXqadEzhyE0R8KkjgV78WJgLj0WpA1TJ+HzXDRLdJrzlKra9exdSNo2sdZ
	qB5zLWVfNMtENSq2W4jHwcSWaeFoE4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zK3CjAXo0oSKwM7NSiJ3PhswXdNhU1qzMEn5Im8rxlk=;
	b=rC+ePwli2AezawuIYWSn1HEvsgSv8x2qUAggGrg+JIdN6b723cuF2cjPBKgCh6IHxt4EVP
	QwY1VCbuQCbQMBkGmo3vBKE814H9KkUgL5kupvIFLKorcsijkvhYeapbWwSc+/OKN1Hbdw
	c/JyB3UNQ9jhCystW7PZXY3fz0ddB9M=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="LoU8Z/bx";
	spf=pass (imf28.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0E6711575;
	Tue,  1 Dec 2026 09:07:27 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 696B73F7D8;
	Tue,  1 Dec 2026 09:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144849; bh=ZUOtHaKpKXRsqu7J5HMUHVTiSi4TVAXclR+rpmcwPXQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=LoU8Z/bxZTHr9t4uP06WG+nsVj7jMPMi93qShPpd/fg+ejcGZ2WIA7A0r6Yn8GVX8
	 DWq7JBxBajrlgjDZCkvXjSAEdyAxB5YLZIEwyCbRSObytbNbsgW458/VYpfzzG8H3K
	 l1m53XwrKNYaV1FbK+n8Yzmxunql+pqPwNtKxAnw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:03 +0000
Subject: [PATCH v4 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org, 
 Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5012; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=+txf0O8iXDwIXN3IaP6VoDLJrO3CnXhMw2oc6mqN0Ac=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv66DUagzVBPQCJ97KWUoarnhrKKf1RTEs394
 gQ5k0T45v6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+ugAKCRBt1cPRWsUx
 M0UWDAC7+qn4/2uMo9Fr4+lcwfZgI0Ap5tm0k2xQwGyiuKzkRYdyIxJ3m9lUGKQfmAFmoUVCC9i
 r629XzcQKcGmGKeb5sVDXYcOQUuUw06AVdT/y07HBv/JYyDUTs1moyEBOloIyWiLxaMKo2mSPEb
 IaKOfYSsXd75Jk9pHHXAyYVhZ+iS+Uiold5DGQg+/WQ2OyDE6cfTIDeGbehi4yQLB22atUkdrR6
 4GCrRTAJ63NnANB+m87P08o8pFDBhv1x6SZW3KPHObRbeuPXEL/wZpf1kTVEbuFze7GwD5Rs5ve
 GmTm7lPb1YqxWRLvKjJW1m/gj2Jgc87h6avgDdzk/K7WRtn/2FOoz29sUzsJ9nT8ELM3vYpaE+2
 w74dQwyVM9ccXmQjSjnvP6AtcDL7EarQYy9Hc3dDx5QBupr/QBl+cEcGGBMDfgUZA2nM1IAKae4
 uA+QwOwiX+JRSYRhMVzNFxqA/IDBjBwYGNEOVjru4MxS8uWQaXhgbrRA7ya99hbmLqNlw=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 9F366C0015
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qig9kerfhd4bwg1mc91i4rethebmfnxm
X-HE-Tag: 1796144850-147503
X-HE-Meta: U2FsdGVkX1+myljFOFZU0Fdr6hMcU0dXHFsqyEn3QhX438PVfj+r6E1jEZu2iQTiQdKHRd+WwMFeQVnGQxAzuE94QD003JDQ+1cQTi/RpTywakf/8TNSmc/s7nl0llCNSOHkYKwBIXpIxmdrCr+ccZtW7cPcB5uWQXQvMiVX5VUyW68HwUoonugKIwiKrc9b9fL96K05kj0/C+EzFjoP3g3uZNpCxcvsPXFUledDmwmbk+bH61C04tQYlyIodnWD5/kbglrC7nhOkxEm5V47FRvc7Njb/h+giKrYbGop3pxFAn6vO/AXg55DWuJAoayfzbJ1K60I88S6hMQcZDEfh1oyDCNS6lsjnmqkQnkYZJ/d5ZElTSNJ9NNnNAbLWdPwTfhvqEXrI6/vA5m0UQT8/HJL5SOPyY3FbMXCDjMW1oJqPHckp3XUKUiZRcx5fmI+WyeP/MEjyfmZ9PwRxsfcM7pu4DFqYZKxRcqms50cbCCCevRvvTtOKLRoGID1CXrfrVQ1m9NCbbxLfDVTvBEfxz2aBXE9k2n0tYAb1mHX947r3w5gPV/7k0c/KwViMYSb37yYuQNQ4K1ZLTi852qQ4LONUlCO+vsOko10qqMEr+QvVyih1JzAtm720zuxCaPkQg0ZWRpXpjuPCvdRQpCmrvoRujc7jJlIoh7OTDMXrRjXR5yb04dg7PwsNJCgmzcpGf6C6XAg6MUpn9cvpsNPkyOgSin6JB/PKv9sAv247mB4v0h56detb7LjUO2gsXGAZDpO5Sm9/6Mj/5gzlGEB2ehohnt6RBNUJpWmg+MMfHKSBi0NWTi8abacUNRPcZkqTh4HgL/2hiM4oubtRqJrWNeA+UZ+RX7zA91GoEHeGp5zO30//sia0Qp6RxlQlYmopZQDfbB7uo8zC27e4iR3STqQm/GBx+9A8hf0/XsAbVGmxFwQBL1dZs34DxQzKpEOrMMZeukMV1r+u2gfz6z
 b3KAYGNP
 P9ONJvMZceZqTvKMq9UGMLdollwprR0X52h7xCvMWf/UFUWek+ru1iOHcqUjySF3nqN3bhL76ifG6ARuGR5zE29+Mu5cB80FnEHzB2oP0cjbDlkdTPHm6v4VimvNS66NlDtsQxxHEO4IfvvqAtkT1o0CWKn9Cmv+rn16bLJHb+Pm4qd6cjHDEsQXpGrMpKnKPQ90qXHem5OZv3pVIiygmBTmvd7nZqpgPcEhIo7r5itXqH7OYJMWEAE2ffHLOJqfS7WYZEgelXXkgWm/0UsvS3EdrIkVkLsUqs5M1nNJDRUgJpDccJiBCK8UbyQCfqNM0vg8Jp9VHJqZOEhSLmKDAQ/L7vFx3EZjV3g6xON5A0hztemB7ufYirJnTjUi0ENA+XdkO3ftCi/wrtYDNaOMhIj2a5bEo8vv+SQBcXFfBeyRFbBB8UZ/YBC3FuD3p69VXw2NgsWnoKGSgbu27KmRKwimd4kO/Bu/7cfHBc6m+GX7pcMJ6fBJDDVoV4cQ1P5kNuaXbSIWSrTxiPX0rjOdkXQ66fJ0QXYF0XCaOc82WrcxtPDo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

The default helpers fall back to (p4d|pud|pmd)_offset(), passing a pointer
to the stack value.

Let's provide variants that do exactly what (p4d|pud|pmd)_offset() do,
but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
pointer to the stack value like the default handlers would.

While at it, drop the arm64 custom variant that did that. As it documents:

	Note: reusing the original pointer means that we may
	dereference the same (live) page-table entry multiple times.
	This is safe because it is still only loaded once in the
	context of each level and the CPU guarantees same-address
	read-after-read ordering.

No need to document this, as we will avoid the double-read next.

Consequently, the rechecks in fast GUP now read the live entry instead
of a stack copy when a page table level is folded at compile time, so
concurrent changes are detected again. This affects the pud leaf
recheck when the pud is folded (e.g., arm64 with 3 levels), and the pmd
leaf recheck plus the pmd recheck in gup_fast_pte_range() when the pmd
is folded (e.g., arm64 with 2 levels).

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Cc: <stable@vger.kernel.org>
Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm64/include/asm/pgtable.h    | 23 -----------------------
 include/asm-generic/pgtable-nop4d.h |  7 +++++++
 include/asm-generic/pgtable-nopmd.h |  7 +++++++
 include/asm-generic/pgtable-nopud.h |  7 +++++++
 4 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a474c9fb485ad..4ed6c2cd91b30 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
 #define p4d_clear_fixmap()
 
 #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
-
-static inline
-p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
-{
-	/*
-	 * With runtime folding of the pud, pud_offset_lockless() passes
-	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
-	 * will offset the pointer assuming that it points into
-	 * a page-table page. However, the fast GUP path passes us a
-	 * pgd_t allocated on the stack and so we must use the original
-	 * pointer in 'pgdp' to construct the p4d pointer instead of
-	 * using the generic p4d_offset_lockless() implementation.
-	 *
-	 * Note: reusing the original pointer means that we may
-	 * dereference the same (live) page-table entry multiple times.
-	 * This is safe because it is still only loaded once in the
-	 * context of each level and the CPU guarantees same-address
-	 * read-after-read ordering.
-	 */
-	return p4d_offset(pgdp, addr);
-}
-#define p4d_offset_lockless p4d_offset_lockless_folded
-
 #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
 
 #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 1cf739ee38aa1..9a912545a7b92 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -36,6 +36,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
 	return (p4d_t *)pgd;
 }
 
+static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
+		unsigned long address)
+{
+	return (p4d_t *)pgdp;
+}
+#define p4d_offset_lockless p4d_offset_lockless
+
 #define p4d_val(x)				(pgd_val((x).pgd))
 #define __p4d(x)				((p4d_t) { __pgd(x) })
 
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index ff4235cf84d77..be7f6599d24e0 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -48,6 +48,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
 }
 #define pmd_offset pmd_offset
 
+static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
+		unsigned long address)
+{
+	return (pmd_t *)pudp;
+}
+#define pmd_offset_lockless pmd_offset_lockless
+
 #define pmd_val(x)				(pud_val((x).pud))
 #define __pmd(x)				((pmd_t) { __pud(x) } )
 
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index eedee8e3ad68f..68df1a06b570c 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -44,6 +44,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
 }
 #define pud_offset pud_offset
 
+static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
+		unsigned long address)
+{
+	return (pud_t *)p4dp;
+}
+#define pud_offset_lockless pud_offset_lockless
+
 #define pud_val(x)				(p4d_val((x).p4d))
 #define __pud(x)				((pud_t) { __p4d(x) })
 

-- 
2.43.0


