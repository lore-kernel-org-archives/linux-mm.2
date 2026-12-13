Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E23BA606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d0AZVa6c
Received: by kanga.kvack.org (Postfix)
	id 035426B05B4; Sun, 13 Dec 2026 03:54:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00E106B05B5; Sun, 13 Dec 2026 03:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E66DF6B05B6; Sun, 13 Dec 2026 03:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 758B56B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:54:30 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 16AFDA0E07
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:30 +0000 (UTC)
X-FDA: 85538348700.22.57B266D
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6E35340009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=d0AZVa6c;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797152068;
	b=FJ6R1/rhcT8aeMCNfubjK37gmvR94kifSMNdHbx9P18RO8oK0kBAPgLwc3RJpNYas6IHJA
	rAj2mFbXZA9nvNjmAXsJ4Som9qQdLAMqOgJ7bFFUJEiwGY9tSkLVqIU806D5a19AKFKhR6
	pWhVl/cbq//U9XtkD2bhzeT4i9lF4iI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797152068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
	b=bLXni/7RBsNxbcLXwLwxFPzb2HLTnTj7PcKTsO/OOQDFx8zX7Tzr4o+/+hUSbvNShOsr//
	0SsX5A8hrGLDKk/dpdGJZPhyAn9EjRaZCMnYX1KWuJ7Vypg3PX+Gn6W1l/532wndr0e9SI
	CNZFQpnxpZyM9GOERIW+3WG10ybInaQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=d0AZVa6c;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so535253a12.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152066; x=1797756866; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=d0AZVa6ckov/YvVjaEABrRUr9531gpGzyyBbY0GaOtQQcoezOJfPxCb82hruEtAyBL
         FOsdvkLNBRlQ22eR+ThdA44hcF9VPYoJpX0kNt6Wh0ryUq3Yn2yWFvpf6jV9cgq51pvi
         wvfl+MHJxIVYypxgc/kCHBgEFYWyqOttMSPM/hWQrG9jN2yBi7JmK60Lq1T7KlocOdiC
         PVhNdWshO+cxCeA6ptfxITYDQyvCvoG/zJ93Mvxq14hDWKmC0+nm0ZT+gGBx0q2cD5xi
         0A5Z49yPwzbTgIE69BBdWpz8/sVwp7veZGx1r6XZlZbTt5w/+4leMMdiE5+bgcejWTO1
         aSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152066; x=1797756866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=ORZEu+QF38eDN3lKtj2vMHTbYj7mnZ+XqNvK5O5Abde09Afh2W2lOY96Vv9ZvRF/3x
         J5Lgu6Qu71D4gn4dx3a/Kpy34hqqI5dQQXU/+rIMAUhR/W35XhMmn5QZjgmUpd3MTyts
         XLnmBxcQQI0UKa+wWVbZPpHijEryTWSqYjQWFSh64LWpwzmGZ86Knoa59HAOknw0vxEH
         ITSHIgHEZ0amP3bMUlFUwhJSYM83Ni6IKEAEHv4LV5jK5pUut9IFyOLyx0CBxUit7Rxr
         HPX98QwXSZ4+bi1vl+PK4mRgSj6NI3vpADNCW7gYH3YHEZ+0og+3ZFKgKXxI3oidX9SD
         fj2A==
X-Gm-Message-State: APuU4Z+QY56M1cCTRALKPwZWyA+KOF7weyaik2wa6eWhhO5PP0u23f8+
	xv5oCN2epY5eaNu9i1mKh3BN86PWXJxX/1BfxEE4cfmL6HQ19KljNLPKDHK/mxFds7Q=
X-Gm-Gg: AZFdTZfKH1SZ3/OIdZKRO3MkLQGCKu+tc8PbH1HMz2hujB6nkv8Y64fGDA7GvCLSbtJ
	SmblA5G/EjrTzKayVZLDHu2Q+d5V94PjqKq/p/g+EztHlt1m0ayCC4wf5qITJiSGbw60A+4Lqlo
	bEmZ2fKV2V9kmhM3Mp1NAwiLAmaLH2H4smqKMtGpQupM+ubmHDv6t4w6rsPP4u8O2N9Zi4X0Nnh
	tSCz8mCNme1PtxfXRc3ARbJKuvGIdRyWcJb0rnjC/n3PAY7FlSxmBIPL5ALQmFH+1Y5huQb43gW
	TYvHNlCZY9YQ53jseOFSa/eDSxP00WfzB5bI7hQWhv05nxEqVQ7psC2ibhPF2euuO4f5IrSzuVa
	pSVK+GcMIgE38+jeKaiLr+xya26X+fglg4fvF9PLZeqQCPniufxNT5rq5IpecTSlnapUCvjHyd2
	eU7RI7DFWowgs6ar5tsJ5IOn2DsH5TL6ZrunUowQO0srbCERk8jDMHunF29WwoY5zVxyUl3Q9bF
	zO5O1HLAziZZLS1Q09/a0npnLlszGpmRjHXrfxqdVGcV7owDsJPmHx/2A6+PlgeKG4HoMt47Lby
	LzlZXgAedNVneiWFVMonM8lHH5rKfzlqQrmtHSyP6XDaduSggFtqL8DMIzwt
X-Received: by 2002:a05:6a20:3d19:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-4238c6f212amr2022529637.21.1797152066160;
        Sun, 13 Dec 2026 00:54:26 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:25 -0800 (PST)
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
Subject: [PATCH v2 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 16:53:59 +0800
Message-ID: <20261213085404.18807-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213085404.18807-1-songmuchun@bytedance.com>
References: <20261213085404.18807-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6E35340009
X-Rspam-User:
X-Stat-Signature: ku8x4yahc4kcy6gpjb5rnw6i8cfptpor
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797152067-116722
X-HE-Meta: U2FsdGVkX1/7e2xWPeQOE/1eV/CKzE+Xu0D7LC8p23Z0v3AoLUE67RvQYSuZDmFWlcC3RNBdmaVmMy85F2oT8adib+tRqquDg4BctZ+B2CkRCYD1ra3pB0r1ktBz2Oflz/FJ61eJqPrDSa0C+N7PM22+zUWfi148jjgMNECTDlRpId0yK69vuDbl99AVv6AKn0x4He4t/mSglcfaq0lET68/jktdc+zUl6GU2dO3/+KuTqDAm4EztmxgZUHKBOygpxkO6a1pnAEDWkMeEyYODC241z47JhjSprELZ5Lj/T/du8rzXEbekxLhbsFOG2wRxHe5tT8Byx4NO7EfLpfwLNPB6ujV/oWDTHX5WDcZ7Tskm/5GwzaLNHj1N52lwrt6kBq6gAjzms5eo5i93d73ujFylh59ccyHT8CJ4ZrjHY+u2EhzdQT9kSkTiWUXOGG9Vsrx9wbMG4XOnc8kxNElh6PSosGbRy3mG3E3X1Q9Vm7NBwwiLtw0r0HVKheFxcD0z4zNioYB/HBkOT9NGybEwtu7SzcAo3O0Mc1Fj37YqjbzONlPmoTBFaKJAysuCmLAYCHe51RULl2OdpQ+FKPTGRRa0TnAHMUfiOgfJskergHcJqnuvYmdTZ3IoPE2TolrMPdQF+sdFx2bXJvuVjW1I2pQDaZ1RaNbn3E4Hv2O3540bLV6aGFja5yjYYkwqicwoH7HHavXZoAz40l40r5Ae80ppqszWTMQgHni5OHUeDTSOc672CCKwgX/9AFMnsMcNWtbYIIm/riNrrTQhO71IbHHhOgASNX5YCRrfPEo2seGOmKJozLSHoGV0tODwKFr0WvPMsh9/SA7cCcmg1olRuVvczBV3Fcrrt00+tTrDGMOsSw7ILL8n4ubiCLW3soSW9ujhxdZOd7vudWt+ZCgmrn5oqb99f9d/vgllm9/ZtAfIKjxbcivv/iEKWjJ1Tk5hu+3fb88sH56OsdjOlS
 DQcWqhHB
 msw6yz6TITLeOBTx0y08XUaEXgvZVEw+gE413WuUUfNE7lEaib6Ah7Ru821aiihIxsvMLJipSrx4HvZgs2vOXLOf8Fi3kFCrcoV4yC0WZL4fABSHxXlbgoUE2hn7SztfkKDD6+ODOS0GUc23bGPjuqqGYAgQt1OY+9mpR0mpGa2YvpTEwixrf/Ze/waI3aPoxcez9DxxjjzGhEPAYODvu/91dfqT8/cWyH7kVIBZS9DFOwaLQ8dvyVSi9X8ztkbAbszaKa69x4KWaREIRLKK2csc14ucYEvErmobi/zRVnj6IIgoqNyLnwgIvg1LSSBctPKxbQK92BhisN2iWpY6erGs5YAHcp2FM7NGEgETOWNQol16XCxMk7lEWXme3fEDAMXb9nL1t+8hV0/43ZmOa/K9mxcguCM1hMumpiXzSmnEElh5/8Nsm6OqHC2lGaMHE4DqStTllCWjNZnWSC8i4UQr2jVZOpBYDfQy2wjN+Yut3vu+Eh3g/ygiuF1q/8Lv3jQIhclTDGM6K1w+0BlLWl8bPfbxXQx5FaLaXac28S3vDE3ZLO0k0NwhWwFk7EOecmUm3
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
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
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


