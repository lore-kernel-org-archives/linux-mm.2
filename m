Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90EEE606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KFZ2eT/N
Received: by kanga.kvack.org (Postfix)
	id 6F9606B05C8; Mon, 30 Nov 2026 12:20:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D0BF6B05C9; Mon, 30 Nov 2026 12:20:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C0166B05CA; Mon, 30 Nov 2026 12:20:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 352316B05C8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:58 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C1A70C0B5F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:57 +0000 (UTC)
X-FDA: 85492450554.13.0F069D7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id E8914140009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="KFZ2eT/N";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059256;
	b=0jUMQ2mYzRoV/C+HWIfAqPMwV2KlvkKItK3l6X+8PTlnxw7GKi+cEUbNSfkA70hVqq2fby
	3J7GojoG/RTRdwZ0prSNpkXG/F6Dz4dafza4q1LQ4PBnntKJ+/EEX0guuLlCT7njXG8wZ+
	wV1NvmdxMXE/6AoTQCzrOGLYGcWUWzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JQeg6N8tF3c2ZKXl0aeVJdIb4rnpiEyWbh6rBzOCUVQ=;
	b=6QbgVJXWlPyeOZjc/l+1/VlGyEwuOP8fRnmcLU2QtEoAv5hlo2ubJSQxq5bkdIIa0Uf9od
	Slti5Q1I76THuJBMf7hPvwkwTkwET5PjWdft/6WA41orpX7LiLqm1tyPJ7iYF8roJEN9FB
	Sz5Mmto2HQ7fCwpQMz3pVxy6Ulnw2BU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="KFZ2eT/N";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 645F01655;
	Mon, 30 Nov 2026 09:20:52 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6985A3F871;
	Mon, 30 Nov 2026 09:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059254; bh=uF4DfWzXa9EkGf1I0Bn2aL3RfBnTbP81TBjbavbJ8QQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KFZ2eT/N53R0thI4xmquqL+OWvoqyUhp0vS1nsSmnx3EOzeauqsfNp9433LzMInB+
	 1vkg/6x7bWdgLL1SmYM27g6Frx+cD54YQawXSh3Dg3b+4BWlEZk3wN70IcuYaU4QDZ
	 hdPCz6Q45TYFlpnmeB2KCH7IQTyZxrmvP5JCQagc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:43 +0000
Subject: [PATCH v3 10/20] riscv: mm: use proper set_pXd() for generic
 compile-time folded patable in vmalloc_fault()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-10-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3753; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=uF4DfWzXa9EkGf1I0Bn2aL3RfBnTbP81TBjbavbJ8QQ=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/68xENs4Gwyd365Ov44bUGcqSo9TrpWawVV
 9W8Mfdlep2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+gAKCRBt1cPRWsUx
 M4AtC/0Zcrq7+GVdEAZhgvaxVPc9R+POrVM507PT004/Pk9EPCzaddCXyfxe38TVfPQeVOoMiJI
 IyAXfYJfv0/K7K3QxTFx90DYTBd4UyXRVdespY/ewkseOHfd1xxneP6IL1EHRv4Tbz90TF4YsSn
 FPKFrqQxshv8sPbi90T5x4QupC0cOAJ1E0RbI8z6YIBeaXeRqEGJsEhFrNOIsBG6k+6ULJmU6JP
 m/uS3UNQcuo22mXbO1hwZPYX+Q4sl0bkO0zPDk/tD16fJiOYzmr539zICWgpePy5pSI2ZnLq6nq
 wjMcevqgrK70bak+ca45ZhH1UcMmVjtvyq7adoOK8C39COPNcO2zJZTGZWKRRCv0pjh2GBugqP2
 pREoOCW4b5ApM6hP5RwJxL842cuWwEUpCE72UDindGU36rOYFC//zJOoK/dZcxEiwF7d2PY4qtA
 VQ5cpLrvRqZ7ABACSBsvAU7VfYkAGZJdlPkRI3KI/zstKKW23qTTfgjxkU7ZZK1Eh3s+o=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E8914140009
X-Rspam-User:
X-Stat-Signature: ot1ef3jwrnhwmyjyo1wge6ekh188hspm
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059255-464800
X-HE-Meta: U2FsdGVkX18F/Nis8gN9Yr4eEKbHEO56BMNws34Ix8IgX4q6KQk+0GO3rxyJu+5ky+3Eu1yrZALio1BIsWLHZjv81KKZlCMBq/k+rZtu0kETvb8YBag9gdLMuJ6LNls18+pdXE3okey6YIuCxwclIegyrOM0a/Iq0tTxz5h/Mz4I+h2UksXTD9XzH8t0ybPUW2K+RC3SLqsjceCr5clGG6worB9X7HYOdXOLnSuwVdxyMOspToOrhA5bAA3LAfb1cZA9cyYzHrDhTH0co5BDSJVLmm3appX415wLF+5xdJGS6z5u8VYzOD539v/ijdPTUTswt5Vws2q6xfOjUVitzkaBq4xinFNzhp3/L6x0c/UvYhgtA4GoPbcSGqlUoRi4W08FC9qRvGcaTI6PtA71W39kCwH4h4uREBTv6glbOKmhPLu71VsCQ3x6eWmZ91HGI93qG57F/W8qTj/tTD9MG7p9gtTjUMIIyM2HMqI/XJj8S0H3dCo0Nl0jqvuVWoWrNacF1I3eGC+hZg8Iya02R/gr8lr9vV1wGr0qvU9ft9c6uK3+5z1fN9hBjRZP8K0koPj+TTZcVHK30fEdPR7UZ9y884QwBvD35iwKc5rVZihLSpSGF4NK101145ZNaFyYRmZcMSBG7+Cj3eVk6/SImaov0hYAJb0tGsDhEHDfAYoLvxvIrkKgCHeIf3cQ+ugXqPDBARWt6PbTafp7U2gmCIsAkVF83xDvJTVXIlMmx75moO6nj2aIP2+13rwP8osdFLtHUIvZUe/lQlmGx5wtZsLbf84ukrmHFakBhaG+la4uCbzjS6lgUQAuC1EsXcoowtdn/8vWTLkw7EYpfnt8Je2KDklhXuiKsxPG5xOViLVNKovF33Uz8Oe0hmfW6x1+6rbyZ4D3ppVoSbV5FNEZHlG0/VpqsM/AWN0HlGLgwMxi60PbT2dyAL3V1UcK93/YpD8KseKaH9GHAusot57
 TtEgSYxX
 oBdK779zy9En+LXJM0CzOiEZgan+L/V9BWJi9Touaoehd7Qb9/NC0CTm6keXhkzKOMdorkbnVMKLvdB7YkMkaVWZQkbx8dZ6/4YkkiYal1EhT+XlwlHnycKBH/ZiR6G7dTJCqmdDsKNB3ZYzmuJE0rvj9vlLB1ZkMI0hi1DwFSYloF9e75fIXsQv+mbvJiX8wg/+e78GZcaISWeFeQ5gXW5F+iSWnilCfYT/YEoXcuUcKPj5xAIVu0N6WnbR44wE2cavMaGuvb5FslvJIty8vNGZYBinmjg9rM4SQxUmYwMm9I7gJv2guC6a+DeJwLo9QJAIZWkbnHIVEIacc8j72EDxyBDotTPbdPBqwYsHpyfv1m5+5rS3XgpH+y2snl1OCEsDh/w6GdOA/ha5GelSc0mUF7EKUXZCF0XpjsalL08Z1I71LxhPiWn0mm+KktQO8oPYLYjBgYImjClf5Q5MLh1E4cw0R8Eezqgb0Ja9IkRcXf0OHh4B9pcSk1XVXXTawP3ND6XT0uGc2VFzwQPaVwHvvcQ==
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


