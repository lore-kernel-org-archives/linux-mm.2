Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01146606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R3Vpj2L5
Received: by kanga.kvack.org (Postfix)
	id 0DF366B05B1; Mon, 30 Nov 2026 12:21:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 091B16B05CA; Mon, 30 Nov 2026 12:21:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE8486B05CB; Mon, 30 Nov 2026 12:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C06426B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5890B12014E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:16 +0000 (UTC)
X-FDA: 85492451352.08.DE6BBA9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6363CC000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=R3Vpj2L5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf28.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059274;
	b=IGoDCD69+thFxPhOT1THvarmXah/BpZ+s1bXyZx94ZmcCMcgkWPDCo23bzax62Vo/vkoCy
	828eh4bPSLbJQeAbQHcdhrt2J7n+LgCM/5AsZj8PLRIg6Rh9xszTB46CLo4Tdwi8t4ZODb
	eW6DwM2BFIXL93/Yr8V4Oz3yvoQmvJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uQgyD/3e8LQrA0bWc6hqHOpbfhQ2VrgWo68An7acTNk=;
	b=1JKeoF1tn1F1Id7wqUMlzDGG+6xtuwFpDSzgLrcKZnF5TJQsQTIdC0kCkGfBZVs/3bp/L8
	+ucID494Oa+tzDvoDHB980RV01DMNlo4ZmzBFDD2LZhwbqFWfxaOlP1wmREyf7wVFERBv6
	SZ4YavyD6zwCTr9XiX9IMaSMapg7kps=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=R3Vpj2L5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf28.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A6CAD1650;
	Mon, 30 Nov 2026 09:21:10 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 424A23F86F;
	Mon, 30 Nov 2026 09:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059273; bh=K0YEV+3XDXltCcZGYmBgBKbsCWU0tq2CF9FozcU0xdM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=R3Vpj2L5HCM+QIpbsC9jSP83EhTeAWnxFqE46abuk5HfFHWWEEjT1eEsCR0EWl+Rz
	 1HK68OZxQynjBbU1VUkGVUom/H+aQzGvMYxsgnFBSMDyS3VKW2UoFJrsEWvSHidvbM
	 idWLwwEamLAV4t+nw5XzyK0R1Ib8gdv8uve5/Brg=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:45 +0000
Subject: [PATCH v3 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-12-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>, 
 Sohil Mehta <sohil.mehta@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5614; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=T1W0YK7i91J6z5LawgxlDAhmkPoexZG6y5tpKyymmeA=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/7psBGw9zYSrRhhVN4o+7fSFhmYJD10Stvn
 gvl1raYbU2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+wAKCRBt1cPRWsUx
 M31aC/9Jm3sPTNMNzYwaWMoue+FQX/R1B4J5lzh5llPHA+2I+MpTueA5Ots6BFNC2V86sbSRE75
 JwJ+Cc7cf9A9rlYkAR8opdxEpVQwAiMLeR2H2MnNyYUtLnlcZT0oMeNhxLbxjkwXIvEYTbAjUJo
 xV/z6RzAHFBxAm01aj+D7zFjYQbo5ibajrWwxeG27FqHgskAZsu8GdXzfW3RRy4kiOjHPjndSdw
 B6GPalEmQ+pRF+Ctk484FaKCHpFD5tcn+ox1qW89ccmCjU1IWITI++x/ueQArS20BCTZL9coRwK
 7SMDilkEZYRXgu0SYFvqkUKlOID6JLN/KoNGiI3zGAW1HSlbGEzVTzkhX4MRrPFxD47FMerPqfu
 ToW364pklkVuY8BkP/wzaYy5tI+Vn1abSxEt8N1aZ0pAmtC+V6B12NhybhyHpGJwFIJJMCooKu3
 Dm6w4Xl0TbRPaP5KSNfqMJQBHDwdfLzJvWwelrlXPvapXiXcJ+06hMIiQIH/QGer0YMmI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: 6363CC000B
X-Stat-Signature: y6zihs1kngp5dqffxcm63irpkrf5dkk6
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796059274-991725
X-HE-Meta: U2FsdGVkX180/ED59UnQNyZu/iQdQpOseY1Rly/VF2cGx2FfN01ArxisELvuENDFAcYoHWUXYSoVoqTOWwOonSg0dfcvsjt1phuexOrUcuG/h01h4/5NxtDubjiy+Npgbq8JRO7zNayAR2Tkt2sjULuXl+Y31u0qUnrTXOIZeCmo0L32rQ7YBsI4whNBIAwlVaC3fZMJhXc3Ml/YAQ3gDOIB+QL11zSgvhrF+WvSGto10wJ7JHJilXpjSSjTyClSUMWTovn5SKmcfNujKuDOJ2mIEKnDqp9TWma3j06ZtV+w8BQPGg9rkNt023YtnIxpbAAEmaPEUNLYamCP/zHDPLB5dytmgeQExr3DNt1leS6P3BY6H3YSJPar+4KMyKSBM2SvNpgDQUOP33O/yLXF53Cn0vNxJXdw/2DJdQbizQ1g0yVrxtwzEp0J6HEHXUcbNE+MhdKOKoj0Xgli9OXNzoxnsg6GvIqPLtH6MGMaktDY2klX3sEUwt4N1soPtAKQfVHnD8dhAiXsEFVG6SG4kBzHvfaOvBz3pWE/GBG5UW99SyhI8RitKMEp91nimK1DDzwjomd0lg0wtLpvC714EgG4fuuyFeDIKxCNc0Q+fruCES4qX7L6Ndn06Mwae+gOq1kLLiSISUp2ANTK4qyEm6aP/1+OorjVaZ0dxWT2K7txgfbBbDDoLrHccuEORlB071R15ZNOUTcUpdTx63EiJRHu1rHWE8BBFQlPTFjvUYplYQmVFLAnqqZ9t5wFaU2ymx/vyVjh3QW/Nplfeer7FdB4WqZIZbWmcTzF4ZXrFBAwMhqF28nudkbHjCvIocMa93ks1+BeCJAyIio9Xj0UV5UomqmtBgpQhMhKhi5XPDdIDkgimoe78p6KjdHq8aDdl7dzU4rbqvmuetvPiw6L0RiFusLfwy3zcRBkx/60+z+/v+boZ9J/vLwE6aS5WJHgQD/EEhfImWsi1BuaBpb
 K7HFAj11
 5xTicADuKKp3947HopkrMIBtajGPapmmmv+BZdVxy6KhDfuNf3GskdIx+hCjE5s1PeIPn1db2umul0c6ug3C39lmsUmbCMVnwK+8rJ+U8XLyXTopiPSfy8Jc2vCNh1ef1um4coT1PGdwLoIHSbJ5+Rbv8qcXAOEz+oo+f03z0lRnLRnHulGMi7rB0MjxJ/woAiYaPaqT8U4tv7aEOGHYFB6pz/mFYZVRBBQAAfHoJjZlORlvgSEO+2ZOHCCx0N98/sJlTOV4MU12kd5prztsEyZwA6sT4ECLYI/t6vlMoCXqW42Kc6G4MXCWT1Agplze3Y0B75YqRMB2hyd7P5QBKfH4eUoqfdwaLm7lccvBIynX0iIB2E3UFBMPsMGHywg0jv9Flrx4tuFymLcKcCwFbAw1Em6akJ1/kgamHVJumURxyRRJVtrXg+JcPfU6fY5NFYB5P+M198F7cE0IDy32jJI6pj/jgQ7BeASL1i/mOxzBV6xq5kqIIqMrAmsWtMvbRobkmUjfSmjgzdbeBprgjqWBTDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Hansen <dave.hansen@linux.intel.com>

There is an existing variable (direct_gbpages) that says whether the
kernel can and should use 1G pages in the direct map. It is driven
by a bunch of other machinery. At least:

 1. Hardware support for 1G pages
 2. Kconfig support for 1G direct mappings
 3. Kernel command line overrides

Most code just checks the 'direct_gbpages' variable itself.  But there
are cases where 1G mappings are compile-time disabled (via
X86_DIRECT_GBPAGES) and 'direct_gbpages' is always 0. Unfortunately,
that constraint is invisible to the compiler.

This opacity has been historically functionally harmless; it only
leaves a bit of dead code. But, there are plans to tigthen up the
compile-time checks around folded page table levels. The build will
break if that dead code appears reachable to the compiler. Making
the compile-time config visible to the compiler fixes the build.

Add a helper to replace 'direct_gbpages' checks. Check the Kconfig
option and base CPU support before looking at the variable.

This lets the compiler optimize things better, especially
collapse_pud_page() where most of the function can now be optimized
out when the PUD level is folded.

Notes:

Use boot_cpu_has() instead of cpu_feature_enabled(). There's no
required/disabled features for 1G pages themselves
(X86_DIRECT_GBPAGES is for kernel mappings only) and the
static_cpu_has() infrastructure is just gets in the compiler's way.

This makes 64-bit build marginally larger (20 bytes in one compile)
and 32-bit builds less marginally _smaller_ (~700 bytes).

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Tested-by: Yeoreum Yun <yeoreum.yun@arm.com>
Link: https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c25c@arm.com/ [1]
Reviewed-by: Sohil Mehta <sohil.mehta@intel.com>
---
 arch/x86/include/asm/pgtable.h     | 14 ++++++++++++++
 arch/x86/kernel/cpu/common.c       |  2 +-
 arch/x86/kernel/machine_kexec_64.c |  2 +-
 arch/x86/mm/init.c                 |  2 +-
 arch/x86/mm/pat/set_memory.c       |  6 +++---
 5 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index 000fc6c1ca37c..a277082121878 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -1167,6 +1167,20 @@ static inline int pgd_none(pgd_t pgd)
 #ifndef __ASSEMBLER__
 
 extern int direct_gbpages;
+static inline bool direct_gbpages_enabled(void)
+{
+	/* Check the direct map config option: */
+	if (!IS_ENABLED(CONFIG_X86_DIRECT_GBPAGES))
+		return false;
+
+	/* Check the CPU feature: */
+	if (!boot_cpu_has(X86_FEATURE_GBPAGES))
+		return false;
+
+	/* Check the command-line and early setup variable: */
+	return direct_gbpages;
+}
+
 void init_mem_mapping(void);
 void early_alloc_pgt_buf(void);
 void __init poking_init(void);
diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 7e4eb704fe704..6e843a68bb46e 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -2656,7 +2656,7 @@ void __init arch_cpu_finalize_init(void)
 		 * Right now we don't do that with gbpages because there seems
 		 * very little benefit for that case.
 		 */
-		if (!direct_gbpages)
+		if (!direct_gbpages_enabled())
 			set_memory_4k((unsigned long)__va(0), 1);
 	} else {
 		fpu__init_check_bugs();
diff --git a/arch/x86/kernel/machine_kexec_64.c b/arch/x86/kernel/machine_kexec_64.c
index c3f4a389992da..0da0e89f2611a 100644
--- a/arch/x86/kernel/machine_kexec_64.c
+++ b/arch/x86/kernel/machine_kexec_64.c
@@ -257,7 +257,7 @@ static int init_pgtable(struct kimage *image, unsigned long control_page)
 		info.kernpg_flag |= _PAGE_ENC;
 	}
 
-	if (direct_gbpages)
+	if (direct_gbpages_enabled())
 		info.direct_gbpages = true;
 
 	for (i = 0; i < nr_pfn_mapped; i++) {
diff --git a/arch/x86/mm/init.c b/arch/x86/mm/init.c
index 079f8c7e9e3cd..f0f4a06584c61 100644
--- a/arch/x86/mm/init.c
+++ b/arch/x86/mm/init.c
@@ -251,7 +251,7 @@ static void __init probe_page_size_mask(void)
 		__default_kernel_pte_mask &= ~_PAGE_GLOBAL;
 
 	/* Enable 1 GB linear kernel mappings if available: */
-	if (direct_gbpages && boot_cpu_has(X86_FEATURE_GBPAGES)) {
+	if (direct_gbpages_enabled()) {
 		printk(KERN_INFO "Using GB pages for direct mapping\n");
 		page_size_mask |= 1 << PG_LEVEL_1G;
 	} else {
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb41..f27811e6e00bd 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -130,7 +130,7 @@ void arch_report_meminfo(struct seq_file *m)
 	seq_printf(m, "DirectMap4M:    %8lu kB\n",
 			direct_pages_count[PG_LEVEL_2M] << 12);
 #endif
-	if (direct_gbpages)
+	if (direct_gbpages_enabled())
 		seq_printf(m, "DirectMap1G:    %8lu kB\n",
 			direct_pages_count[PG_LEVEL_1G] << 20);
 }
@@ -1355,7 +1355,7 @@ static int collapse_pud_page(pud_t *pud, unsigned long addr,
 	pmd_t *pmd, first;
 	int i;
 
-	if (!direct_gbpages)
+	if (!direct_gbpages_enabled())
 		return 0;
 
 	addr &= PUD_MASK;
@@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
 	/*
 	 * Map everything starting from the Gb boundary, possibly with 1G pages
 	 */
-	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >= PUD_SIZE) {
+	while (direct_gbpages_enabled() && end - start >= PUD_SIZE) {
 		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
 				   canon_pgprot(pud_pgprot))));
 

-- 
2.43.0


