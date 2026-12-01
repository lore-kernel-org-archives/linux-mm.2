Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 634D7606A689
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FNVqnFTm
Received: by kanga.kvack.org (Postfix)
	id 381946B0638; Tue,  1 Dec 2026 12:09:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 358C46B063F; Tue,  1 Dec 2026 12:09:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26EE16B065D; Tue,  1 Dec 2026 12:09:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EBCE76B0638
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:59 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7EDAB1C496A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:59 +0000 (UTC)
X-FDA: 85496049198.06.B33A7FF
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8DF9140011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FNVqnFTm;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144937;
	b=t3vMCENYAPuNPfDbYN7Ehw7moW3bfwyxwI700z1v9g/feXjNkvf0+A04b65xHXsnrSnsPF
	RJVuFOIYTvE1K6ApR4iklItyRlXn+QeaByPTcBAmxDIcRrCcA3Ihod7fQWmqze2KRYui+v
	9/92VTV3ETm7GjLVDm/vpEt4CfIYXSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cNQhPDzPapsEnKq6rFnOagU5cJC7hMWfAIdG8vpxijk=;
	b=k392DvAvZie8AZ8EfVyaeLekgpyfXiYwDBOHcgweytb/CUa9qYWr2n94GX2pmCcIZRx823
	zGMs5FBKVnAyR8EvLczfVqlZPBLQBNtJuYNy/TN67f/YL6JWd8jDusgiqkTeweDYSlHRro
	+Nldf2snzmN5vg6yVHMKBWh3E++kFXY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FNVqnFTm;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EB18B1BF3;
	Tue,  1 Dec 2026 09:08:53 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 52F403F7D8;
	Tue,  1 Dec 2026 09:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144936; bh=zW+LVKPdjPec+zHWxvx5zqVGc3fw6w3hIxNw8wx0onk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FNVqnFTmYaSFcV46u963RRZnPJ3oeDfGiLZ/HOwDshAHpgkXA2rbOkQ9qnRZUSV67
	 IdHFNvlRnOxIYEMUDuF+Ciojx+70y9N3esit96ufRhxz9uBnonYfZZmkHXTKxHwBcB
	 paVxWr/INton1rJJIjhC8nHTEf/iuZyJQISnp0Ec=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:16 +0000
Subject: [PATCH v4 14/20] x86/mm: Carve out the generic compile-time folded
 pgtable case in effective_prot()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-14-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4994; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=zW+LVKPdjPec+zHWxvx5zqVGc3fw6w3hIxNw8wx0onk=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7Anfxq4uYz3hQ06FSDV+umy86ECL86dH73v
 UM1sB8YgLOJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wAAKCRBt1cPRWsUx
 MwxFC/9rKFWPaCxArcknS69d2nZ+ABSLg+E0OOLevE3lhrdA7g82T96qZCa64yyHFDKyaWRRLGq
 xm4Rptyljg5Ynu2CBLGDyxVNxmRw0LgiriCV7JmJgB5Ztxcv79iZNW1rI8zQDvnQE6bEmBBmLP8
 f95iY1t9p0L1wUK5Xvi+S+F1ZDSpZg157ZA6KGRCBSr5G+BWX8w+apQvf1FrlaWJpM8QTS6AWmi
 19K30zQSHyLiAHdmJ1nHnkT97iimgQWZsd1v8d2FHWoPi/v+7/Ch5AAb6Fey77FwL+a7KxZ5p+n
 HEg/UjON8DfXbiMSpJG3x4fbDMCjPwqXZA9nR60bXT4lElgcOVpECpOmAy9PkT0bGFYdw/v93HH
 kMqj2pfHH5gv3mAxdeiWNM0Fr7P07WK55bhehWDeNxq8ZK9IDAPSYPjlPmly8gpr7nhQhH3Mwuq
 bT4GRoKVuiUnZAY50j8OxW9HQ1UZHlNzJVIXkYzKEpF0J23CG3FHOKU9IChKB5LT+RWLE=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: prjzdfw79pruk4zb1ety3n6kwyccwjyw
X-Rspamd-Queue-Id: 8DF9140011
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796144937-295015
X-HE-Meta: U2FsdGVkX19jiwcEAEdZzTefLqDLX6fw9u7Tek1wgKbdGALAjekb3B9GysUHyuvgf6FfdSW4DjZFGpyXNwId6c7xshMeaZlQ+6F7ik18RV2CsDmUl6R3jgB2kg3bcpi9EZ9NCVbW6L+v3W9utVCgpMLIigfkU81Bo8BhYa1IoXH96I9iV3Ge7FXyXvjmS6AqIAn4CTh+v23zY4sF2SSbQhdSxj+HSbak9ty5O/ghR3BrUAedRvu/rNKH/K6pd1SvsvO2PI5snZL/kUP2HTr0/3sLFkx8C9CPT6vtWi169Ea8YIyf1JWCdlzcu7riTAzrPJnGne4k4hFyXkk6C7NQppEktCsytg7qnYLloRxTP6nCS8i5M7JEoMTV2kqFal0CUQE5eAwp2smJ70CuiGjRPWJ+9t3GUWPrUFbMmhnLLNr4JLm8XC9IbvlJUWH7hECHhieeQ8leYwRPYwZktJGr1O3MPuwL5eoghVVszsI7Sqo8SNRP1c/+ZIwOfU19FM7vhQJn0871jfD73YikGzO4IlRtHsSW8CXToZnlipKpwCSoIbW3fUhxgyx5Tv4TmJ2Rq8dbzYR4fn8i6mgmxpaog27f7wM8/Zwu893la7xRm8oaHk7Da10O2ZZ82c6bYwRBuc7v+ldCfvXAUtI2TcmQmYAuCsZ0hCIN/fsemi2bJAmvkUU1iQgsMN5YcV/BuzgaZL35dZp7Cat434Zp6CiOqsY1zY09aIUldWGbKaXZbtVoeXo57//rM68pr9n9YkfLdLUP5CCPWFMJ640TcZVCIgj8/1QlVTkq+wxnsKyK0w88XIL+LR35b0fT1namQtqERJLMxYgzprcSYjl2P5s9fjKQZc80ZZ3HixCtRzboFxyPuDkeiUKcT33nUa0yxOz1q22Bsc6gBonFcMPKzuB/PrZDyQF09eBb/5xejWoFcOxehrIrKuxMAkchvzyPkLY170EaxwAkLnCJGoAvVtH
 S12Ez9ys
 5suj4ksZK/6Ag3IWm0yuCEh+fFlvKl5oG4qbvC1cOc4QAkdDPTrobWfWpuSWvqnB+mL3yP5FIsSjrWn8f143uHYbIFuZjx5Z1PsFSRtsBrDpEx8fRjQlL9Ugw8iarTheDCD13qQxt4QRR/cAc2BZm+2rCmsK19XfuiXP+4iY/dbt5RCeyUVhSZ0PjX4JyuUkLfGMYx8ym8+iBnovmqmDU1h2JkA4djwfwTw77hTYfM3aIP8k5ABZn6ZuW3E6IjmHaW+a4Wqn1BlLLLC8ttgh2dcY+vIkzWGLpYJk9t8Uaml+H/PF7YL2zrBVV5EHFCJ7TZ6/bpK/LBDNCB9fxDeqklR1DGIem5r1GCVS2YTYR7k8rLtXZwduCmQ/KPpwDWn+S7Ed04rcAPR/hTdHzYwDSrPCOZIzA4E/yV2v637LVtoZbjgNrCmRTblXn6riooMe8LyRRblIbSxBOomJTF7cicblut+z/B8kvVeHGOykD/5WgZ1669XUijqQKmahb7OKoGxsBj3/DfoV8IcwG5Rxe3AwxtDeKP6wLvhNAIRGxzEZhb9noIMndZiPZTQGt3v9Xm8MugBi/WtnoIRM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework effective_prot() to ignore any
folded page table entries, as it will unconditionally get called by
ptdump core with pXd_val(pXdp_get()), and the value for folded entries
really should be ignored.

For this, introduce mm_first_pgtable_level() to identify the first real
page-table level, move mm_pXd_folded() into !__ASSEMBLER__ and
update effective_prot with higher_prot only when the current entry is not
folded nor the first level.

There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/x86/mm/dump_pagetables.c |  6 +++--
 include/linux/pgtable.h       | 61 ++++++++++++++++++++++++++++++++-----------
 2 files changed, 50 insertions(+), 17 deletions(-)

diff --git a/arch/x86/mm/dump_pagetables.c b/arch/x86/mm/dump_pagetables.c
index a18a61e732c3d..2acbe41eb58f2 100644
--- a/arch/x86/mm/dump_pagetables.c
+++ b/arch/x86/mm/dump_pagetables.c
@@ -38,6 +38,7 @@ struct pg_state {
 	bool check_wx;
 	unsigned long wx_pages;
 	struct seq_file *seq;
+	struct mm_struct *mm;
 };
 
 struct addr_marker {
@@ -254,7 +255,7 @@ static void effective_prot(struct ptdump_state *pt_st, enum pgtable_level level,
 	pgprotval_t prot = val & PTE_FLAGS_MASK;
 	pgprotval_t effective;
 
-	if (level > PGTABLE_LEVEL_PGD) {
+	if (level > mm_first_pgtable_level(st->mm)) {
 		pgprotval_t higher_prot = st->prot_levels[level - 1];
 
 		effective = (higher_prot & prot & (_PAGE_USER | _PAGE_RW)) |
@@ -452,7 +453,8 @@ bool ptdump_walk_pgd_level_core(struct seq_file *m,
 		.level = -1,
 		.to_dmesg	= dmesg,
 		.check_wx	= checkwx,
-		.seq		= m
+		.seq		= m,
+		.mm		= mm,
 	};
 
 	ptdump_walk_pgd(&st.ptdump, mm, pgd);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index abe14728d280f..c64a7e8505b69 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -393,6 +393,22 @@ static inline void lazy_mmu_mode_pause(void) {}
 static inline void lazy_mmu_mode_resume(void) {}
 #endif
 
+/*
+ * On some architectures it depends on the mm if the p4d/pud or pmd
+ * layer of the page table hierarchy is folded or not.
+ */
+#ifndef mm_p4d_folded
+#define mm_p4d_folded(mm)	__is_defined(__PAGETABLE_P4D_FOLDED)
+#endif
+
+#ifndef mm_pud_folded
+#define mm_pud_folded(mm)	__is_defined(__PAGETABLE_PUD_FOLDED)
+#endif
+
+#ifndef mm_pmd_folded
+#define mm_pmd_folded(mm)	__is_defined(__PAGETABLE_PMD_FOLDED)
+#endif
+
 #ifndef pte_batch_hint
 /**
  * pte_batch_hint - Number of pages that can be added to batch without scanning.
@@ -2337,6 +2353,36 @@ static inline const char *pgtable_level_to_str(enum pgtable_level level)
 	}
 }
 
+#ifdef CONFIG_MMU
+/**
+ * mm_first_pgtable_level - return the first non-folded page-table level
+ * @mm: The mm structure.
+ *
+ * With runtime- or compile-time folded page tables, page-table walkers
+ * effectively skip the folded top-level page tables, treating them as
+ * always-present entries pointing to the next lower-level page table.
+ *
+ * Return the first page-table level in @mm that is not folded.
+ *
+ * Return: the first non-folded page-table level.
+ */
+static inline enum pgtable_level mm_first_pgtable_level(struct mm_struct *mm)
+{
+	/*
+	 * "PMD folded" actually means "PMD is folded into PUD", and
+	 * pud_present() etc. are hard-coded to look like present page table
+	 * levels, whereby pmd_present() etc. contain real logic.
+	 */
+	if (mm_pmd_folded(mm))
+		return PGTABLE_LEVEL_PMD;
+	if (mm_pud_folded(mm))
+		return PGTABLE_LEVEL_PUD;
+	if (mm_p4d_folded(mm))
+		return PGTABLE_LEVEL_P4D;
+	return PGTABLE_LEVEL_PGD;
+}
+#endif /* CONFIG_MMU */
+
 void ptval_bytes_to_hex_str(char *buf, size_t buf_size, const void *entry, size_t entry_size);
 
 #define ptval_to_str(buf, val)								\
@@ -2373,21 +2419,6 @@ void ptval_bytes_to_hex_str(char *buf, size_t buf_size, const void *entry, size_
 #ifndef has_transparent_pud_hugepage
 #define has_transparent_pud_hugepage() IS_BUILTIN(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD)
 #endif
-/*
- * On some architectures it depends on the mm if the p4d/pud or pmd
- * layer of the page table hierarchy is folded or not.
- */
-#ifndef mm_p4d_folded
-#define mm_p4d_folded(mm)	__is_defined(__PAGETABLE_P4D_FOLDED)
-#endif
-
-#ifndef mm_pud_folded
-#define mm_pud_folded(mm)	__is_defined(__PAGETABLE_PUD_FOLDED)
-#endif
-
-#ifndef mm_pmd_folded
-#define mm_pmd_folded(mm)	__is_defined(__PAGETABLE_PMD_FOLDED)
-#endif
 
 #ifndef p4d_offset_lockless
 #define p4d_offset_lockless(pgdp, pgd, address) p4d_offset(&(pgd), address)

-- 
2.43.0


