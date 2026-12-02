Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 514CD606A68A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ENomM9Pc
Received: by kanga.kvack.org (Postfix)
	id AAAA56B05ED; Tue,  1 Dec 2026 19:20:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A34D46B05EE; Tue,  1 Dec 2026 19:20:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 923566B05EF; Tue,  1 Dec 2026 19:20:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 53EA06B05ED
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CB1194012D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:15 +0000 (UTC)
X-FDA: 85497135990.18.5580F90
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf20.hostedemail.com (Postfix) with ESMTP id 051881C000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:13 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ENomM9Pc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3PGQPawsKCKETVTFFOESBOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--suseendranb.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3PGQPawsKCKETVTFFOESBOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170814;
	b=sTGg3rRuftNHRvLRl22MKwVB2gvne6Mzof0SrM34v2aZhlQtc/svaiLHYz4TBFRPK+xc78
	r6VG/ycua7rojpk2OT/x9Oe/6qW6mMV7fEVvDt2DE/5cMJOLKKD5utLZZ06y5TGVRenTAG
	4aXy9Gb6pEjoGQ0kXqbH3kE1Dqsgizo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
	b=A8v4Eil57w37yYL8a9ZMRfK53OqJEBrE7l+W5ZrdjASqMCz+gm9K36S/jMDXiRtY8QL8oe
	GPvKq/sAPmmo7FvTmn5JnnVhUTCjP/X1wJ0130IT2U9V8nyzX/bti1zb2tW5XxTuhYwsCC
	wfaWBZAcHMeKeHVqSxffbxbQbaWpFHk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ENomM9Pc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3PGQPawsKCKETVTFFOESBOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--suseendranb.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3PGQPawsKCKETVTFFOESBOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--suseendranb.bounces.google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a073778890so9361704b3a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170813; x=1796775613; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=ENomM9PcHjL6hWZ5PPPylT6VUcEveWPycM7d9OOuKJoRekLpxVOkJPTUU44Vy93+at
         k4PkVj3W3UdHbtTSEnHC6l1kHsAAdf6H8l3OPBOt+/bGoshvOvowC9U6FHMZUfMRkyBM
         +GwD6P8yGIirK807fkWVdls8gzL/0eJIZC1QTwIBWbxCgaVosAOFHAtEU7jN5Z2EPuIV
         XB3yprc+E3a8roFXyQvz0HXD106R2TrdhEpgfjT5kka17JY/zRTZQywEOjmv1mWN4NmT
         PpxIfluu4gEDdZXBGZ/UukD5IlQa6I+QUzF6HpkOcdXxT7HCJPl8s75G6mJur385uESw
         U3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170813; x=1796775613;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=ZiddKCjkUPqcRcavfz3BZLEgxrv0BNfe+ZygB69+SzVdvCvhF+sofhbUv6i2kuw1gN
         J4LJoFBjJ5mJbkEWRuf8fUOADLi8szKMqGWd4zT8B475ZgTd0EJm5HJ9CXZxOAnqx42G
         s1J1umyq/BtIQtsYpkulwXqPtqmCWBVA/RWaDrXxHvURfaMRovDrJ+xahJ70CO/m/ray
         nXuaU9F0j3wacz7aiMF7h4VsSdeYU67bH1S2Ap+/vrYAsZ8NcitEODq1aT6yBvavjS3w
         /nVpeTLWYUzO+8Y9+M8pgjIWZi8Z/EVEAx17ULw7CkMQR9/oiRvKgMNe6VzyNm/YDJZ9
         Lx7Q==
X-Forwarded-Encrypted: i=1; AL+hErGawTw/3RS3NHoIlAPS1J7cZDuhXb5U7ds855O7pwwyl32MlJcRFKdGqR6mnBaL7jFl71zEPgYPDA==@kvack.org
X-Gm-Message-State: APuU4Z/Zr0y1t4kDDuqL/R9wzSzoA3hVnyFECuo34VbGlmmEr32RlKwN
	IMX4OO2toQGCbXa1S3QZ3Y8TcgvRunQOStMbWbjsyUmoz9bEYsbNZoAyX99iiqbzHIt+WTSbPlD
	7UTTInBgdtxKh6Ss/xLF5DbNfwg==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr38481456b3a.55.1796170812514;
 Tue, 01 Dec 2026 16:20:12 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:39 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-5-suseendranb@google.com>
Subject: [RFC PATCH 04/11] arm64/mm: support unmapping boot carveouts from the
 linear map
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
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 051881C000F
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: aya36o56pog5xg3jamgqm8uk1igteprm
X-HE-Tag: 1796170813-408310
X-HE-Meta: U2FsdGVkX19nOlgcPA5t4aYjw6l56fvHA2JGdwKKS8n0mIhAx9/Dug5w3K30P+fn4Jjz36O+wr1CbYdeztGrFd0ktpV/dDjTnUP1aKh7PpoZs6/4CdEkKukWUSkEkunElBd5YxpiSnzWIwA16P68UixUZ8UG3LAxHAr154iOSdBVq690pdOapyLN1D6F8oVrLSLQl3go5W9aL1NkdWeTyBE76Pmgl4xJKXRsG+ng0hTxzLELykcduC4OsiVZfvNREFoYbLKJmgf4gFUQffnfpvcQztWaMl7es34xE0nackswAf8rBcvDM+wp0aOprW53FROeZ7Y2TZFpv55hBOBoZZD70drnFXm31Np6JoS4/8xnTRcOhfEJKfuDEMBnz0nTFSfaQ/S7fk7NGNhXC+22eE9qqsLwM9xuMNYOvXbK6osUvnhi6N4mVm6v/DvO0JhHIjm4j10XaMNNLK0Wod1qYxJjG02KTQKcZ23YHfvAlmzZpKZDkzZ9fijlejW4THHHv44A3o9K9MhYQddyIwXOZjKzj6Q9YpsntiXu9IKPNP6u8kyRFlITPG8dTYiuYLGlxbTpBOh0gxFChEwuiIi5VoLKZNXuFYvOVEqz3/GpYLX6fzNsRonL3vfyM6Ac+0s24zwjzXUnG0eZpZ8XYPubHJYEgFjZ8EJ+0qtlKSZIe3x64uNGqjY0I00rJlg5/3qnuEBPQEgt4jGf+3tYKHld3jXoWMwCT1gqqxiaQx08IlE5+TU2ABFpkE5b9z5qPnbfWzIKDzxJkfw7PDDTsLddpvVvODzu+F4A31sFeG3Q+x2tjtbTvjiaXpCt0fRxY+pACY+/8DNH7zP1mP3T9/P/Q/C2uyCmGdC4Hkm13laEZSSuyyoD/eXEjDX1yPlzbABMTwySlJjxrpO8kzsVfgL2GBt11rHSFn+b6SR4gldeESm9+mVWEjBr8V3xXLt0bY4zRIyMeipmw/RT6hgFuYi
 5EvaGEIl
 6lMSAsB/LiV3gZxtA0MTQD/T6iDlfRrU8N+cwP2zwJia5CjOkvJxqZ/YdZ4WsiQ5cBxpvn+o7JvoXnbKS0Nh9v/DPO97uepvvFlZGLFA95eEDdnbpH9uF2ORW3Ukzph/eK2+qIcQnyYjdbHRHJYxKN+1QEif8Yinq+06ocyweq3Jun5G5CtbY3DWIFGgGaoJsezaFbAtDhPeWOMwB7cNkRWyOGOCMDg9/vnUN5ldutnwQDOYakQ2CWxZw8rcWTt8nUjOcxlIC3GSrZ7ixoy2hP9EoucBe0dOLqvJS+6jGip/NS68gx+OQ3P1WW7ZR1FNgFGIx5cG9khjsUqLXp/Tc7LLX8a8haKkg4ZmOjRVjizP9V0qEuUIcSKwUI3z6tItoMLRq2LOgUMC84f+bXAr/1shdm2+f9il4NKVbabHISDCst6UGvqceRTZqi05LXud05WNmeXp+tRB2rUKKIyIMoNfE6LfYLpkVl6jNVfUgYuHLLotGW1t8cXu3p6FwnYkoWH6FOvbTPn4+RPu0vZ5sa1CiA+t8dqwzPy/DWsGX6WbtoDEp7m5KmfpEwcR3n5W+Vix68yb2MLf9F4la+uv1kMZ14/5cyJeM0OnPRLl9KsMMzq5pH6IIf7iIEYbttnh8cK3GzeABeM6ooXkmKUDpHb3aR+WRtG9LPdIm7mcZRKA9TfB09cEDVnOLJfwefIjZyYbCXgHazZVPcsHcZVOvJNKeOrvhckzw1ancvRstsEJE5xvrsErfV9T4ZDnrtGJJFLS6e/as+9K8rY/dhDJd2zb+gjvDFMM3PMNqqWHaOZOm8+qlZ9ZrQFAiMDyQ+AnXF/CBtJr8GFHr7+/aNTyqR6GY0g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

paging_init() maps all initial mappable memblock RAM into swapper_pg_dir
before NUMA setup. If memory carved out after NUMA discovery stays mapped
in the linear map, __create_pgd_mapping() hits BUG_ON() when a driver
later calls arch_add_memory() across an existing block or contiguous leaf
(on FEAT_BBML3 CPUs or under rodata != full) or with incompatible
attributes (such as pgprot_noncached(), or pgprot_decrypted() in CCA
Realm guests).

Implement the boot carveout unmap hooks for arm64:

 - Use PTE mappings in map_mem() when boot carveout unmapping is active
   on a !FEAT_BBML3 boot CPU, leaving runtime arch_add_memory() block
   mappings intact.
 - Split straddling boundary leaves via split_kernel_leaf_mapping_locked()
   when !force_pte_mapping() && cpu_supports_bbml3() (otherwise guarding
   against unsplit leaves) and unmap carved ranges via
   __remove_pgd_mapping() before SMP bringup.
 - Free PG_reserved early page tables via free_reserved_page() in
   free_hotplug_pgtable_page().

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/arm64/mm/mmu.c | 54 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..e99c8b21f603 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -19,6 +19,7 @@
 #include <linux/memblock.h>
 #include <linux/memremap.h>
 #include <linux/memory.h>
+#include <linux/overflow.h>
 #include <linux/fs.h>
 #include <linux/io.h>
 #include <linux/mm.h>
@@ -776,6 +777,8 @@ static int split_kernel_leaf_mapping_locked(unsigned long addr)
 	return ret;
 }
 
+static bool linear_map_boot_unmap __initdata;
+
 static inline bool force_pte_mapping(void)
 {
 	const bool bbml3 = system_capabilities_finalized() ?
@@ -1205,7 +1208,8 @@ static void __init map_mem(void)
 
 	linear_map_requires_bbml3 = !force_pte_mapping() && can_set_direct_map();
 
-	if (force_pte_mapping())
+	if (force_pte_mapping() ||
+	    (linear_map_boot_unmap && !cpu_supports_bbml3()))
 		flags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
 
 	/*
@@ -1495,7 +1499,10 @@ static void free_hotplug_page_range(struct page *page, size_t size,
 
 static void free_hotplug_pgtable_page(struct page *page)
 {
-	pagetable_free(page_ptdesc(page));
+	if (PageReserved(page))
+		free_reserved_page(page);
+	else
+		pagetable_free(page_ptdesc(page));
 }
 
 static bool pgtable_range_aligned(unsigned long start, unsigned long end,
@@ -2147,6 +2154,49 @@ static bool addr_splits_kernel_leaf(unsigned long addr)
 	return !IS_ALIGNED(addr, PAGE_SIZE);
 }
 
+void __init arch_boot_carveout_enable(void)
+{
+	linear_map_boot_unmap = true;
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long vstart, vend;
+	phys_addr_t end;
+	int err = 0;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !PAGE_ALIGNED(start | size))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!page_alloc_available || num_online_cpus() > 1))
+		return -EBUSY;
+
+	vstart = __phys_to_virt(start);
+	vend = __phys_to_virt(end);
+
+	if (!force_pte_mapping() && cpu_supports_bbml3()) {
+		mutex_lock(&pgtable_split_lock);
+		lazy_mmu_mode_enable();
+		err = split_kernel_leaf_mapping_locked(vstart);
+		if (!err)
+			err = split_kernel_leaf_mapping_locked(vend);
+		lazy_mmu_mode_disable();
+		mutex_unlock(&pgtable_split_lock);
+		if (err)
+			return err;
+	} else if (WARN_ON_ONCE(addr_splits_kernel_leaf(vstart) ||
+				addr_splits_kernel_leaf(vend))) {
+		return -EBUSY;
+	}
+
+	__remove_pgd_mapping(swapper_pg_dir, vstart, size);
+	return 0;
+}
+
 static bool can_unmap_without_split(unsigned long pfn, unsigned long nr_pages)
 {
 	unsigned long phys_start, phys_end, start, end;

