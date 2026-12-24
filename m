Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3EB6606A321
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5+bpmfh
Received: by kanga.kvack.org (Postfix)
	id D6AE26B05B5; Thu, 24 Dec 2026 15:28:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF3986B05B6; Thu, 24 Dec 2026 15:28:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBC1A6B05B7; Thu, 24 Dec 2026 15:28:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8AA9B6B05B5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:54 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D4E99803E3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
X-FDA: 85580015346.16.57A9B8C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 27228140012
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H5+bpmfh;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144132;
	b=LYha1zkeW4qNdB1MnYS/CFhweZJ9J+mvk/h29DQ2kVaf8TjX2gnWlRmQ3jPe7OEhNq1MvE
	JMAqg34SZCkheet88II/UiJxTzwcRBt2gzra1zuc/b5c0TANOXmQbrIZFToWkMq9RIHzy3
	CdvEQMIU4wS1DISsvgnSFK1xB/W/vME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GGficX8wtVxq/jNGtxD36Zv2pIaaAQP9Mla2JcN0vd4=;
	b=0l7OmBMxNHlRmTj0M/IRwbiXS+UJI6B1W2xUPejbkUro295ArdXULJDzTBMexA6Ww5gipS
	yt0cWouilrFKqW2KMo/W4fe4Gv/C9SksrXD0SwrdWD+ednDXwEtPcNqjyxMusrAAQyLVqZ
	pErFJNaAlAo3fwZ5eHjPKaoFYe2ubCE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H5+bpmfh;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E17640069;
	Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5DD1F008B5;
	Thu, 24 Dec 2026 20:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144131;
	bh=GGficX8wtVxq/jNGtxD36Zv2pIaaAQP9Mla2JcN0vd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H5+bpmfhXeFZG8ufhJ5KCekoJiEfhcRUBqB/RQ29dXCskp2yhAJQK/lArF5O2BrG8
	 ndqV5QHk88F1/il5XjdMgt+2OZsXwhuMBusUfeselGsxpTufL83Vo1dwYHpjIVisXX
	 a/fKaAjuxiwcMA+cQg/bvHFEsjxzcc6zK/Bhc87B0cl8+2nb5NbKyaGe11IbEjD5t0
	 YA65fFOrlLa33kLN2YWu5CJpjYY+9hEZEjYHItjm4Hzx9DnwcUdmviAaPnPznh/oSy
	 dZNQOr5D0CuzuCo2ANYlTb8kr8SF+ZrYBf5p861FiU06Kgz87w4gnnRhaZzO7nsjIV
	 L+QHkKAudAdyw==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 5/7] kho: validate the bootmem array address and length
Date: Thu, 24 Dec 2026 15:28:37 -0500
Message-ID: <20261224202839.438231-6-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 27228140012
X-Rspam-User:
X-Stat-Signature: 4bgcd9rabu1bh8wbsmqxzkb49ja166uo
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798144131-128938
X-HE-Meta: U2FsdGVkX19p6ULwYKjTAx/LmEGgfQTu8DzsCFqPOhzqvytFMKgkB3hcQAiHDt6a4nroHbG21yErRkWFWq6q/jLUiMZ8bAy4nQZAkQ59me3HQfuVjObSJXxW2jMU6jGqxD27B1XD6SetFy6WFEgu/rUrbFWonwJSN4e3zTB9S2YlDDiFjXYD3u7RdZ8Pp5FrSUeanPsGrTJclbFXYhniTApGhvlSJK05tYU8tCyFaEZ8t0TFtiGkYKzhkJ4hkZJ0miyDzVfck+HZcB4XdKGTr1IP4QEBHGu8LoDgfNhcXOGUznyyJV/S2zC4RocWyfFuXhuriwxYHrz3VoU1cgAW8H5O3lm+RoEoO51FOOOtR9P/ydwsMqTiPpaZ1YSLHu55AFg4ACQYp1149M7w3xh5e/i1MHrONX/pGuGO/i7DLijU1WTD3x2woSQfWtkb3A22dtixBRjp4KGqo+9pPWHCHM8kiQ5HHMdTCStob7/jqwqa7ttC5OV22Ru2FBrNQjZCw1Odc4pO+Pz5nUFBpDhYlS/mjk8XEKJzmBUpgG+Ca1FexhNoDgHtyAFA4fpY2nTI0tcogY46a/duAhv0hryv7V6qGcHPhanek7cc2EII/16ftd3RXpmXuP3I6vBK405+tr5H2e31XZpw9zh6P96X0/wRNuAd7x+tuii7OiigiIMAvH6t/SPNC+NnxC3W14MrMSZbWreJqR3nREMK4tYd+C98kv/h5l+JcDX8hlsZK9WMUtNTZefqUPff3ICN6giVj9WUAbheyBPDL1I3gBLz2HXKjZQwpF4H0ZbykLunBY9zN6jzq0rcxxXry9LlCaubI12c3ViRukYyLJtX+BPu6RCUmXIMy84oDS45NBgT9t46CYuSP1ptooZVyCLeMOp7gSikPpC1wt0focaT78uNK//dW384hPTT52Xf88EuKNFANqkF3E1ewnv9Va2EnAtG1WGNLd3i+GmBavm/9qy
 iFWxtoNk
 OrhfAQO6zDShjZgdWxXxNEXVFOPlkPoAeYcia4QFuqDWPaSXNdI1XvHslhudKxXizSZBuIKLXd4yNSsTaBAXxbs2d8ZSumOPVGkzq3Zj5LLuznRye6nzq57mPtqy4oKutsxPYPW5caD+8yYbHn5sF2gckrNbxMiJg8Z0/oGQRIMKg6C3EvEzybis678EcEGyvgBdw2jlGGWaBN3CYL+Cfd3m/lyQMzXmSRZzhkrEubeuFask1ghA/7KpMokgqNH9AkHCVemwIBN6mLLlrQJy1ZuR4h25I4BFadLl5faOXw+66nmxzDwdtjgUJTiG4ha0TK+muR5mPGCQreB1rDCiSedudgA3zRowGImQO8UQCgecA+LcD9IjLEtx1eEsY2yfpsnuNqBGozQRccCNKwK6Og4xfO65IzvEWqemtCQF1B1dAN18wzq224zpJnnaroPLsUf9em4M08elSGYsFcPfCMkZOWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

early_memremap() checks whether a range fits in a mapping slot, but it
cannot tell whether the address is aligned for struct kho_bootmem or
whether the length describes a whole number of entries. A partial last
entry would be silently ignored when computing the entry count.

Reject a zero or misaligned address, an empty or partial array, and a
range that wraps or exceeds one early mapping slot. Account for the
offset into the first page when applying the 256 KiB limit. This lets
kho report invalid handover data and skip revival without triggering a
WARN_ON() in __early_ioremap().

Put the checks in a shared helper so the x86 decompressor can use them
before choosing a physical KASLR slot. It reads the array directly,
before the receiving kernel calls early_memremap().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 12 +++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/kexec_handover.h b/include/asm-generic/kexec_handover.h
index cf73d9b34c3c..06b0052452e8 100644
--- a/include/asm-generic/kexec_handover.h
+++ b/include/asm-generic/kexec_handover.h
@@ -2,11 +2,25 @@
 #ifndef __ASM_GENERIC_KEXEC_HANDOVER_H
 #define __ASM_GENERIC_KEXEC_HANDOVER_H
 
+#include <linux/sizes.h>
 #include <linux/types.h>
 
+#include <asm/page.h>
+
 struct kho_bootmem {
 	phys_addr_t addr;
 	phys_addr_t size;
 };
 
+/* The bootmem array must fit in one early_memremap() slot. */
+#define KHO_BOOTMEM_MAX_BYTES SZ_256K
+
+static inline bool kho_bootmem_valid(u64 addr, u64 len)
+{
+	return addr && len && addr + len - 1 >= addr &&
+	       !(addr % __alignof__(struct kho_bootmem)) &&
+	       !(len % sizeof(struct kho_bootmem)) &&
+	       len <= KHO_BOOTMEM_MAX_BYTES - (addr & (PAGE_SIZE - 1));
+}
+
 #endif /* __ASM_GENERIC_KEXEC_HANDOVER_H */
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 282821eab729..d2202dd4c9f4 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -34,6 +35,7 @@
 #include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
+#include <asm/fixmap.h>
 
 /*
  * KHO is tightly coupled with mm init and needs access to some of mm
@@ -53,6 +55,7 @@
  */
 #define BOOTMEM_ALIGNMENT_BYTES (PAGE_SIZE * MAX_ORDER_NR_PAGES)
 static_assert(BOOTMEM_ALIGNMENT_BYTES >= CMA_MIN_ALIGNMENT_BYTES);
+static_assert(NR_FIX_BTMAPS * PAGE_SIZE >= KHO_BOOTMEM_MAX_BYTES);
 
 /* The magic token for preserved pages */
 #define KHO_PAGE_MAGIC 0x4b484f50U /* ASCII for 'KHOP' */
@@ -2059,13 +2062,20 @@ void __init kho_memory_init(void)
 void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 			 phys_addr_t bootmem_phys, u64 bootmem_len)
 {
-	unsigned int bootmem_cnt = bootmem_len / sizeof(*kho_bootmem);
+	unsigned int bootmem_cnt;
 	struct kho_bootmem *bootmem = NULL;
 	phys_addr_t mem_map_phys;
 	void *fdt = NULL;
 	bool populated = false;
 	int err;
 
+	if (!kho_bootmem_valid(bootmem_phys, bootmem_len)) {
+		pr_warn("invalid bootmem array at %pa (size %llu)\n",
+			&bootmem_phys, bootmem_len);
+		goto report;
+	}
+	bootmem_cnt = bootmem_len / sizeof(*kho_bootmem);
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {

