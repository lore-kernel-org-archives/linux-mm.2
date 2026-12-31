Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2FE5606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 03:36:21 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 437846B05B0; Wed, 30 Dec 2026 22:36:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E86B6B05B1; Wed, 30 Dec 2026 22:36:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 326B46B05B2; Wed, 30 Dec 2026 22:36:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0C896B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 22:36:19 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 150CC40C87
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:36:19 +0000 (UTC)
X-FDA: 85602865278.02.E9915FD
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	by imf18.hostedemail.com (Postfix) with ESMTP id 36F821C0007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:36:15 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of victor@allwinnertech.com designates 115.124.28.197 as permitted sender) smtp.mailfrom=victor@allwinnertech.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798688177;
	b=WSyfe0ibsT647zQhSyyr5txNM4b5LPqAskIYkBORbHDaTqgIE+vnduWZZUCQmyr4FYEBxi
	Qh5+rt87T84NHZ1J9cT7ZTUJ1uu2ExSzNi8HQYOVjIhB2Qa92CTOWovVemrH/NYZUQutql
	WrkEjwiq3U83GKxj9whDZZSZE7k9UWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798688177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NwI5LO6UO+852Qc7aiXhwfkuD7uPTlKFv7/N54BYRUE=;
	b=wJiOXRCVaIauuaRijamHWqE9bGSYaE8y2O2cG1fGcX6GYJPdF1pvDyeMAMHdTRMm/Hfkpp
	IYkNC8Jk/Q7CLV3nvzUMMq94bwbkKyFFHy9LphHxptv06adwJKa27FzbUromLA5x4n7eE/
	apwRwn1mnQI8+HYSnkLVQ7VxSYtP2Hs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of victor@allwinnertech.com designates 115.124.28.197 as permitted sender) smtp.mailfrom=victor@allwinnertech.com;
	dmarc=none
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.515245|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.105196-0.00291028-0.891894;FP=5328542659988373225|1|1|8|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=victor@allwinnertech.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.ka1GvEz_1798688170;
Received: from 192.168.220.176(mailfrom:victor@allwinnertech.com fp:SMTPD_---.ka1GvEz_1798688170 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:36:11 +0800
Message-ID: <7e46cd1b-242d-74c6-d9ec-435ccd677869@allwinnertech.com>
Date: Thu, 31 Dec 2026 11:36:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Subject: [PATCH v2] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Content-Language: en-US
From: Victor Hassan <victor@allwinnertech.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Will Deacon <will@kernel.org>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Nick Piggin <npiggin@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 linux-arch@vger.kernel.org, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org,
 allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
References: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
In-Reply-To: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 36F821C0007
X-Rspam-User:
X-Stat-Signature: 3nio51t7idfbfsms3qbpjfnrgch54u4j
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798688175-602494
X-HE-Meta: U2FsdGVkX182LuNLosudMy7j7zrhO9svNx1WRGC6xgdKpQ5TBrk5NmmgaOWCl3uqjkavDgflR8A6GyTRko96JgI1X6tI8GJqtnJCFQjOMbIWDcub1Uazm/u4fucdn4fFJl/pNbfv/inhqIBo1WxnZPOHCFpdOC0n1mOYNr2AiPu7yq4YvKNwSKd/Gxbd9nGb8u7gm5+GsZ//by7cX7VaHw/NHikIeXVwKqIVGQWsz1Yf0KpeXIueYvWxlZKaCa1OW2LB4/408HIKl4BgI/HAvguvZodPOV2plXEKXAOFnQubLk8DZLd2rAoO1s1wut8eyADQi9Q261VWcObk9wSM/vk+cHLAzMel/OmhRZ2c6rFXVDth7I8HLGwrw7K25psXHZl5D2MrD6uw/w/Yfb32rfnchNIauMcmvWqRgW6thyUT4ADpY+dAiGc4KELmsDA+OGpTpmxpCXMcqUHuJlmMR56fqZ513bZ0TQfzmF7vLabK7P8GUwrXA8VEpCufCthP0RZ+7tiOWQomdEx62due17q1D5JPvZlVYoWa5bGuOuhxX6xVBSIHgQkukxq32CpcAgIGZlLNPJZmsFuUyPg6TOFr9fwnFxStknKPcfHbeohu5d1AFxRfpVndnDvG6+H5O1HaZe0T2xVWZr/ODeUXYEMECp/iiM/MhufCXpjpz/twsIhvCfFOuyl9peMXRthAot8g46tT6RwT9rl0zHi43O/zkMDtuUYRg++vxQgNSfm/sSrRFkD34aGjlOxa6eYxhfiT94+rGCnn+/ET2G1QUykan08CBTm8hnSm9Y1EM5PHL/P06cgJoEOQQoagpgRiY70DwXpwqnGajkwl6zUuDnfhp6uRvpAxAziGnlgBWo8DF+LIpm1b0Zq3m6mom8lQm0szgSiRkdY9L2YFJmKZb6sEQ0HY23vFqXl2DhEHbuwMCfvc4n9ZhEZdunEPSIdJi3tGCV3n3xq3xkaGdvV
 sUsM9aZl
 YiPyT192ChoWo7885K6jX3vgCEzobqUT+4+Y8Ki8xvx+GX39HPlz2gCI/y929/qgpAFdS1+a8wizVumjIDrOZGu1Jn5xHOWwbN7kqjAZdQyGF4KSetiA4+5sKvxWRUqQSZ4BjC4CkWI3xF3tSUXeApfw7uPNv5NclE/IT9ACqET58VvQxiq8OeNyi+3/GeNBRZVwkpa71T3A4rdBeqRaniD5wfd+oc8ntRJoPR3j6mCbHk+qDTj3yhFaNyTGQTlXFudbavVE5UM72cpLAL++PDM9OAySRPDGdyHq0FAdqGdyeSMzYsoX65aTh/YdCwU5SM9OBX4q79YuualBw5lBtVPEVbA==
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

Fixes: b78180b97dcf ("arm/tlb: Convert to generic mmu_gather")
Signed-off-by: Victor Hassan <victor@allwinnertech.com>

---
Changes in v2:
 - Add Fixes tag.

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



