Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B2E7606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lRIrV849
Received: by kanga.kvack.org (Postfix)
	id 68DAF6B0905; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63EB96B0907; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5060E6B0908; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 29E616B0905
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 49610407C8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:32 +0000 (UTC)
X-FDA: 85528818144.19.9278745
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by imf17.hostedemail.com (Postfix) with ESMTP id 89DF640015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lRIrV849;
	spf=pass (imf17.hostedemail.com: domain of 33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925150;
	b=Jjo6Ah7qlcQcb2hR/p9rv7H4rpX8AFFe93VIE3HBinF/iffxCIWCMnKm5nd1+HutzjBZwc
	S9Y7DAsCOdJMVly4n+kwPvdJKpWzBi9pvC7gUfYknUYk18abfpIAlu9k0gxdicKg6uEZb+
	AQAOJRlL8LaIrDD3VeJJkcV6AL/ityM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
	b=06GN+Ce46snS5FI/sxp5Gq644S9HJZIBY/Y1lGix56bEq/MmRaqkAwr5cuBFRUtMfopxMF
	NEZbkIg1HdOGthFKwQDgIzgl3l1vCIdTNAD/e59BjJBUpToXF7J6QZW6zo6mCkBmJMUqGq
	4ltZgo66an8lHbvqQz2L1UgSvLkKeds=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lRIrV849;
	spf=pass (imf17.hostedemail.com: domain of 33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso671345e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925149; x=1797529949; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=lRIrV849stl4tLuOY/+43dqnviGhLm/ZnuJqUwu+4UNFIioshgkPGUMtgxhk32Zs51
         RO+tsAlMrU1eT8MYaFNp1Hftg6z8YPu0zlWcV6tUu5dc6XaPOFVSEWLeQjOPoEbniEMu
         1GWd2YhlDJMn6wnPtVeaw7WB2g83s/ip5+eTtUVUteVG9ut3mafSTj5qG/iUmPBJDz7N
         VYP7/UeKO+YEe0WfihUZ7e7A3bav/y8QUHFv753QAbRS9JVL0BtyPokduoN9Hq3E1QFg
         yxQmDAusGffZdkkwuux1l7+eNedA0FW8+1DFMM4DMGCopsiLNVtXOYfjVoz1kz6dwmgo
         Toig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925149; x=1797529949;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=SyujJdnbOjuYUtwJfGWGFnmoASD5t/rYFKixYNBPxw+RvpilJke04Duzdfo6Y48x5t
         nWSDHjXNwMqyc6YzFciHpnJJyDBNLvx15dAfJLj4abafBK0mncsEw61aDwROG03xcSJi
         jqrylTE89OP41BDhdqyyRwLxcurtDjNS2mWdvqXTm5xPRbO1Hq7BjKHObNP2YrlK+T3V
         DsbzilbwP2apbBzUoHVxDupg709bvdbv7bUtYmvIo1uWX6bISXTyNz/K7mrPojJGj6ee
         G4BO9SYsCnhcjwiiUq2mfQoxz+uGbcQCaP8eDaTrQu/fvskOKwxwt6bN0+KF/kIdyY7M
         cdmQ==
X-Forwarded-Encrypted: i=1; AL+hErHuKYq/G2KPRYf0RPgTmepcypTOHmSv1wWfbPvRtuLqO7XuIND534WxkMh1VbnkCq/WKNUu87AzSA==@kvack.org
X-Gm-Message-State: APuU4Z+THNnHhqOdkcOp8glnBvcfWJOu8/Kuef9/HjLmqk7q0x9m2zQH
	YmpwOzeM7qoBF0F82XmpjSEAP5iZDjconeyxoXXreh8hslVL94YssnZiXbzT6R9kN02Rfe0IEj0
	4bcvUzaovSEjR/soifm37zg==
X-Received: from wmbh14.prod.google.com ([2002:a05:600c:a10e:b0:4bc:20fd:176e])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr933745e9.35.1796925149066;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:06 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-7-vdonnefort@google.com>
Subject: [PATCH v4 6/9] arm64: Introduce direct_map_is_ptemap()
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: q9xepcopso5d6zgr8zuq1gg7bspxo677
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 89DF640015
X-Rspamd-Server: rspam01
X-HE-Tag: 1796925150-888009
X-HE-Meta: U2FsdGVkX187LzKx94xxknLmkOSZGQWYPDthHK9I02s1N/bNVXqDQV6Ib95vKI+0E8RfQ+FC9hit6KmIFmKVSO/UyCB64ntf6fwh8pzyv1ea3vclAcVWmOLY+FhC4FqIaHS1OXyCTWZcYiHvMSD4Dk1ABTf/dJtAdptGmK8WKpC/1maEQk8DUhfW69cL3cWnoiRHGi6Lo5YlEmR+HAvlZPnqyb0cAUteAafLhxNdqPud3t7V4Q174rGxnIl511ALGV+Iilf2YiQqPYxKfKSQUWIQjHmhMYsOB/0gRFDYI/q2XmqmU+R6yxK6nXm5EvIkweVjSg8GPGqURSfb3f1hiNS+tE/uCoG1ozInQAkdC8w08xmifxoOz3eR9FHavDtCBuUp/XuZF/+Nuk5rVXobhTOwAcMQ+RFSQEH0RPP6bSk3I7D5FrIjpuZDmFtlO/cICltGQyLePlIXjBO0V74mLz3VK/YcsqDBanbiHdpGAx0u7gu4tf/4GUN9uGL9j/vKkZGJ2R0JuwDtWHub5xUeGZiMfF2zD8OLTBsbd2Mnr65lwrFPjpS59qkbN5Z2XMUDbvmafsg6SKPEAkAySLFUgD67oK0xLP5EV1B3cpYoTP1JIlOWCaRVugTuHDgxd66KV1fTVYL6pVPqJ05JN28vzZAiZMb39a9GC1fGOysNUkSUC/Izn5kdQVDcAEez4+Fgxaaa1BpsJoU71q52d2EIJruslyEnZj9ZYWDjvTHEDhpX7H0MgimYxe8DTAhYCOGFbrCkp/oA9lnSxWvF9shUt6J2KiMbx6pqyFUaWrq49ZQfkH84WtD1v3VR7o3UOo9yYAZL+zGUlb7W1VRWnavsz42HCh3GlQPQ+HBdzMMG3R4lMe/6AKYQ28zBz+LWXz9LJ9fpxTwPO8CORuzKfKk87QSpm8tsKC9ATRZTFETz5WDWf659rj6HetJT2wEgl6dwu+N9cMiHPo9wEH6bSpZ
 IOq4DY35
 68CSewka4uUoqMH0uaSiInR5kzY4ylyh1OUgsRwROCxSQWUznKvypIvvUx9SOrDB4ku+l50U6o4UUbFKYsRrDOBjqQmEmeEGCRhOay5w01cbb0wdrE0rdIijGdQOTQrZJDy50z8voh8/4knvPxPHnaxznrHOxXpQVhdFb627wQq8iZ6VyzvSZuk9Ni8csojnbqpbk+5mXFS5IXXd91w/v2dGCGH238YahEwwFy41GiwejjDmvY+mac595rbJxCW++TusNlVd8Lu8XxvnuoZLhWeNwzKg7KOamxr428wfnkIvyefPoX4jc8X37P7o0BEbwPrR61w4yEiQcH1ssnDFbNPxx7ggvJcrVRxvLp7//YTbf6ubsM40vt30IChVZ+nJ/lwgG+UIaOTSqbL404k4PuDHnPsTVLo9SKkbAgkl8Cq+KtfkugX9R2Toq2fse9QfBYxzGVrxZ5Gac0EHQk/5IwM17rQzBENivj6pwZIrHisNWR7h2qMolzkX+p1nuclhxsJw+2q5ECHlW+uWhQRJk+/UGuCQjgT287/jzTZaVoSJGQKbQ/ccgapv5pnCYHECFB02wMqokPQPZsdBaXdvAyT2yiTNGcOvoHxJywt/VxbWQryBOGjXok0s4IYo/psFsMyIYS4z/9X6zIE8DJz03WcBSTi2HyM1hHk+qLjbmLiONDmLUd7u9hQC6qRVs1PUUNhOz1TlemLSdfg5gs9Y/aobfOAJodB0QFGO838qG3xqH65qAQlaLDq33fVP7E03Kuz9N7637jCwmMTBL1f3EOo8eiGwoiHdsJf2bIR7GHGySgM87+rNFw46LeG2RF7rQFCF6FpXaHCP6L8SQf1zwCziTESNy7BY/4TrbPx+Rg5qyZqtSFaU2bJSIC9zqcY5wocgSM1pUFzmHzh9pVeTb4D9YGYowIrsBYswrRKuDSJUC36om8h++6wj1VJ/EXdJI93YorD8YGYPn2G2IJUNBqnsvTLvh
 LNEqXzql
 aSrzq46eWt8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Regions marked with MEMBLOCK_PTEMAP are mapped at page granularity so
their direct mapping can be modified without splitting blocks at
runtime. Introduce direct_map_is_ptemap(), which walks the kernel page
tables during init to verify that every page in a range is backed by a
present non-contiguous PTE.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/set_memory.h |  4 ++
 arch/arm64/mm/pageattr.c            | 65 +++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/arm64/include/asm/set_memory.h b/arch/arm64/include/asm/set_memory.h
index 0091ba12200e..a8200f9d05c3 100644
--- a/arch/arm64/include/asm/set_memory.h
+++ b/arch/arm64/include/asm/set_memory.h
@@ -3,12 +3,16 @@
 #ifndef _ASM_ARM64_SET_MEMORY_H
 #define _ASM_ARM64_SET_MEMORY_H
 
+#include <linux/init.h>
+
 #include <asm/mem_encrypt.h>
 #include <asm-generic/set_memory.h>
 
 bool can_set_direct_map(void);
 #define can_set_direct_map can_set_direct_map
 
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages);
+
 int set_memory_valid(unsigned long addr, int numpages, int enable);
 
 int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages);
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index de7bf95003ea..7e476caafd5e 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -102,6 +102,71 @@ bool can_set_direct_map(void)
 		arm64_kfence_can_set_direct_map() || is_realm_world();
 }
 
+static int __init direct_map_is_ptemap_pud_entry(pud_t *pud, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pud_leaf(pudp_get(pud)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pmd_entry(pmd_t *pmd, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pmd_leaf(pmdp_get(pmd)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_entry(pte_t *pte, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	pte_t val = __ptep_get(pte);
+
+	if (!pte_present(val) || pte_cont(val))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_hole(unsigned long addr,
+						unsigned long next, int depth,
+						struct mm_walk *walk)
+{
+	return -EINVAL;
+}
+
+static const struct mm_walk_ops direct_map_is_ptemap_ops __initconst = {
+	.pud_entry	= direct_map_is_ptemap_pud_entry,
+	.pmd_entry	= direct_map_is_ptemap_pmd_entry,
+	.pte_entry	= direct_map_is_ptemap_pte_entry,
+	.pte_hole	= direct_map_is_ptemap_pte_hole,
+};
+
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
+{
+	unsigned long addr, end;
+
+	if (!pfn_valid(page_to_pfn(page)) || !numpages)
+		return false;
+
+	addr = (unsigned long)page_address(page);
+	end = addr + PAGE_SIZE * numpages;
+
+	/*
+	 * Called during boot before runtime linear-map splitting, so it is
+	 * safe to walk the page-table lockless.
+	 */
+	return !walk_kernel_page_table_range_lockless(addr, end,
+						      &direct_map_is_ptemap_ops,
+						      NULL, NULL);
+}
+
 static int update_range_prot(unsigned long start, unsigned long size,
 			     pgprot_t set_mask, pgprot_t clear_mask)
 {
-- 
2.56.1.987.g2ec0ab4260-goog


