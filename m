Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1699D606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xj4Whg+f
Received: by kanga.kvack.org (Postfix)
	id 2057A6B05D1; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B5DF6B05D2; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D0026B05D3; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E160A6B05D1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:07:15 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C579D1401AF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:07:12 +0000 (UTC)
X-FDA: 85504058304.09.512EF76
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf12.hostedemail.com (Postfix) with ESMTP id EDE304000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:07:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xj4Whg+f;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335631;
	b=LM417szSuXfy1d8GRAME6N0+SvPdmThS2xgZcNcot2K5FmMWeNyXXwROXsYMgwG4LZI/wk
	7BZS5LZA20KoIzUecPkJJdGj/BZOWGbkq+G+prCgrResQUAvZDsy5AWoOsvnkDZNYmKrtn
	6CzOHHx3uUZHc+24RP9DEPSxgORNzzQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335631;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
	b=tYeoz0jydN9RkyFYtPsqtrEqOoDiM4ffYuy12Leo30OzgznyVosZPHZDBU72GZcvaED0ss
	u4Exnvo/CDmqqHKlA9samyxYe0e9ov6EUVQBdZgmXu0LIv2qXnNUFc2v7otzXyz6DV6TI8
	dNeTb6G8hDU8wtuAiBcQ+cvHW6RZMrY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xj4Whg+f;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644b28706so3442671cf.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335630; x=1796940430; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
        b=xj4Whg+f1UChG3dNLgn9t9M4BMF6qTKQB5hXItIuNcNbjWrPp/4eP1b4PIFbUViJG1
         MUabPzdYM8fULdMdiRxveRXSUKZhhgetC3v4tVLdrYi4aP9s5wBRL9vVhXbSqRbQEoJF
         Z8o2YB94XycTNSRlmwcm8ahJ3S6qldscCXcC+RBts0P3Kq1Ts3FHE5JQgplrea3CgBgJ
         kjShrDejmNX6KF5Ch1UERAfOuNhT3MkxsKLx1rHqM44DEqn2kkkZh9skIIHRNLYGgAA5
         vuc198K177NC6swNXtDSh0WWzus9lhujsVovi+2943oxzKe1YFoLDJ0CBTQtCkaHLFkt
         k8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335630; x=1796940430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
        b=wBwY7teEsvvAQiSjrWYJPpqWSNzXkCC+WfFfl8Sw9DHftq7PnYNEheG5gL93Pie3K0
         wCfzXEep6Lj+wv838J07KoFOcsxtk31OokLKeSKbUfs2q4fYaeyM7pDtYW/NZm2JPEYj
         ZK+93ElHy7iFoyWZD4c0qnXADAdmrXoZQ/gjufvtfiYg7rFwAf9qeBvQVlixfqy0c4aj
         qFcxHDwskZF1idOq6X7KC62B2KH9C47Njai63tg28ZO+0L4r9KiK46lGcYbCMTd+eRv5
         O7/4abIdtbm0Djq6kRKYFL2Em6dFZNWy5Ouwn0dshfoEOemKeWcxvtr2tdmbz0C/0qVg
         n/bQ==
X-Gm-Message-State: APuU4Z/U7Gr5Zviyj1NaaBT0rQz+PTnzDfOSYW117Ci9CovJK8LX82so
	hZE1rBZlbydGzZ5yUKGWKmBTSiVmjmpqDpXaWJdWTNEE7bIQG6+NzAOJVX7knohX
X-Gm-Gg: AZFdTZeuFOV5fi2gFUwLzSIQkdEBiDExQp6GG4ZoIU3xskOC+FNraomIwQv+ZMF0eP7
	R4+jCJnv+D1+r8WgO7LPepdAWDyWWg30bkPVOlq11NCJ8Zk0MKPJxN2j/6EnwmuXYWevXNvF/4l
	DJ3Fv+CBIqYeg0/xdRLlfYGDPwF/21BjeG4WUcTKMxrX6PC/3CWXMK7y3YSVMWaM8M6y4PYY/FP
	WHXNXh+lhT/EpAR8ZJtraiCgTBCfy5DLKBAcYuUji4tHiG8AhMYNbFFBPYW4GNR5xEv40vmX7dA
	2PHB6V8/kp0y2RKvghy4XBwSEFCSLIuHacr4XdmTbFuK8HGTjH3J62L3Bru6ZHoLzN2PWLyJ3PJ
	k7DnC973h6vrP9C9VIMc4dTv+Hu7kyrB5y7SxoqRgAWd/y/b/QjxnmjcvIvxHCnbj8xe2gflS5x
	InH7FkPZWBSsoTsRULRSROxOuTSmBcwgaOgG1rTBzM/ch7N7eczGdMmKe9wNLJ12zm+VZOLRVbN
	5q9AYv407oA0xuQoCRV6Zss7mXPLADvxIwtLwLpdjkwYcxTGa5P3rl9EZIDra32O2RaNgRh9SMA
	uMxJ7MOk1K8opf4nRYI39mHVocAQEhMhfbObVR+N/U66RMfZcGzJ4lgMsL20k6o1F5/CQbN4vFn
	NVWjq14q18D8IbFtS1wzjwD4v7w9x2D11BRVvjg==
X-Received: by 2002:a05:690e:1189:b0:67d:c0d2:d1b1 with SMTP id 956f58d0204a3-67f724297f4mr57983d50.23.1796335235216;
        Thu, 03 Dec 2026 14:00:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4a::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df8d33sm974037b3.39.2026.12.03.14.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:34 -0800 (PST)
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
Subject: [PATCH v7 12/20] mm, swap: add debugfs counters for vswap
Date: Thu,  3 Dec 2026 14:00:02 -0800
Message-ID: <20261203220010.1302207-13-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7gz9aq9rii5g37fgawc9nxwys7egkpu7
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EDE304000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796335630-875775
X-HE-Meta: U2FsdGVkX1+rD7+GJ3CGLiFJTfRTnN0vsWD9nZphfbegdtE/OooVzEcAMnqpwGmeM71QWG4CdEj1QLyEL+DemvDLi8FXWvbeYAOaVFNTNq74O/qUxYLvvxznkhkTED+L7izSqm6/kAYSM7nxdRAsk61blLjNtE0chJWDBK/mWZAJkKJN7X6B2PVXRvo1aTkU8rDv/iGRLVFwU6s26oWv7+HUr2zvgDt4h8/m9YyfWW5x6903FeXXv0versVEx41KK7eLfyrPCKPVrj1Fr3WjR4V0eIEwA2/QXvjxGhRPskAIzEOPqQDWWVyP8TP0czBWClVvmwlK1JHpQdoppIq9Q3BHHGwwmy8E11+6ZjAaUJuC/vQhVrS/HfLYDxXMWI1J0krrBIHYFoLuaTirIDcx+TT1OPu0BjrKe2XCuS31ZFpWb/IB0zlevHN0n5GXI9xg79QpUtId6asnKvsk9MyQFrZ8l1neffvHpIVA3VfBHLsf+xHAMI4eeH9LV9e3yBTwCuOsnJ/qJNpzCeE91JBp7+9MXAevAvZ9/2ANDBnboqiG4rOi+YI4xxrpmwV1Dywbcgu23C3u/+aMUCxxqHbtq2KFEK3dGfUj5DhlAh51OYFOgOYtDjFeM7HQOtx7OtaYp6cvsKf39FG2pHfyvfEp7JMuRa9WamxMWjO726wSEJkCSE1lzBNFvWSHxJmHt5Dk5OwoZanzwcAIrgoqjS7jWL9CGdlf71Dd9jj64MrEdQ+4VaUPOforrFjwEqLEEX9n8JWpiEyJ7z7mdmQ6yPDp74hF4metZejT2li0hOPd0LxLRw2gYOIOQV5aYUQqRAFLGmgTZ8nNWTylagaZqL9SQyql2iGP7JpgJhdhlG6R1M32T6Svp+t9nUeraTUF3Td6XvtHOdtrA2pD+CQt4tE1E0a8vGB22sEz0zACg/DWc19sx4xl+hGJGY3/Ji+B5TglIrqvk5Q/Ul0RaVHdRdq
 //eSAqYK
 rcB0TjH4vW6mC8J0QI1HXzEojF6TGHHawg2myx91ofED4yccdFH7Ic0sNOf3IBQwxL5AzrJrWgMUWpyiy/uNevG36cBNc0IRZ8s0ax1z377WyJ7sRnUnJLmzKa+uJbzseOIj9HA3fIFoChzMYnCpYBvAnuQ0I2eqiH0d7+U/QHbOQ88rOxxidbMD8dlrmyDKe8U3tcmSEQJVpq2jD/Uet6hlGMN6lOPN8334bZ1XbJAhYnfTow2DgRKukBd5LgjLMEhRvMi9jKbUexs859/aATq8Go4vh0JvGp9XPcTuE9wDpiXsl0aQEsLv4JbpveXfcw8OrBL0BHfT0ttfh+e8ATvyf5tjlTwQ98OsDG6c2cwJUuLZX//p41f1ZmsEEqAU0MDZqYis0wCvng/mCNVlAnmXjMW34P9NSfYcf/NZZOJ9hrJZPKtBNShEYwYpcqNmJIEqWCFAo15NTzZ3YmEvPejlLjycgp/Y0uYISa3bYHNHEls9ghz3s/Mgli+0K4iIdWhVikYG/BsYXdhxIJSaz9Xp/thlVdv941F6fQjhk4okxTeobOBD8pRNCGyBgQ/lpZ/16NGLiOrcz4diijJ0J3M3wU5UBhdKLc1S5SOquqxh38oJm4i5ufRzvqLRzx33+ygzuTse65xQwi/PMbKhMGEog433Hv5BSOOsmOIIeUVzys+I7BcdWFlAj3vZsFHRkOajgGZbdhA5PKYH3JoSAaWoDsAGWYyQhHnKA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add /sys/kernel/debug/vswap/ with two counters:

* used: virtual swap slots (pages) currently allocated
* alloc_reject: cumulative pages whose vswap slot allocation failed

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index ab65b84a51c7..afc48d33cc40 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/debugfs.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/task.h>
@@ -145,6 +146,7 @@ static DEFINE_PER_CPU(struct percpu_vswap_cluster, percpu_vswap_cluster) = {
 	.lock = INIT_LOCAL_LOCK(),
 };
 
+static atomic_long_t vswap_alloc_reject = ATOMIC_LONG_INIT(0);
 static void vswap_mark_cache_only(struct swap_cluster_info *ci,
 				  unsigned int ci_off);
 static void vswap_clear_cache_only(struct swap_cluster_info *ci,
@@ -2072,6 +2074,7 @@ static bool vswap_alloc(struct folio *folio)
 
 	this_cpu_write(percpu_vswap_cluster.offset[order], SWAP_ENTRY_INVALID);
 	local_unlock(&percpu_vswap_cluster.lock);
+	atomic_long_add(folio_nr_pages(folio), &vswap_alloc_reject);
 	return false;
 }
 
@@ -4847,9 +4850,25 @@ early_param("vswap", early_vswap);
 /* vswap does no IO on its own. */
 static const struct swap_ops vswap_ops = { };
 
+static int vswap_used_get(void *data, u64 *val)
+{
+	*val = swap_usage_in_pages(vswap_si);
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(vswap_used_fops, vswap_used_get, NULL, "%llu\n");
+
+static int vswap_alloc_reject_get(void *data, u64 *val)
+{
+	*val = atomic_long_read(&vswap_alloc_reject);
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(vswap_alloc_reject_fops, vswap_alloc_reject_get, NULL,
+			 "%llu\n");
+
 static int __init vswap_init(void)
 {
 	struct swap_info_struct *si;
+	struct dentry *root;
 	unsigned long maxpages;
 	int err;
 
@@ -4893,6 +4912,12 @@ static int __init vswap_init(void)
 	mutex_unlock(&swapon_mutex);
 
 	vswap_si = si;
+
+	root = debugfs_create_dir("vswap", NULL);
+	debugfs_create_file("used", 0444, root, NULL, &vswap_used_fops);
+	debugfs_create_file("alloc_reject", 0444, root, NULL,
+			    &vswap_alloc_reject_fops);
+
 	pr_info("vswap: created virtual swap device (%lu pages)\n", maxpages);
 
 	/* Last: everything above must be visible before routing starts. */
-- 
2.53.1-Meta


