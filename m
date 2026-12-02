Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FB23606A691
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+nhfksU
Received: by kanga.kvack.org (Postfix)
	id AF8A46B05EC; Tue,  1 Dec 2026 19:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5AF86B05ED; Tue,  1 Dec 2026 19:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9239A6B05EE; Tue,  1 Dec 2026 19:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 657F76B05EC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:14 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8259D4013F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:13 +0000 (UTC)
X-FDA: 85497135906.12.5067953
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf24.hostedemail.com (Postfix) with ESMTP id B7198180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:11 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z+nhfksU;
	spf=pass (imf24.hostedemail.com: domain of 3OWQPawsKCJ4QSQCCLBP8L9EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--suseendranb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3OWQPawsKCJ4QSQCCLBP8L9EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170811;
	b=IIQwLr3YC+IP5/vKaEuxQDb0rPVZTMVgO3GfT1fUrz/XbIVVWPXAM7xps0jDkhED9Lsfcj
	WmjZ/hQZyYYejrnzjug0a8Q1zdo7sBiwGeyGfvDvQySYr4SHHnKKQSkbNlKxTMJF5LBnUb
	KdEZ/ELFVGgwCudz+hZgMj2flcuTKaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
	b=HYxy8WErOL1ry6lJu0OkqvqLcR0mIyl0acm6Oj9rO1x4oEmJ4S2ZlVVQDQd5/ySvZPvEOc
	isDSis2/eMZmYsNHwVA7e72GuxfvogxLpseEi/jjirhseRPqKRYZd6PDFnzR6rExj9spRn
	CYLuxnEHBBC6fyR2OVhqHak4j5uyfGY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z+nhfksU;
	spf=pass (imf24.hostedemail.com: domain of 3OWQPawsKCJ4QSQCCLBP8L9EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--suseendranb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3OWQPawsKCJ4QSQCCLBP8L9EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so17643870c88.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170810; x=1796775610; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=Z+nhfksUixm3Yzsg9pzK/tg9TYA/XOHYcIWIBVk2jWBjfO3u2brjHEeQCwAYyGAgGb
         jXuNKdLazhZnTkbbm5+J6jWLNgAbWIqLl44xjCLnVU3ShL2Wjxpl+pc6tk5NPE53Zdm/
         7tOqA50RukqUeagQwp3lgbYkEzW4G4UQNKC2AQQhQDFSdlhfeSMqjKyYnGiskXo3KBj1
         iRuz6xtvmH5mqCJazoVg1UBWw85Oas+MSTeni2S8DuJ9i1a3nGyhcvM3me4gMSduU32Y
         GZomCKL5vLULTNd7u7Xh2eODcSOiHEuBcaJsUGOScPR+bgIfqM0Y/SJBr5bKwXJWkHD2
         gWZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170810; x=1796775610;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=oSU2dBp6d4xcKIAMGNV4XT6tYVQMnyNtrDQKlEHRHu6aCKHUERytyNX0Px+X+lSurt
         rz0xyC/Jc3iG4hoa8xVgKtLqt4z36DqrM7Eh1gCYmgtrDk0gt2Hk+ba6pYPomOgqui6a
         sQEarbM02Y4/yUGPRR7b6niKLmmMk8BQ8qXqNIKppw3hHDtzj2t5bFQ7Et3TDbrx6pDj
         lWuHsVohuSF3+jHpEVF1/u8/7Q5PbRLfZPJpQJRXxVAz+BLs8EGyzgCGBU4Kb/TX5r0L
         ljU4oT74AIn+ykfaAQoGWp0q8PB4JJV6KdRLPd6WKBgNtQz2fNmTICTNUh9rWKQYrJGo
         AV9Q==
X-Forwarded-Encrypted: i=1; AL+hErFImAboGkgu16eqlII0umvdNcfRxEH/vN0apWn5RYW+dLFsTm5wh+cHx5fqcXkT7mk6EsFWTBQ0MQ==@kvack.org
X-Gm-Message-State: APuU4Z854/XLVVaOjbeIS70vuKqz7aQvgL9iEO81/1PZ+K2q1E9e6hdz
	kiVytzNAYp6hyUoyv6TBWRcNCMztSVXDXec6Uzj/UmiVVVK9oCdmnC3FSPav4gFnXXISYQky4Am
	htThjMewA1Uks6VUHpn1UEWQvvg==
X-Received: from dlbtu5.prod.google.com ([2002:a05:7022:3c05:b0:1a7:44f:3bc7])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr36130179c88.39.1796170809975;
 Tue, 01 Dec 2026 16:20:09 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:38 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-4-suseendranb@google.com>
Subject: [RFC PATCH 03/11] x86/mm: add early direct-map unmap helpers for boot carveouts
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B7198180005
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: zjs3t5hzp9fbkak64barh1bfm79h9jqw
X-HE-Tag: 1796170811-285264
X-HE-Meta: U2FsdGVkX19LkQ2v+HANYgIuQV08DiZ4CboEkc1M2HrQlAMSEgiQgWpVtjqGf7ZzppTBb3AyP1mohhHsoCYC724tPFrctbvoBnzaINt1vQ7mxToK4y9kjh3tgtbuWLAbH3qtI1gEwMVNdIf31CHxN+xI4r/X7WGf95MMJMAyJZNuYH9PsNPqoywyXoFhbdXZ8tX05D7/uSoMdhStt1XKMLTgwVwCUnWeBO/nIc+iirN9n7VwssyF2VPeBBjqLRUXk31e2gRazFdWFTeRgTkGaHjv/9ZBNf3qnMCZA0qM/u+d+s5wquiUTqw9LDLd4z3QmA0B8K5eIjY9ES7r+UA9EQ+7/LbHM4Y3ljmx15Dv+7Q++q8AEs5E6ionc/9wUWuL3s82T1gen0gr/xw6cTohYUA1a9VuVQL2OoTT03Qh2/uj7s6Z3xLgZ45HyVD5Q/PRbXEEmY0yx1pugXr/Z8Di9mAZhWG5CqCUIYV7A0twUTwa/xJ7w9Nn6fFgNlp99Zzh7CF3OygUqxr8JT1ENKzaumO/xxdEk+x4Ncqgkm2yyVoei849C3XuQqik8HVXADvonIgwXuXF0M4lEzh2CKbtxCtoqd8kYguC9v2hIU8kBtVWHNIlkBdvqEuMV00lEck89y7Ya1WW3mdZIVT2ktfr2tqkQYZGiDQmD4qaYRx5pMIwzNNGLF5tRMx51g70kIAKiDHQFuVzxa4ZVYi10nz92617syZIBrk21ryGyX7qB4nuXmiQsRlum+dxvZMDNz1p0/CHK1UK/G8wA7A2R1jhWUVk3NNl1wkvuEk9ltqlMtYb8onlAZbJXlSbbSeCnV5SofNiN4egMqcFncSkry7uLApiqOTtuEL9qMgFLt3GRz2aulSEsFZgxsbdTR46yxpN88cW+OKhazy92iPJKwMMcnpfRhc1ONTrWZ/BIaqVQ/CJvLvnaBwOl8kILsqUUKY33wh7zy+iPjqtx2if0ut
 usH4sXS1
 yCy6Gj22XUYswH6UW/XckOOw/ydyvBaF3QwvnLqLPC2gTbTKq8LpqvXsNbK4K8oGA7ic+R136cSNCsPD49DG/sscQlrHlUZwpXvbbfIPzemQhVWOMUzz2dQntyQg4vhKDRyQEH5fiRYJwwGdaKWxddm9By/ht5hYKJzpAbx6/crQwYtNfVbumSMVMpv0uHdR6oIrwbu0b20nmN0fHvrMLL4ucUWresFUZbhECnf4A0Gp1+GUqOeey/uRgM2mijSHEcemGAMwbLXJdpU1KN0l4BwDrGxkkMEO/uOI/uh3QJG5mkICuciKJYED3yvMrqJuhaTBZEYPG8wnJby7JP6799IDpnvQ6A7LsZH/0SEqZxUEHmLkKR9vNvfzx2AFMGdfmIqzlgCEhQ0Wbv9VS0Kb7tck0DMGSo4nmJYWd1cQJ8XC2+SHWUUF8WpfxvEaEZBGxfWSVl55yZhaA6F9AsTeXbhIgt0yUrhrSwetT1qLk9PDy4OWljdLkcDfWDvjwVIXBYr/OWY4D+ObRkLzrQrABy1Ihou8aHewh+kOIQkcZiG7YFvmRfBptF8tGfPw1xC3sFkrQWBEuob4Jb4Sc2/Sv8iqm3ifnT83ZnyestWwMdXqf3LUTzS7xjvqsMe2fBWD/Bc5pvB3d1ddDGrdJ283PwK0ZAQ3ODgExiLQXDUc4qSSFsr9B0s+6OPP5JrS1lCuRI328TfDpYQhg5oZ+Z7R0fBxbBx0+KnQYbcwEjBfL7AI6LvvURnkVEhzclnyoCeYWwy45iX7WiTLcLah+rY5D3QzH9CQwbNJHN/KjbwAMSXbeato=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

init_mem_mapping() maps all memblock.memory ranges (populated from
E820_TYPE_RAM) into the direct map and records them in pfn_mapped[]
before NUMA discovery. Leaving memory carved out after SRAT setup in
pfn_mapped[] and the direct map causes three problems:

 - With CONFIG_KASAN=y, kasan_init() allocates writable shadow RAM (1/8
   of the carved size) from remaining System RAM and conflicts with
   kasan_add_zero_shadow() on ZONE_DEVICE or memmap_on_memory hotplug.
 - arch_add_memory() ignores non-PAGE_KERNEL attributes (such as
   pgprot_decrypted() or pgprot_noncached()) when direct-map entries are
   already present.
 - Unbound ranges stay mapped in the host direct map until a driver binds
   them.

Add arch_boot_carveout_early() to trim carved PFNs from pfn_mapped[]
before kasan_init(), arch_boot_carveout_unmap() to split straddling
1 GiB PUD leaves and unmap PMD-aligned carveouts before SMP bringup, and
an empty arch_boot_carveout_enable() stub for architecture parity.
Runtime arch_add_memory() and arch_remove_memory() remain unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/mm/init_64.c          | 85 ++++++++++++++++++++++++++++++++++
 include/linux/memory_hotplug.h |  4 ++
 2 files changed, 89 insertions(+)

diff --git a/arch/x86/mm/init_64.c b/arch/x86/mm/init_64.c
index 2a635b7f78ea..d027438c6bc8 100644
--- a/arch/x86/mm/init_64.c
+++ b/arch/x86/mm/init_64.c
@@ -31,6 +31,8 @@
 #include <linux/memory_hotplug.h>
 #include <linux/memremap.h>
 #include <linux/nmi.h>
+#include <linux/overflow.h>
+#include <linux/range.h>
 #include <linux/gfp.h>
 #include <linux/kcore.h>
 
@@ -1281,6 +1283,89 @@ void __ref arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap)
 	__remove_pages(start_pfn, nr_pages, altmap);
 	kernel_physical_mapping_remove(start, start + size);
 }
+
+static int __init split_direct_map_pud_boundary(unsigned long vaddr)
+{
+	unsigned long base_pfn;
+	unsigned int i, level;
+	pmd_t *pmd_table;
+	pgprot_t prot;
+	pud_t *pud;
+
+	if (IS_ALIGNED(vaddr, PUD_SIZE))
+		return 0;
+
+	pud = (pud_t *)lookup_address(vaddr, &level);
+	if (!pud || level != PG_LEVEL_1G || !pud_present(*pud))
+		return 0;
+
+	base_pfn = pud_pfn(*pud);
+	prot = pud_pgprot(*pud);
+	pmd_table = pmd_alloc_one(&init_mm, vaddr & PUD_MASK);
+	if (!pmd_table)
+		return -ENOMEM;
+
+	for (i = 0; i < PTRS_PER_PMD; i++)
+		set_pmd(&pmd_table[i],
+			pfn_pmd(base_pfn + i * PTRS_PER_PTE, prot));
+
+	spin_lock(&init_mm.page_table_lock);
+	paravirt_alloc_pmd(&init_mm, __pa(pmd_table) >> PAGE_SHIFT);
+	set_pud(pud, __pud(__pa(pmd_table) | _KERNPG_TABLE));
+	spin_unlock(&init_mm.page_table_lock);
+
+	update_page_count(PG_LEVEL_1G, -1);
+	update_page_count(PG_LEVEL_2M, PTRS_PER_PMD);
+	flush_tlb_all();
+
+	return 0;
+}
+
+void __init arch_boot_carveout_enable(void)
+{
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long start_pfn = PFN_DOWN(start);
+	unsigned long end_pfn = PFN_UP(start + size);
+	unsigned long low = 1UL << (32 - PAGE_SHIFT);
+	int i;
+
+	if (start_pfn >= end_pfn)
+		return;
+
+	subtract_range(pfn_mapped, E820_MAX_ENTRIES, start_pfn, end_pfn);
+	nr_pfn_mapped = clean_sort_range(pfn_mapped, E820_MAX_ENTRIES);
+	max_pfn_mapped = nr_pfn_mapped ? pfn_mapped[nr_pfn_mapped - 1].end : 0;
+
+	if (start_pfn < low) {
+		max_low_pfn_mapped = 0;
+		for (i = 0; i < nr_pfn_mapped && pfn_mapped[i].start < low; i++)
+			max_low_pfn_mapped = min_t(u64, pfn_mapped[i].end, low);
+	}
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	phys_addr_t end;
+	int err;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !IS_ALIGNED(start | size, PMD_SIZE))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!after_bootmem || num_online_cpus() > 1))
+		return -EBUSY;
+
+	err = split_direct_map_pud_boundary((unsigned long)__va(start));
+	if (!err)
+		err = split_direct_map_pud_boundary((unsigned long)__va(end));
+	if (err)
+		return err;
+
+	kernel_physical_mapping_remove(start, end);
+	return 0;
+}
 #endif /* CONFIG_MEMORY_HOTPLUG */
 
 static struct kcore_list kcore_vsyscall;
diff --git a/include/linux/memory_hotplug.h b/include/linux/memory_hotplug.h
index ec71debc0673..10527722057a 100644
--- a/include/linux/memory_hotplug.h
+++ b/include/linux/memory_hotplug.h
@@ -140,6 +140,10 @@ extern void arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap);
 extern void __remove_pages(unsigned long start_pfn, unsigned long nr_pages,
 			   struct vmem_altmap *altmap);
 
+void arch_boot_carveout_enable(void);
+void arch_boot_carveout_early(phys_addr_t start, phys_addr_t size);
+int arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size);
+
 /* reasonably generic interface to expand the physical pages */
 extern int __add_pages(int nid, unsigned long start_pfn, unsigned long nr_pages,
 		       struct mhp_params *params);

