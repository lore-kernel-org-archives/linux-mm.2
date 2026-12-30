Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6FDF606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 03:00:34 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 541E46B05B7; Tue, 29 Dec 2026 22:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F2316B05B8; Tue, 29 Dec 2026 22:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 407E26B05B9; Tue, 29 Dec 2026 22:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 19E306B05B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:00:33 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 81715C0A52
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:00:32 +0000 (UTC)
X-FDA: 85599146304.06.6F605CE
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9A12440007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:00:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of victor@allwinnertech.com designates 115.124.28.53 as permitted sender) smtp.mailfrom=victor@allwinnertech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798599630;
	b=XWjwUjqCDhnkw+ZoaEGTDl0/E/jiuK2eix4ACD5VRXPPXGizEjefEJvgm3ahWf8SwTgxB8
	P37BX8Ft39HvX9UIc1Wapsp+Vb2XSKV58KGzlszBm+4n3Yw/mW/RQSe0m5T+8rLxmzbubr
	X4H+LCyYZXW1PuHyAaqWt2ujT2Ek0MI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798599630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=30D+9OObaI9OP5MaQAGNLQzkMEocyEwYR0j6O9w3QgY=;
	b=qWVg38hjdB2++N5wlETd3+HFUiQ1XfdsBe3yNbQk3SmE7wses3f5mTm2jjk//ziF9D/mIw
	e2Yti1PQYlUNVc1w4WL8n5zbQnifM1vKQHR+TYZ2dFZI2vfEL1zer03uSSd1E+QiCofA2R
	RdCzVhkS2ocZLhGMXoujjNoVm15G+lY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of victor@allwinnertech.com designates 115.124.28.53 as permitted sender) smtp.mailfrom=victor@allwinnertech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.4471879|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0236826-0.00250181-0.973816;FP=5292513861895666409|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=victor@allwinnertech.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kZEV8vD_1798599623;
Received: from 192.168.220.176(mailfrom:victor@allwinnertech.com fp:SMTPD_---.kZEV8vD_1798599623 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 11:00:25 +0800
Message-ID: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Date: Wed, 30 Dec 2026 11:00:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Content-Language: en-US
To: Russell King <linux@armlinux.org.uk>
Cc: Will Deacon <will@kernel.org>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Nick Piggin <npiggin@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 linux-arch@vger.kernel.org, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org,
 allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
From: Victor Hassan <victor@allwinnertech.com>
Subject: [PATCH] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9A12440007
X-Stat-Signature: m1pzmpwy9wgyhw7fify9xqd3qcmpekp4
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798599629-138660
X-HE-Meta: U2FsdGVkX1+LKoy2NbgakRa6rzQAnpoUSYGZW8KfnnQhjCRH09kpC0bgnVfoAn+7oaZh9He6pRa1W55DxL7he4hqVLhmk4GDN6mw0LosSinRnQmqGVjFig0cFwQbLuVOtjTqf7/qjlyaElfsK6qNC0tRGxh5MtLmzH+TGFFsulTMulJRqp8TF6vOskVjF8fYdRPHiDw0meYJKGDUo0oMuh9sibOAAKW6SuwgC+156QReN5pvU1HIkfQrbm6KbddGWDjzFjdw7BBrXCnkIt1AmLqRvZyRf3yx1jclq/TSCGKhEcZkaPwegqRrkAucDlVVIDwgWMillv9nnpYi16W3VhoZ3fjrFq0NGyDYNEE+QBhEwqB18ylxA477qUHS+Bvkn6TQRgJoGA0iiTW82cIDveCv7vJlQTM2abrvJnq6mmC1n+bEv7cOSr0Bvq0IcdSsjbx0Of5zrSQkks/p3eFI9t397JJMU1XCXFUUIViSSLErX6R1v6l0bdBaTlStjBfMzSk8IfyQjtaubVv5wMvuh5k5KlcojfKe7LSh7Qg5onmk79lFp6LKMIxDI5+cMeg6EwmgscpnYbU3Sh5skk62CGj42JrB7N+SfFWGtw0igtXqqo9gFIvOEHG03rT4Q7hJ5+5Vr4Er/X4Ka3Bf7eCYP/k7w+xBW5Bz6gbeEi0ict3A5yiY+LZkcL3DYTT0JAu2G9dgpuiRlw3I7k2xqHFrX6Ur+WtSXW4qPICXeK05P6YCB8kpitNB+c6J/cBd+POEM23pnYXw334kTcFFJolh3BAxnn4aE00RbHwvf34eLm0b4YFDuGnnMETTBVnIAt1hP5lDGvTmyDqBgxZVBmF3Ziy3rRucoQGfTn3B7ihfvLtB6gcnosCDVm+uJQ/xf/b9PV8MVnN9Cmcd7kHdhCsN2vYnd0z0DS6lAQuUgTpyqd1XRyGeEYfyiMVBKga67W/KgQiZ6i6RbGUZq9TKrJ5
 grZS/YZN
 /4ZrCqnuJjlGNrMbJVSsFubHL5/RCxQtiIMslMuloX+CgyY7ry9NjepoVXopNA+HJcHZIX/yLB+afWmSPLBHkHycOLItuSvxyzICCfn3sdAs/tClvDQN8my8aLgQQPfNA+ECIPxFdUXv1/O+0Mf9bFX3hwlXxgFyn1AqOACdOy28CS3u+D6rlIGW3C9Dy0DBZ7BcT85Yzwsbq3R8PgKk8ZR4CaHY3dj1DSpEat1CbTLhI3QvDoyYykxjQ2BtLqi5oMscenRdgKyIq398lBkpRR7yXkrAsJpO5GxtTmPBaMX5PNXum4qCLYMoMVNLM8yoR8zNB/A9ihoJUCmul3GBaZwybpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_ARM_LPAE=n, arch/arm uses the classic 2-level page tables:
the PMD level is folded into the PGD (pgtable-2level.h defines
__PAGETABLE_PMD_FOLDED), so there is no PMD page to free.

free_pmd_range() still calls pmd_free_tlb() once for every fully
covered 2 MiB range.  ARM defines its own pmd accessors and so cannot
include asm-generic/pgtable-nopmd.h, whose pmd_free_tlb() is a no-op;
instead the call resolves to the generic macro.  That macro marks a
cleared PUD, sets tlb->freed_tables, and calls __pmd_free_tlb(), which
is an empty function without LPAE.  As a result,
tlb_flush_mmu_tlbonly() does not take its early return and tlb_flush()
calls flush_tlb_range() across a range extended by every covered block,
although no page table page was freed or cleared.  On ARMv7 this calls
v7wbi_flush_user_tlb_range(), which issues one TLBIMVA per 4 KiB page.

This was measured on an ARMv7 system (Cortex-A55 in 32-bit mode) running
Linux 5.15 with CONFIG_ARM_LPAE=n, using a populate=0 mmap()/munmap()
microbenchmark: a 16 MiB anonymous mapping takes 79.6 us before the fix
and 3.5-4.4 us after, while a 32 MiB mapping takes 162 us before and
5.6 us after.  A 1 MiB mapping, which covers no complete 2 MiB range,
measures 4.8 us and is not affected.

The affected code path is unchanged in v7.4-rc7, on which this patch is
based: free_pmd_range() still calls pmd_free_tlb(), the generic macro
still sets freed_tables and extends the invalidation range, and ARMv7
still issues one TLBIMVA per page.

Make pmd_free_tlb() a no-op when !CONFIG_ARM_LPAE, matching
asm-generic/pgtable-nopmd.h.  The real page table freeing path still
uses pte_free_tlb(), and the LPAE path is unchanged.

Signed-off-by: Victor Hassan <victor@allwinnertech.com>

diff --git a/arch/arm/include/asm/tlb.h b/arch/arm/include/asm/tlb.h
index ea4fbe7b17f6..543952c51e5c 100644
--- a/arch/arm/include/asm/tlb.h
+++ b/arch/arm/include/asm/tlb.h
@@ -27,6 +27,20 @@
 #else /* !CONFIG_MMU */
 
 #include <asm/tlbflush.h>
+
+#ifndef CONFIG_ARM_LPAE
+/*
+ * With the classic 2-level page tables the PMD level is folded into the
+ * PGD (pgtable-2level.h sets __PAGETABLE_PMD_FOLDED).  We cannot include
+ * asm-generic/pgtable-nopmd.h because ARM defines its own pmd accessors,
+ * so provide the folded-level no-op here: free_pmd_range() calls
+ * pmd_free_tlb() for every fully covered range, and the generic macro
+ * would otherwise record freed_tables and widen the TLB invalidation
+ * range for a PMD page that was never allocated.
+ */
+#define pmd_free_tlb(tlb, pmdp, addr)	do { } while (0)
+#endif
+
 #include <asm-generic/tlb.h>
 
 static inline void
-- 
2.50.1



