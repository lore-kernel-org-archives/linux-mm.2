Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFF6E606A68C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oTKK58j
Received: by kanga.kvack.org (Postfix)
	id AA9936B05C3; Thu,  3 Dec 2026 17:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A82756B05C4; Thu,  3 Dec 2026 17:00:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9700E6B05C5; Thu,  3 Dec 2026 17:00:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D9C46B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C32C48017C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:51 +0000 (UTC)
X-FDA: 85504042302.08.30BA79D
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf08.hostedemail.com (Postfix) with ESMTP id AB1E016001C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:49 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0oTKK58j;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.180 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335249;
	b=2/gZwaHb2DZZOA19CZ0mO8W/HDo9jpbhH+nhQnKE0cFkO5E4T9U5BKG7JC/KaUr53zaBT1
	OlhkhCCt/tNUl2dyGXFgM6oUyUakLiajf42wcIReFvzoNY8MevN4kQYmY5QBZHU6gCOH0n
	5BYbQfqRQ0EKmZobmRMuze9oldQ2Nlc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r4ETQ5pexZdtZlN6HAodNeoeGv23w2ZSNEfon9OOXUM=;
	b=a/1iod1P7o0sHat5aCGOn6mqxex+2mByJUpttMo0Q3w6du8KjbjizWlEw9FLu3GKU7pCCx
	kYs2tcH5E6aoIJJSm8xzJnkZ+I2o8Ed2jmmS7c4uNKv0sBeSNaVg3rW/rRpX/k1VJvzKBQ
	BjNQ+A5TUxbQTA1SVIZV/1f/v3TdMno=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0oTKK58j;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.180 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e04eda5aso2068867b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335249; x=1796940049; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4ETQ5pexZdtZlN6HAodNeoeGv23w2ZSNEfon9OOXUM=;
        b=0oTKK58jhfaNtfrH5GmcYuY0SwtYQaMSGfsEDHzDsgLCCrVr9WDH47y240e4qh2Ha8
         eMmoFqAUhRphJsbWBjHw4ptmnKRzJYZNmPWEA1q2Cicb5iT3YfDMZc2IOSErg4MZEDKn
         TY7awO2NQAL3wKn2shDE6B4C6rAT+VSoAzkS74nNeN26quCZ03ZtGX5fNV/3jwWQD8v/
         QyzBlimM7qXow4gV9eC97fx0INCN3kNq6/HhmENQcJzYEHOZahaDeGBSsyW8GdjG4dZl
         KtIZyxErJq7pmEjrjRgCIUTb3tnf6K5aP0BW+SoURJevbPr7vIBhXdGrWhiwsKBAX0iK
         fQmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335249; x=1796940049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r4ETQ5pexZdtZlN6HAodNeoeGv23w2ZSNEfon9OOXUM=;
        b=esiIirzQ3SpFQx9JJ4tQOMGoF5jqe8O+xMbJkk32naKf8bCIJMqaSWazOVivqkC5sQ
         udWh/FewDuw3i3emXSHGV0LOLROEUuNE+Y7fiO7rBwI0fK6DsxH0HyA108uIyt7N92tX
         yugeYMFEoL1zvyjmb4r/uVo57h0xs3nnKb+5TAdAQlFk/zPY8YD7mtojWjgj4b9eDPAY
         /E3Urz0o+dL2W9RjwJx+N4mHoGJ9RLUrcL/JcVjO/OKhcMuQyaYYPKsp/dg296gCkrmc
         oFcRylGB2Pr/hizMvjCTTxhrnGY+vBkvEbGLQ3ITJ0bqgNoahgmlnXNVdnvE06ogCWUs
         +V/Q==
X-Gm-Message-State: APuU4Z+l838uT9Cs2AGalcEd//w6g67zssG/AQA1QAbp5ohQ2nKs6BlM
	zOcMJwH40XTMyq+nw3B9tyqB2qYRmluWNcdhUv4bkRTaM0KjVUqXCyhT9lDG/z/4
X-Gm-Gg: AZFdTZex3ortqrRBgjoG/QXVnN0bptnUlILmJiqHWd8hzsrVTLImnSpMHPTKcm1L3Mu
	8sTKQKnd+lyLV3JaJs72nFDi3y7xNK+W4WxuZ5FQmCy2cPBaKeQA5Ymuj0Y5TjFUVv7qnZp2o9e
	MsfUJzU+QP5ZQZwD/2hVTyRqlzHTPoabab17gDGu9O7pHa5jtxFBcoc9pGJwS+220oJDBfHGuEY
	KRlK1QF6eJ14yivyvvBK84N3XzQnxuGTTjrCTcnudnz9KEX10T1E+GAwcllS7yjzWzJH04dSUfS
	lfv5vMbd13evCgR4nFNcGcoXSCPu4UNhCNFQy/mS4d4Zig9gaBUUtl3S22otPPMKdoFkpOAZ2eB
	K8xVZnQyaCJg0SA4BKpgYiC182D0Eav0v5sxdcygaogLjeX070kGnbURcLyrYoVp9GyAinlji1O
	MuaageczKASbnudmQlA7ycnt6hXVvu8Tn27u/Mf6FMNwlmhGCO2ROrQ/AFw5StLV8wH5AqwftNr
	I2+X3WRfS+POpea9LrtQxpB+h0jya5rJdg61ZEZsMqrdmqwY1KKoaKNv/HtmH83YXzqc9i16WFY
	sft6UULPMz68pikGY/M2k/nbbNnIj/o0bFd+9DfT8vxtKE3xzxVeD0CO//SZ2iuxhsTtCQGTJl0
	wh1kWZZDXQ4TVWabgDAjwBIG3XkSiFPZIqm5h7g==
X-Received: by 2002:a05:690c:e21:b0:8b1:60a1:cd3b with SMTP id 00721157ae682-8b660d4c8dbmr1753167b3.24.1796335248603;
        Thu, 03 Dec 2026 14:00:48 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4e::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fef77sm1162807b3.6.2026.12.03.14.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:47 -0800 (PST)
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
Subject: [PATCH v7 19/20] mm/swap: reclaim physical backing through reverse mappings
Date: Thu,  3 Dec 2026 14:00:09 -0800
Message-ID: <20261203220010.1302207-20-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: AB1E016001C
X-Rspamd-Server: rspam11
X-Stat-Signature: 1my7xh8c5p1xsspjnp5bn7p1djp3u6ps
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335249-736812
X-HE-Meta: U2FsdGVkX19MUAs8Qftph1vuGGfDYeR5FMAp8BzoM/67LiT71VbKjbITiXO0mGUiYolQkbyh1NYd7hyB1T66aVZcjBgLRZJp3rVJJlmFl/MFZR8T8n8P5l2TNy5m/Ha8JBY6g2KIzsoLtjSji/7hTbqnpjzl/UsYwHKRrAFBEggFKhU/TFa0SaAHAv2MnPpeomtQjX6gAzGzE1+KRkjdJP9yM52jvrnschvckFY/YNnuVVCsIotwTsoDii+9HSDH9HVooShCPC5ypvTGgPpYJHwdKB4xLFK/3T4OUkxGxrYG4Irny8nb/4ucmZihNvHUUNpGkZTsikT8r1Pz0dyGZfVj+tAIszy554ZIy4K3pjaL72b54L7URa8DZ0ZVQXYEo3SrcqNs4DkN6zenfnyHKhDCxcp2IYXwRbgFdI8TMxbXplLIhJrTI4QCuwkorkYc+4r5DQRQYKPBvMGso+tMlwQheAvo/48A74cf7DQt6aUO7bn8uydZ1cIbYr5o83AF8GfRfkFDI97JJE/wefZlpIV9d8lTsw4RTq4llg/3XNjBwi6OCavpqnQ/uMIfLXP+71Rbs2WDSghwpFz3PRB9BGrHxGAyYNTAlvseED3Sry5T9ujmOjyZHh86Vt8Eq46QTS0poQwrY0V0linbhP0DvrGvnsWVAr0HuNyQxX8aOjgZviSFwVxLSWtN+c0Tbz2a3UvahE1CKHz7nFxTI7LHpvMHdqB9+y8U7i0YhKNbS+uXUb/1oKHnYen3nuz3w+yx07v3SCbXPco1V0bk70ehEiHM3ju6Xp2Qe2Xm/31r8SGZNJMUmpDfWHZX5siJNCOD8FN8pZkdvNRFfnjCYPZ1lLeeV/L98Z5WqZbAEBXpqHn8eUuoUHCoXG+y7dWGkALAjVShqT//V7m/mFYdlxyZPLKDg3OKUn5kLkpQf4BgBZryKAGzjPTjXxGRJVJJh5tQ1UySHItVrsxlzXw2h9V
 wXGOc90f
 k2Q/zitSccsXgrRLuG/B/BcE8KUff47f0mCZ9vuqTG3S9LUv00hTRDQI1RJUdHb+w+bHd3LKnERbr8tUnmA6hLSf1aSVwZZUFLFZFBhXOXCGWbt+VE7Dzc0KjgTO7ZttIqAwmtmuLmoMdkuAvb/9kzCHRYjRVxsbgexTIKyx779U7emkvpEvw5TSi5zAe4C5ou3UChckaTpzCVuJ11FmHuHsY/oCIpCAys0xhPfiuNSxvNUYCKz1/7K0T/TMWPgby7Hyl1SNtfkfZskPXrZraXy+yQYBaQyebDDCko4bqtl34Gl+EVrEoaEtTnFUvMGxP+LEtkyq7q5sCNV1hLCbfKxO7eC6N5b9+2xPwAoDpuyQrKr+oKR7nDrdy5//uTx7WNYincv6uC/UnMW7Nyv2+fQ4mB4xjDPR7buk41f/K9Srq9dYsj3rl29rFWM+HjmSmpzixhyRBQhfAYvefWUQqiCa4spkADEByDe2Pl5WHPpAJu8W2MGIF7EBYPtPoij4MHQJAIMxeGJCvJcNav4nFR5SG6RxOMNGyPGzcBB415qhvbV1VohvOckEVLwvBPlBuVSgbIt7jEHE5TWtDhYG9/KdAP5L4wqfFznNiYUgqc0R78Q+lX1shkfKOFsJ+sGh5vbwr18JkGZtB1V7LKgqRCoLRO88DBPv+FU7BmiQ7rkWgXHLIwHEFIIwE3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The physical allocator can reuse slots backing a cache-only
virtual entry. Recognize those slots from the reverse mapping
in both the full-cluster and range scans.

The last remaining caller of __try_to_reclaim_swap() drops a
virtual swap count. It already asks for unmapped folios or
physical backing held by a cgroup under swap pressure. Keep
that test directly and remove the flags.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swap_table.h |  5 ++++
 mm/swapfile.c   | 64 ++++++++++++-------------------------------------
 2 files changed, 20 insertions(+), 49 deletions(-)

diff --git a/mm/swap_table.h b/mm/swap_table.h
index 4f4f3100e5f9..f723ce4f2fca 100644
--- a/mm/swap_table.h
+++ b/mm/swap_table.h
@@ -431,6 +431,11 @@ static inline bool swp_tb_is_vswap(unsigned long swp_tb)
 	return (swp_tb & SWP_TB_VSWAP_MARK_MASK) == SWP_TB_VSWAP_MARK;
 }
 
+static inline bool swp_tb_is_vswap_cache_only(unsigned long swp_tb)
+{
+	return swp_tb_is_vswap(swp_tb) && (swp_tb & SWP_RMAP_CACHE_ONLY);
+}
+
 #ifdef CONFIG_SWAP
 static inline unsigned long swp_entry_to_swp_tb_vswap(swp_entry_t entry)
 {
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d71fccce5ae3..3f6c56c51c2c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -188,16 +188,6 @@ static long swap_usage_in_pages(struct swap_info_struct *si)
 	return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MASK;
 }
 
-/* Reclaim the swap entry anyway if possible */
-#define TTRS_ANYWAY		0x1
-/*
- * Reclaim the swap entry if there are no more mappings of the
- * corresponding page
- */
-#define TTRS_UNMAPPED		0x2
-/* Reclaim the swap entry if swap is getting full */
-#define TTRS_FULL		0x4
-
 static bool swap_only_has_cache(struct swap_cluster_info *ci,
 				unsigned long offset, int nr_pages)
 {
@@ -221,7 +211,7 @@ static bool swap_only_has_cache(struct swap_cluster_info *ci,
  * folio was associated with the swap entry.
  */
 static int __try_to_reclaim_swap(struct swap_info_struct *si,
-				 unsigned long offset, unsigned long flags)
+				 unsigned long offset)
 {
 	const swp_entry_t entry = swp_entry(si->type, offset);
 	struct swap_cluster_info *ci;
@@ -257,10 +247,8 @@ static int __try_to_reclaim_swap(struct swap_info_struct *si,
 	}
 	offset = swp_offset(folio->swap);
 
-	need_reclaim = ((flags & TTRS_ANYWAY) ||
-			((flags & TTRS_UNMAPPED) && !folio_mapped(folio)) ||
-			((flags & TTRS_FULL) && mem_cgroup_swap_full(folio) &&
-			 folio_phys_swap_backed(folio)));
+	need_reclaim = !folio_mapped(folio) ||
+		(mem_cgroup_swap_full(folio) && folio_phys_swap_backed(folio));
 	if (!need_reclaim || !folio_swapcache_freeable(folio))
 		goto out_unlock;
 
@@ -1014,19 +1002,13 @@ static bool cluster_reclaim_range(struct swap_info_struct *si,
 	spin_unlock(&ci->lock);
 	do {
 		swp_tb = swap_table_get(ci, offset % SWAPFILE_CLUSTER);
-		if (swp_tb_is_vswap(swp_tb) &&
-		    (swp_tb & SWP_RMAP_CACHE_ONLY)) {
-			vswap_entry = swp_tb_vswap_to_swp_entry(swp_tb);
-			if (try_to_reclaim_vswap_backing(si, offset,
-							 vswap_entry) < 0)
-				break;
+		if (swp_tb_is_null(swp_tb))
 			continue;
-		}
-		if (swp_tb_get_count(swp_tb))
+		if (!swp_tb_is_vswap_cache_only(swp_tb))
+			break;
+		vswap_entry = swp_tb_vswap_to_swp_entry(swp_tb);
+		if (try_to_reclaim_vswap_backing(si, offset, vswap_entry) < 0)
 			break;
-		if (swp_tb_is_folio(swp_tb))
-			if (__try_to_reclaim_swap(si, offset, TTRS_ANYWAY) < 0)
-				break;
 	} while (++offset < end);
 	spin_lock(&ci->lock);
 
@@ -1057,8 +1039,7 @@ static bool cluster_reclaim_range(struct swap_info_struct *si,
 	return true;
 }
 
-static bool cluster_scan_range(struct swap_info_struct *si,
-			       struct swap_cluster_info *ci,
+static bool cluster_scan_range(struct swap_cluster_info *ci,
 			       unsigned long offset, unsigned int nr_pages,
 			       bool *need_reclaim)
 {
@@ -1070,16 +1051,12 @@ static bool cluster_scan_range(struct swap_info_struct *si,
 		swp_tb = __swap_table_get(ci, ci_off);
 		if (swp_tb_is_null(swp_tb))
 			continue;
-		if ((swp_tb_is_folio(swp_tb) && !__swp_tb_get_count(swp_tb)) ||
-		    (swp_tb_is_vswap(swp_tb) && (swp_tb & SWP_RMAP_CACHE_ONLY))) {
-			/* vswap slots are abundant; never reclaim to reuse one */
-			if (swap_is_vswap(si) || !vm_swap_full())
-				return false;
+		if (swp_tb_is_vswap_cache_only(swp_tb) && vm_swap_full()) {
 			*need_reclaim = true;
 			continue;
 		}
 		/* Slot with zero count can only be NULL or folio */
-		VM_WARN_ON(!swp_tb_get_count(swp_tb));
+		VM_WARN_ON(swp_tb_is_shadow(swp_tb) && !__swp_tb_get_count(swp_tb));
 		return false;
 	} while (++ci_off < ci_end);
 
@@ -1194,7 +1171,7 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 
 	for (end -= nr_pages; offset <= end; offset += nr_pages) {
 		need_reclaim = false;
-		if (!cluster_scan_range(si, ci, offset, nr_pages, &need_reclaim))
+		if (!cluster_scan_range(ci, offset, nr_pages, &need_reclaim))
 			continue;
 		if (need_reclaim) {
 			ret = cluster_reclaim_range(si, ci, offset, order, &usable);
@@ -1318,17 +1295,7 @@ static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
 
 		while (offset < end) {
 			swp_tb = swap_table_get(ci, offset % SWAPFILE_CLUSTER);
-			if (swp_tb_is_folio(swp_tb) && !__swp_tb_get_count(swp_tb)) {
-				spin_unlock(&ci->lock);
-				nr_reclaim = __try_to_reclaim_swap(si, offset,
-								   TTRS_ANYWAY);
-				spin_lock(&ci->lock);
-				if (nr_reclaim) {
-					offset += abs(nr_reclaim);
-					continue;
-				}
-			} else if (swp_tb_is_vswap(swp_tb) &&
-				   (swp_tb & SWP_RMAP_CACHE_ONLY)) {
+			if (swp_tb_is_vswap_cache_only(swp_tb)) {
 				vswap_entry = swp_tb_vswap_to_swp_entry(swp_tb);
 				spin_unlock(&ci->lock);
 				nr_reclaim = try_to_reclaim_vswap_backing(si, offset,
@@ -1923,8 +1890,7 @@ static void swap_put_entries_cluster(struct swap_info_struct *si,
 		return;
 
 	do {
-		nr_reclaimed = __try_to_reclaim_swap(si, offset,
-						     TTRS_UNMAPPED | TTRS_FULL);
+		nr_reclaimed = __try_to_reclaim_swap(si, offset);
 		offset++;
 		if (nr_reclaimed)
 			offset = round_up(offset, abs(nr_reclaimed));
@@ -2795,7 +2761,7 @@ static bool folio_swapcache_freeable(struct folio *folio)
 	/*
 	 * Once hibernation has begun to create its image of memory,
 	 * there's a danger that one of the calls to folio_free_swap()
-	 * - most probably a call from __try_to_reclaim_swap() while
+	 * - most probably a call from try_to_reclaim_vswap_backing() while
 	 * hibernation is allocating its own swap pages for the image,
 	 * but conceivably even a call from memory reclaim - will free
 	 * the swap from a folio which has already been recorded in the
-- 
2.53.1-Meta


