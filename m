Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02A87606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UeascKDs
Received: by kanga.kvack.org (Postfix)
	id A0F496B05B0; Tue, 22 Dec 2026 18:17:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C0256B05B2; Tue, 22 Dec 2026 18:17:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88AD96B05B3; Tue, 22 Dec 2026 18:17:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 495386B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:17:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E1F35A1889
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:13 +0000 (UTC)
X-FDA: 85573181946.20.E2E1061
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf25.hostedemail.com (Postfix) with ESMTP id 18942A0006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:11 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UeascKDs;
	spf=pass (imf25.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981432;
	b=TyTibuCqQl5oPUpmVJsC9Rcb3HP9V0jQheHwAnvIRfi2zKEzOYl/J3BYtH/a/fu0qY305N
	F1EyrmBEeb1zRiVEd4LWqTNt3bgSOtd5819Kv9lIGo1tUtMx7fUmrU+F18QekpuQuTNqqo
	UINPTec90K8dnlaiTR8Yerz4D+LTKmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
	b=LgANQu4sOWiRK3qrhsexctBuwEh1WoVKgAqH3y1jO7pjqp5VeqDdzGI+JZJQn9s+PS9f3k
	mIIyeMKF4ZqoLk0HTNlAiGT8JF19bhj8ryhKL75CEiH1SKdM7+NDHJi8qkTJsmq9tsnYr2
	U5gxdffd1+lEPtp25OTGKeLyVKidbsA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UeascKDs;
	spf=pass (imf25.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso674663f8f.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981430; x=1798586230; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
        b=UeascKDsl2xyzzrymEilthOEcNTK18a+n+r2TDisMiTt2kMVjhGmhwJZUeQLrBRw/2
         y4Ta+cNwyc/ExN6gftnnJ2qlF+ugGE9tDEqtjN/oUFi1zax7PzphpkjYPCThaiiuK6Aj
         1BT++nP21rD6oiGnzx03F6Q4RBfzAI6RyeqE7zcgg3nQwNrU2yZiwko8oHP2buR3UedG
         89hGhEVlzbL1sF/h8abJbXJFDeqJ9Vc5XApH9zv6p82w98dWjmkEMyh9qNA5dNvyNF/r
         iqUbPD78v55g+hWJLKyCO21yIskNF9uhAuQMLL6crAtKfDaZs7LdSsgU5ZsTsrcwfHUR
         jRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981430; x=1798586230;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
        b=CJUhv9AtRe+pkWS7JOXDibPtf53KpM8+NV9Zj/jppDPJbaxEKJd5HhMYorOwPZsxVo
         ydXhmhU+TPL6O2ybmf0FwimTR8Gnz87iprzDbXhl6ZcIDlH9tPf3M/29RmHq3g3wFO/9
         9JxgGFM9LbNgnayx90QRCo2j0wXVVj8NiwxdoqV8ayMkXqy9Szn51nMrP88aF9yvhHNs
         NaLLUH1nlEISIVL/DNWLfpO47+FvTfT72KYnIbl6XLlrFaZGT7R5gxpqyQRSOGO82Syk
         wqd3ef4/AO8cZfq/Irck+d4df9BqYwYF29IByv/bq4eJkxknQEtAXJeU12NLlkPgB8Yz
         7+jA==
X-Forwarded-Encrypted: i=1; AL+hErHsT2MZxkz+mw1MVqQYvkxuNzqFdf9uGJjQ/GRSSxTKitES2W0shPQLYKvuECaW713iTS6mSii5xg==@kvack.org
X-Gm-Message-State: AB4q+uHQDFJTpSVdfNIKhYduRcYeAzENLli26DtYAkVECMUnA4mj1sW+
	iIvQO+r9/ASm6ZDky6kDoNu313elubo8NgrSI4cHct+UVbQOe3MpiJpf
X-Gm-Gg: AZFdTZchqX7HLOB3o4POocThZ1iavcNUvooJSStRie5MCtdM+YvCG+CIbOy0FLxniYr
	asGxFtws/wzmN3XMBVu2MpD+Zp1ye99lH0zMSgD7gpsIsEPD1MGEBJItyis2u9yr72pzuszXemv
	QrcHTc265pN6jJTxxp9CNKJDwQ6Fnjs5E4ejXkj2GsZgCSJJpUlRxHY9zgh05nPtJz+BlUjjYPv
	8QBqmO+/AbywkgjxDRSPTpIgShfCkW0xuORQcHoNDHsP9D8TElE4mSDuBGLCvaATOVUvt77q8Eh
	yQ3P3dfxGsJNvmrK6VAsWg5uny5O3RDbf4HdkGP913SdlLA0raZwMv2jYWNXqHLvtGGNXOuRWq7
	KQky5YjkWRAdxeNh4ZbLOu6v0rW9/14TPmU4RXGzTMRsgVjxMQX6sxwKLXjKbaS0TSs/AQVhrW6
	smz4VrBWj7FDb742PJVxMDPA4Dmt8QtxXp7jsghedvhOsNiznU3H6KQ6LGs8Bj7IuBQGWPElHe0
	4YDIFa0tSGtFCI5wJJfTUio9lfyYpLnWKO599NSg14dv+fNIhBT+xNQTd8t68etc4z88YyMK/z8
	tEXfutdKRsOUsCYTClqkaD83dwg0Nn8Odr/JyBOQDfc2SFnpqO0sQkZM/vzLAr+7IYboMs8ZMmw
	myo8xGBXE68jOXkuPB5Zi1hhODIanRIFwZWtdYMZ+GxsaZs7LkK/IHSY+TmUd/BHxY6LEvBBQ6C
	VIu3zh9miYUJaVKeZ8Kfhl2BTBFw4fLNJ0nGIuWe33ppaS4hEQv72Pl91khcu/gPs=
X-Received: by 2002:a5d:5846:0:b0:4e4:13d5:d8b6 with SMTP id ffacd0b85a97d-4f00dc045a3mr7206541f8f.28.1797981430354;
        Tue, 22 Dec 2026 15:17:10 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm25865306f8f.44.2026.12.22.15.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:09 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/memory: avoid stack protector and double pte_val() in vm_normal_page*()
Date: Wed, 23 Dec 2026 00:17:03 +0100
Message-ID: <20261222231703.319357-1-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 18942A0006
X-Rspam-User:
X-Stat-Signature: kzky9c7fwds5nz4pqaoaq19ecx676mw7
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797981431-940427
X-HE-Meta: U2FsdGVkX19PGm9cf718v3AQsyky7PZELR2ykfgECYhP+WHXtOIKnYHQX6X1fSgUKFMqdcwRisNugc3kWbQBzNN8OUvdtCiTcjQnDLDTKotOgEw/OFf6phU5UvkwAvQDz262Luk9RXqff/IQPVvt3O0gsvQmpRW0nwHdPtxCbBzPsabGnL5qC5Zpl6yIeV0QtBlshsIh5wUiG2Kgy1nLqsbua6cVugr3g15Da6yGEljFQRUXF9bnmKg/Y6j17nNIGnBN58rSwrwOAmU/yIqOmGvmo3Ew9rxGXf+KZ9FLsDCm9884bntPlxTboT7RMPd3C6V+WnLcaJKM/0IhIXEbPI0v23A+x+X63lTgyKWYde2AThX/JTUhkm370OVk9X1OanfpBo8OnrKEnWaGBsKGVGXEeFpGOZT2BUHnOBaentiLDX/d0mFtFjAQ8Fn4gFyjXTZ/na6hZyTYAMUtxaiSsMOvD+WKtgWJAmFL+gfWAYGhKPSKiDxL6L5AZm4rMbWqMlY4rFiObXnMd7+LC0QIxyFrbf/3Q+JPQWiRvLQIGH9X2yY088M04VNVQqEmzhIaja3WhiMcj7+LjZWIYzUqsGTfVfqAMm90Qq3P+3Ydr8lg/wmCX2TS+h8a5G+9kefCQ064y6UUfoqmZv5gOpQlYTgpdTvleKAyjXNahgbw+AXZBDHipkblbB7gDVXxTaKgC63BBdbUHYlx5+Eva4OWe2q9Ka/XBT7XCImx/h85crH/QJxtXlJ7p/LKwk8TUpN35jkdyJbypfv5FwaMG4IuJmUWWjnYdsEKq1dgDAT5WSQU7zZoCQuVdXaf1DCwcbafrwDXr2MOpF60kiGuR+pt6Hsu9vBg0xuZVSfZiXr39oU4Cr6tPlxYhI7wIC13tIsHSyAoaky1BqO4pTB3ML8Qq3qWmtAGuvSZVEL+saw6CC53FTROKhkZbM1H3tzAGEGPq8O6Cry02VPocm6Kf+9
 NYp2LAIU
 ekcfMXG6qpoekPHuZ7nM3E/FcktofBppv5Xi6fRVfTmKb6FBFIdiZuPNJMgaEPRX8I+aE8JnhI9/GUZ/z0nMF9VbgzQMdFRlA0uuQWDMZt5wxKkZYOPhXAIb7rX1zTqMhSJ8hoD2yEYploGBqhf8mWYDddC3GymvpcG0DCmiDQ3rrRzF7H4qLv7sO7aT50tzk3c6vBK/qxkBdC0QRc/c0Otk338YXg+wW0yU7QxpUUCwU8xq+FPf1mMSXFschpRfUB+Mp0p8ot4BrOB/GeBh29OyJUpWkZ8E/WQ+qxcl3ubXOFfTdtLHmhuO5r5CU5xPv6pnyqvtfgRWwDV3O0b4CcWgv6EVLh8PCOZ2iY47tWwm3nGy/JufRiTN2fjN2q4SN9j22Cd2aY62ZsVhbZPWgWMFCVfLxr2AJuzZAF7uXrj4lT5fZ15DcewbdTaIHiJDPjTBK1OxV46jz9ePfi2WW2KaCKSG1rN8QOpkRZs++uOjRIaiPNiHUVyrjAbsdh+xqWsI5crgu4AXcJxRp7cWOQ5DZXKQ4YZYxNwquy4MaiiQdPgq1R2ZyIiWPXcJ8aYLJlZthYlYRGmg7j+w1NKOsdzAToYrGni5eMfKWWaAurlpTXzSmdjuDL8dr3WWVb2+PwHFCU+L9u6f9S4rMvcDVJ9+EyxeYHjTARWyOLHyzcEhocuSOrPclzbXr/ChuW4yZsf2ZJY9uJuPP/n1pgWKdxuHop1qLqdbYNB3ryKi8CFpD8RplIx2cIHENRmNnempAWk/Ad6AyceTQIlw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 092836fedd82 ("mm: standardize printing for pgtable entries")
refactored vm_normal_page(), vm_normal_page_pmd(), and
vm_normal_page_pud() to store the raw page table entry in a local
variable and pass its address to __vm_normal_page() for
print_bad_page_map() error reporting.

This introduced two hot-path regressions on every call across all page
table walkers (munmap, fork, mprotect, gup, smaps, etc.):

1. Taking the address of a local variable (&entry) triggers
   -fstack-protector-strong, adding a stack frame and TLS stack-canary
   setup/check to vm_normal_page*().
2. Under CONFIG_PARAVIRT_XXL (enabled by CONFIG_XEN_PV on distro
   kernels), evaluating pte_val()/pmd_val()/pud_val() up front
   duplicates the PVOP_ALT_CALLEE1 call already performed inside
   pte_pfn()/pmd_pfn()/pud_pfn(). Because GCC emits pte_val()
   out-of-line, ALT_NOT_XEN only patches its body while vm_normal_page()
   still executes two out-of-line call/return-thunk round-trips even on
   bare metal and KVM.

Avoid both by having __vm_normal_page() return ERR_PTR(-EINVAL) on
corrupted entries and deferring print_bad_page_map() to __cold noinline
per-level helpers (print_bad_pte(), print_bad_pmd(), print_bad_pud()).
Because __vm_normal_page() is static inline, ERR_PTR(-EINVAL) folds into
direct jumps to the cold error path while preserving arbitrary page
table entry widths.

Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_STACKPROTECTOR_STRONG=y,
CONFIG_MITIGATION_SRSO=y, median of 40 runs):

With CONFIG_XEN_PV=y (CONFIG_PARAVIRT_XXL=y):
  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.857 ms   0.736 ms  -14.1%   0.235 -> 0.199 ms
  anon_4k_sh4_128M    0.893 ms   0.768 ms  -14.0%   0.250 -> 0.224 ms
  sparse_4k_256M_50p  0.892 ms   0.769 ms  -13.8%   0.252 -> 0.227 ms
  shmem_sh4_64M       0.453 ms   0.391 ms  -13.7%   0.128 -> 0.118 ms
  pfnmap_sh_512M      2.047 ms   1.510 ms  -26.2%   0.497 -> 0.446 ms

With CONFIG_XEN_PV=n (pure -fstack-protector-strong overhead):
  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.608 ms   0.568 ms   -6.6%   0.186 -> 0.174 ms
  anon_4k_sh4_128M    0.657 ms   0.609 ms   -7.3%   0.211 -> 0.200 ms
  sparse_4k_256M_50p  0.647 ms   0.590 ms   -8.8%   0.210 -> 0.196 ms
  shmem_sh4_64M       0.328 ms   0.297 ms   -9.5%   0.108 -> 0.098 ms
  pfnmap_sh_512M      0.945 ms   0.741 ms  -21.6%   0.324 -> 0.266 ms

mm/memory.o .text shrinks slightly (65758 -> 65724 bytes, GCC 16.2.1).

Google Antigravity (Gemini) assisted with perf/disassembly analysis,
patch drafting, changelog writing, and the QEMU/KVM benchmark harness.

Fixes: 092836fedd82 ("mm: standardize printing for pgtable entries")
Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 mm/memory.c | 71 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 20 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..a9a3cf0722e0 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -641,23 +641,40 @@ static inline bool pgtable_level_has_pxx_special(enum pgtable_level level)
 	}
 }
 
-static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
-			  pte_t pte, struct page *page)
+static __cold noinline void print_bad_pte(struct vm_area_struct *vma,
+					  unsigned long addr, pte_t pte,
+					  struct page *page)
 {
 	auto entry = pte_val(pte);
 
 	print_bad_page_map(vma, addr, &entry, sizeof(entry), page, PGTABLE_LEVEL_PTE);
 }
 
+#ifdef CONFIG_PGTABLE_HAS_HUGE_LEAVES
+static __cold noinline void print_bad_pmd(struct vm_area_struct *vma,
+					  unsigned long addr, pmd_t pmd)
+{
+	auto entry = pmd_val(pmd);
+
+	print_bad_page_map(vma, addr, &entry, sizeof(entry), NULL, PGTABLE_LEVEL_PMD);
+}
+
+static __cold noinline void print_bad_pud(struct vm_area_struct *vma,
+					  unsigned long addr, pud_t pud)
+{
+	auto entry = pud_val(pud);
+
+	print_bad_page_map(vma, addr, &entry, sizeof(entry), NULL, PGTABLE_LEVEL_PUD);
+}
+#endif /* CONFIG_PGTABLE_HAS_HUGE_LEAVES */
+
 /**
  * __vm_normal_page() - Get the "struct page" associated with a page table entry.
  * @vma: The VMA mapping the page table entry.
  * @addr: The address where the page table entry is mapped.
  * @pfn: The PFN stored in the page table entry.
  * @special: Whether the page table entry is marked "special".
- * @entry: The page table entry value for error reporting purposes only.
- * @entry_size: The size of @entry.
- * @level: The page table level for error reporting purposes only.
+ * @level: The page table level.
  *
  * "Special" mappings do not wish to be associated with a "struct page" (either
  * it doesn't exist, or it exists but they don't want to touch it). In this
@@ -713,11 +730,12 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
  * order to support COWable mappings.
  *
  * Return: Returns the "struct page" if this is a "normal" mapping. Returns
- *	   NULL if this is a "special" mapping.
+ *	   NULL if this is a "special" mapping, or ERR_PTR(-EINVAL) if the
+ *	   page table entry is corrupted and the caller should report it.
  */
 static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 		unsigned long addr, unsigned long pfn, bool special,
-		const void *entry, size_t entry_size, enum pgtable_level level)
+		enum pgtable_level level)
 {
 	if (pgtable_level_has_pxx_special(level)) {
 		if (unlikely(special)) {
@@ -730,8 +748,7 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 			if (is_zero_pfn(pfn) || is_huge_zero_pfn(pfn))
 				return NULL;
 
-			print_bad_page_map(vma, addr, entry, entry_size, NULL, level);
-			return NULL;
+			return ERR_PTR(-EINVAL);
 		}
 		/*
 		 * With working pte_special()/pmd_special()..., any special page
@@ -761,8 +778,7 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 
 	if (unlikely(pfn > highest_memmap_pfn)) {
 		/* Corrupted page table entry. */
-		print_bad_page_map(vma, addr, entry, entry_size, NULL, level);
-		return NULL;
+		return ERR_PTR(-EINVAL);
 	}
 	/*
 	 * NOTE! We still have PageReserved() pages in the page tables.
@@ -787,10 +803,15 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 struct page *vm_normal_page(struct vm_area_struct *vma, unsigned long addr,
 			    pte_t pte)
 {
-	auto entry = pte_val(pte);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pte_pfn(pte), pte_special(pte),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PTE);
+	page = __vm_normal_page(vma, addr, pte_pfn(pte), pte_special(pte),
+				PGTABLE_LEVEL_PTE);
+	if (IS_ERR(page)) {
+		print_bad_pte(vma, addr, pte, NULL);
+		return NULL;
+	}
+	return page;
 }
 
 /**
@@ -831,10 +852,15 @@ struct folio *vm_normal_folio(struct vm_area_struct *vma, unsigned long addr,
 struct page *vm_normal_page_pmd(struct vm_area_struct *vma, unsigned long addr,
 				pmd_t pmd)
 {
-	auto entry = pmd_val(pmd);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pmd_pfn(pmd), pmd_special(pmd),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PMD);
+	page = __vm_normal_page(vma, addr, pmd_pfn(pmd), pmd_special(pmd),
+				PGTABLE_LEVEL_PMD);
+	if (IS_ERR(page)) {
+		print_bad_pmd(vma, addr, pmd);
+		return NULL;
+	}
+	return page;
 }
 
 /**
@@ -874,10 +900,15 @@ struct folio *vm_normal_folio_pmd(struct vm_area_struct *vma,
 struct page *vm_normal_page_pud(struct vm_area_struct *vma,
 		unsigned long addr, pud_t pud)
 {
-	auto entry = pud_val(pud);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pud_pfn(pud), pud_special(pud),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PUD);
+	page = __vm_normal_page(vma, addr, pud_pfn(pud), pud_special(pud),
+				PGTABLE_LEVEL_PUD);
+	if (IS_ERR(page)) {
+		print_bad_pud(vma, addr, pud);
+		return NULL;
+	}
+	return page;
 }
 #endif
 

base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.56.1


