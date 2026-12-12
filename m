Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D3A9606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lK2dFDfr
Received: by kanga.kvack.org (Postfix)
	id 4380B6B05B2; Sat, 12 Dec 2026 06:06:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 410216B05B3; Sat, 12 Dec 2026 06:06:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B07D6B05B4; Sat, 12 Dec 2026 06:06:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 896B26B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:06:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EF934160C09
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:05 +0000 (UTC)
X-FDA: 85535051490.20.2F4C100
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1B1BA40007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lK2dFDfr;
	spf=pass (imf01.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797073564;
	b=uO/roHOHJMxWdl06Gch4vu0uFKAdv/Q2JnhjGF1RHnYZWqMaEP++aKzzdv/2qcKbK0BCuS
	nXAJmi6WX2nlh4s31STJ4xx768G9j1FaJbZzAcxNRR+HoKKqxURZvCS9k8y74ggOl0N+dm
	xYBT90bfv8mFzgBOgreWXp617Z3gj8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797073564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TioX6GHKHcUwAuq5keoxdeEsHTC7v7Jfkkfo28tu0wA=;
	b=YvipcOdAM7FKgQKnBc8iiUyfXmzWIGDfQNLVIpid1AGLEfG2M6hKduFdAkCmP8CSEb3tBd
	asz1R+/vwlnZLIxcAckSuIf1Mt3P3+LXjpqbcdoBnjP/Ry+nFtktFBBXvRiHZryuzQ9V/G
	Qz140Il0nqAHJ05b7o7cw5mhKFsbKMg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lK2dFDfr;
	spf=pass (imf01.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so10697285ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073563; x=1797678363; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TioX6GHKHcUwAuq5keoxdeEsHTC7v7Jfkkfo28tu0wA=;
        b=lK2dFDfrn4CB7czp+nvr8/5jLqVK+CY6C7AF41gDSicidO5YRs7sGbzmLveBxrJ/ch
         i2Cl/JLZToZ8cipVqrTXlMWh2ZnRzCcKJNZqv1fNpIhYsSsKBiz4XnekiYLjtVvj+K94
         CyY+kbRy1M27BwbUburMPv5lD+cDr5UF2H+7xnUjcGQzfnWYrQ2Pv77El3TTDesNRA/O
         1853xbci1Xvl9k0V8zjaBcIZvPGFoRPxpqycDVWoyQpSTZV+MaagO4AqrHR8Pys3vI6G
         H1Iq6yCLv1jGiEAcFhtyiAvvaKTY/J6TwubvCzONIfmqT3K50xoTaTMUOaXvEqePy2tI
         FXpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073563; x=1797678363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TioX6GHKHcUwAuq5keoxdeEsHTC7v7Jfkkfo28tu0wA=;
        b=sQz1J9HSHWvzsk0b4xJ4cVROkUpCEOwTSBIb9jKvzc31d7FgRevGLjjGsDyHORuWZ4
         SgvkHrNl3WOifIXZhf282530lrdR+BplxGOsNr8l8WedpiWRRi/XLv6No9VFDa/iwkO3
         JBWpBMd9U8hwzNq+q7q+YXb8bq1QWpfqOMNCHb9GYMjfaKvdALtiYYJaJlp6EQOpQscG
         V3+gFxsfMs+PDHgEQp+MRGIoalPvZ974wz3p8Ser7WA2sHxWfFMSJsrhrqWIbhs327CE
         iftaP+cV3zF2/PwvzTQt79heRu0wdmhYJ5e6WUJ/8CTVU7LdLsIEkHGzY8KLY9QQHIbs
         tGqw==
X-Forwarded-Encrypted: i=1; AL+hErGjkKDLZgvq40xWzQ6LN/jHNmqKivvs8RCvSEoSlLKjIKCHHL/3U4EYSMiNr/UNzwxZkk6fHFkShQ==@kvack.org
X-Gm-Message-State: AB4q+uG4yFaps6B1u53JA1SbopB2yAOYiC58hPgbVlBPVPixMmb5WlwT
	77atdSU5bFnzgOcC4piSWmT4HYEvc1FufyJ8CKNqns2KusMuL4/3n+k3
X-Gm-Gg: AZFdTZe9K+CxLJQAeKFZi+q5pss/tDayEaxu0ela9KIZfzJmb4hJwAhnREAAaJIKPhI
	jYC57a7z65cQ33yil/jnbPcVX+ejFsVdKJUdxp4qNZyMrIoG/AdsidW+EE5ZkD9wHVTY9xWNxP+
	/wXwVyiblZ1SZsAxiL8gGgb3ISGB5Wl8eCtmNKqGYamKuFPip69PRoGenyvPKkk1Xhnrf/jdbkl
	WBw5kTyv5UXE1+KJ4F+FPxkpSKlcDU6+ZSCVVhU9bjeGspKzkHcWySbaBfN9wivG/mDRxF4mxHE
	HxNiyHIlbQaLLpYK1Bk4ZQZpOK54LH5Ll2Y15x4dN/bDf1ViU912iRbp5iumr2+qohvIqKgxrMu
	NEnK2JQ7dMNVqwZMh4E9hI2zqPCDDfsITWX8FHE5UBloMX9zFaiwHZuzdPxLSJ3Eg9j1njn5Yiz
	ukT76aaZRn6dFPkpZ9HfNBmMgAnfsYZvLAD8ZNz9x2K8mmNdcfqPt062dcmvUFKxK4oDwTJz0be
	lNzQZLwZOwQslUUxd/iqd9q68xMhdc5Sjj7Auy5OR+y0M5JaSkLTsxwTX4Qm/7R5TWM/I0TIYyr
	A3r9jvGRNsJlJml79fodVFIkYsdNqj4EXe3oygMdWQeRJe0Yzc0P8w7g7ChrSQosv9Q=
X-Received: by 2002:a17:902:d48e:b0:2ef:e28e:8f15 with SMTP id d9443c01a7336-2f4a9780defmr5847855ad.53.1797073562549;
        Sat, 12 Dec 2026 03:06:02 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:01 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 1/4] mm: zsmalloc: support objects compressed based on multiple pages
Date: Sat, 12 Dec 2026 19:05:45 +0800
Message-ID: <20261212110548.2540976-2-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1B1BA40007
X-Rspamd-Server: rspam03
X-Stat-Signature: w9fg9eiuxm1e4dsfqpgi8956fqxihhpu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797073563-975197
X-HE-Meta: U2FsdGVkX19lpTYwMr+2p6a/3GNDMiruuLgLiRTmtmtBrCKos51pFjd/QKXHF/UyMqoc+nbV1DOWKMlhFfEUKBVy/R4kze30dKhx0HqOp+ntdb1V/gtKX4mTvR1i6ks9Pbar4pka/sERxizaLLl5TTcBShfeATW54dw9j+19/19UwR8eQxwYsUAEVQGtZDGDPlBghHKHmf5ajaI9p7W00h6nwbDr5iHIA6COcX//akKmtYegsCYy9k/YtbvjW8nPon2KDExUgoz/CkuS+0bcuhc4uGNxff6JFhFum2153IfemGi6M3mZJkDdSU8nBeMOzj/Y5UG1yuprAzHWofyaM5qQxfr7+GqUmDK0tqsgPh7qrWp/WFTsy1OiTBgEDueqXZrA+cxI/+wtqsqncNCdxQbMYv1zGeaq/JDzMCLXjgJgrs8NY32VvgruUU4PcIkzvdqMqEltKK2ex8FqdYB5wRMMicup1RuLAPDophlrRgqJv8I6mJHwoXGw5B4s2grg9Sy74wmdVRPMsYmIQCOsGOADKrFO3I1Qg4gya20SJ8oLg+jPEH2OIIqc0s/lr/U9cMrq7VzsEIWtKPUH7EQHr9Xavztwr8q8JDWMIdA2xmw57hWoXg+PTSzuyE7EKmzcv2KX0PWF7wCXeJ0LY0wdG+P1gQnSGzFJ6ck9p7xrQElOXPE4Eh+/+fccf5AiJQ2bj6ta/mYDI/AKRolo1vTfYKUa3O0DDoj1DxVQsq6lWp0GNXa5mKbiMjV2AWWL1T6Hhfr1XfYRrjrwB8KVrinTjYYHsTwOutKu7gID2fIW3LbTg0LEjDLMwLPlMvH05z8qhZKboxi0m0Ivvxb1qhRCNMxAI0X7b65d80bxbRHoi9S0SDdIsYyjyfP62pH5wou8W4sxEWkOhmZrlJK5eOPxnTP/ZrwBXs/P9P/Ad4NuxR5djql19890yBR4jSSGkQU5FIymhPHLNxxTuPp2+FS
 pzV7gqdu
 rXhdYmg+gb0j1VZmj1Ly0+X5kuo+n4sUjEyZEVzRTRaOR8nVt08js3ov8h7huwU+WLJT5iXItxSDshtu2hnC1IhmObr6xcpwNw5mrf1+ftXMq2JvKmbOCTh/wLJTZofot80Zhi1kbz+n42fzJfC41fRt+qEBaX7LQYIXo5C/ewbGIUaKdn3ngmUrb+q2Q+yhigNr7bg1uj81ndilYnHVkfK4YBWtc6qkXGmVMBhs3Pf5VDDAxJEzGlOwJ07PW/bgj4fNYsqz9PsobAgoECyPQQBEwstoyl3Utd0uuOq4W56gZb1+aLrc3Khgqn79yJG0wFHh/OD5jB7EinyEMIIjqVNiA7m0JTojBtxzKVEpsgicCmRYp50RBv6P/gD8eoFZ5jFdNrfviDtlfNh1yeY7pr+18CjAu3iXJfuseCeJBvIOmVI1DySBoamK52U28HC4RbY53zWThiSzY7aoZ2/ZpujObU2M7KETCVZOHrUPWeEPw4J7BBzXNq54cCvJyMfR9osl1q6LUN6NvM6GUouM/WCxwToiLVmleuCDoS/TjOMsvE6nnDCHUkzYQ2MJkJTfzMcSDrdZ7JFJVlP1nnvhueio/OYEx5/4OYpWqGt616kHfjqPsVplb9rM/et56hxoOhCGfR8F+k+LzKyHUT5apeL0mU0FYn8+60y4utvJv79XGx29Zvig5xjqxq7XTa7VULxd0I2RcSa1JzUMOyduhTjg5b9n/pWA/qCb1YN3EfHHtodkC/CHeO13Xbetm1bZDUUb8yhQ2KCplCNBuXSRmRPr8Qb5isKSRv41eaN3xjCvZlTg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tangquan Zheng <zhengtangquan@oppo.com>

This patch introduces support for zsmalloc to store compressed objects
based on multi-pages. Previously, a large folio with nr_pages subpages
would undergo compression one by one, each at the granularity of
PAGE_SIZE. However, by compressing them at a larger granularity, we
can conserve both memory and CPU resources.

We define the granularity with a configuration option called
ZSMALLOC_MULTI_PAGES_ORDER, set to a default value of 2, which matches
the minimum order of anonymous mTHP. As a result, a large folio with
8 subpages will now be split into 2 parts instead of 8.

The introduction of the multi-pages feature necessitates the creation
of new size classes to accommodate it.

Signed-off-by: Tangquan Zheng <zhengtangquan@oppo.com>
Co-developed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 Documentation/mm/zsmalloc.rst | 161 +++++++++++++--------
 drivers/block/zram/zram_drv.c |   3 +-
 include/linux/zsmalloc.h      |  10 +-
 mm/Kconfig                    |  50 ++++++-
 mm/zsmalloc.c                 | 263 ++++++++++++++++++++++++----------
 5 files changed, 339 insertions(+), 148 deletions(-)

diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
index 8132cd70a61f..04777430a5a1 100644
--- a/Documentation/mm/zsmalloc.rst
+++ b/Documentation/mm/zsmalloc.rst
@@ -3,24 +3,44 @@ zsmalloc
 ========
 
 This allocator is designed for use with zram. Thus, the allocator is
-supposed to work well under low memory conditions. In particular, it
-never attempts higher order page allocation which is very likely to
-fail under memory pressure. On the other hand, if we just use single
-(0-order) pages, it would suffer from very high fragmentation --
-any object of size PAGE_SIZE/2 or larger would occupy an entire page.
-This was one of the major issues with its predecessor (xvmalloc).
-
-To overcome these issues, zsmalloc allocates a bunch of 0-order pages
-and links them together using various 'struct page' fields. These linked
-pages act as a single higher-order page i.e. an object can span 0-order
-page boundaries. The code refers to these linked pages as a single entity
-called zspage.
-
-For simplicity, zsmalloc can only allocate objects of size up to PAGE_SIZE
-since this satisfies the requirements of all its current users (in the
-worst case, page is incompressible and is thus stored "as-is" i.e. in
-uncompressed form). For allocation requests larger than this size, failure
-is returned (see zs_store).
+supposed to work well under low memory conditions. In particular, for
+objects up to PAGE_SIZE it never attempts higher order page allocation
+(except for objects larger than PAGE_SIZE when CONFIG_ZSMALLOC_MULTI_PAGES
+is enabled, as described below), which is very likely to fail under memory
+pressure. On the other hand, if we just use single (0-order) pages, it
+would suffer from very high fragmentation -- any object of size
+PAGE_SIZE/2 or larger would occupy an entire page. This was one of the
+major issues with its predecessor (xvmalloc).
+
+To overcome these issues, for objects up to PAGE_SIZE, zsmalloc allocates
+a bunch of 0-order pages and links them together using various 'struct page'
+fields. These linked pages act as a single higher-order page i.e. an object
+can span 0-order page boundaries. The code refers to these linked pages as
+a single entity called zspage.
+
+By default, zsmalloc allocates objects of size up to PAGE_SIZE, since this
+satisfies the requirements of single-page compression (in the worst case,
+a page is incompressible and is thus stored "as-is", i.e. in uncompressed form).
+
+When CONFIG_ZSMALLOC_MULTI_PAGES is enabled, zsmalloc extends this limit up
+to ZS_MAX_ALLOC_SIZE (PAGE_SIZE << CONFIG_ZSMALLOC_MULTI_PAGES_ORDER).
+CONFIG_ZSMALLOC_MULTI_PAGES_ORDER is the configuration option that specifies
+the allocation order for multi-page objects, currently supported up to order 3
+(PAGE_ALLOC_COSTLY_ORDER). This allows callers such as zram to compress
+mTHP folios as a whole during swapout, rather than splitting them into
+individual PAGE_SIZE chunks and compressing them iteratively, improving both
+compression ratio and throughput. These multi-page zspages are allocated as
+higher-order compound pages, so the allocation can fail under memory
+pressure.  The current page migration implementation only handles order-0
+zspages; multi-page zspages are therefore not marked PageMovable and are
+allocated without __GFP_MOVABLE, which keeps them out of ZONE_MOVABLE and
+prevents core-MM page migration (memory compaction, CMA, memory hotremove)
+from moving them.  This does not affect zsmalloc's internal compaction:
+zs_compact() still migrates objects between multi-page zspages and frees
+empty ones.
+
+For allocation requests larger than ZS_MAX_ALLOC_SIZE, failure is returned
+(see zs_store).
 
 Additionally, zs_store() does not return a pointer; instead, it returns 0
 (or a negative error code) and stores the encoded location of the allocated
@@ -42,12 +62,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
 
  # cat /sys/kernel/debug/zsmalloc/zram0/classes
 
- class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+ class  size  order       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage objs_per_zspage freeable
     ...
     ...
-    30   512         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1       14
-    31   528         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4       44
-    32   544         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2       26
+    30   512      0         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1               8       14
+    31   528      0         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4              31       44
+    32   544      0         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2              15       26
     ...
     ...
 
@@ -56,6 +76,9 @@ class
 	index
 size
 	object size zspage stores
+order
+	page order of the underlying allocation for this class (0 for
+	base classes, or CONFIG_ZSMALLOC_MULTI_PAGES_ORDER for multi-page classes)
 10%
 	the number of zspages with usage ratio less than 10% (see below)
 20%
@@ -86,6 +109,8 @@ pages_used
 	the number of pages allocated for the class
 pages_per_zspage
 	the number of 0-order pages to make a zspage
+objs_per_zspage
+	the total number of objects that a single zspage of this class can hold
 freeable
 	the approximate number of pages class compaction can free
 
@@ -98,21 +123,27 @@ closer the inuse counter is to objs_per_zspage, the better.
 Internals
 =========
 
-zsmalloc has 255 size classes, each of which can hold a number of zspages.
-Each zspage can contain up to ZSMALLOC_CHAIN_SIZE physical (0-order) pages.
+zsmalloc groups objects into size classes. For single-page allocations, there
+are up to 255 base size classes (on 4KB page systems), where each zspage
+contains up to ZSMALLOC_CHAIN_SIZE physical (0-order) pages.
 The optimal zspage chain size for each size class is calculated during the
 creation of the zsmalloc pool (see calculate_zspage_chain_size()).
 
+When CONFIG_ZSMALLOC_MULTI_PAGES is enabled, an additional set of multi-page
+size classes is appended after the base classes to cover sizes up to
+ZS_MAX_ALLOC_SIZE. Each multi-page zspage consists of higher-order pages of
+order CONFIG_ZSMALLOC_MULTI_PAGES_ORDER.
+
 As an optimization, zsmalloc merges size classes that have similar
 characteristics in terms of the number of pages per zspage and the number
 of objects that each zspage can store.
 
 For instance, consider the following size classes:::
 
-  class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+  class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
   ...
-     94  1536        0    ....       0             0          0          0                3        0
-    100  1632        0    ....       0             0          0          0                2        0
+     94  1536      0         0   ....       0             0          0          0                3                8        0
+    100  1632      0         0   ....       0             0          0          0                2                5        0
   ...
 
 
@@ -149,11 +180,11 @@ reduces memory wastage.
 
 Let's take a closer look at the bottom of `/sys/kernel/debug/zsmalloc/zramX/classes`:::
 
-  class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+  class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
 
   ...
-    202  3264         0   ..         0             0          0          0                4        0
-    254  4096         0   ..         0             0          0          0                1        0
+    202  3264      0         0     ..       0             0          0          0                4                5        0
+    254  4096      0         0     ..       0             0          0          0                1                1        0
   ...
 
 Size class #202 stores objects of size 3264 bytes and has a maximum of 4 pages
@@ -161,51 +192,55 @@ per zspage. Any object larger than 3264 bytes is considered huge and belongs
 to size class #254, which stores each object in its own physical page (objects
 in huge classes do not share pages).
 
+Similarly, when CONFIG_ZSMALLOC_MULTI_PAGES is enabled, multi-page size classes
+have their own huge class watermark and huge class index, storing incompressible
+multi-page blocks across their respective higher-order pages.
+
 Increasing the size of the chain of zspages also results in a higher watermark
 for the huge size class and fewer huge classes overall. This allows for more
 efficient storage of large objects.
 
 For zspage chain size of 8, huge class watermark becomes 3632 bytes:::
 
-  class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+  class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
 
   ...
-    202  3264         0   ..         0             0          0          0                4        0
-    211  3408         0   ..         0             0          0          0                5        0
-    217  3504         0   ..         0             0          0          0                6        0
-    222  3584         0   ..         0             0          0          0                7        0
-    225  3632         0   ..         0             0          0          0                8        0
-    254  4096         0   ..         0             0          0          0                1        0
+    202  3264      0         0     ..       0             0          0          0                4                5        0
+    211  3408      0         0     ..       0             0          0          0                5                6        0
+    217  3504      0         0     ..       0             0          0          0                6                7        0
+    222  3584      0         0     ..       0             0          0          0                7                8        0
+    225  3632      0         0     ..       0             0          0          0                8                9        0
+    254  4096      0         0     ..       0             0          0          0                1                1        0
   ...
 
 For zspage chain size of 16, huge class watermark becomes 3840 bytes:::
 
-  class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+  class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
 
   ...
-    202  3264         0   ..         0             0          0          0                4        0
-    206  3328         0   ..         0             0          0          0               13        0
-    207  3344         0   ..         0             0          0          0                9        0
-    208  3360         0   ..         0             0          0          0               14        0
-    211  3408         0   ..         0             0          0          0                5        0
-    212  3424         0   ..         0             0          0          0               16        0
-    214  3456         0   ..         0             0          0          0               11        0
-    217  3504         0   ..         0             0          0          0                6        0
-    219  3536         0   ..         0             0          0          0               13        0
-    222  3584         0   ..         0             0          0          0                7        0
-    223  3600         0   ..         0             0          0          0               15        0
-    225  3632         0   ..         0             0          0          0                8        0
-    228  3680         0   ..         0             0          0          0                9        0
-    230  3712         0   ..         0             0          0          0               10        0
-    232  3744         0   ..         0             0          0          0               11        0
-    234  3776         0   ..         0             0          0          0               12        0
-    235  3792         0   ..         0             0          0          0               13        0
-    236  3808         0   ..         0             0          0          0               14        0
-    238  3840         0   ..         0             0          0          0               15        0
-    254  4096         0   ..         0             0          0          0                1        0
+    202  3264      0         0     ..       0             0          0          0                4                5        0
+    206  3328      0         0     ..       0             0          0          0               13               16        0
+    207  3344      0         0     ..       0             0          0          0                9               11        0
+    208  3360      0         0     ..       0             0          0          0               14               17        0
+    211  3408      0         0     ..       0             0          0          0                5                6        0
+    212  3424      0         0     ..       0             0          0          0               16               19        0
+    214  3456      0         0     ..       0             0          0          0               11               13        0
+    217  3504      0         0     ..       0             0          0          0                6                7        0
+    219  3536      0         0     ..       0             0          0          0               13               15        0
+    222  3584      0         0     ..       0             0          0          0                7                8        0
+    223  3600      0         0     ..       0             0          0          0               15               17        0
+    225  3632      0         0     ..       0             0          0          0                8                9        0
+    228  3680      0         0     ..       0             0          0          0                9               10        0
+    230  3712      0         0     ..       0             0          0          0               10               11        0
+    232  3744      0         0     ..       0             0          0          0               11               12        0
+    234  3776      0         0     ..       0             0          0          0               12               13        0
+    235  3792      0         0     ..       0             0          0          0               13               14        0
+    236  3808      0         0     ..       0             0          0          0               14               15        0
+    238  3840      0         0     ..       0             0          0          0               15               16        0
+    254  4096      0         0     ..       0             0          0          0                1                1        0
   ...
 
-Overall the combined zspage chain size effect on zsmalloc pool configuration:::
+Overall the combined zspage chain size effect on zsmalloc pool configuration (for base 0-order classes):::
 
   pages per zspage   number of size classes (clusters)   huge size class watermark
          4                        69                               3264
@@ -232,10 +267,10 @@ zram as a build artifacts storage (Linux kernel compilation).
 
   zsmalloc classes stats:::
 
-    class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+    class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
 
     ...
-    Total              13   ..        51        413836     412973     159955                         3
+    Total    13      -        ..      -      51        413836     412973     159955                -                -        3
 
   zram mm_stat:::
 
@@ -246,10 +281,10 @@ zram as a build artifacts storage (Linux kernel compilation).
 
   zsmalloc classes stats:::
 
-    class  size       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+    class  size  order       10%   ....    100% obj_allocated   obj_used pages_used pages_per_zspage  objs_per_zspage freeable
 
     ...
-    Total              18   ..        87        414852     412978     156666                         0
+    Total    18      -        ..      -      87        414852     412978     156666                -                -        0
 
   zram mm_stat:::
 
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..b733dd148f23 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2079,7 +2079,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	}
 
 	if (!huge_class_size)
-		huge_class_size = zs_huge_class_size(zram->mem_pool);
+		huge_class_size = zs_huge_class_size(zram->mem_pool,
+						ZSMALLOC_TYPE_BASEPAGE);
 
 	lockdep_register_key(&zram->table_lock_key);
 	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 8971eef333ba..738260358a9a 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -17,6 +17,14 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+enum zsmalloc_type {
+	ZSMALLOC_TYPE_BASEPAGE,
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+	ZSMALLOC_TYPE_MULTI_PAGES,
+#endif
+	ZSMALLOC_TYPE_MAX,
+};
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -55,7 +63,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle);
 void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 		      struct zs_handle *src);
 
-size_t zs_huge_class_size(struct zs_pool *pool);
+size_t zs_huge_class_size(struct zs_pool *pool, enum zsmalloc_type type);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..287d0620fef6 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -131,14 +131,15 @@ menu "Zsmalloc allocator options"
 comment "Zsmalloc is a common backend allocator for zswap & zram"
 
 config ZSMALLOC_CHAIN_SIZE
-	int "Maximum number of physical pages per-zspage"
+	int "Maximum number of chain elements per-zspage"
 	default 8
 	range 4 16
 	help
-	  This option sets the upper limit on the number of physical pages
-	  that a zmalloc page (zspage) can consist of. The optimal zspage
-	  chain size is calculated for each size class during the
-	  initialization of the pool.
+	  This option sets the upper limit on the number of chain elements
+	  that a zsmalloc page (zspage) can consist of. Each element is a
+	  single page, or a multi-page allocation when ZSMALLOC_MULTI_PAGES
+	  is enabled. The optimal zspage chain size is calculated for each
+	  size class during the initialization of the pool.
 
 	  Changing this option can alter the characteristics of size classes,
 	  such as the number of pages per zspage and the number of objects
@@ -148,6 +149,45 @@ config ZSMALLOC_CHAIN_SIZE
 
 	  For more information, see zsmalloc documentation.
 
+config ZSMALLOC_MULTI_PAGES
+	bool "support zsmalloc multiple pages"
+	depends on ZSMALLOC && !HIGHMEM && 64BIT
+	help
+	  This option configures zsmalloc to support allocations larger than
+	  PAGE_SIZE, enabling compression across multiple pages. The size of
+	  these multiple pages is determined by the configured
+	  ZSMALLOC_MULTI_PAGES_ORDER.
+
+	  Multi-page size classes can hold more objects per zspage than the
+	  single-page ones.  On 32-bit architectures whose physical address
+	  width leaves only a few bits for the object index in the zsmalloc
+	  handle, such a class no longer fits, so this option is limited to
+	  64-bit.
+
+	  Enabling this option introduces size classes backed by higher-order
+	  compound pages (up to order 3).  Unlike order-0 zspages, these are not
+	  marked PageMovable and are allocated without __GFP_MOVABLE, so they
+	  stay out of ZONE_MOVABLE and cannot be moved by core-MM page migration
+	  (memory compaction, CMA, memory hotremove).  zsmalloc's internal
+	  compaction still works on them.  Higher-order allocations are also
+	  more likely to fail under memory pressure; the failure is returned to
+	  the caller.
+
+config ZSMALLOC_MULTI_PAGES_ORDER
+	int "zsmalloc multiple pages order"
+	default 2
+	range 1 3
+	depends on ZSMALLOC_MULTI_PAGES
+	help
+	  This option is used to configure zsmalloc to support the compression
+	  of multiple pages.  A multi-page object occupies
+	  PAGE_SIZE << ZSMALLOC_MULTI_PAGES_ORDER bytes.
+
+	  The order is capped at PAGE_ALLOC_COSTLY_ORDER (3): past that
+	  point the buddy allocator treats the allocation as costly, and the
+	  reclaim and fragmentation cost outweighs the benefit of compressing
+	  larger blocks.
+
 endmenu
 
 menu "Slab allocator options"
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..33ea76c63891 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -49,6 +49,12 @@
 
 #define ZSPAGE_MAGIC	0x58
 
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+#define ZSMALLOC_MULTI_PAGES_ORDER	(_AC(CONFIG_ZSMALLOC_MULTI_PAGES_ORDER, UL))
+#define ZSMALLOC_MULTI_PAGES_NR		(1 << ZSMALLOC_MULTI_PAGES_ORDER)
+#define ZSMALLOC_MULTI_PAGES_SIZE	(PAGE_SIZE * ZSMALLOC_MULTI_PAGES_NR)
+#endif
+
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
  * These two conditions ensure that any 'struct link_free' itself doesn't
@@ -173,7 +179,11 @@ static_assert(ZS_OBJ_IDX_BITS >= ZS_PAGES_PER_ZSPAGE_BITS,
 	      "zsmalloc: ZS_MIN_ALLOC_SIZE would exceed ZS_MAX_ALLOC_SIZE");
 
 /* each chunk includes extra space to keep handle */
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+#define ZS_MAX_ALLOC_SIZE	ZSMALLOC_MULTI_PAGES_SIZE
+#else
 #define ZS_MAX_ALLOC_SIZE	PAGE_SIZE
+#endif
 
 /*
  * On systems with 4K page size, this gives 255 size classes! There is a
@@ -194,8 +204,42 @@ static_assert(ZS_OBJ_IDX_BITS >= ZS_PAGES_PER_ZSPAGE_BITS,
 #define ZS_MIN_ALLOC_SIZE \
 	MIN(ZS_MAX_ALLOC_SIZE, \
 	    MAX(32UL, ALIGN(_ZS_MIN_ALLOC_RAW, ZS_ALIGN)))
-#define ZS_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_SIZE, \
-				      ZS_SIZE_CLASS_DELTA) + 1)
+
+#define ZS_PAGE_SIZE_CLASSES	(DIV_ROUND_UP(PAGE_SIZE - ZS_MIN_ALLOC_SIZE, \
+					    ZS_SIZE_CLASS_DELTA) + 1)
+
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+#define ZS_MULTI_PAGES_SIZE_CLASS_DELTA	(ZSMALLOC_MULTI_PAGES_SIZE >> CLASS_BITS)
+#define ZS_MULTI_PAGES_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - PAGE_SIZE, \
+					      ZS_MULTI_PAGES_SIZE_CLASS_DELTA))
+#define ZS_SIZE_CLASSES		(ZS_PAGE_SIZE_CLASSES + ZS_MULTI_PAGES_SIZE_CLASSES)
+#else
+#define ZS_SIZE_CLASSES		(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_SIZE, \
+					      ZS_SIZE_CLASS_DELTA) + 1)
+#endif
+
+static_assert(ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1)),
+	      "zsmalloc: size class index does not fit struct zspage.class");
+
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+static inline unsigned int class_size_to_zs_order(unsigned long size)
+{
+	if (size > PAGE_SIZE)
+		return ZSMALLOC_MULTI_PAGES_ORDER;
+
+	return 0;
+}
+#else
+static inline unsigned int class_size_to_zs_order(unsigned long size)
+{
+	return 0;
+}
+#endif
+
+static inline unsigned long class_size_to_zs_size(unsigned long size)
+{
+	return PAGE_SIZE * (1 << class_size_to_zs_order(size));
+}
 
 /*
  * Pages are distinguished by the ratio of used memory (that is the ratio
@@ -229,7 +273,7 @@ struct zs_size_stat {
 
 static struct dentry *zs_stat_root;
 
-static size_t huge_class_size;
+static size_t huge_class_size[ZSMALLOC_TYPE_MAX];
 
 struct size_class {
 	spinlock_t lock;
@@ -240,13 +284,20 @@ struct size_class {
 	 */
 	int size;
 	int objs_per_zspage;
-	/* Number of PAGE_SIZE sized pages to combine to form a 'zspage' */
-	int pages_per_zspage;
+	/* Number of zpdescs to combine to form a 'zspage' */
+	int zpdescs_per_zspage;
 
 	unsigned int index;
 	struct zs_size_stat stats;
 };
 
+/* Number of physical pages in a zspage */
+static inline unsigned long class_pages_per_zspage(const struct size_class *class)
+{
+	return (unsigned long)class->zpdescs_per_zspage <<
+	       class_size_to_zs_order(class->size);
+}
+
 /*
  * Placed within free objects to form a singly linked list.
  * For every zspage, zspage->freeobj gives head of this list.
@@ -292,27 +343,28 @@ struct zs_pool {
 
 static inline void zpdesc_inc_zone_page_state(struct zpdesc *zpdesc)
 {
-	inc_zone_page_state(zpdesc_page(zpdesc), NR_ZSPAGES);
+	zone_stat_add_folio(zpdesc_folio(zpdesc), NR_ZSPAGES);
 }
 
 static inline void zpdesc_dec_zone_page_state(struct zpdesc *zpdesc)
 {
-	dec_zone_page_state(zpdesc_page(zpdesc), NR_ZSPAGES);
+	zone_stat_sub_folio(zpdesc_folio(zpdesc), NR_ZSPAGES);
 }
 
-static inline struct zpdesc *alloc_zpdesc(gfp_t gfp, const int nid)
+static inline struct zpdesc *alloc_zpdesc(gfp_t gfp, const int nid,
+					  unsigned int order)
 {
-	struct page *page = alloc_pages_node(nid, gfp, 0);
+	struct page *page = alloc_pages_node(nid, gfp | __GFP_COMP, order);
 
 	return page_zpdesc(page);
 }
 
-static inline void free_zpdesc(struct zpdesc *zpdesc)
+static inline void free_zpdesc(struct zpdesc *zpdesc, unsigned int order)
 {
 	struct page *page = zpdesc_page(zpdesc);
 
 	/* PageZsmalloc is sticky until the page is freed to the buddy. */
-	__free_page(page);
+	__free_pages(page, order);
 }
 
 #define ZS_PAGE_UNLOCKED	0
@@ -417,7 +469,7 @@ static void zspage_write_unlock(struct zspage *zspage)
 	spin_unlock(&zsl->lock);
 }
 
-/* huge object: pages_per_zspage == 1 && maxobj_per_zspage == 1 */
+/* huge object: zpdescs_per_zspage == 1 && maxobj_per_zspage == 1 */
 static void SetZsHugePage(struct zspage *zspage)
 {
 	zspage->huge = 1;
@@ -498,7 +550,7 @@ static inline unsigned int get_first_obj_offset(struct zpdesc *zpdesc)
 static inline void set_first_obj_offset(struct zpdesc *zpdesc, unsigned int offset)
 {
 	/* With 24 bits available, we can support offsets into 16 MiB pages. */
-	BUILD_BUG_ON(PAGE_SIZE > SZ_16M);
+	BUILD_BUG_ON(ZS_MAX_ALLOC_SIZE > SZ_16M);
 	VM_WARN_ON_ONCE(!PageZsmalloc(zpdesc_page(zpdesc)));
 	VM_WARN_ON_ONCE(offset & ~FIRST_OBJ_PAGE_TYPE_MASK);
 	zpdesc->first_obj_offset &= ~FIRST_OBJ_PAGE_TYPE_MASK;
@@ -532,11 +584,20 @@ static int get_size_class_index(int size)
 {
 	int idx = 0;
 
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+	if (size > PAGE_SIZE + ZS_HANDLE_SIZE) {
+		idx = ZS_PAGE_SIZE_CLASSES;
+		idx += DIV_ROUND_UP(size - PAGE_SIZE,
+				    ZS_MULTI_PAGES_SIZE_CLASS_DELTA) - 1;
+		return min_t(int, ZS_SIZE_CLASSES - 1, idx);
+	}
+#endif
+
 	if (likely(size > ZS_MIN_ALLOC_SIZE))
 		idx = DIV_ROUND_UP(size - ZS_MIN_ALLOC_SIZE,
 				ZS_SIZE_CLASS_DELTA);
 
-	return min_t(int, ZS_SIZE_CLASSES - 1, idx);
+	return min_t(int, ZS_PAGE_SIZE_CLASSES - 1, idx);
 }
 
 static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
@@ -587,11 +648,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 	unsigned long total_freeable = 0;
 	unsigned long inuse_totals[NR_FULLNESS_GROUPS] = {0, };
 
-	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %8s\n",
-			"class", "size", "10%", "20%", "30%", "40%",
+	seq_printf(s, " %5s %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %16s %8s\n",
+			"class", "size", "order", "10%", "20%", "30%", "40%",
 			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
 			"obj_allocated", "obj_used", "pages_used",
-			"pages_per_zspage", "freeable");
+			"pages_per_zspage", "objs_per_zspage", "freeable");
 
 	for (i = 0; i < ZS_SIZE_CLASSES; i++) {
 
@@ -602,7 +663,8 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 
 		spin_lock(&class->lock);
 
-		seq_printf(s, " %5u %5u ", i, class->size);
+		seq_printf(s, " %5u %5u %5u ", i, class->size,
+			   class_size_to_zs_order(class->size));
 		for (fg = ZS_INUSE_RATIO_10; fg < NR_FULLNESS_GROUPS; fg++) {
 			inuse_totals[fg] += class_stat_read(class, fg);
 			seq_printf(s, "%9lu ", class_stat_read(class, fg));
@@ -615,11 +677,12 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 
 		objs_per_zspage = class->objs_per_zspage;
 		pages_used = obj_allocated / objs_per_zspage *
-				class->pages_per_zspage;
+				class_pages_per_zspage(class);
 
-		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
+		seq_printf(s, "%13lu %10lu %10lu %16lu %16d %8lu\n",
 			   obj_allocated, obj_used, pages_used,
-			   class->pages_per_zspage, freeable);
+			   class_pages_per_zspage(class), objs_per_zspage,
+			   freeable);
 
 		total_objs += obj_allocated;
 		total_used_objs += obj_used;
@@ -627,13 +690,13 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 		total_freeable += freeable;
 	}
 
-	seq_printf(s, "\n %5s %5s ", "Total", "");
+	seq_printf(s, "\n %5s %5s %5s ", "Total", "", "");
 
 	for (fg = ZS_INUSE_RATIO_10; fg < NR_FULLNESS_GROUPS; fg++)
 		seq_printf(s, "%9lu ", inuse_totals[fg]);
 
-	seq_printf(s, "%13lu %10lu %10lu %16s %8lu\n",
-		   total_objs, total_used_objs, total_pages, "",
+	seq_printf(s, "%13lu %10lu %10lu %16s %16s %8lu\n",
+		   total_objs, total_used_objs, total_pages, "", "",
 		   total_freeable);
 
 	return 0;
@@ -872,7 +935,7 @@ static noinline void free_page_chain(struct zpdesc *zpdesc)
 			zone = zpdesc_zone(zpdesc);
 			nr = 0;
 		}
-		nr++;
+		nr += folio_nr_pages(zpdesc_folio(zpdesc));
 
 		folio_batch_add(&fbatch, zpdesc_folio(zpdesc));
 		zpdesc = next;
@@ -926,7 +989,7 @@ static void __free_zspage(struct zs_pool *pool, struct size_class *class,
 	assert_spin_locked(&class->lock);
 	__free_zspage_lockless(zspage);
 	class_stat_sub(class, ZS_OBJS_ALLOCATED, class->objs_per_zspage);
-	atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+	atomic_long_sub(class_pages_per_zspage(class), &pool->pages_allocated);
 }
 
 static void free_zspage(struct zs_pool *pool, struct size_class *class,
@@ -954,6 +1017,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 {
 	unsigned int freeobj = 1;
 	unsigned long off = 0;
+	unsigned long page_size = class_size_to_zs_size(class->size);
 	struct zpdesc *zpdesc = get_first_zpdesc(zspage);
 
 	while (zpdesc) {
@@ -966,7 +1030,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 		vaddr = kmap_local_zpdesc(zpdesc);
 		link = (struct link_free *)vaddr + off / sizeof(*link);
 
-		while ((off += class->size) < PAGE_SIZE) {
+		while ((off += class->size) < page_size) {
 			link->next = freeobj++ << OBJ_TAG_BITS;
 			link += class->size / sizeof(*link);
 		}
@@ -988,7 +1052,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 		}
 		kunmap_local(vaddr);
 		zpdesc = next_zpdesc;
-		off %= PAGE_SIZE;
+		off %= page_size;
 	}
 
 	set_freeobj(zspage, 0);
@@ -1000,7 +1064,7 @@ static void create_page_chain(struct size_class *class, struct zspage *zspage,
 	int i;
 	struct zpdesc *zpdesc;
 	struct zpdesc *prev_zpdesc = NULL;
-	int nr_zpdescs = class->pages_per_zspage;
+	int nr_zpdescs = class->zpdescs_per_zspage;
 
 	/*
 	 * Allocate individual pages and link them together as:
@@ -1017,7 +1081,7 @@ static void create_page_chain(struct size_class *class, struct zspage *zspage,
 		if (i == 0) {
 			zspage->first_zpdesc = zpdesc;
 			if (unlikely(class->objs_per_zspage == 1 &&
-					class->pages_per_zspage == 1))
+					class->zpdescs_per_zspage == 1))
 				SetZsHugePage(zspage);
 		} else {
 			prev_zpdesc->next = zpdesc;
@@ -1034,6 +1098,7 @@ static struct zspage *alloc_zspage(struct zs_pool *pool,
 				   gfp_t gfp, const int nid)
 {
 	int i;
+	unsigned int order = class_size_to_zs_order(class->size);
 	struct zpdesc *zpdescs[ZS_MAX_PAGES_PER_ZSPAGE];
 	struct zspage *zspage = cache_alloc_zspage(gfp);
 
@@ -1043,19 +1108,24 @@ static struct zspage *alloc_zspage(struct zs_pool *pool,
 	if (!IS_ENABLED(CONFIG_COMPACTION))
 		gfp &= ~__GFP_MOVABLE;
 
+	/*
+	 * Multi-page zspages are not movable, keep them out of ZONE_MOVABLE.
+	 */
+	if (order)
+		gfp &= ~__GFP_MOVABLE;
+
 	zspage->magic = ZSPAGE_MAGIC;
 	zspage->pool = pool;
 	zspage->class = class->index;
 	zspage_lock_init(zspage);
 
-	for (i = 0; i < class->pages_per_zspage; i++) {
-		struct zpdesc *zpdesc;
+	for (i = 0; i < class->zpdescs_per_zspage; i++) {
+		struct zpdesc *zpdesc = alloc_zpdesc(gfp, nid, order);
 
-		zpdesc = alloc_zpdesc(gfp, nid);
 		if (!zpdesc) {
 			while (--i >= 0) {
 				zpdesc_dec_zone_page_state(zpdescs[i]);
-				free_zpdesc(zpdescs[i]);
+				free_zpdesc(zpdescs[i], order);
 			}
 			cache_free_zspage(zspage);
 			return NULL;
@@ -1087,10 +1157,10 @@ static struct zspage *find_get_zspage(struct size_class *class)
 	return zspage;
 }
 
-static bool can_merge(struct size_class *prev, int pages_per_zspage,
+static bool can_merge(struct size_class *prev, int zpdescs_per_zspage,
 					int objs_per_zspage)
 {
-	if (prev->pages_per_zspage == pages_per_zspage &&
+	if (prev->zpdescs_per_zspage == zpdescs_per_zspage &&
 		prev->objs_per_zspage == objs_per_zspage)
 		return true;
 
@@ -1139,7 +1209,7 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
 {
 	struct zspage *zspage;
 	struct zpdesc *zpdesc;
-	unsigned long obj, off;
+	unsigned long obj, off, page_size;
 	unsigned int obj_idx;
 	struct size_class *class;
 
@@ -1154,12 +1224,13 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
 	read_unlock(&pool->lock);
 
 	class = zspage_class(pool, zspage);
-	off = offset_in_page(class->size * obj_idx);
+	page_size = class_size_to_zs_size(class->size);
+	off = (class->size * obj_idx) & (page_size - 1);
 
 	if (!ZsHugePage(zspage))
 		off += ZS_HANDLE_SIZE;
 
-	if (off + mem_len <= PAGE_SIZE) {
+	if (off + mem_len <= page_size) {
 		/* this object is contained entirely within a page */
 		sg_init_table(sg, 1);
 		sg_set_page(sg, zpdesc_page(zpdesc), mem_len, off);
@@ -1167,7 +1238,7 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
 		size_t sizes[2];
 
 		/* this object spans two pages */
-		sizes[0] = PAGE_SIZE - off;
+		sizes[0] = page_size - off;
 		sizes[1] = mem_len - sizes[0];
 
 		sg_init_table(sg, 2);
@@ -1200,16 +1271,17 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
 		      unsigned long obj, const void *src, size_t size)
 {
 	struct zpdesc *zpdesc;
+	unsigned long page_size = class_size_to_zs_size(class->size);
 	unsigned long off;
 	unsigned int obj_idx;
 
 	obj_to_location(obj, &zpdesc, &obj_idx);
-	off = offset_in_page(class->size * obj_idx);
+	off = (class->size * obj_idx) & (page_size - 1);
 
 	if (!ZsHugePage(zspage))
 		off += ZS_HANDLE_SIZE;
 
-	if (off + size <= PAGE_SIZE) {
+	if (off + size <= page_size) {
 		/* this object is contained entirely within a page */
 		void *dst = kmap_local_zpdesc(zpdesc);
 
@@ -1218,13 +1290,20 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
 	} else {
 		/* this object spans two pages */
 		size_t sizes[2];
+		void *dst;
 
-		sizes[0] = PAGE_SIZE - off;
+		sizes[0] = page_size - off;
 		sizes[1] = size - sizes[0];
 
-		memcpy_to_page(zpdesc_page(zpdesc), off, src, sizes[0]);
+		dst = kmap_local_zpdesc(zpdesc);
+		memcpy(dst + off, src, sizes[0]);
+		flush_dcache_page(zpdesc_page(zpdesc));
+		kunmap_local(dst);
 		zpdesc = get_next_zpdesc(zpdesc);
-		memcpy_to_page(zpdesc_page(zpdesc), 0, src + sizes[0], sizes[1]);
+		dst = kmap_local_zpdesc(zpdesc);
+		memcpy(dst, src + sizes[0], sizes[1]);
+		flush_dcache_page(zpdesc_page(zpdesc));
+		kunmap_local(dst);
 	}
 }
 
@@ -1232,6 +1311,7 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
  * zs_huge_class_size() - Returns the size (in bytes) of the first huge
  *                        zsmalloc &size_class.
  * @pool: zsmalloc pool to use
+ * @type: zsmalloc type (base page or multi-page)
  *
  * The function returns the size of the first huge class - any object of equal
  * or bigger size will be stored in zspage consisting of a single physical
@@ -1241,9 +1321,9 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
  *
  * Return: the size (in bytes) of the first huge zsmalloc &size_class.
  */
-size_t zs_huge_class_size(struct zs_pool *pool)
+size_t zs_huge_class_size(struct zs_pool *pool, enum zsmalloc_type type)
 {
-	return huge_class_size;
+	return huge_class_size[type];
 }
 EXPORT_SYMBOL_GPL(zs_huge_class_size);
 
@@ -1256,15 +1336,17 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	struct size_class *class;
 
 	struct zpdesc *m_zpdesc;
-	unsigned long m_offset;
+	unsigned long m_offset, page_size, page_shift;
 	void *vaddr;
 
 	class = pool->size_class[zspage->class];
 	obj = get_freeobj(zspage);
 
+	page_size = class_size_to_zs_size(class->size);
+	page_shift = PAGE_SHIFT + class_size_to_zs_order(class->size);
 	offset = obj * class->size;
-	nr_zpdesc = offset >> PAGE_SHIFT;
-	m_offset = offset_in_page(offset);
+	nr_zpdesc = offset >> page_shift;
+	m_offset = offset & (page_size - 1);
 	m_zpdesc = get_first_zpdesc(zspage);
 
 	for (i = 0; i < nr_zpdesc; i++)
@@ -1359,12 +1441,13 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	spin_lock(&class->lock);
 	newfg = get_fullness_group(class, zspage);
 	insert_zspage(class, zspage, newfg);
-	atomic_long_add(class->pages_per_zspage, &pool->pages_allocated);
+	atomic_long_add(class_pages_per_zspage(class), &pool->pages_allocated);
 	class_stat_add(class, ZS_OBJS_ALLOCATED, class->objs_per_zspage);
 	class_stat_add(class, ZS_OBJS_INUSE, 1);
 
 	/* We completely set up zspage so mark them as movable */
-	SetZsPageMovable(pool, zspage);
+	if (class_size_to_zs_order(class->size) == 0)
+		SetZsPageMovable(pool, zspage);
 	spin_unlock(&class->lock);
 
 	return 0;
@@ -1376,13 +1459,15 @@ static void obj_free(int class_size, unsigned long obj)
 	struct link_free *link;
 	struct zspage *zspage;
 	struct zpdesc *f_zpdesc;
-	unsigned long f_offset;
+	unsigned long f_offset, page_size, page_mask;
 	unsigned int f_objidx;
 	void *vaddr;
 
 
 	obj_to_location(obj, &f_zpdesc, &f_objidx);
-	f_offset = offset_in_page(class_size * f_objidx);
+	page_size = class_size_to_zs_size(class_size);
+	page_mask = ~(page_size - 1);
+	f_offset = (class_size * f_objidx) & ~page_mask;
 	zspage = get_zspage(f_zpdesc);
 
 	vaddr = kmap_local_zpdesc(f_zpdesc);
@@ -1493,7 +1578,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 
 	if (zspage_to_free) {
 		__free_zspage_lockless(zspage_to_free);
-		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+		atomic_long_sub(class_pages_per_zspage(class), &pool->pages_allocated);
 	}
 }
 EXPORT_SYMBOL_GPL(zs_free);
@@ -1529,7 +1614,8 @@ void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 
 	if (likely(!ZsHugePage(zspage))) {
 		obj_to_location(obj, &zpdesc, &obj_idx);
-		off = offset_in_page(class->size * obj_idx);
+		off = (class->size * obj_idx) &
+		      (class_size_to_zs_size(class->size) - 1);
 		vaddr = kmap_local_zpdesc(zpdesc);
 		link = (struct link_free *)(vaddr + off);
 		link->handle = (unsigned long)dst | OBJ_ALLOCATED_TAG;
@@ -1551,6 +1637,8 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 	struct zpdesc *s_zpdesc, *d_zpdesc;
 	unsigned int s_objidx, d_objidx;
 	unsigned long s_off, d_off;
+	unsigned long page_size = class_size_to_zs_size(class->size);
+	unsigned long page_mask = ~(page_size - 1);
 	void *s_addr, *d_addr;
 	int s_size, d_size, size;
 	int written = 0;
@@ -1560,14 +1648,14 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 	obj_to_location(src, &s_zpdesc, &s_objidx);
 	obj_to_location(dst, &d_zpdesc, &d_objidx);
 
-	s_off = offset_in_page(class->size * s_objidx);
-	d_off = offset_in_page(class->size * d_objidx);
+	s_off = (class->size * s_objidx) & ~page_mask;
+	d_off = (class->size * d_objidx) & ~page_mask;
 
-	if (s_off + class->size > PAGE_SIZE)
-		s_size = PAGE_SIZE - s_off;
+	if (s_off + class->size > page_size)
+		s_size = page_size - s_off;
 
-	if (d_off + class->size > PAGE_SIZE)
-		d_size = PAGE_SIZE - d_off;
+	if (d_off + class->size > page_size)
+		d_size = page_size - d_off;
 
 	s_addr = kmap_local_zpdesc(s_zpdesc);
 	d_addr = kmap_local_zpdesc(d_zpdesc);
@@ -1592,7 +1680,7 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 		 * kunmap_local(d_addr). For more details see
 		 * Documentation/mm/highmem.rst.
 		 */
-		if (s_off >= PAGE_SIZE) {
+		if (s_off >= page_size) {
 			kunmap_local(d_addr);
 			kunmap_local(s_addr);
 			s_zpdesc = get_next_zpdesc(s_zpdesc);
@@ -1602,7 +1690,7 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 			s_off = 0;
 		}
 
-		if (d_off >= PAGE_SIZE) {
+		if (d_off >= page_size) {
 			kunmap_local(d_addr);
 			d_zpdesc = get_next_zpdesc(d_zpdesc);
 			d_addr = kmap_local_zpdesc(d_zpdesc);
@@ -1626,11 +1714,12 @@ static struct zs_handle *find_alloced_obj(struct size_class *class,
 	int index = *obj_idx;
 	struct zs_handle *handle = NULL;
 	void *addr = kmap_local_zpdesc(zpdesc);
+	unsigned long page_size = class_size_to_zs_size(class->size);
 
 	offset = get_first_obj_offset(zpdesc);
 	offset += class->size * index;
 
-	while (offset < PAGE_SIZE) {
+	while (offset < page_size) {
 		handle = obj_allocated(zpdesc, addr + offset);
 		if (handle)
 			break;
@@ -2013,7 +2102,7 @@ static unsigned long zs_can_compact(struct size_class *class)
 	obj_wasted = obj_allocated - obj_used;
 	obj_wasted /= class->objs_per_zspage;
 
-	return obj_wasted * class->pages_per_zspage;
+	return obj_wasted * class_pages_per_zspage(class);
 }
 
 static unsigned long __zs_compact(struct zs_pool *pool,
@@ -2052,7 +2141,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 		fg = putback_zspage(class, src_zspage);
 		if (fg == ZS_INUSE_RATIO_0) {
 			free_zspage(pool, class, src_zspage);
-			pages_freed += class->pages_per_zspage;
+			pages_freed += class_pages_per_zspage(class);
 		}
 		src_zspage = NULL;
 
@@ -2175,6 +2264,7 @@ static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
 	int chain_size = 1;
+	unsigned long page_size = class_size_to_zs_size(class_size);
 
 	if (is_power_of_2(class_size))
 		return chain_size;
@@ -2182,7 +2272,7 @@ static int calculate_zspage_chain_size(int class_size)
 	for (i = 1; i <= ZS_MAX_PAGES_PER_ZSPAGE; i++) {
 		int waste;
 
-		waste = (i * PAGE_SIZE) % class_size;
+		waste = (i * page_size) % class_size;
 		if (waste < min_waste) {
 			min_waste = waste;
 			chain_size = i;
@@ -2226,16 +2316,33 @@ struct zs_pool *zs_create_pool(const char *name)
 	 */
 	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
 		int size;
-		int pages_per_zspage;
+		int zpdescs_per_zspage;
 		int objs_per_zspage;
 		struct size_class *class;
 		int fullness;
+		int idx = ZSMALLOC_TYPE_BASEPAGE;
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+		int order = 0;
+#endif
 
-		size = ZS_MIN_ALLOC_SIZE + i * ZS_SIZE_CLASS_DELTA;
+		if (i < ZS_PAGE_SIZE_CLASSES)
+			size = min_t(int, ZS_MIN_ALLOC_SIZE +
+				     i * ZS_SIZE_CLASS_DELTA, PAGE_SIZE);
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+		if (i >= ZS_PAGE_SIZE_CLASSES)
+			size = PAGE_SIZE + (i - ZS_PAGE_SIZE_CLASSES + 1) *
+			       ZS_MULTI_PAGES_SIZE_CLASS_DELTA;
+#endif
 		if (size > ZS_MAX_ALLOC_SIZE)
 			size = ZS_MAX_ALLOC_SIZE;
-		pages_per_zspage = calculate_zspage_chain_size(size);
-		objs_per_zspage = pages_per_zspage * PAGE_SIZE / size;
+#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
+		order = class_size_to_zs_order(size);
+		if (order == ZSMALLOC_MULTI_PAGES_ORDER)
+			idx = ZSMALLOC_TYPE_MULTI_PAGES;
+#endif
+		zpdescs_per_zspage = calculate_zspage_chain_size(size);
+		objs_per_zspage = zpdescs_per_zspage *
+				  class_size_to_zs_size(size) / size;
 
 		/*
 		 * We iterate from biggest down to smallest classes,
@@ -2243,9 +2350,9 @@ struct zs_pool *zs_create_pool(const char *name)
 		 * class. Any object bigger than or equal to that will
 		 * endup in the huge class.
 		 */
-		if (pages_per_zspage != 1 && objs_per_zspage != 1 &&
-				!huge_class_size) {
-			huge_class_size = size;
+		if (zpdescs_per_zspage != 1 && objs_per_zspage != 1 &&
+				!huge_class_size[idx]) {
+			huge_class_size[idx] = size;
 			/*
 			 * The object uses ZS_HANDLE_SIZE bytes to store the
 			 * handle. We need to subtract it, because zs_store()
@@ -2255,7 +2362,7 @@ struct zs_pool *zs_create_pool(const char *name)
 			 * class because it grows by ZS_HANDLE_SIZE extra bytes
 			 * right before class lookup.
 			 */
-			huge_class_size -= (ZS_HANDLE_SIZE - 1);
+			huge_class_size[idx] -= (ZS_HANDLE_SIZE - 1);
 		}
 
 		/*
@@ -2268,7 +2375,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		 * previous size_class if possible.
 		 */
 		if (prev_class) {
-			if (can_merge(prev_class, pages_per_zspage, objs_per_zspage)) {
+			if (can_merge(prev_class, zpdescs_per_zspage, objs_per_zspage)) {
 				pool->size_class[i] = prev_class;
 				continue;
 			}
@@ -2280,7 +2387,7 @@ struct zs_pool *zs_create_pool(const char *name)
 
 		class->size = size;
 		class->index = i;
-		class->pages_per_zspage = pages_per_zspage;
+		class->zpdescs_per_zspage = zpdescs_per_zspage;
 		class->objs_per_zspage = objs_per_zspage;
 		spin_lock_init(&class->lock);
 		pool->size_class[i] = class;

