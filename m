Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7F03606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AbdXuUj+
Received: by kanga.kvack.org (Postfix)
	id 4DDF56B05B0; Mon,  7 Dec 2026 22:44:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B56E6B05B1; Mon,  7 Dec 2026 22:44:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CBFF6B05B2; Mon,  7 Dec 2026 22:44:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C172D6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:44:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DACFAA89A7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:52 +0000 (UTC)
X-FDA: 85519424424.04.81BA10C
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4EBC41A000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:50 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=AbdXuUj+;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701491;
	b=xk9Uz63N870Rj6aVHzfjmzt4ra6vRTnE1nDWDPlr8TJYyBGI/LnQhjOk/DCb//+B4sxNjQ
	H7VpNW/+TkgU/5J0pQA5cOD0UJJGLHIkR0BCe1r2qLZ6T86RofJ2k9oJj27gmXM3ixafPx
	PTFJxrPlrNQ1y0ygMkdQ1P4YL/nWhvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1LklCMQud0Ind+xYVINrq4C5Ox9h4FLTI3gq2XYNoZg=;
	b=tjxAC3BBfeR+YmhW1o1GKJ/0POu3eKWtqQhg1PKCiy5Y+ZslLY0VuFCiC02zWg/HzQNn+D
	rD4ZphMhUSBF5UYjbgacw3ADMWOP76wn8pl6ZeXlQ0BBEFwxV2JgMeINBd6IpCpdKhez1A
	i1bxMVwsQDqhPCi5qrW6EcgDH3E7BtM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=AbdXuUj+;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2091559a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701489; x=1797306289; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LklCMQud0Ind+xYVINrq4C5Ox9h4FLTI3gq2XYNoZg=;
        b=AbdXuUj+j9aB9YsH+iA/UieOzDUyeBODIv6WcetzH4EdRhAZ0zFXO1UAIB4xBoOb+j
         X6iyJglC5tw9CQQ4mfxoaEKWg4Z/Dv69CEqiafl0uhNPnd1qg/Y7e67vB/bK6JXanZXU
         GDCm0qipe984MLA5lGwlc85pHfWaLjS/NdVKoPzJHJVDKBvA+B0TIZ3WLuLe44krKg+H
         vqlflg9PfoOsJO+jc+CQ5fY9smp3XCjLmFXZB80m8AEHktangJy+V8B/aB1YoyBxWSms
         /KMRx67j+tuBF4clmSwo8FRw4cswYOcfSmxR+Vnu8F37Sr5k//4ahvuIvv8V1hGMPY5s
         7/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701489; x=1797306289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LklCMQud0Ind+xYVINrq4C5Ox9h4FLTI3gq2XYNoZg=;
        b=0724LexiDeeIWqi8EFheruR7wFMvVtcB/ZLYGvKBmmSisVIAWzNQz6KzZwB+wx7GlV
         hfAtdkMbBZdemU0pYBlVz/2XKiLLmyQ7i4sXEdNvpI2WToVWI8RH5e51wwkaFwLmPYE6
         T6MTc4pHKMAfmPHity0DwVbHAYay1IERt4B+WN9g9Icu4GOSMfwES49x4bGtBcb7h3gk
         yZJAfgyOK1fgySx2pwUO7aF/JudBBYou8fbqXYR4SjMgUQq+njEvT/EGKatNs5cqmsEC
         xSVvZhQS8HdbRjSi3gY+wj4gKIuwtkx2FeB52bSE15mn1K1pRtypLzuV0Z3Ob0cDCbR3
         FluA==
X-Forwarded-Encrypted: i=1; AL+hErGH7k6nV7AxM0r4cdgI9TYFkzMb/8IY5aULbY7QNWAXUIZf/pDry2QXuqT3HUIiZS7d/rwknWeEQw==@kvack.org
X-Gm-Message-State: AB4q+uGEl73srKDWmLFSwtidy108XYkTGNQ5YduZ0CG2fbmtz4GHWnqJ
	xEmakOj4kVTIHf9PyYI8lOrsBgIcCmwrp+G7UV2JdEOvUaRocCBXRxY0GDjXwwikONk=
X-Gm-Gg: AZFdTZelNt1pxqjDz+pukb5IR/HKxQJux0aH6B9ieHZoZEw2MXALDaK8YKgyauzGN/L
	OAgO3tGI5wcyagK9JghnM6nN96We4EXaq4Gh4+lS/ZnWPWLyqD7pHpBd767cA/gbjLfYC4FFMP9
	y46YX6jf3oyufYwDDdpv7Sd0p84nCJfrnqhZ5qUpf4xtbKjra+rCssZS393YLDqbIIRmRd5I53D
	Rb5ESNXDJ1w0+ZD37OpglGjEiNk4LpqlS10NCd8V4pjA0/DEngop9dRDEjr/dWVdDZrIyyedHpO
	ov0kWY2dkKZ5TY+b2tvBnoVOWrqfcKwhTjJ8n8Bx4x7isgQhIsRodd5s+bj0ra0bgciNcg8z5+7
	9U2BllrT/EC9u8kzewxmIyczxio+Ai91vIgVX503uD7hm3TfBJ9domX4qt5muERXVaTYMO+wxi/
	06PVZlKImRq5DFh3KcwHPmRQd/hFt8klxYCgINa/BYZMHBK7B6pkYf97nTQl9dn2o/n+xqiA59S
	4t9ftCON1H+fnB6hszHO+mLjQH9lDz//2SIbkP+xbcsh2kUFRWZtKTCtLpDVHKv3PJxFgIkbnxi
	xmZId5EF/Z3Tgq2OjTvcMHsHwxIF5o/4M/tEedsQ02bjfy0q/j8=
X-Received: by 2002:a17:90b:1d50:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b5e064d953mr11684452a91.61.1796701489045;
        Mon, 07 Dec 2026 19:44:49 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:44:48 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 1/4] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Tue,  8 Dec 2026 11:44:28 +0800
Message-ID: <20261208034431.2106799-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4EBC41A000C
X-Rspam-User:
X-Stat-Signature: 9kqmn1yd7rsg6cxygykn1bp5cqkyetth
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796701490-208672
X-HE-Meta: U2FsdGVkX18ac3SO46A1WswLIAF+qaReO7c+PLAlZ7dKvmx1FcpMxy41oTjITrFUUwASq0bT8ShOB1pCXXuyXWMcLbMc8qt/OMSLN+6i0vpMgKMfkoGcT4y5vsJdvPdGtwJOd3EB7ksW9JDXwAgdz5na8uxc7sbyN4oolTuXjGvQMYJNKv0EMl3ABGCV8f/1hjLbU+0X+RYUlCBtsm7DEJ4xzS+vN3dB0VX+9xj97HnR0P7Ub06EJRZpg4eJZLEXxFxXOnGAE92BIT5ZL81o4Kjzj3BcL5cc4CnuaG3yQjhdikfPgujIf2u44K5Zd2WZQ8effPkchxUMgk3qJU+nyGGU7CcWLdWJAfOn9VxEVhaMumjqQcUQu7nNDF10rWGc4Nqi8kXGdKylCBp/bAmNbSetpyy2mSUs8lOV81QNDn3PhBqv9j6LLQFiFSLJm/5LRU7zDcEA6V5J5w1XCr9nkCI6kRgxwdUZp6nJIVLVUNkxsMIPcILkJbZjdir0k4GIDyq9VCWigSqaEglQiHnwXicF8/ZKcRqqyj0cdL+nTLfX2RPCDAG88QiWc2iY1wLLi/MmVCkXf6KF1eSlZ+9/yWDPtsX3FYMVFmKIInxC6O2X1MgX0e1+6eyddCLXtFRzKilKvu6u/6TSomAA+5/34MDwYMV/9VIsVFHY6huWrBZ5jQqIdHMHI8gVeWcUdAtc9kKZPaD7zqVP4OBOd8s958jwV9OOIbbqfR5gtLbQUoY4PSWo0OeKO7Ihpz5fu2qYNfmcWbjXcShrxpB5ICBk3xxfO/jy5/svIzqW81QDkiZr7uCpbO3vOF4o/lEp343od55LOxL1QYeWOGxREiBhZKXimJiVIeh6D/l//L087IFHzPGQMB/5IBlgRkK7ykk+WEGsw4BUykLbpM/6pAgCB367Yo6cEaTvFqBmpGg0gpCM0vF65da2fk0ixkUbhKub7h+IhFsm5UZyBrvfFzd
 lUQGMIeb
 Lo7JsRD8CAhD+P7/aTdvi+LepAT18tQMyG4enUSDXgUX5M/rlWdAWseAQvJ9mLlE4EenBHxk6niUdQzT0YN13mGnAQnwK1AJ8MDTJ+doQT4QzR43izOg83GscDpFytEgckOL2Ri3NNQNbSimLxm4jRGLgDYZveKXEenyECyfQvD3YmgccZI6+5uRGBeHsTDaRGUVYPp//KUboe2KLPi43QNEGLI0VOmhy2/N98cYSenv/10eMUyaAEw+XsecivTUuKBJ+kKjt5n9aqUKzlhbdqf/wIrF28KLlR+tr5vhuZ5hzq1tRfkjvKEMnu/V1SkF9Mnxfi5hnI96HHww94WBDUotCcU1jiJvppWVxg9I/otDkE2z63AURs30YfOOqUCrvR+UL0pO5QtryoIu+mUKqPdz2iUH9al8wXpqlDkp4qUuSVBlhTmC8ItIFNAribuGRBDuUjl8a27Txzfh0l/8/0gYccE5UBByxsRNtFZ/uiIaxLL0YWedAO/0sYGfrHiVhHY9QONlcQCLljbS1ClSqbBw+MDIs9IJDkeYOFmqzEguDMgkyeIPC633Y4x10MYjw531lSw8YXACdUpzJuUNwMfNSnACN1APVjjQ0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mask-encoded compound_info requires every folio's struct page array to be
naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
express this requirement directly.

LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
include linux/mm.h in the next patch without creating a circular include on
LoongArch.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
---
v4:
- Collect Acked-by from David Hildenbrand

v3:
- Drop the unused RISC-V vmemmap-optimization.h include and update the
  description (suggested by sashiko-bot)

v2:
- New patch
---
 arch/loongarch/include/asm/pgtable.h | 1 -
 arch/riscv/mm/init.c                 | 1 -
 include/linux/mmzone.h               | 2 ++
 include/linux/vmemmap-optimization.h | 9 ---------
 4 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f87603135131..cf29a4c8ac59 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index ba63d7cd5240..467ddb6601e0 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -27,7 +27,6 @@
 #include <linux/hugetlb.h>
 #include <linux/kfence.h>
 #include <linux/execmem.h>
-#include <linux/vmemmap-optimization.h>
 
 #include <asm/alternative.h>
 #include <asm/fixmap.h>
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3ce98bb398da 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 0ae8a96a0874..b77a3161419e 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
-- 
2.54.0


