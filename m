Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ACD8606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC1UYSeo
Received: by kanga.kvack.org (Postfix)
	id 7A49B6B05B3; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 755416B05B4; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 643AB6B05B5; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 30D656B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8C084A8B35
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:05 +0000 (UTC)
X-FDA: 85601357730.13.1B1B7F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id DA095100010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FC1UYSeo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652284;
	b=PXfAM9MXqrzDH9ODFZD0HZbbIc7JrTNvrVLXhgvfyUcHf+oJKoOz06SVpXiVGhAmWqeWyv
	nRYgDLOVeYmbA0LbtkhuvLt7qB0vIbx/dUDpoAgweEJvNekDmPVTlj+wKLs9inUfOwCMzP
	ucYSmWL0nsIAOHWn6PrqYrmt7aSh+00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sPvf+WMEEsDp93Z4qYTLW7vfnbZbdXSCYwFoXZvf0xw=;
	b=5UbKYQMmERR4KL6UW9On9SYiEALUbOG7FjjvDrtFMdTmCtVL6KaEv7qagxmwf8Ne2+IO17
	sH4WuhLPBCbxtVcpuplORzBD5RwtqSDDq3VegYGnAtqAeNLFxQwoTO6K2DdnO8zBmCEQYQ
	yAUeND/bRq1l5YvxDFJoqcz1Q80EBCs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FC1UYSeo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDA33446A8;
	Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7B31F00934;
	Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652282;
	bh=sPvf+WMEEsDp93Z4qYTLW7vfnbZbdXSCYwFoXZvf0xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FC1UYSeoWNLaktfaZziTXxxyB68m0jAonY6E0L4AnkYfD89ZksHlgH2abowJcG8K+
	 eB1eUIxSe5HO7rI2Anh6z5t5fIB61KkbsEmMjgCC/aqKFq0kPIx+tA/g4ejNa3kYVF
	 9n4BMDc7iVVqemnLlxxUUsdxNfQAkS5KVwkMvwynKWPfG7Ug4mdstTZqDcghBpgPwO
	 +itESVrSMEbfYDoRlEdT+hqUPS9fKoN/Y2paalvjeqNSxPZQvJN6YCgmvuoW8Bmv8c
	 nS6hYnz90tYYvcYCEJevi3+xYd80zHPIoufjzAxNJ7IsyE5c2wDB7nhcutUc3zTdF6
	 ZePTzdLMj1KTg==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 3/4] kho: validate the bootmem array address and length
Date: Wed, 30 Dec 2026 12:37:55 -0500
Message-ID: <20261230173756.3150552-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: g9wbr7j8y73ny4fhx5ou8z45m6jbo5qx
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DA095100010
X-Rspamd-Server: rspam07
X-HE-Tag: 1798652283-836924
X-HE-Meta: U2FsdGVkX1/Id09zQm7pxq5XRq4PpTWtsfN8J59t6zC9NhDASFCdVTK3IRpDDqE0kNanqSPYoLkim6M2kTOYUS5c1dxH/WUgNGJlmeCSYlP6CTVwM6o6U/iOAWTAhGGKyYyMeYLqY57vwtbCB3weyDALyEROoeblU6XycXnHJ9LuYXTgDULaN8WY8tORKUTUclvRaFGffcnLsbWMNkxCJMo8JSdtxG2bIisZh/ogCmlFDieuCN7GFOZqIMF3f6nTeWmagRPOZjUnWEkWR5ZS17flKOtCCd3QHM3E5mc1h4dwsUm3E+ih3+Z0goaM4Lo1F31uaBteptiToRYhyBGnIsR+gdITa7sIte1V0rwrrAB6jigVFfOyiuidshRBIiIHFoBgkp07DRxqcs49L4C6jrmvq5osrCEmp1iLEDdsZv/tPhPQZtNIo2JZuXRnusZC+LX0uG5qQxn/ag6xwXhORVqaik6oD/bpmdd9bQHywgCDmcOgFP88buxGO8vw8UQ7lVBBjmAN0/vA0I6yBjxiCgDpBJTdWmMAU85Zcvhi8xhTPOCuY1fsLraAlIv+z1YniUzFaaG5JwFAdfYJT1UOjx45q1walNeLAjjksFI1MtKzApgBWb+SROdU+wBgdXauhmzjfztobAoI3qtNQ0535jde/lol4O8KSzAv8aZJZqhiGOPPtddJ1npsSSjgaKf9rOjeKzAISeuSd9oITkyYW9ydYJ6dMFi6Mgee9AwmzfEQaUHMxOV2VFrriBhxoGPnNTkJ9UIpyronZegxIqaevjpfztXX44mnhoB62bN5Y/Evm+p3J1W/u+EzQJmpW8Rl8OUcTWvwxUWXCdxP/s8c0Lwh0xxg31f43owAgc+3tVV4v2SMRnx/Fk4HCU/enlZQ5MibKD3UV30Ic58GY5BkQ+3/GE3wwQZjSFm+jgC5ChKYnexzPAKszIhmR2kzScWGnn6Mq2D7PDpEmk1D200
 aJnlPNYq
 /W5ddMY5eTl/v3uMSIY5ITWriVSQbnmyIMdmPyNixr6WOf3UN5ItVlxqvkRHPKAg2ybCsp/P95L1BA7tpB5So2Pp1C8yKoIBDYb4WBWIwKJlzyNlIc7f4JYZBEZVGyFLFBBdFXDhuhhfsBSUSP7Qx6wfJ9U8Goz6xi/kl0w1T8PdxUeD4Ga4AuLGNaOLoTx0QImUl1QcY8lBYrYzze+tKOfQ+nuOhJnAGbpm25Qn0LWT59luil+ybo5LdyzwYgQ0RLHIIH9TcPOWdNAe3z08MUbszrQsNPyOtyDv20JCKXP3VbuqZSHZwMRr3owTeOerM6JDUSmXOXDNJi36mUp25BGrLpl++Rx9yxrhGeDLDWJf/2EKhvcubqEQ+ML8ENpCLjOpqOpheFKxCXbuNOKeeJSxwPyBQOZQHhA6wddQODyW1F9gbxLO3fEd5r01nZK7qyIaRmpoSxG7lZicWWhwVutEbiQ==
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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
index c19700b0b485..d18273a202a9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -33,6 +34,7 @@
 #include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
+#include <asm/fixmap.h>
 
 /*
  * KHO is tightly coupled with mm init and needs access to some of mm
@@ -52,6 +54,7 @@
  */
 #define BOOTMEM_ALIGNMENT_BYTES (PAGE_SIZE * MAX_ORDER_NR_PAGES)
 static_assert(BOOTMEM_ALIGNMENT_BYTES >= CMA_MIN_ALIGNMENT_BYTES);
+static_assert(NR_FIX_BTMAPS * PAGE_SIZE >= KHO_BOOTMEM_MAX_BYTES);
 
 /* The magic token for preserved pages */
 #define KHO_PAGE_MAGIC 0x4b484f50U /* ASCII for 'KHOP' */
@@ -2056,13 +2059,20 @@ void __init kho_memory_init(void)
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

