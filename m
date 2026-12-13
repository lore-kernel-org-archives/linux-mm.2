Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAF8F606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=G2TWTfIB
Received: by kanga.kvack.org (Postfix)
	id B519F6B05B1; Sat, 12 Dec 2026 23:06:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B285E6B05B3; Sat, 12 Dec 2026 23:06:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A43D66B05B1; Sat, 12 Dec 2026 23:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6ECCC6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:06:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4AC35C04C1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:45 +0000 (UTC)
X-FDA: 85537623570.28.9E9305B
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf02.hostedemail.com (Postfix) with ESMTP id DADE180011
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=G2TWTfIB;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797134803;
	b=YetTin7bksUQuAr3XRfBCs4g4roJHJLsUMAkw7MpMk3HgFBNl/4kvBiaktjhXhl5uMDSDI
	Wa1tNA/he7ki1pyoO60Qmp3TlNwQN6nfdzz2XTanI1r5cOkBMqiVNPcQFA6tj5SL2hjm4W
	NI3egDMleMYpg9tZudm4UkMBeoLOgWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797134803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
	b=Cvfnhgs0hBhTIU+BJ5U8zE6hNkcSkqMf8Gcsn/24K1shhwRR4jU5PPrmuq3kQHJNU1343R
	7eY1gOVGZzc7FCSWmdrA1L9ldKAJtJpXdWXZE8X3Dz506EA/waQ93BimTj1vbYwTg84xjp
	1AxnTlkPSd/CUkQgTm1ayHkFo+KIFB8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=G2TWTfIB;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05b465cd1so12905175ad.3
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134802; x=1797739602; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=G2TWTfIBXu8Dw9tua4XOd6PQ4Cun4N3dfcM6N+wV+FZ1nNAN0VFRczmnZtzYClF87R
         X6GgUWz+RMc1tKg6geIUMlezFLFo5SAHyaDxPa666cS1S9bXhZTIDGOZ+cCfen0s92FT
         SR3iYTDDCtHLoZSrUwqQNtETUX2n7HZj07LQEcyG3FRIb4ryqv+PrXWkGAg9sDCSC9nB
         j9HIGK+be6bSpeWXzJzpWZJ9CvMX3Fy9Lbi2+VCwMhjF/gmIFUxwzKhETJGB1lu9iRSI
         sqfAq4ZpojKfe50aBMdtClgeZBllvFfI5jNrssSiJlPzWRFZV8RzTfFwxjXUzQHX/x0U
         4laA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134802; x=1797739602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=en/1nyuFpf0kNN8xroNa3Fz7ohd6e61EN2MvFheSprh67vSesQz/5m+GQjRfqzvjYj
         Vh7WK0xAA+32bw6EdqkImdscvLsGhIRXMDDktNvzMPs1Qw0s+yXH05BpHoIrPkoIn5Gf
         jrn4b3bTRA/KSLzy9z95V+fCQHH8XqqVIYtc2iNj3uxd+rELk7XBbcXvNwMlfseh3eun
         LNA1fZuFeBuw2B9Ld2LfLRcuZ6vbDozoz4LMoLGkFp8vb6cXj14j7RNkxveiiq4aUspN
         wobJh3Za8w9j8kj20hSVV4Nc/H3Nt1xPHKlkRHXTcmJF99hXf5jjeDWZRnO+YXKp82Os
         +QvQ==
X-Gm-Message-State: AB4q+uHiImStINdwPpcUM2sheUwEm4K06hcnN0q5wb6VJvYcxJYZOtTG
	mCRJShVqvHz5pWyQWfWpqoEoVT7u6jQmrm6GOSorntwM0g4oDpq1Uqa9doc/YL7HoRg=
X-Gm-Gg: AZFdTZcAu2uTKZ0kGtvqdLs0f9KAgDqC3OP6+iQca4IWtPrA1lzHt+DZsa5fNKbBHwm
	+ey6ATfhK0nXQi1rN3zsRYfEwXUDIHE1RaCXPXUoyrR+dtDQF5CGN/i+9KdgJow3LCpILpxrqSz
	HCHUaevGWMDWh0/MKHdy5UvTVZPT3SbC8QuzSnQLxzX2u++RP2UvGuudEYUVqLVLSos0r2KOX8w
	7QpgZNvioRon4okixa+441vtjToYJ5wweL6yLaQ9hRIW5+40WI8s2GaIET4jdRUn1NcZDSxLbCi
	xhgRnYZVr4E0PMcWoM46Bii2Bx7hJ5Vo0kR57/r61O9bsh4jCI2AYjnhzAb2G0OIBSmFmq3FDev
	iVhSx0LsRDhQBh6fuyrDbvLX6AAs0zLKw+3CTvT8zapn/v4MF/pkGhGwATfBDHBUgr1lc0tlqY8
	zkUKozy1Lkv3chmnPM8qD/f94vjJ3V1/y+unv/LfkOYZlauXmKOovjzdBss5YGes/Ju821ofhSH
	P4LWbdlKikSXKjHGtdhOBOSDenA9vy3vi7PwJ/wM4VRCAkpJQ3IRNbKlgvUBtAEkzvyD44ofrzC
	MyvR+DLfeCuF7k79QprpDcAItuNZs5Zqpm3nKXszIP2wACKE8yXje63YY/h86zozGruUfbMdWUs
	euPGTcLQ=
X-Received: by 2002:a17:903:2308:b0:2f3:9109:fbd9 with SMTP id d9443c01a7336-2f49f53cab8mr24023155ad.33.1797134801634;
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 12:05:56 +0800
Message-ID: <20261213040601.93822-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DADE180011
X-Rspam-User:
X-Stat-Signature: tz6xomdgwoj7rdid7xxheq8edwaabnyu
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797134802-721467
X-HE-Meta: U2FsdGVkX1+tRc7SsI14iqobj6O35V6VzYn/j+0HZ/CxzFjNNcR/guYdtk4bAtXPgfcDyFJXzZJNHWoI0vZwSNja5usFb9nJrAELTLktgxp5vVJBn3HkYrAMxPDhb2mKdOoLK4Zzh/laHnVitCqeWtXf3qb2EOC6CPQjliYCRL3Hpv0sNrkER6nZISOjs9ScjWCFjHmPIchSd6rmfB5c82i+rEaqF6VFQycoLLkK/E9sqZJHDbdncgA53zjiAUtjyqKsnbJlhO64unSX4r8OXzSWJAei3H46Bqy9mPCPK8dIpENXZs3kqw/PJCjgvyZJ0unXXtmk73kMUq5BSvLLXhPKN7CKfFwyJmde5ffqBIjoOsOr913kC9pB9LSE/Hnu7TRNEuriCOP8yqr2uoeR3MB/9vqKjrJMJgFxLcTkc27PfHQftH1U5rMGOnZIgIn+bH7W76UcMAHY+yguC/SDLx3ydtLrV3yIGWPCYSe7Td1f32xoNyPo93RtW/eP5DeBucZ4FX0yyzoh/z6r5NRhBCR7L8P9t70OVcQmZx/EblUEmOzI9QpiNqHCSzrSb7JhmT+7QoMdkp0XUDIp8MwUkbzcobz4oSFmVtjTYNS1iSlNexBumNo0qyp68T8UR0WPYhA0KxaMjHmRmTvqM/+uZ3RaJJn5qSzQIFf8PKqdxVZmxsnP5msLX1J/0h7+eo0Qsm/Ymn+6P4sgh+IbOXjwekB/Jxw/ik1sOfQsBxZM/TvHGjUr+/0Mzy53JChe54QEPQ9Ja12NTrdMBt9Md6e4qNtYCO+Bha/aai2C6imLzVl3RjLDfVbp5VLN/IgTTkRjJ81jrCXHjCbYvU8Hb+HHYlsyXL2Xh9wal2NclrNJfQDuTWpmeVMTmmA1NSrHVhLhNvKQj4hjrxpNjq8C5lbCHSxblG175OFNmlIWGynzi2c7FI8adS7j+3QNujHyGxTsOGKkvPH9ATwZVo4S5C9
 lBeJK4o9
 M8WvtAZaji7mTmgvt08VPcvt20Zm6GezKJjCN1QAidzNMteTwCMloLJEphuISGaR26ZXDuIoVca7ckMGMD+3WfPGItut3v02SCsjxqxxcrkEuPPqsy29aYorfY/PzZ/TNFwt57vohqFeSqsc6xSsIpdWWHlrYyur6HcaM120yLFpWQj4C7DGWPho8vmn4FHq8QFBTZmpzPDQAYA6PU/D3p0HqO8MpPkngd+KgScyje9omtGLARF9SfaDaEh9jDIaom6E+3sv7feqKYHqGIRndMoIO2NA/jKi7TeBT3aphBliQRbsp5Y4m0bXCMqJFaTrNI0U3mZV3bHFbIn0PHZsl4bH+tz1bmNxXq9Tn0iFuB9QYtQCaRo+bDkpivnwLtEQqmvdZXDxyZyZvc9QIafo5PZQjIK/h7+O/cKi/emnwLINTB4Xb7nM0Uukg1a82njnb5QhiXmlRiQbQpzmUrIr04oKGP38My5gJ95Qbv5CJ5P0iWxr200QWLZsBrx0PywEXyjWqwelWC7EjinGdmyLDIFLyohG6hBFq7cdoA5gsyBixHAqs3BFKMcwWAHLSMzxSZE9g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HVO no longer refers only to HugeTLB vmemmap optimization. The same
optimization is now used more broadly for large compound-page mappings,
so the old expansion is too narrow.

Redefine HVO as Hugepage Vmemmap Optimization and update the generic
documentation, Kconfig text, and comments accordingly.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
 Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
 Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
 Documentation/mm/vmemmap_dedup.rst              | 3 ++-
 fs/Kconfig                                      | 9 +++++----
 mm/Kconfig                                      | 2 +-
 mm/hugetlb_vmemmap.c                            | 2 +-
 mm/hugetlb_vmemmap.h                            | 2 +-
 9 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..4a5450f01d40 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2097,7 +2097,7 @@ Kernel parameters
 	hugetlb_free_vmemmap=
 			[KNL] Requires CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 			enabled.
-			Control if HugeTLB Vmemmap Optimization (HVO) is enabled.
+			Control if Hugepage Vmemmap Optimization (HVO) for HugeTLB is enabled.
 			Allows heavy hugetlb users to free up some more
 			memory (7 * PAGE_SIZE for each 2MB hugetlb page).
 			Format: { on | off (default) }
diff --git a/Documentation/admin-guide/mm/hugetlbpage.rst b/Documentation/admin-guide/mm/hugetlbpage.rst
index 282bc420d97b..146923502d04 100644
--- a/Documentation/admin-guide/mm/hugetlbpage.rst
+++ b/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -175,8 +175,8 @@ default_hugepagesz
 	will all result in 256 2M huge pages being allocated.  Valid default
 	huge page size is architecture dependent.
 hugetlb_free_vmemmap
-	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables HugeTLB
-	Vmemmap Optimization (HVO).
+	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables Hugepage
+	Vmemmap Optimization (HVO) for HugeTLB.
 
 When multiple huge page sizes are supported, ``/proc/sys/vm/nr_hugepages``
 indicates the current number of pre-allocated huge pages of the default size.
diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..d5e350607baa 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -682,7 +682,7 @@ block might fail:
   ZONE_MOVABLE for increasing the reliability of gigantic page allocation
   against the potential loss of hot-unplug reliability.
 
-- Out of memory when dissolving huge pages, especially when HugeTLB Vmemmap
+- Out of memory when dissolving huge pages, especially when Hugepage Vmemmap
   Optimization (HVO) is enabled.
 
   Offlining code may be able to migrate huge page contents, but may not be able
diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..321b574a3a03 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -670,7 +670,8 @@ This knob is not available when the size of 'struct page' (a structure defined
 in include/linux/mm_types.h) is not power of two (an unusual system config could
 result in this).
 
-Enable (set to 1) or disable (set to 0) HugeTLB Vmemmap Optimization (HVO).
+Enable (set to 1) or disable (set to 0) Hugepage Vmemmap Optimization (HVO) for
+HugeTLB.
 
 Once enabled, the vmemmap pages of subsequent allocation of HugeTLB pages from
 buddy allocator will be optimized (7 pages per 2MB HugeTLB page and 4095 pages
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 9a7b4b9ac6d9..2e0e12b2f442 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -7,7 +7,8 @@ A vmemmap diet for HugeTLB and Device DAX
 HugeTLB
 =======
 
-This section is to explain how HugeTLB Vmemmap Optimization (HVO) works.
+This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
+works.
 
 The ``struct page`` structures are used to describe a physical page frame. By
 default, there is a one-to-one mapping from a page frame to its corresponding
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..a3c87ca7d830 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -261,13 +261,14 @@ menuconfig HUGETLBFS
 
 if HUGETLBFS
 config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
-	bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
+	bool "Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to on"
 	default n
 	depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	help
-	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
-	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  The Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to off.
+	  Say Y here to enable HVO by default. It can be disabled via
+	  hugetlb_free_vmemmap=off (boot command line) or
+	  hugetlb_optimize_vmemmap (sysctl).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..b0b8bbf8d9b6 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -458,7 +458,7 @@ config VMEMMAP_OPTIMIZATION
 
 #
 # Select this config option from the architecture Kconfig, if it is preferred
-# to enable the feature of HugeTLB/dev_dax vmemmap optimization.
+# to enable the feature of HVO.
 #
 config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 	bool
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 92dd407a60a7..5cf9c1ed970e 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 376790a1564c..9a794cdb0433 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
-- 
2.54.0


