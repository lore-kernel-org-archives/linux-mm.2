Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12B21606A686
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DlFAnRPz
Received: by kanga.kvack.org (Postfix)
	id A85446B065C; Tue,  1 Dec 2026 12:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5CDA6B065D; Tue,  1 Dec 2026 12:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94B636B065E; Tue,  1 Dec 2026 12:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 551D36B065C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BCB22140F6C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:32 +0000 (UTC)
X-FDA: 85496048064.22.211E675
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id C13A84000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=DlFAnRPz;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144911;
	b=xLdBXk+FJD6ZvEL9Ls2banY52Chqk5Tt6nIPPZdOOZqt2w+mRku3rkD406NFtVQY68xTP2
	KoDyzezOEWXNMTNkTYhHo1diCJZbqYLANZ2ipb9zQJluuXwn/7IKGudnpp43ygGVuyIhk8
	IIH1nOFwIynCLUkyG+wljgVkSkraND8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BuVFL8emapuquS/eniv92oFYsPTXwlPGhTFRZzxcPHA=;
	b=MT/9h/0B4W8Q4O7jkLkS7JAKGa155Wv43o5NKwYBWGl84yP1XC06K9QC1S5l/k8rAAUJJ2
	FMvtobzCl07ct8LpTgv+864c1TdORt+WW3DlRD3cYBQWoh3NPtLSM179UMET0GJH9Jvy11
	65wsK27O0qgoBXbMT/Ug36uQJZYZU3k=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=DlFAnRPz;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 047F81BB2;
	Tue,  1 Dec 2026 09:08:27 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5EB843F7D8;
	Tue,  1 Dec 2026 09:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144909; bh=RmHl4BJrNMzQpK2HJVnbL7FMw6i+U8A85QUt1jDefmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DlFAnRPzjTpcS+1jt+NjyY3lxKPYXzbdBs0fQMuWf5bHnyRG37RJPfHx2q6jTEuzF
	 KXNZZFNqv6C1ZqI6akK8/F/KxFNdlFXcY5p9h3Hk6ylFqGKKHGl7uXJU2VZqLVDDuH
	 yEHTmIQSsrxVn+7pIjMFsfSoCyf7ecIxiEphGCeY=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:12 +0000
Subject: [PATCH v4 10/20] RISC-V: mm: use proper set_pXd() for generic
 compile-time folded patable in vmalloc_fault()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-10-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3896; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=RmHl4BJrNMzQpK2HJVnbL7FMw6i+U8A85QUt1jDefmA=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6+zxlw98HoxRNAGuTzUBWD1DCQVX60iCL88
 THFEwcbRxCJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vgAKCRBt1cPRWsUx
 M40ZC/0cDiupg9MzvY/dcXcfVEQh7gcXK2vCn4PIh++SkLQsNPlFz5leD31hB/jXHkggajwRyYF
 hi20+PfKGqFL6GXSNDNhtLEIEBBOLBVduwFWRWfevVQiFJo82WQZPN4+Ld3eMpekF1zP0DjsXkR
 lftXnIh/vpO5M88dZmwQDxQkC1EFe/STcAE8ru/uoMvIubaRoW9fvZtVLOZ2xR6A1vtIMBLI4Js
 Yf+f0X+z/zxNmYzLDnid836OxMfVrj5ZBDvQTXvAXOOvv8lsNKy6CIGgn4ixiU3LlB+eKMowZfE
 Pl7R+n6lQ15YTN9VBNOGi5nFXAackVwH75ibljXoJYUK2UAAur0UH4NBkVykmhv2G5XWMJbSkwb
 2jVIZ7uN6/0CJ8gO6/UP0XZm92Nd7lw9W6t8R1GjO6+Jm0yKUGgX1pm8XExoE5sE41K2iukuq+5
 5FrgXy6xPad5h6qaUS5bu7TDqKrzXgLjxH/H6UQfOWi22eqYafvh3oYHw/0JSVphKvkzs=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: C13A84000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bpdj6q95knis3dnwrqs11zg6wxi4isjf
X-HE-Tag: 1796144910-924515
X-HE-Meta: U2FsdGVkX1+MC9otqyvd/tEh0s5sIiEf1BdelMWJ2bqTDeOrsUyJ3Rszh8WAwTaTSNQPc1eS+Jqkoaky9nxIvLTz2UmjwPnWswj1s5BrR/ChRJXYO8rZ9A8oUaFrTTTbetl9+oP8zQ643BMlcX0kjfKYgp1XJSqkMcj/12YXVg2VWuJ3WiFyEKx+gw986aN9MfmeLLxab15gkQFFYUSYT0cxOhRaIm5VUXxqTh5LNuTFza0tL8HHxroiryiOogOBDarLY+dHy6g0S7iYkCUBHHCnpvJOpnFDY26XIyxNNQC3WqCXbOOzuuXzibw7hbUpSoJsGFVUFDC0nM72mF0WHwbr8EQCCDVklzF8hFG4OevIaUhFCa1lGgPTL/HY6LvKE4oiNdAJGMjXiFZLHW/iU3CnUryyTmL5MST1SVzGygU6YgPbsRKUdw9B2BtQn1brbPV6tiLHj+ad/AQJ54TKRCKlpbTAfUgdUR59HJhM1m2NSzklCq2aMpkADvt+uVkM08sHKYIECKtLqSVdhK3eNarsxUkuVP5DGxXt26vtR3+vb2LWNqwkQrpeTWrXuyFY4g0+4ddNLmpgwfK+gbbE6ffGtHTFqnCYvPKqcQ2+26vN6joLniNnpKB9o+dZqC9mIE0UWvofMj1l/mF9a8ABkhlouKNjLa0K+D39udVZyPm8SX5jYe06zOGEbQRVLJUBDUPGRxyyWHWl7ta1N/kKsmayFAvbTmOgRETTlFR3AmPtu4YM6cZyzR/mMxS8GH/aatziIwAPzRrA50OKpthe2jFuwvfKt8mkDxDEIJ/kcfllqQFHUUE40Vn113KvfrN3Is4jtfabm9LB6G+oESmD1urH3gQtdGxwpj+b3hpa5T02EMqCIgFt73GlOVDJQ5Dj5l5UIFU/dHJUsQGOqKB6IN+4dmksUo1rJ1itAjgP0dXfJyo8AE05gEcDzR+5kt33zefMgB8mbCOiUHr/7aA
 GIbxkLlm
 My3gEyj+CyikgOvs7cjPBSpjFDokT72hMiYN2nLnMfYagNukB/dJDMJCDXyH7iJYMEVvQqXTWbXyUE0a1fbmUck/JlfRwdpCk8/WCGe4fibGFYQ50pDoA8v3YuWeJzgD8PQbciyH9TYdz8L5fWarGN5G//nq0wfoXEQZ1M76I5azyw2OFuK5JeauFQuCAiZRsKcxH67fsynV26W5bG+mniVPbqnEljRPm1zNQOZBH42vOi5GooeA6bDW1w36beqgHnHJIlnhPRolJuNQ49ND7LgIrcg5mZrrLJaN+0t6zc8Ggoi0K1hL1wGNfNTG6vnY0crlI2RarnWVksddMQ0Dy3WvWA/amStrOAZmC2/mL7VvxrBrQCN6uzzVFExVBBjdEYLKuqL9gHV7AqEJ5OBlIGmwL+nOd6yHdWQfKX4eFGfOpdaRa74OjM7nhYDny8Mp0RvZ/pqQTQXS8YVNzKZbXIXlGqVdAbBlkHVw9nO0xBq4B7xkiT18t+x/P+jzLXAdN1ButGdWjSdcdOfhF7agsnxaq+hCJ9fnoZ++45ik2NW4jpqM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables, making it invalid to use set_pXd() with the result of
pXdp_get(). Instead, the appropriate first-level set_pXd() must be paired
with the corresponding pXdp_get().

Therefore, call the appropriate set_pXd() for generic compile-time folded
page tables so that vmalloc_fault() continues to handle folded entries
correctly when checking pXd_present().

There should be no functional change.

Since most architectures use a similar pattern to handle vmalloc fault
by syncing the faulted entry, it would be worth cleaning this up by
introducing a common helper in the near future.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/riscv/mm/fault.c | 52 ++++++++++++++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4f..b2bcaf10d13f1 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -167,14 +167,16 @@ bad_area(struct pt_regs *regs, struct mm_struct *mm, int code,
 
 static inline void vmalloc_fault(struct pt_regs *regs, int code, unsigned long addr)
 {
-	pgd_t *pgd, *pgd_k;
-	pud_t *pud_k;
-	p4d_t *p4d_k;
-	pmd_t *pmd_k;
-	pte_t *pte_k;
+	pgd_t *pgdp_k, *pgdp, pgd_k;
+	p4d_t *p4dp_k, *p4dp;
+	pud_t *pudp_k, *pudp, pud_k;
+	pmd_t *pmdp_k, *pmdp, pmd_k;
+	pte_t *ptep_k;
 	int index;
 	unsigned long pfn;
 
+	BUILD_BUG_ON(CONFIG_PGTABLE_LEVELS != 5 && CONFIG_PGTABLE_LEVELS != 2);
+
 	/* User mode accesses just cause a SIGSEGV */
 	if (user_mode(regs))
 		return do_trap(regs, SIGSEGV, code, addr);
@@ -189,39 +191,51 @@ static inline void vmalloc_fault(struct pt_regs *regs, int code, unsigned long a
 	 */
 	index = pgd_index(addr);
 	pfn = csr_read(CSR_SATP) & SATP_PPN;
-	pgd = (pgd_t *)pfn_to_virt(pfn) + index;
-	pgd_k = init_mm.pgd + index;
 
-	if (!pgd_present(pgdp_get(pgd_k))) {
+	pgdp = (pgd_t *)pfn_to_virt(pfn) + index;
+	pgdp_k = init_mm.pgd + index;
+
+	pgd_k = pgdp_get(pgdp_k);
+	if (!pgd_present(pgd_k)) {
 		no_context(regs, addr);
 		return;
 	}
-	set_pgd(pgd, pgdp_get(pgd_k));
+	if (CONFIG_PGTABLE_LEVELS == 5)
+		set_pgd(pgdp, pgd_k);
 
-	p4d_k = p4d_offset(pgd_k, addr);
-	if (!p4d_present(p4dp_get(p4d_k))) {
+	p4dp = p4d_offset(pgdp, addr);
+	p4dp_k = p4d_offset(pgdp_k, addr);
+	if (!p4d_present(p4dp_get(p4dp_k))) {
 		no_context(regs, addr);
 		return;
 	}
 
-	pud_k = pud_offset(p4d_k, addr);
-	if (!pud_present(pudp_get(pud_k))) {
+	pudp = pud_offset(p4dp, addr);
+	pudp_k = pud_offset(p4dp_k, addr);
+
+	pud_k = pudp_get(pudp_k);
+	if (!pud_present(pud_k)) {
 		no_context(regs, addr);
 		return;
 	}
-	if (pud_leaf(pudp_get(pud_k)))
+	if (pud_leaf(pud_k))
 		goto flush_tlb;
 
 	/*
 	 * Since the vmalloc area is global, it is unnecessary
 	 * to copy individual PTEs
 	 */
-	pmd_k = pmd_offset(pud_k, addr);
-	if (!pmd_present(pmdp_get(pmd_k))) {
+	pmdp = pmd_offset(pudp, addr);
+	pmdp_k = pmd_offset(pudp_k, addr);
+
+	pmd_k = pmdp_get(pmdp_k);
+	if (!pmd_present(pmd_k)) {
 		no_context(regs, addr);
 		return;
 	}
-	if (pmd_leaf(pmdp_get(pmd_k)))
+	if (CONFIG_PGTABLE_LEVELS == 2)
+		set_pmd(pmdp, pmd_k);
+	if (pmd_leaf(pmd_k))
 		goto flush_tlb;
 
 	/*
@@ -230,8 +244,8 @@ static inline void vmalloc_fault(struct pt_regs *regs, int code, unsigned long a
 	 * addresses. If we don't do this, this will just
 	 * silently loop forever.
 	 */
-	pte_k = pte_offset_kernel(pmd_k, addr);
-	if (!pte_present(ptep_get(pte_k))) {
+	ptep_k = pte_offset_kernel(pmdp_k, addr);
+	if (!pte_present(ptep_get(ptep_k))) {
 		no_context(regs, addr);
 		return;
 	}

-- 
2.43.0


