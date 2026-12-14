Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 834BC606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=lr1sh7eW
Received: by kanga.kvack.org (Postfix)
	id 367156B05B1; Mon, 14 Dec 2026 01:43:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33E366B05B3; Mon, 14 Dec 2026 01:43:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27B186B05B5; Mon, 14 Dec 2026 01:43:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB1546B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:43:15 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6D8A916028C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:43:15 +0000 (UTC)
X-FDA: 85541646750.15.4F40413
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf19.hostedemail.com (Postfix) with ESMTP id 611441A000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:43:13 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=lr1sh7eW;
	spf=pass (imf19.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230593;
	b=xbXcwIcsoYIEfJFaxDC5O8DcyS32JN/Jo15xo+8YLdwktgCBfT7aBVWX1rr85/2GIljoxk
	wVTGol/ddE7EpvPWA6Zr1zPH9NeACtar4c5wBpKGsJmPi/JryOz03q5Km2iwwZcVz80sMD
	lmY4IU9WeqgodDp6KKZjSyj4cxw5I84=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=wUzpQImNPspW7x7iA6DSfysso4CkTYFNg3Kuc9n6GwU=;
	b=jcAVxhbXOAFt2fSnUYXXw/zq2+OVGrYnorT/Z46f2giywpMRuJkJ6yJQ3LMx21w1H5kKeG
	AWJDp7uMu64v9aI70OURB0qoIZ0AFAmXmQYIQr1q/jS9RwJHlAA9hjg2Jg16OANDpozWg9
	uu9Z0Cjb4ZyGc3jkWq6TqYhdT52JQNw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=lr1sh7eW;
	spf=pass (imf19.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wUzpQImNPspW7x7iA6DSfysso4CkTYFNg3Kuc9n6GwU=;
	b=lr1sh7eWSFt/d9oWFR7aH5gEvgT4uvwvRZl9pmcA05g5Sl6Y10o215eIDZN3pTpON2dKQoAuJ
	XNZrGNmf3Ei13BBfeDibxru4qDO26stmm/+V408narW2NAgMADzOk1KZwfNSkpE6Sp82TdDNxNP
	SCIKBAWTecILRYe9AjWRS4s=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnrDm5SvDzcZyB;
	Mon, 14 Dec 2026 14:41:28 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 190004058B;
	Mon, 14 Dec 2026 14:43:09 +0800 (CST)
Received: from huawei.com (10.50.85.135) by kwepemr500001.china.huawei.com
 (7.202.194.229) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:43:08 +0800
From: Jinjiang Tu <tujinjiang@huawei.com>
To: <ying.huang@linux.alibaba.com>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <mark.rutland@arm.com>, <david@kernel.org>,
	<liam@infradead.org>, <vbabka@kernel.org>, <rppt@kernel.org>,
	<mhocko@suse.com>, <akpm@linux-foundation.org>, <ryan.roberts@arm.com>,
	<andrew+kernel@donnellan.id.au>, <rmclure@linux.ibm.com>,
	<baolin.wang@linux.alibaba.com>, <kevin.brodsky@arm.com>, <tj@kernel.org>,
	<kas@kernel.org>, <anshuman.khandual@arm.com>, <linu.cherian@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>
CC: <wangkefeng.wang@huawei.com>, <sunnanyong@huawei.com>,
	<tujinjiang@huawei.com>
Subject: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
Date: Mon, 14 Dec 2026 14:43:07 +0800
Message-ID: <20261214064307.465223-1-tujinjiang@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-Rspam-User:
X-Rspamd-Queue-Id: 611441A000C
X-Rspamd-Server: rspam03
X-Stat-Signature: tk64tt14gq688tnut3691dkqxix4xgby
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797230593-639887
X-HE-Meta: U2FsdGVkX1+QTQuRRT6c4W89tNCUk33IJWFOlxwV9B9x2aXvpPVM33jz1oRtQh2BRYWzMGdDNgt0vx1ciVT0sCt5E2/YbTI67RBcpHkeqvVaMfiHs/jCrJ834QwmQGOUd4VKGADBpA3pgTnvAujYXnl4uG9Gi80LADs9VGJsWIkG6WawidYMk215CK8gQYlN/0O2YlwVPSkMJ0zhbkBwfCGtpNHSeQXBO+RGSCOefubS7JwG62WaVHwhrxhvIH5r7NMfeHaDkrDqtSujIWkP+2JJAwpV6yFFs2YlNZYMCo+2dS267TJePFWW0Qh7TIe8m620I4M1BXgcCySMnjpPa8T+rsiPmp5OrPfDZiewB5KUAcvvhR/jwuRmEDb5pmsmd2mX6NRemE1zetOi7ZepsUKxHopnkETQi9+Z2rItCkTLSgGZqxCNlK/Zuf/Ujn0UJxnIhYuStq6OCx6EQaVUYCY9KChSQGmlOWmGd+Avb5aVd6iyTAGCktLf/ro64uhGCe+CA/uSlB6xeiCd15FsBjGhDPJTEqipfuPZUQ43/97ZKmpeXs1Z9xGmazSXXE3u5FAcqmUhkNujB+1MUhzET34vl0qglKqWzbul2rFwV7Q2D8NKNeHXO5nkk5MW8r95StaI10NhyQxE0b0uKnzA5BDD9gv4DwMJxjZHRyjfDvLVNf60UquQmBSMZlL0PqpMBYdrnSvB6Rp4AZMIwjjcYsPrMWHu2mMk9kApYeWV2MRbaPfu9bUf0xQwqJZfLwpI3VTmFBrIL4chvWKsJ8CGFjJ66gsIT8lbiX8+MOr6u/oQAk6werxY0hJ8F4uQnPRqbrzYzLX/9SFl0Jr9e36p8438s2WP4HEZsYLTKc+N4ni5J2y2h6q+8fL/agQSyy2fHQDvlO25T741MeGqXL6sX0FIfFDLzpYS+/AIMniHdq5U2obdWutWAVjw7iYorR8EZOI5U8mpKwUpqqVqQ8b
 iLivxL7D
 5Ljf8O4oHuNfsySXNkovSG3ov4OswU51+tUai6xEcCYtKVwX0DSxhpq8E8CgxMs+6EBEEeTfRUmIJHTWyQ8CX8i6W4eL/FrW4l9TJewh8tQ15tuIT80IK24DV78JORIvK9HGWPtjTDz+Q1XubEjiVmZrgTnZB2sTpEbzYsobFQTEkMldt/RPUXbW40LR2p3yNkssQYTJPVoJA/Vx8WZqjpqyPtbGmgTvTN85b1LQwRhSRKlJneVZ4/QykJ2uexAw1+BiQx7OeOKTBo7sr3i74DvwXuzERiFJCTSgfTljdZV1kF4dlA39/a12ecqkAiqkYpgS/bXqcLR7psaNV6VxSrthNZPA8doMe0IsLrU9G3z0snZMc69MbRrI3ae9ZIEBrDgkPviMp5uC/BDzk2VxpnPqPZh/9qFKntfXOcMlrE0tyaAPQRv4w9wQtJ8T9JkuoQHySToPZrwWrHYGnTjgKH//IdGjjnZ7DTrTwos5pNkD7xh951jCbBShxSlXfiwD6YmUOnAn6ZQ+PdlSBXltW15A+VLbR0sxsoX/RuHmWVG5SH5s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
the PMD containing vmf->address, but it may actually flush the TLB of the
nearby PMD as well.

vmf->address is guaranteed to be PAGE-aligned, but not necessarily
PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
[address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
rounds the start down and rounds the end up to the stride, so the flush
covers two PMDs whenever the address is not PMD-aligned.

Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
so the flush covers only the PMD that contains the faulting address.

Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
---
 arch/arm64/include/asm/pgtable.h | 2 +-
 mm/memory.c                      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a474c9fb485a..5e2abdb2f370 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
 	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
 
 #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
-	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
+	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
 			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
 
 #ifdef CONFIG_ARM64_PA_BITS_52
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..981265266eaa 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
 			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
 						     vmf->pte);
 		else
-			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
+			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
 							 vmf->pmd);
 	}
 }
-- 
2.43.0


