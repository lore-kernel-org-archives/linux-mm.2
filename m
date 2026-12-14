Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85F49606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hamDo0ID
Received: by kanga.kvack.org (Postfix)
	id A70E86B05B4; Sun, 13 Dec 2026 22:34:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A49AF6B05B5; Sun, 13 Dec 2026 22:34:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 961066B05B6; Sun, 13 Dec 2026 22:34:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 707DC6B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:34:42 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5FD6D1A0122
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:41 +0000 (UTC)
X-FDA: 85541171562.19.2E2BC3B
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf14.hostedemail.com (Postfix) with ESMTP id 98BDF100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:39 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hamDo0ID;
	spf=pass (imf14.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797219279;
	b=5KtsuLWW1fV3+fLJPSopH13zaZmCQm58PimZeC74ibAbbD85rlNRsvVcSNgt7mvyFkYvTB
	ZYPlEQdbKrxbAjeNheawHUyTktFJ8VQax/m4yzLSbogV3xfeNsewoQDyB0uLR0rKE7rfAH
	yFSgBMOK1RDRtYPIidRMyBnW2tEeNy8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797219279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
	b=qmEOuXOL06nXMO6MRNcAi9DX5uMUXGBiPWcoGvdSUkY8YdUK0JCsCFOi+XEcBkadZR4Px5
	7YkHmQbSC8IKL1A2qd7mreB+BWkVfGuVKQtY7rr2LfrTAoaG9kdxK7u/7XN0OI3jc3BEK0
	IWWZS+GUHFIiuxhkLBDLvDYePnUV3go=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hamDo0ID;
	spf=pass (imf14.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so13975855ad.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219278; x=1797824078; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=hamDo0IDFKQulmMXSTXKOMZ1Wfz6N/XBnfZEPmB+c45gPexbU3WuqEGISGQS1b7ME/
         6Uvi8U6X2LtlkrlnLsCp36nmF5IlXYAGLBqzuFCDFYNKchUMT9+1YhIttCnrsNY+XN+Z
         3BKpKBpP9rSjJufKKMWOl9iDqT5+a7NhY6+RjyVI2Ov7forqsARsly4+51ZjhcthHNQ2
         lir0UvrUzXDS5nU/NbuDU3yxFRiDxo4g0VJjNsggTjizWtcdNyMt7ad++3Hc+vaAYrHp
         hf06w+2GxCsmYl8gPeKbeb/zAqeB7OtHu3MJ3PY7cKSJXgqujNM70SRoLfGkDfq/xlBY
         Rnig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219278; x=1797824078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=2xKpzngmq2ncI+KGGu7597iWmsQk53GkCAe3v4CZHBFdOPruPlwMHU2UkJnh/5T0ez
         9gtVtrH1SJkk1KjfgmVM8G23/4kjpz7dTeQe12b9M3kxhQVWRgmMn0JxNvSRxR8tHFCi
         qutE4JP8ilIIjU2pk4cajOY0K+JDNKOoKdU7dJL3XXJe0LBDk5AsmGSe0IGhtatxR/CE
         lUZ3wK9b0pqzya5F54EKG23e/RpbM0tJopAAL166QVzTqESyFYU01SZ/AeWn2VxS/+ni
         IqrvCFAc8FNSXTKltdoFKu+lA8YbgPpskJLuStxQTA/rZng+4WboWJ+GV7wuJQrc5L97
         RQGg==
X-Forwarded-Encrypted: i=1; AL+hErFm3Gs0xmnALwblS60ifSA/mF0kk7MI7RTcw0Nrlqmzdq5xnO/ZckWMVBLrRCKKmK02aLwZmNJLbA==@kvack.org
X-Gm-Message-State: AB4q+uGvr4QihL9sC0wCIZvGyla5z4RQUUF6FVha1LW8fUHHHUngUqHE
	AxS9Rdfm/yiLDxo2akw/6jG6qubkaVHo1mcZ69+Inh5RVwWq0JBG6ZMv
X-Gm-Gg: AZFdTZfG+XwLFyHUgvAVqx+yd66TaUoRXRlkMeuJmRRl3kE7m+Fho9zQvZ7+cZ9Fl0K
	O8n/KoGyw7GxXnzw61lBVvtEViEFiCWmWzlJIrII/PvMynB/p2ZBEhrZMcTaJRGM8l+mKNpPVfg
	66uC7ESUTag6LKjKcMtesgsHaSikgUjgawNY3hvrbQvpq+AWaZy1ADTnoyOeArwVWNk2bSyGD87
	a7WuSmgSZadgZXFwCm53/HMtU3Lx/uWzNjm0CR5F8lOoMlRS7Xm65VXmzbV69NqUQCBYCZpsUry
	AhDXPp1OC+QSJzE8M8SkBQpHjO3m6zZUJd9zdcwHZD4OxR9I3iLwRk9KRUApjJQ0gnyVKd8wKDN
	neesLyNAgbHWKDGMw5LPqOca0VZUK8ZqlZTfTFO26Pho8Nbg/I7Zryw9E0xxcgHr2zXKjoRdB55
	AKMs1eXAhyTnOzUx5RB2KKxdnDfFNFsUtgx61lBwrd/UrYEnVpQBD14UHucNpjAUoPdsbOB+KSK
	jXT/I8XGZb30/x8knuGk7LDafdr0S1ER0gK7E2s1xZF164Y47nj8L6/8gVggjHbd0BdbJy/IdAV
	3ax4GgN2motJ5tO0jpywKvMxCDyMGQuVCn3mpLqZI5US
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr3817752a91.34.1797219277841;
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm3051698a91.4.2026.12.13.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: linux@armlinux.org.uk,
	akpm@linux-foundation.org,
	david@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ljs@kernel.org,
	rppt@kernel.org,
	deller@gmx.de,
	linmag7@gmail.com,
	klarasmodin@gmail.com,
	anshuman.khandual@arm.com,
	will@kernel.org,
	steve.capper@linaro.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] ARM: mm: use upper_32_bits() in {pte,pmd}_isset()
Date: Mon, 14 Dec 2026 11:33:59 +0800
Message-ID: <20261214033359.1231222-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 98BDF100012
X-Rspamd-Server: rspam03
X-Stat-Signature: 9suyhkci4fmmddhsxmu4yco4qsezyrzp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797219279-664742
X-HE-Meta: U2FsdGVkX1+UNLd0VqowWz0NU1AXHCe9FKPAEqUddGyNjbPX+34j3qg/RwLVf7TcfZCGSLWEr4JdU5vD/m7UAu+tPvIXtqmX8KqkevTDawJNv36AcbDSGoaBNHm1kP/e+ibVmaOxtQgefBnWJwQLi0Sv/JuyHq1848XqaA3Pb4pUKrmxyRksdC8F298uyfj8VUpr6BmbfQSFV/GpI/OSCtUXFUckxTrOPUv2LnL7Kni49xK2F1Mw6E8h/dX0t1yFfoX8VVhAtWA4NNlY9U6s+Y5vsBU7+S3ck8WSj/BYRRZ+f6AbTowB6iWImWEPjwaFD0ra4SaUVRMkH4kXD7ZXbXwGX3Qh9c4pqAwCsDDEOouQDwK00HxJjrORt15fV47Pa+0WPaYTCKOiew9hLmfar/LuryN+5SDDwd0OUWenkIIkEZ8FZC9tWEeZcaBtqkpCHAMXSAaSohFPLBsMaar2aojONdFpCvEI77mn+ZEyHwkMuhvXkyoBHUOm4EEgMOh8jCyBE2lOMjpYoEJezpbnDHq8MNxDA6SFGyhBxXO+Z+hwlSz/1w7q8b7yFT73Ohb2qqDpIIy+KK06ApgtSOX0MHVAoJkZlD/yxqV8R9vrAijl+c83BqNUSEFSW4saRHP5TigE3okkUmsv6pRqYG24EFjyQVshOEgzmJrlmWRXqJGybWFYHOpGpG+zkwQQLsB7BrecicToYe7IYjyc+QbtlVPdMqfy+6UjHRns/iEIFvLl3PEnU0bMvhWvkLXy3Ivch+12RVlqQskboeKRJ4NTWNRC+90suJ5LUhar6GPFfgbCF414i+ztmdqSJRzqLTy4MN8KPDdlinCqP1gAIwA7Vk/mx+YgaZj/LaOT8AAdlZcg3kKc2pvYNafkninq5Nqmc7CBu/0FqD42WT+X91TiV99hkkmUa6ehmPhaqtScRChfjNyGmm7FQX2ZolFXKfgmwxNpJ8glxocaN+C/S9d
 OjwLS3iU
 ARCK1Tigsss6dIhA9NOHjZ6v+GGRDzFSKKz2t3PHax2uZ4uGICLwYVeh3fpzZ1s2un3CA7MrXn6yfGvETKHG8MBq86fwF+urVVv1p+0SZ0k+Ufmu15OuvR2Lj4YJJZ5U8bUpo8vizMzX9HNtUdVDsMbJN8DJPLc73rdhBz9j9o7F6J/IOCC7zkr21blXTC/hmjjTQ0CN4MktecsRaLjSk8q8T8XErC0CFbtX3Ye9dW5XAfBVu5S15wMtnb/fQpLzCNPywAPGDKw4qIdXIWS/XtkrozkOAEsko4D82JeD4v+cdGmdjPGioNPNG8rP1tveBe/BPieWlL+5a7gHnaSeYD0+p3mHF3neq0b0FASDjrAvRPmqiCfMDPNTMCLr7rwtZEeKrbSRT1Y6BlxTavrgf37pRXGtY1uEolCFpuYuihzUrgFC81xVwcXVzCi6Fvfit7t9bJjNlh8wV0Jr92nI+2ZxPfblgKmCC8yoHxQJ3I/S4QNVkVn8FLH+Sp/3ZQXqqsfk/DJMzH4/HBLaIhzENATEF+sRH7Gj5sC1nqB+VgaklNGbdJw+mXbbNdY3bgR2SGVLtqGqoIOHfnFGYecAvS7MAq1CoHJIYtodaBrNNbI//nWezOhZ2vpHRvnNHaC0AXF8F+3RSAXHFeNvpU375uSoilh+VdeZ12rZrQHdA4RQXvtFOSRyV6Gubtd8lfPC2hzwzOLXs3mDi91RD8k/ENyjuuRG1gwymlXPYH9fEG1yAxQMck0WW7/lR3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

With CONFIG_ARM_LPAE=y, pteval_t and pmdval_t are 64-bit types and
software flags such as L_PTE_DIRTY (bit 55), L_PTE_SPECIAL (bit 56), and
L_PMD_SECT_DIRTY (bit 55) reside in the upper 32 bits.

pte_isset() and pmd_isset() test whether the flag fits in 32 bits via
`(u32)(val) == (val)` to decide whether `!!` is needed before downcasting
to int. Casting a 64-bit constant with bits set above bit 31 to u32
triggers sparse warnings at every pte_dirty(), pte_special(), and
pmd_dirty() call site, for example:

  mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)

Use `!upper_32_bits(val)` instead of `(u32)(val) == (val)`.
upper_32_bits() safely handles both 32-bit (non-LPAE) and 64-bit (LPAE)
values without shift-width or sparse constant-truncation warnings,
evaluates `val` once in the condition, and produces identical generated
code.

Fixes: f2950706871c ("ARM: 8108/1: mm: Introduce {pte,pmd}_isset and {pte,pmd}_isclear")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 arch/arm/include/asm/pgtable-3level.h | 4 +++-
 arch/arm/include/asm/pgtable.h        | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable-3level.h b/arch/arm/include/asm/pgtable-3level.h
index 7b71a3d414b7..66ac5c06cedb 100644
--- a/arch/arm/include/asm/pgtable-3level.h
+++ b/arch/arm/include/asm/pgtable-3level.h
@@ -111,6 +111,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 #define pud_none(pud)		(!pud_val(pud))
 #define pud_bad(pud)		(!(pud_val(pud) & PUD_TABLE_BIT))
 #define pud_present(pud)	(pud_val(pud))
@@ -173,7 +175,7 @@ static inline pmd_t *pud_pgtable(pud_t pud)
 #define pte_huge(pte)		(pte_val(pte) && !(pte_val(pte) & PTE_TABLE_BIT))
 #define pte_mkhuge(pte)		(__pte(pte_val(pte) & ~PTE_TABLE_BIT))
 
-#define pmd_isset(pmd, val)	((u32)(val) == (val) ? pmd_val(pmd) & (val) \
+#define pmd_isset(pmd, val)	(!upper_32_bits(val) ? pmd_val(pmd) & (val) \
 						: !!(pmd_val(pmd) & (val)))
 #define pmd_isclear(pmd, val)	(!(pmd_val(pmd) & (val)))
 
diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa3..0147c1653dfc 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -45,6 +45,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 /*
  * This is the lowest virtual address we can permit any user space
  * mapping to be mapped at.  This is particularly important for
@@ -155,7 +157,7 @@ static inline pte_t *pmd_page_vaddr(pmd_t pmd)
 
 #define pte_clear(mm,addr,ptep)	set_pte_ext(ptep, __pte(0), 0)
 
-#define pte_isset(pte, val)	((u32)(val) == (val) ? pte_val(pte) & (val) \
+#define pte_isset(pte, val)	(!upper_32_bits(val) ? pte_val(pte) & (val) \
 						: !!(pte_val(pte) & (val)))
 #define pte_isclear(pte, val)	(!(pte_val(pte) & (val)))
 
-- 
2.56.0


