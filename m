Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2245606A691
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tOlk0TJF
Received: by kanga.kvack.org (Postfix)
	id E9C906B05CB; Mon, 30 Nov 2026 12:21:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E74226B05CC; Mon, 30 Nov 2026 12:21:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D89076B05CD; Mon, 30 Nov 2026 12:21:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A8E876B05CB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F16F0A0B80
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:34 +0000 (UTC)
X-FDA: 85492452108.24.EB7AF56
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0A5EC40015
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:32 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=tOlk0TJF;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059293;
	b=ucnD06EL7oOCT0Ne+piUthP88ysFrT6QqTcOgFg0EpQ/R8VU18cc8RefVTRMmcGsgQhZet
	+7k8C4PTWjOP90OhV7QWOQ/DBWtoBWRCaZajuBmDBYfEpN6yAlyFkGimJZ8Yp1gfRRjcbW
	W/smrsoEvQ7+Bdqsj5V3yauIE7sT7m8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nMSXZG3P3tG7mhKDkauGCieFXXrNIqUasahL4DtmO1A=;
	b=xIzdFR0b8CVDmeYdHqIEX2nHgdN9gvDuZs868Si6OdFPmaAOXzi3vWmc3bfoaDW9avMLoh
	ew6Zs6K6gbX5LqgffmTdv0nNnpkjC4Osq+TzEwvgtHQVgnlmcIROEp07xBX5k0UGvkM2yN
	qZoC6r5OUHJObHj3/fYHtaHEY68Rpwc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=tOlk0TJF;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5F5E21595;
	Mon, 30 Nov 2026 09:21:29 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B70B53F86F;
	Mon, 30 Nov 2026 09:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059291; bh=muQmaI9bfbVNLhDq6ioF1nGKuSymNx+SOsmnABzntRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tOlk0TJFsfyeNoRvrwltoQil7Gv8K1pnrRSQnn+nZuwAOHfxOcEi1NjURhwlIk+kQ
	 47IYLeJKzB8dexhz48kixoul7z2I7/HUPMavPGS5paSwUReB6MnDhQ2DGop9aXf31I
	 Z+huLWuJl3p0FE7HKuRvtZ1fCpchblqih5qIqUCo=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:47 +0000
Subject: [PATCH v3 14/20] x86: mm: carve out the generic compile-time
 folded pgtable case in effective_prot()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-14-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4850; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=muQmaI9bfbVNLhDq6ioF1nGKuSymNx+SOsmnABzntRU=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/8ZmtVkrSMPBp89MAlcNItaAjxlS8dnTOw+
 kxdg+r+XXGJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/AAKCRBt1cPRWsUx
 Mzm6C/9KaD7Ij8R1B+Lgpru8E/BA8HKCRkKL9WwwCUn+KVhqbKZaAaSlWsou5ShB9LCSYzgNbhP
 DKL/MUVMjRL7iq0v8IK8q51Xk7+Vrti6vwrGgCFjQvsm6WsoVBEenEUxq2EWyIZP2ApzSGgIzXs
 LLyP3NR55k+bKPuRqHfkr5L1NjuJx0yQsTm6+kwXxFsTSyFk+dKD42u+7vj+nRoWUuDXNmEWWt4
 cw0ufTmYzssNavt4hG6f2kjrIaKDaKKxIXlVi+hCzqcek/MsgW4O5QGjt8h7FuDPMhmskYtQv6q
 kr56dfnviIsVewQa7ISO4gMRT7UHlDyH3MWsGuh33w7cfPypnaA/ITmD6KeqZGtusJgUz3MFF0C
 6KnaOyH89PqUSmE78XFQ1Tt01UF1CpRx/9h0nUuouPIpYRNYbcRSAwmuTDgKRNnHyeiYojw/lw0
 b2wehfmyFf4pTz8y2WC7yE/glT85IKZtakDfy/44mVDi3wZDPAnMxDoRViaAWoFdyWtJs=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 3976xyb963heoymhak5567qfmw1979ka
X-Rspamd-Queue-Id: 0A5EC40015
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059292-269396
X-HE-Meta: U2FsdGVkX1/YrSE5mBvm6aGaeHUd82Q/yJwBjCNAfZTaO3fu2CM5haVmSnxhrJt3vsR7xaNxciFeiK7lnpePdaeCENvYobNFsJ8RvmpJD4JojQkfAD6kV6GwNsFVlHVdUjrWaQV5Egeq8Ewfma0fo+ZbCrTkIrqisQLh48Zh3f8drUrnoyFi5SUaeT1MxntbsJMJS763ZbiALbutUCdkRc/whKoZ2dvkG7DZ7lgV9QyKmBnG1J0HCQslPImDdXx61oVaH08x28IwYnLd+7Sdkjjzo8LfriNN28wMOMeJGl9iHU7DChaPejrR0XggNS6UjBfB2GIKyjl7o9rZMj9CISeGPf+Yb75ammmB6I42FfL0y2kQI/MjtcIrEMD6xdLYgmOHqWrNsaFvHzQj0qB7Vqnm2PhEl4tsdV1MhMr26/kSSw6gwKi+WeMd23J+DG8zuQd0EVeot9Zco5udzQMn0jPa2tESCAQLCj4OIR4OjR0QTk8b+wNGTVs5LerKJwsbjltGoHdspPqfqctHITMKk6Cw7MMuTgM2eoNlaamYHq6UeDabSVzXe05iTw54Cg3gdO2DJePhTLZUSPZJ5giPKv4WLKxSy/k8nzm2BQBnvR6/I805uS/TGMiGc2U29Pc2+HS6p692b+83DRp4aRWHam1LFDJ9ywNnVuU2T2kmUgk9VYa1h/q5PMHB4PxhKP+Uv7ngqluAi78bv7ok/PfcZXSi0VOVPkOClQgGdBFZ2vVhVnDneV1RTYtdRdwOmlmpOVil2Seppwizosx/aZDr8vD/qW6Sv6WVAeaqKlJKFw4oRVjqkic9Qnr3U4kXXfXqikRiflVaRl2AnQP7RQmSlDFTf6jK+BSfi9gCO/pXW2Bj3uFUmQdfDPznBnAE4/KvN67R19hx0sBJvGlVxrk0QBlcunqynYVcAyw5C0XI+W+FtLwBOnqYwkVvG2GBsbkt2NZdPxL1KruOG1tehe1
 nNL9196u
 pd0HbvWj5xhlLGpOVVtpfOBHsI7jbkCy1ItqJS9hMGmQ7W6+w2sNEca5bFRCQp6/bAsFVo+s76DqcES9TWmBzc6PdqIf4CEe2tMq9iAE2RI49kZQCCIkSVpWCN9xMdcYBzCFydJT0lj7Euv7bkthHcq/CfZt37D7JzFUFO+fPV4VH8d6RyuMZdsZsFr8Ghx6t7tqVX+ktN+51qIFCu/CX/V/4zTuxp/RTXz9atU7OORc1107B9S7bbkZanZs701lKQ9tkFA0KnGb4mAquIdN1O52NGGhIDyLkWzwhPxoycKnfZMM2pQOoD/qo8cgHw9P+KvSKAQ9AqY7aNIgO5bStE9FLfG3sV8ZZLg4cCo0B5XCSMQhtPOLZgOGbwRceAH0z3bs0D5qQ1FL6KlxIwEUKUHQ+eU7VjJ64jqtoUxSqN5GQxOwG5T710WVJjSC4oLrJ+dNWN+Z6A+Y6yVjXDLZacB6f9MslyGytkyFsJdGSPhxTbS8Nee6bHwSanTM5yRTSswHd1rdFytU7xXdDqaG0iNuTNtWiOSq/r3BTsFkX2q3dgnZywAklDSBWeuETVJ65V25fQjZSJE3YTCs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework effective_prot() to ignore any
folded page tables entries, as it will unconditionally get called by
ptdump core with pXd_val(pXdp_get()), and the value for folded entries
really should be ignored.

For this, introduce mm_first_pgtable_level() to identify the first real
page-table level, move mm_pXd_folded() in !__ASSEMBLER__ and
update effective_prot with higher_prot only when the current entry is not
folded nor the first level.

There should be no functional change.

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


