Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 728FF606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XxK/hIJ7
Received: by kanga.kvack.org (Postfix)
	id 999246B0616; Tue,  1 Dec 2026 12:08:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D7B86B0618; Tue,  1 Dec 2026 12:08:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C6666B065D; Tue,  1 Dec 2026 12:08:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4B5786B0616
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D9B411A0E60
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:45 +0000 (UTC)
X-FDA: 85496048610.02.B0F75DD
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 08BF440008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:43 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="XxK/hIJ7";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144924;
	b=EoVHO3eZRKE7hUDnxBz0+FzMCoq+p3N3GZs9CSG5idumOQfUYKKEX+AZkWzYjNkdyI4Qdl
	i0ea9ByBkDhhmzz7PtCifMA4KNFEKlE4GBWjLpbaO1lm0KZSM38KpBrakhFCyWnrjnnIWF
	p41A563/h5qOjjgLfBCvmD1ZOvkBuVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144924;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z94jyIatJbUxKetxB2KWUaHKurH5kI9wx2MfzQQvpxI=;
	b=vvK070B8O6Vu/q3VccAcJav2OPQJCC7m0cr0q7WY9LGlhfZqknaz5kuqu/lxpnPwZzCy5Y
	nWw4iJoKQGQAZoI8FQr1a+K4H7oIPAU+nuUFxGqaPTB7b/681Bmy/SbA+JDa+hOW+rqEa7
	IwkSHAFjA8XOCr6cof4SEkun4pNdSOU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="XxK/hIJ7";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 77A961BD0;
	Tue,  1 Dec 2026 09:08:40 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D2E943F7D8;
	Tue,  1 Dec 2026 09:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144923; bh=qSJQxzHkixbdq6St4Be3yM3L4n74qbg57E4/2a5xhZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XxK/hIJ79AZg8gSmHpDnV4idn9v+7A91ZGJDzMN1sRKSkPdBR+EdgsBlPBH3tKgG7
	 yxEuOjQa6Hy7TU6+53znZCkyRRpkI80/q0ij1JT2dEk2RY9nhvApzuPwnJtfGrb9Fq
	 elNqD0/9ZqwGffS5qZhqtID/WCYUtQryYvKz891o=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:14 +0000
Subject: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>, 
 Sohil Mehta <sohil.mehta@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5702; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=xWKuWcKxuW0z77I3JIGtcwNbzRIXs9So/F7l94g5/Ns=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6/SQThuPN0UMnrdWInvS+5R2a34wpzpQ0sL
 z2oSTZqXvWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vwAKCRBt1cPRWsUx
 M9oJC/9tL7jBISbXP0iCe5q/73h3Iqc+TVNZm+LeU0jn/Vfeai1Kyf6oQunL5GgN0yiLBCs05fz
 EcJovb0O1DDGs5+p2nYriWFM4TA/kUGj7zVem9wTuhoDou3PQjGvodI+s98bEJspjzV8SGXWrsh
 CTdgSHijc9f619wTZaFsU0wUA/yItzZN5mBIFHDqY8YIqUXMrPDYvSPqCCdiN0qsFt79DuMYrdB
 gc5qZSjZAlOkHOMhkDAQSILOK/HjX19NsvKGz7g2ThAnEvn/3Na3D2vt0r3X4/U7QZViRzkIyhR
 3dI1DDr7zmuBBdPi6dMjabQ1rHB61+2effjGs5f+BbY9d8sAnZIHxlgFIuyPXbsvj0OT//DDYAL
 hQS4GtE7mjiww2rlOryMeh/dlvtaPgTwrwuCUZCAqu5xS/j+4n8f5dMl8IWPmHwympozxwvLx7F
 oOwZ9Oqt8rxDjGhMX4O9FYNudxNOY99Al/BsEZ9Ew3BNTxwChMyCus9sVg0FzzfmgtEC0=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 08BF440008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ntzeyh18bikcriqyk6x95spxe74jskr7
X-HE-Tag: 1796144923-981615
X-HE-Meta: U2FsdGVkX18CZ/dfNMcpUYC6I9Pbz+jSaBfQ+Wl+7iinjCPSb6gRkdYoPr+/CltXs4yhYWuJSHE23JJp55wc38Q2pXxqWrSmf9WUze82ARsEdu+/tDDX9ef1fbRXlOcv68pWFqIsPzQQ0OZLn0Rym0SFH3DTj6FR3DA7fRVaZBie+XA1zDdPINgGWG/Fc40MVX9g4yHHZ0cBMs9pZEwpjfM8a5N7eZCppGz5+zcBj7Rfl/vRd/2cShNMvcAkdHn3R8uU8kPEaL1K0wxK/8aK4/DzzDQHvSGSZe+nkaSyH37KENdJh+uqSWkqD8o23mfr+TL92ZB3lgqxMYOn0JANBERRreziad0ITg4q9C4uHUOr7urYXXT+2FKWCexhyaZeQC6N9F91TSgrlbSh4u7SQ0zo5zpcZcMkaeHEDBFToQdSdHf3SobCPFdVRQa2oe+YEs+7IAdP3Gi5eNOokTEoOGRYy5d7UTwFnEUXHOlVhn3y+KRLNJU+/9eylOT5a8BC0cAhB4kFlKXFC8BkS6CYnwWANI+ZVgUTLXZMRhlDW4cCeOnDRklQwbqecHhXbS/7fGKRag70Qs5rVjNkuZ7VfDlX1xd63Fu7irmkP0PHTZW/lKln7PxSP6gOT6K0HP4OoFvSomFECYUXeU2BJyCBJZPUmF+iyjDZviovfCOtmbCyWeyrEB3rnjNicFRryYyuv1jj2AulMCle03EC6v6hoy80I/J87jHl+OloOPEGel+EnJi/QmX7ikdZhBSPmRzQYnFmZLn5TdIXABK/2KYCAPC1chuHgIY2pq6oq63VdNgu95rs+Csw8Ssh32sj0qu8tnS0mubbFpKQJH/4yQNdmRdkIGzYb1EWsAL04HErnNLLxThaQJsjhkC7EwR0C8dUJglHDNQPZ1uE9kNomeZ2yec6gnN5FgMMcS6Ra3s0KNX4y3bHgeE5v767oNQAKlsBfJ/YEiw+hRsKWHrg08s
 4keSe3Hp
 aJ1/ZsURRJW0bsdDU9HqpwuWwxkzWFP93MkMo6HXr51bDYZFKwvEQFpm9+9dgqr5H9qz7Ej5JKdqUi7D5ByM9QEMPaPH6IDe+GXwYB+f4fq9vrTH4GdWQMkTVUTYXErflMmLNCDUqyP7METfiknY7cTHKf6rvFaUuYoASKvRfCdrmK3Am8SiFzBzosfSZVRazsRX+nYdIsKNFlIYFAM9rX575sOhg4sbH0hXd40H1GoYNjnHhokkqjVmSvAx3tlgna45BlEyBzOONY62iV2gFxBLzJKuPlFC3GEFhfZDE5yND6sMLA7GHnjM3W5DIsN6nr6fYIOfd9BaA3YZwFFuzeJl2Td8+/J7SwpuTXgq7+c6u8BigZ2sA8bbS9Uap1x2FLG6uZElpCpCZSW5oRcOmjcqaLwd7z7LCAa8ttzMcvcqgZjm4oXStG+cyTtCGkJLLpA61ksaDAvlFl7t1USO3Hqj0TcphGbd8t/iabSHHM/RLg328Vo8UTB81u+KaUcGUq91LC1IuD6BPsA93MFhhObpOMw==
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

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Link: [2] https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c25c@arm.com/
Tested-by: Yeoreum Yun <yeoreum.yun@arm.com>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Reviewed-by: Sohil Mehta <sohil.mehta@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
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


