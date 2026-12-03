Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8490E606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx8X0kde
Received: by kanga.kvack.org (Postfix)
	id 970906B05B5; Thu,  3 Dec 2026 17:00:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 948046B05B6; Thu,  3 Dec 2026 17:00:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8363F6B05B7; Thu,  3 Dec 2026 17:00:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE0D66B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 40B601A017F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:20 +0000 (UTC)
X-FDA: 85504041000.10.EC8BA8E
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	by imf28.hostedemail.com (Postfix) with ESMTP id 61A48C0016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fx8X0kde;
	spf=pass (imf28.hostedemail.com: domain of nphamcs@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335218;
	b=wan6Rdi435CBRCl7ApOX5LJYPUvB9xwolsKXwJC6lRMG1PGyV46AsGXK21Lx77kZyt8KPn
	XkDmkEDgEkLnIxSvoj0RFKg5a9DruVHwuD1puQp687nHKG8KguMVFZ8I4sOtUGalXQCGwh
	/w12KxMwoD1LAkCQKXruyO39CQ+8+Ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tRijjg8QHuna3owVMOscohKV4zEiSsEdAYp3Zn+5rSo=;
	b=DRfcXmodPB9Rhew2BhdeYUirAd22qL308VNjUDD7p4OOO7J6Iuhh+wE16wJY1Nvld/piIq
	H5biqI9y6rugjQI1G+bLLENIoQukQ/Ck3/g1OyKi86p9kFbBqwBMiNv/UOagG9KnAb/+uM
	1YZQPHzNrbMXGB9k+kFk3PMaVghTlOI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fx8X0kde;
	spf=pass (imf28.hostedemail.com: domain of nphamcs@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67be9601f31so278849d50.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335217; x=1796940017; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRijjg8QHuna3owVMOscohKV4zEiSsEdAYp3Zn+5rSo=;
        b=fx8X0kde4PkTglI8R0rgHkbCDJlCrWR3aaIFWXDA+FpUc+7mbAWtQJssT2ndVqBPro
         RBWvlsSZtR6td5A3E0W4d5thPvF/F8+DMiRDcdTHJbF39JnwdJB5Krqr4h04alXf7DK+
         A2O9OOWGZcXFylR4paiDkIIkPkN1aTPpHfyo0b6SuaqGfegHQS3b5dysyo1eAGZWxCsn
         SSK5TDj68i53nS+Wmd6XuDPtWihu1brLXRdU5K/zd4VMBgah3wpScnBqMUFF3VbGvNnh
         A+xpqKzcoKcKoy5CTD/TKZ6XK4Cy7HmQrfM6cs1cY6S/xX8qmbR0Uv11w2lpqqx4bgo/
         FOIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335217; x=1796940017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tRijjg8QHuna3owVMOscohKV4zEiSsEdAYp3Zn+5rSo=;
        b=Lceb+Tnq2GtAB8N6PD6wKI1HBu58GJpwR0XuF28jbdriOoHmUS0a+lZr4EW06a1lAA
         6IYau6HcEsrn4Xrz/xo0w3Gu5SEpCb+v0+/kwKVWimgMXgoAcys+xv9PgH9Vb0pvhsWD
         a764xfOZUa6tn2xGc1FaPd3psihu1eSOPYyCB/4fpkTd+Jnlir6ndTj+FUDxG0E766Q+
         Ux9pu6x1vXlFaPDwj90gsNvLcZQQiU6ELDa4F3bxdEmVi1ZFjUVZb4jrfJcV0qJ9rXQm
         qlPmAUASH0UAFYFMi/lAcb81pIO6cFn86hpDsVJ1DPRZhA/WBCJPUc8lt11asjIrzmz5
         NngQ==
X-Gm-Message-State: APuU4Z819PNwhbvIMZGJDmWTCofOm9d8JWPoorCy2GqxlaA5UhASwp6w
	bBMDziafcm2S9SROOqjV2EwrDtZ8xZJRp73x8ZIZbMcRGatckhkg5TQfMA1p0NV2
X-Gm-Gg: AZFdTZeUkW/y77Kyv1QH74NyfTNipHsEpRrGGonvjPbZnaLG7jnDfxQXOyJiZIXvDRi
	omB7TOrAqNEWijlUK2UYBryQsU7M/5S/MXzWRNALMoDO4lrnGo8mV6Jk3xm0PQui6y5gBih7iwN
	kE1tAj7PANh8N1wTKyxAE1wLnhjZqzgejHAc5wilBxDez/JQBTZ38QtdYdRm6LGin65Bok4SPLf
	ITFcP/OcV46l3DlW/fWcqCnDlz7tPwr9YyR7P5s7OI8nip9Ke/K/fgQs80/MTL3E+5BMaG7NeEl
	gK5uqoP1J75e8d9BK4NI/1p3k+2sd6D7iVPsy3bhaGVMIqdZWFoGdEY5mg5OAVM27sjr5qxK4Jx
	cVJ43ok+AY5ChMyZNaXZjFKIX4GkWi24agSDTOWDqWjJ9pD79vmWE4Y9PDmOFmmsFLNzdgCdp8w
	/0Hr6T1PiIPbkJzY79Ap9rPkSeppIz8J0CbTejCLMz1vhm+WlAI7HLz6b94OP+DEwfxCZUoECJ3
	VZWR458PqQ2/GYkwKxAWvZawTbcGrTdEoaSsPoBm91wfKZxI2mlhCKp+Y0IY/dKP18SNgsMxl55
	XA73xFTmHJZfcMpJd9zkE45XBFvxj3H8YH8UNrs/JU5pjXhDfEcp5G/GlpWc1m3iOJ1eAkc2QFT
	D1ZUz92ls4g0M2C79ChHdQkSDd8fOAtzsOpeoUw==
X-Received: by 2002:a05:690e:1907:b0:67d:eb12:7315 with SMTP id 956f58d0204a3-67f7244c0cdmr37780d50.86.1796335217239;
        Thu, 03 Dec 2026 14:00:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm195965d50.4.2026.12.03.14.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:16 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 03/20] mm/swap: prepare zswap and zero storage for virtual entries
Date: Thu,  3 Dec 2026 13:59:53 -0800
Message-ID: <20261203220010.1302207-4-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 61A48C0016
X-Rspam-User:
X-Stat-Signature: cnuqoyc4wazyhyndzs1haoprb9sodkxy
X-HE-Tag: 1796335218-416022
X-HE-Meta: U2FsdGVkX1/GVf2eAowV+UIsOTr2dOHqrjOmRd1lLgQ7Mr4Usrmd7mKmr2LrJnqLecJ2OUkU9nHWCG7+YQzaA7KUeeRQhuX71Jr850TMEn05bjNFEQS5VGKPifp0UV9UVMUatn6LMJjAofKsYmWQPK7LR34IaqTYtw4IPfXAsLrSoClObS6ahEPfvr18Ab4pZN1tFCoBdC68o4bzvLGgzk94vlKf2iF9FeQtcQ4d3SlVAX0eMSmaG/LnHhhUd5j5shgLz7oJfFRDRYwT1YLI51Y8D6/uHk4iO5gFOQhwkO7U9e5GWylqrL9ND6TFMCtMeIElmcA+BCAGnUCLyEs06yoEmQ9cSOHFaBADhDl+Ayhgud/mjcU8DxWgOP8+ippf0O9AXZqkn7ZtDyrrr2eRMrl7fRN3edC67PmY+sBw2myLSeKloAAvducku3ROoUGZatAQW/YZBkzfv8uwDngIxeR3Ny6DWP3gpRvPyDeXqiDiJ3JzBOvZ8j9U5IAHXM0ZcAiryCfDTWVjrZuXWcSGm2SjPygaeGcXsel/kh2lcaY4pSCQO6xjJQXTkSv4lbHpELJqDQQPgmeJYWov36CSuEJoJ8twnF+xN3l5fmsYTfBZsYxZtvgXgjoOZBivrZp4QW+f6k5o1a+svkgFS1NXTIl2n3ve0tRDHCi3jm0tsnLdpoik3SyjcKKWlciNjzu/ALzDDFXOl5DNsd/Dx0IVwZtrTa3trQi2oy+zAB68KR0ggZ0MeNEbE0E0uUIB2Oh3J9ciayDt234kWzso3Wg5NsC+b3E7zlZr98uyUd2H/9nnyY7w9VJXg4ln/1CTRO8Znq+Hm7qGwORaHKfAKfFiEtexmoE6EUBIfhH1qn7FFGA3u6j1JbmPbgwjuXeq3FdhpBHwJ/hJ2JJOsSpbvfZ3vqd62WXPzx+3bAVnGLa5S5Hhrfik4fKvbe8neFhtfUUKeUdUffd/PD1bvO+nE98
 nxGmCIke
 uQreWM9RpeULAi2W3IJli7EDj36Pl3e8RI1QP7p6/vkzMfk6110cT7DjU6xjIbp41GsMhU4redOJua2LBxT4JIXDidl126/YkESqvmuxqqeHYgUVF8sUns6NAQDjYSQrKgDSIjZjsx4hO4aRbVJ75yE3jI/5URtBnPFx2QJKARK7i5zlDDPJYfshabd3fdOeuVKiNmnc8srofiQ3CIyTPN8cD+PkFCyiTUF2ktMgwoQB+7BSTmv3DH2ZphkAYnFhV0NYdtvDET6C/bnz7r3sfavJB5XZK4Lo/oXxxJf7mlhJ4CsikdgKztCu/Cu1J05BXIWtl7M2+wuCYpTF/komAtxRt5mOhyPCn0LWy2mRnJrWXi1OYFOpIkA+OHGm72yO119shGV5YeKXizu5DXThTydaK2+kZcsA1nmpgJjwn4mUYkVSspA/yswhaZ2oDX0p9MXlDqNIY6lbV9ABXfLSfkZl8uSbQHS4jBJqbdOwKgKykYwd0MaYBbMB0dmBtH/bHqK5ed+MoEYxtUskVW/9Da/5D80vM+TuMoDO0DONyUjQAW2+BrdcfYyU3AijxpIg5bt/pA/8tGNQCA2FamFIjLXwfp4XcNU5wOYsJnyl+x0DNNGaC0N3zvbsMENOhCKldADZfwrA7Xl8fQjGZxU89mI79uCSOGpqVPYsRx5/zsCfzXsQ4ykJKZciwtwzse/uQ6KR0wMMYhr6ABUgribZspO9eAFkxhUZCiO4k4hgOemYcKw5ZYCCz42TVcf2/PgL1eg5iFsbJ3kp+CVo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Virtual swap entries need backend state that survives swapcache changes.
Store compressed entries in a per-cluster vtable and retain the swap
table's zero bit for zero-filled pages.

Store aligned zswap pointers directly in the vtable. Update virtual
entry release and swapcache handling to release compressed backing
through the vtable when entries are freed or their backing is replaced.

Keep the virtual device unregistered until physical I/O and swapoff are
ready. Once virtual slots are allocated, zswap rejection must have a
working physical fallback.

Suggested-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/zswap.h |   4 +
 mm/memory.c           |  11 ++-
 mm/page_io.c          |  17 +++-
 mm/swap.h             |   1 +
 mm/swap_state.c       |   8 ++
 mm/swap_table.h       |   2 +
 mm/swapfile.c         |  87 ++++++++++++++++++++
 mm/vswap.h            | 182 ++++++++++++++++++++++++++++++++++++++++++
 mm/zswap.c            |  81 ++++++++++++++++---
 9 files changed, 374 insertions(+), 19 deletions(-)

diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb6..b90f330f87cd 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -6,6 +6,7 @@
 #include <linux/mm_types.h>
 
 struct lruvec;
+struct zswap_entry;
 
 extern atomic_long_t zswap_stored_pages;
 
@@ -28,6 +29,7 @@ unsigned long zswap_total_pages(void);
 bool zswap_store(struct folio *folio);
 int zswap_load(struct folio *folio);
 void zswap_invalidate(int type, pgoff_t offset, unsigned long nr_entries);
+void zswap_entry_free(struct zswap_entry *entry);
 int zswap_swapon(int type, unsigned long nr_pages);
 void zswap_swapoff(int type);
 void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
@@ -55,6 +57,8 @@ static inline void zswap_invalidate(int type, pgoff_t offset,
 {
 }
 
+static inline void zswap_entry_free(struct zswap_entry *entry) {}
+
 static inline int zswap_swapon(int type, unsigned long nr_pages)
 {
 	return 0;
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..9ba6ebd58132 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -89,6 +89,7 @@
 #include "pgalloc-track.h"
 #include "internal.h"
 #include "swap.h"
+#include "vswap.h"
 
 #if defined(LAST_CPUPID_NOT_IN_PAGE_FLAGS) && !defined(CONFIG_COMPILE_TEST)
 #warning Unfortunate NUMA and NUMA Balancing config, growing page-frame for last_cpupid.
@@ -4753,6 +4754,9 @@ static inline bool should_try_to_free_swap(struct swap_info_struct *si,
 {
 	if (!folio_test_swapcache(folio))
 		return false;
+	/* A vswap entry holds no physical slot, so keeping it saves no IO. */
+	if (is_vswap_entry(folio->swap))
+		return true;
 	/*
 	 * Always try to free swap cache for SWP_SYNCHRONOUS_IO devices. Swap
 	 * cache can help save some IO or memory overhead, but these devices
@@ -4910,12 +4914,16 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	if (unlikely(userfaultfd_armed(vma)))
 		return 0;
 
+	entry = softleaf_from_pte(vmf->orig_pte);
+
 	/*
 	 * A large swapped out folio could be partially or fully in zswap. We
 	 * lack handling for such cases, so fallback to swapping in order-0
 	 * folio.
+	 *
+	 * THP swapin for vswap is not supported yet either.
 	 */
-	if (!zswap_never_enabled())
+	if (is_vswap_entry(entry) || !zswap_never_enabled())
 		return 0;
 
 	/*
@@ -4926,7 +4934,6 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	if (!data_race(si->flags & SWP_BLKDEV))
 		return 0;
 
-	entry = softleaf_from_pte(vmf->orig_pte);
 	/*
 	 * Get a list of all the (large) orders below PMD_ORDER that are enabled
 	 * and suitable for swapping THP.
diff --git a/mm/page_io.c b/mm/page_io.c
index 062bfce6f0de..9397ef83a60d 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -162,13 +162,18 @@ static void swap_zeromap_folio_set(struct folio *folio)
 	int nr_pages = folio_nr_pages(folio);
 	struct swap_cluster_info *ci;
 	swp_entry_t entry = folio->swap;
-	unsigned int i;
+	unsigned int voff, i;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
 
 	ci = swap_cluster_get_and_lock(folio);
-	for (i = 0; i < folio_nr_pages(folio); i++) {
+	if (is_vswap_entry(folio->swap)) {
+		/* Free any prior backing (e.g. ZSWAP entry from earlier swapout) */
+		voff = swp_cluster_offset(folio->swap);
+		__vswap_release_backing(ci, voff, nr_pages);
+	}
+	for (i = 0; i < nr_pages; i++) {
 		__swap_table_set_zero(ci, swp_cluster_offset(entry));
 		entry.val++;
 	}
@@ -234,8 +239,9 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		 * again while it stayed in the swap cache. Drop the old copy,
 		 * or zswap writeback would bring it back into the swap cache.
 		 */
-		zswap_invalidate(swp_type(entry), swp_offset(entry),
-				 folio_nr_pages(folio));
+		if (!is_vswap_entry(entry))
+			zswap_invalidate(swp_type(entry), swp_offset(entry),
+					 folio_nr_pages(folio));
 		goto out_unlock;
 	}
 
@@ -246,6 +252,9 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	 */
 	swap_zeromap_folio_clear(folio);
 
+	if (is_vswap_entry(folio->swap))
+		folio_release_vswap_backing(folio);
+
 	if (zswap_store(folio)) {
 		count_mthp_stat(folio_order(folio), MTHP_STAT_ZSWPOUT);
 		goto out_unlock;
diff --git a/mm/swap.h b/mm/swap.h
index 95c5be9c8c27..7b9a65232d19 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -71,6 +71,7 @@ struct swap_cluster_info_dynamic {
 	struct swap_cluster_info ci;
 	unsigned int index;		/* for cluster_index() */
 	struct rcu_head rcu;
+	atomic_long_t *virtual_table;	/* Backing pointers for vswap slots */
 };
 
 /* All on-list cluster must have a non-zero flag. */
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 436f82319425..110a0c095825 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -27,6 +27,7 @@
 #include "internal.h"
 #include "swap_table.h"
 #include "swap.h"
+#include "vswap.h"
 
 /* Swap readahead cluster size, as a power of 2 pages. */
 static int page_cluster;
@@ -202,6 +203,13 @@ static int __swap_cache_add_check(struct swap_cluster_info *ci,
 	if (nr == 1)
 		return 0;
 
+	/*
+	 * Reject a vswap batch so __swap_cache_alloc_folio falls back to
+	 * order 0.
+	 */
+	if (is_vswap_entry(targ_entry))
+		return -EBUSY;
+
 	is_zero = __swap_table_test_zero(ci, ci_off);
 	ci_off = round_down(ci_off, nr);
 	ci_end = ci_off + nr;
diff --git a/mm/swap_table.h b/mm/swap_table.h
index c21a48c98cc6..9c9e3cd3b37e 100644
--- a/mm/swap_table.h
+++ b/mm/swap_table.h
@@ -6,6 +6,8 @@
 #include <linux/atomic.h>
 #include "swap.h"
 
+extern struct swap_info_struct *vswap_si;
+
 /* A typical flat array in each cluster as swap table */
 struct swap_table {
 	atomic_long_t entries[SWAPFILE_CLUSTER];
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 153e73b96a7a..1387c8bb1e97 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -669,6 +669,7 @@ static void __free_cluster(struct swap_info_struct *si, struct swap_cluster_info
 		ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
 		xa_erase(&si->cluster_info_pool, ci_dyn->index);
 		move_cluster(si, ci, NULL, CLUSTER_FLAG_DEAD);
+		vswap_cluster_free_vtable(ci);
 		kfree_rcu(ci_dyn, rcu);
 		return;
 	}
@@ -1161,11 +1162,19 @@ static unsigned int vswap_alloc_cluster(struct swap_info_struct *si,
 		return SWAP_ENTRY_INVALID;
 	}
 
+	if (vswap_cluster_alloc_vtable(ci_dyn, GFP_ATOMIC | __GFP_NOWARN)) {
+		spin_unlock(&ci->lock);
+		swap_cluster_free_table(ci);
+		kfree(ci_dyn);
+		return SWAP_ENTRY_INVALID;
+	}
+
 	if (xa_alloc(&si->cluster_info_pool, &ci_dyn->index, ci_dyn,
 		     XA_LIMIT(1, DIV_ROUND_UP(si->max, SWAPFILE_CLUSTER) - 1),
 		     GFP_ATOMIC | __GFP_NOWARN)) {
 		spin_unlock(&ci->lock);
 		swap_cluster_free_table(&ci_dyn->ci);
+		vswap_cluster_free_vtable(&ci_dyn->ci);
 		kfree(ci_dyn);
 		return SWAP_ENTRY_INVALID;
 	}
@@ -1941,6 +1950,73 @@ int folio_alloc_swap(struct folio *folio)
 	return order ? -E2BIG : -ENOMEM;
 }
 
+/**
+ * __vswap_release_backing - release the backing of a range of vtable slots
+ * @ci: the locked vswap cluster
+ * @ci_start: first slot offset within @ci
+ * @nr: number of slots
+ *
+ * Releases the backing of each slot in [@ci_start, @ci_start + @nr).
+ * Clears the zero marks if set.
+ *
+ * Context: caller must hold @ci->lock.
+ */
+void __vswap_release_backing(struct swap_cluster_info *ci,
+			     unsigned int ci_start, unsigned int nr)
+{
+	struct swap_cluster_info_dynamic *ci_dyn;
+	unsigned int ci_off;
+	unsigned long vt;
+
+	lockdep_assert_held(&ci->lock);
+	ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
+
+	for (ci_off = ci_start; ci_off < ci_start + nr; ci_off++) {
+		vt = __vtable_get(ci_dyn, ci_off);
+
+		switch (vtable_type(vt)) {
+		case VSWAP_ZSWAP:
+			zswap_entry_free(vtable_to_zswap(vt));
+			break;
+		case VSWAP_NONE:
+			break;
+		default:
+			/* VSWAP_ZERO/VSWAP_FOLIO are return-only, not vtable tags */
+			break;
+		}
+
+		__vtable_set(ci_dyn, ci_off, VSWAP_NONE);
+		/* Zero-backed state lives in swap_table; clear it too. */
+		if (__swap_table_test_zero(ci, ci_off))
+			__swap_table_clear_zero(ci, ci_off);
+	}
+}
+
+/**
+ * folio_release_vswap_backing() - Drop all backing for a folio's vswap entry.
+ * @folio: the folio, occupying a virtual swap entry.
+ *
+ * Release whatever backing the folio's virtual swap slots currently hold and
+ * reset them to empty, so a fresh backing can be installed. Used when a
+ * folio's swap backend is replaced.
+ *
+ * Context: Caller must hold the folio lock; @folio must be in the swap cache
+ * and occupy a virtual swap entry.
+ */
+void folio_release_vswap_backing(struct folio *folio)
+{
+	struct swap_cluster_info *ci;
+	int nr = folio_nr_pages(folio);
+	unsigned int voff;
+
+	ci = __swap_entry_to_cluster(folio->swap);
+	voff = swp_cluster_offset(folio->swap);
+
+	spin_lock(&ci->lock);
+	__vswap_release_backing(ci, voff, nr);
+	spin_unlock(&ci->lock);
+}
+
 /**
  * folio_dup_swap() - Increase swap count of swap entries of a folio.
  * @folio: folio with swap entries bounded.
@@ -2086,6 +2162,9 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 
 	VM_WARN_ON(ci->count < nr_pages);
 
+	if (swap_is_vswap(si))
+		__vswap_release_backing(ci, ci_start, nr_pages);
+
 	ci->count -= nr_pages;
 	do {
 		old_tb = __swap_table_get(ci, ci_off);
@@ -3315,6 +3394,7 @@ static void free_swap_cluster_info(struct swap_info_struct *si,
 				swap_cluster_free_table(ci);
 			}
 			spin_unlock(&ci->lock);
+			vswap_cluster_free_vtable(ci);
 			kfree(ci_dyn);
 		}
 		xa_destroy(&si->cluster_info_pool);
@@ -3844,6 +3924,10 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 		if (err)
 			goto err;
 
+		err = vswap_cluster_alloc_vtable(ci_dyn, GFP_KERNEL);
+		if (err)
+			goto err;
+
 		goto setup_cluster_info;
 	}
 
@@ -4274,3 +4358,6 @@ static int __init swapfile_init(void)
 	return 0;
 }
 subsys_initcall(swapfile_init);
+
+struct swap_info_struct *vswap_si;
+DEFINE_STATIC_KEY_FALSE(vswap_key);
diff --git a/mm/vswap.h b/mm/vswap.h
index bf1606263e8e..f64b1543e01f 100644
--- a/mm/vswap.h
+++ b/mm/vswap.h
@@ -7,16 +7,198 @@
 #ifndef _MM_VSWAP_H
 #define _MM_VSWAP_H
 
+#include <linux/jump_label.h>
 #include <linux/swap.h>
 #include "swap.h"
 
+struct zswap_entry;
+
+/*
+ * VSWAP_ZERO and VSWAP_FOLIO are derived from swap_table state.
+ */
+enum vswap_backing_type {
+	VSWAP_NONE	= 0,
+	VSWAP_ZSWAP	= 1,
+	VSWAP_ZERO,
+	VSWAP_FOLIO,
+};
+
 #ifdef CONFIG_SWAP
 
+#include "swap_table.h"
+DECLARE_STATIC_KEY_FALSE(vswap_key);
+
+static inline bool vswap_is_enabled(void)
+{
+	return static_branch_unlikely(&vswap_key);
+}
+
 static inline bool is_vswap_entry(swp_entry_t entry)
 {
 	return swap_is_vswap(__swap_entry_to_info(entry));
 }
 
+/*
+ * Virtual table entry encoding for vswap clusters.
+ *
+ * Zero represents no separate backing. An aligned zswap pointer
+ * has bit 0 clear and is stored directly in the vtable.
+ *
+ * vtable[i] = NONE does not by itself mean "free". The swap_table entry
+ * and the per-slot zero flag carry the rest of the state. The full
+ * per-slot state table is:
+ *
+ *   vtable[i] | swap_table[i] | zero  | meaning
+ *   ----------+---------------+-------+--------------------------------
+ *   NONE      | NULL          | clear | truly free / unbacked
+ *   NONE      | PFN           | clear | folio cached, no backing
+ *   NONE      | shadow        | clear | evicted, no backing: data lost
+ *   NONE      | *             | set   | zero-backed; cached if PFN set
+ *   ZSWAP     | PFN           | clear | folio cached + zswap entry
+ *   ZSWAP     | shadow / NULL | clear | evicted, only in zswap
+ *
+ * Locking: the caller must own and lock the slot's swapcache folio to
+ * stabilize its backing. The cluster lock only makes individual vtable
+ * reads atomic; it does not permit backend changes. Revalidate speculative
+ * reads under the folio lock before using them.
+ *
+ * Zero-backed slots use the swap_table per-slot zero flag (same as
+ * direct-mapped physical swap), via __swap_table_test_zero() and friends,
+ * which fall back to ci->zero_bitmap where the flag does not fit. Cached
+ * folios are read out of the swap_table PFN entry; there is no separate FOLIO
+ * vtable type because the folio pointer would duplicate that PFN and
+ * would go stale on folio migration / split.
+ */
+
+#define VTABLE_TAG_BITS		1
+#define VTABLE_TAG_MASK		((1UL << VTABLE_TAG_BITS) - 1)
+
+static inline enum vswap_backing_type vtable_type(unsigned long vt)
+{
+	return vt ? VSWAP_ZSWAP : VSWAP_NONE;
+}
+
+static inline struct zswap_entry *vtable_to_zswap(unsigned long vt)
+{
+	VM_WARN_ON(vtable_type(vt) != VSWAP_ZSWAP);
+	return (struct zswap_entry *)vt;
+}
+
+/* Virtual table accessors */
+
+static inline unsigned long __vtable_get(struct swap_cluster_info_dynamic *ci_dyn,
+					 unsigned int off)
+{
+	VM_WARN_ON_ONCE(off >= SWAPFILE_CLUSTER);
+	return atomic_long_read(&ci_dyn->virtual_table[off]);
+}
+
+static inline void __vtable_set(struct swap_cluster_info_dynamic *ci_dyn,
+				unsigned int off, unsigned long vt)
+{
+	VM_WARN_ON_ONCE(off >= SWAPFILE_CLUSTER);
+	atomic_long_set(&ci_dyn->virtual_table[off], vt);
+}
+
+/**
+ * vswap_lock_cluster - look up and lock the vswap cluster for an entry
+ * @entry: the virtual swap entry
+ * @voff: out param, receives @entry's slot offset within the cluster
+ *
+ * Return: the locked vswap cluster, or NULL if @entry has no live cluster.
+ */
+static inline struct swap_cluster_info_dynamic *
+vswap_lock_cluster(swp_entry_t entry, unsigned int *voff)
+{
+	struct swap_cluster_info *ci;
+
+	ci = swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry));
+	if (!ci)
+		return NULL;
+	*voff = swp_cluster_offset(entry);
+	return container_of(ci, struct swap_cluster_info_dynamic, ci);
+}
+
+void __vswap_release_backing(struct swap_cluster_info *ci,
+			     unsigned int ci_start, unsigned int nr);
+
+/**
+ * vswap_zswap_store - record a zswap entry as the backing for a vswap entry.
+ * @entry: the vswap entry
+ * @ze: the zswap entry now holding @entry's compressed data
+ *
+ * Releases @entry's previous backing, and sets the zswap entry @ze as the new
+ * backing.
+ *
+ * Context: takes and drops the vswap cluster lock internally.
+ */
+static inline void vswap_zswap_store(swp_entry_t entry,
+				     struct zswap_entry *ze)
+{
+	struct swap_cluster_info_dynamic *ci_dyn;
+	unsigned int voff;
+
+	ci_dyn = vswap_lock_cluster(entry, &voff);
+	__vswap_release_backing(&ci_dyn->ci, voff, 1);
+	__vtable_set(ci_dyn, voff, (unsigned long)ze);
+	swap_cluster_unlock(&ci_dyn->ci);
+}
+
+/**
+ * vswap_zswap_load - return the zswap entry backing a vswap entry
+ * @entry: the virtual swap entry
+ *
+ * Context: takes and drops the vswap cluster lock internally.
+ * Return: the backing zswap entry, or NULL if @entry is not zswap-backed.
+ */
+static inline struct zswap_entry *vswap_zswap_load(swp_entry_t entry)
+{
+	struct swap_cluster_info_dynamic *ci_dyn;
+	unsigned int voff;
+	unsigned long vt;
+
+	ci_dyn = vswap_lock_cluster(entry, &voff);
+	if (!ci_dyn)
+		return NULL;
+	vt = __vtable_get(ci_dyn, voff);
+	swap_cluster_unlock(&ci_dyn->ci);
+
+	if (vtable_type(vt) != VSWAP_ZSWAP)
+		return NULL;
+	return vtable_to_zswap(vt);
+}
+
+void folio_release_vswap_backing(struct folio *folio);
+
+static inline int vswap_cluster_alloc_vtable(struct swap_cluster_info_dynamic *ci_dyn,
+					     gfp_t gfp)
+{
+	ci_dyn->virtual_table = kcalloc(SWAPFILE_CLUSTER,
+					sizeof(*ci_dyn->virtual_table), gfp);
+	return ci_dyn->virtual_table ? 0 : -ENOMEM;
+}
+
+static inline void vswap_cluster_free_vtable(struct swap_cluster_info *ci)
+{
+	struct swap_cluster_info_dynamic *ci_dyn;
+
+	ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
+	kfree(ci_dyn->virtual_table);
+	ci_dyn->virtual_table = NULL;
+}
+
+#else /* !CONFIG_SWAP */
+
+static inline bool vswap_is_enabled(void)
+{
+	return false;
+}
+
+static inline bool is_vswap_entry(swp_entry_t entry)
+{
+	return false;
+}
+
 #endif /* CONFIG_SWAP */
 
 #endif /* _MM_VSWAP_H */
diff --git a/mm/zswap.c b/mm/zswap.c
index 4732d2938f4a..aab8ec782d03 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -40,6 +40,7 @@
 #include <linux/zsmalloc.h>
 
 #include "swap.h"
+#include "vswap.h"
 #include "internal.h"
 
 /*********************************
@@ -269,6 +270,25 @@ static inline struct xarray *swap_zswap_tree(swp_entry_t swp)
 	return zswap_tree(swp_type(swp), swp_offset(swp));
 }
 
+static struct zswap_entry *zswap_entry_load(swp_entry_t swp)
+{
+	if (is_vswap_entry(swp))
+		return vswap_zswap_load(swp);
+	return xa_load(swap_zswap_tree(swp), swp_offset(swp));
+}
+
+static struct zswap_entry *zswap_entry_store(swp_entry_t swp,
+					     struct zswap_entry *entry)
+{
+	if (is_vswap_entry(swp)) {
+		vswap_zswap_store(swp, entry);
+		return NULL;
+	}
+
+	return xa_store(swap_zswap_tree(swp), swp_offset(swp), entry,
+			GFP_KERNEL);
+}
+
 #define zswap_pool_debug(msg, p)			\
 	pr_debug("%s pool %s\n", msg, (p)->tfm_name)
 
@@ -783,7 +803,7 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
  * Carries out the common pattern of freeing an entry's zsmalloc allocation,
  * freeing the entry itself, and decrementing the number of stored pages.
  */
-static void zswap_entry_free(struct zswap_entry *entry)
+void zswap_entry_free(struct zswap_entry *entry)
 {
 	struct zswap_pool *pool = zswap_entry_pool(entry);
 
@@ -1322,6 +1342,9 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
 	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
 		return 0;
 
+	if (vswap_is_enabled())
+		return 0;
+
 	/*
 	 * The shrinker resumes swap writeback, which will enter block
 	 * and may enter fs. XXX: Harmonize with vmscan.c __GFP_FS
@@ -1404,6 +1427,8 @@ static struct shrinker *zswap_alloc_shrinker(void)
  * Return: 0 if at least one entry was written back, -EAGAIN if entries
  * were scanned but none could be written back, or -ENOENT if @memcg has
  * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
+ *
+ * Also returns -ENOENT when vswap is enabled.
  */
 static int shrink_memcg(struct mem_cgroup *memcg)
 {
@@ -1414,6 +1439,9 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	if (!mem_cgroup_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
+	if (vswap_is_enabled())
+		return -ENOENT;
+
 	/*
 	 * Skip zombies because their LRUs are reparented and we would be
 	 * reclaiming from the parent instead of the dead memcg.
@@ -1446,6 +1474,13 @@ static void shrink_worker(struct work_struct *w)
 	int ret, failures = 0, attempts = 0;
 	unsigned long thr;
 
+	/*
+	 * When vswap is enabled, zswap entries are almost all vswap backed,
+	 * with no slot to write back to.
+	 */
+	if (vswap_is_enabled())
+		return;
+
 	/* Reclaim down to the accept threshold */
 	thr = zswap_accept_thr_pages();
 
@@ -1549,15 +1584,13 @@ static bool zswap_store_page(struct folio *folio, long index,
 		goto compress_failed;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
+	 * Set pool_idx before the store below publishes the entry, or a
 	 * concurrent reader could resolve a stale pool_idx left by slab reuse
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
 
-	old = xa_store(swap_zswap_tree(page_swpentry),
-		       swp_offset(page_swpentry),
-		       entry, GFP_KERNEL);
+	old = zswap_entry_store(page_swpentry, entry);
 	if (xa_is_err(old)) {
 		int err = xa_err(old);
 
@@ -1623,7 +1656,7 @@ bool zswap_store(struct folio *folio)
 	struct mem_cgroup *memcg = NULL;
 	struct zswap_pool *pool;
 	bool ret = false;
-	long index;
+	long index = 0;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1676,14 +1709,21 @@ bool zswap_store(struct folio *folio)
 	if (!ret && zswap_pool_reached_full)
 		queue_work(shrink_wq, &zswap_shrink_work);
 check_old:
+	if (ret)
+		return ret;
+
 	/*
 	 * If the zswap store fails or zswap is disabled, we must invalidate
 	 * the possibly stale entries which were previously stored at the
 	 * offsets corresponding to each page of the folio. Otherwise,
 	 * writeback could overwrite the new data in the swapfile.
 	 */
-	if (!ret)
+	if (is_vswap_entry(swp)) {
+		if (index > 0)
+			folio_release_vswap_backing(folio);
+	} else {
 		zswap_invalidate(swp_type(swp), swp_offset(swp), nr_pages);
+	}
 
 	return ret;
 }
@@ -1700,8 +1740,18 @@ bool zswap_store(struct folio *folio)
 bool zswap_is_present(swp_entry_t entry, unsigned int nr)
 {
 	pgoff_t offset = swp_offset(entry);
-	struct xarray *tree = swap_zswap_tree(entry);
+	struct xarray *tree;
 	unsigned long index = offset;
+	unsigned int i;
+
+	/* Virtual entries have no native zswap tree. */
+	if (is_vswap_entry(entry)) {
+		for (i = 0; i < nr; i++)
+			if (vswap_zswap_load(swp_entry(swp_type(entry), offset + i)))
+				return true;
+		return false;
+	}
+	tree = swap_zswap_tree(entry);
 
 	if (zswap_never_enabled() || xa_empty(tree))
 		return false;
@@ -1737,8 +1787,7 @@ bool zswap_is_present(swp_entry_t entry, unsigned int nr)
 int zswap_load(struct folio *folio)
 {
 	swp_entry_t swp = folio->swap;
-	pgoff_t offset = swp_offset(swp);
-	struct xarray *tree = swap_zswap_tree(swp);
+	struct swap_info_struct *si = __swap_entry_to_info(swp);
 	struct zswap_entry *entry;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
@@ -1762,7 +1811,7 @@ int zswap_load(struct folio *folio)
 		return -ENOENT;
 	}
 
-	entry = xa_load(tree, offset);
+	entry = zswap_entry_load(swp);
 	if (!entry)
 		return -ENOENT;
 
@@ -1785,8 +1834,13 @@ int zswap_load(struct folio *folio)
 	 * compression work.
 	 */
 	folio_mark_dirty(folio);
-	xa_erase(tree, offset);
-	zswap_entry_free(entry);
+
+	if (swap_is_vswap(si)) {
+		folio_release_vswap_backing(folio);
+	} else {
+		xa_erase(swap_zswap_tree(swp), swp_offset(swp));
+		zswap_entry_free(entry);
+	}
 
 	folio_unlock(folio);
 	return 0;
@@ -1928,6 +1982,7 @@ static int zswap_setup(void)
 	struct zswap_pool *pool;
 	int ret;
 
+	BUILD_BUG_ON(__alignof__(struct zswap_entry) <= VTABLE_TAG_MASK);
 	zswap_entry_cache = KMEM_CACHE(zswap_entry, 0);
 	if (!zswap_entry_cache) {
 		pr_err("entry cache creation failed\n");
-- 
2.53.1-Meta


