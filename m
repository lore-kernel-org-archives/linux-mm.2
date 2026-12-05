Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53054606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=COevR1Js
Received: by kanga.kvack.org (Postfix)
	id E0E726B05B2; Fri,  4 Dec 2026 21:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE6876B05B4; Fri,  4 Dec 2026 21:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAD916B05B6; Fri,  4 Dec 2026 21:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D9936B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:31:43 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 90EA7A8158
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:31:41 +0000 (UTC)
X-FDA: 85508353602.15.7247382
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	by imf27.hostedemail.com (Postfix) with ESMTP id E97044000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:31:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=COevR1Js;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf27.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.7 as permitted sender) smtp.mailfrom=nzzhao@126.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437899;
	b=mmOkvynCdJO7wrHrAWMAydo6qwDwWTyWenQY4EMC/q9IuZOrKIOz0SwT5jUmFAetw9JZBB
	DZ5Dwbik4CCwrrrkciChGg0CdJp2RM/CIV4WtyJKHA5YRuLLRqO4Bd8IR+WoibhiHPugKo
	xaXSy1kSPM+SUokvWORmc2xiX8EwaVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437899;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SoBOfXhkeUWC9g1aqaI1/0nTj394f0vorgipOR8KvmM=;
	b=0lsiJl8e+cYPd1o9oeWrzvbntM/KHriHb/UYRUmfpVd6y6sWFXsJoThBzVMYENZbiK5XGo
	3nBxUjZ/LA17M5SGeML02m09tS6YcgaumT6nFIU5mFSE0luMoBOe+5/tsz7/o11/rUXOTq
	+V2QNAXnoPBHh0QbAkZ2BZ1S1NKqyD4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=COevR1Js;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf27.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.7 as permitted sender) smtp.mailfrom=nzzhao@126.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=So
	BOfXhkeUWC9g1aqaI1/0nTj394f0vorgipOR8KvmM=; b=COevR1JsYQusmQwY4G
	U1BfYYdCRRr6YEnPs5vCT/WxeqNomUVx1D4kzOiJj/WGPA3V9edN/l8or2aFwsVU
	ymYItYhMyO4TG3xvQEcLlFDBawdsJYRIV9nMiyJ8WkBy769etWOoWEYOsZvpb00u
	ASNdNWZYp7OZc2+dnaWi5B4VY=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v6xHdxNrePtREQ--.51032S3;
	Sat, 05 Dec 2026 10:30:35 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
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
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RESEND RFC PATCH v5 1/4] mm: zsmalloc: support objects compressed based on multiple pages
Date: Sat,  5 Dec 2026 10:30:21 +0800
Message-ID: <20261205023024.3718932-2-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v6xHdxNrePtREQ--.51032S3
X-Coremail-Antispam: 1Uf129KBjvAXoWftFyUXF4xWr4kCw13Aw1UZFb_yoW5tw45Zo
	Z2yFsrCF48Wry7Cr4UCr17KFsrZa1v9F97Jws3WrWDuF9xu398K3y2yw45XFWfJr48KFnr
	ZF18t34093ZrJw1kn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4MKZDUUUU
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsAuPX2sTd0vNDgAA3s
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: nfhh7p9eg8ow4dk8nn8jac8ifzmoeh8f
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E97044000E
X-Rspam: Yes
X-HE-Tag: 1796437896-672764
X-HE-Meta: U2FsdGVkX186Y0hbREPsX0S5aYMxKsqkRHA6A8nG0OpZLATsehyajp5XQ3gVU79637UCXXG5mKJEzITYwEDfADp8v3UEawVUzPhKpFHj9PbD/JoQYfilz09nQLDoBveb/jbcRAtLQ3pcFp2w7mctQNII4k4NU0qQLjBguyURuzrAOPMlyHmLYE35EfMyI4Kh9FmahJ3RNJvvyPQSoT7xwPcv7CJ2e79DanVyXbgn5w9lIao5ulykfcPT9+x1mEGds6pM53bOJdwUNQhUJz8Mh+midHEq4AGEx76DpVF20tqBAc6mRZscYEhdFb8OBNt7EKFrKwtrkKPaZCC1FmlPlJlaVtFapTmIzMOsWO4h7YRqPVns1la2iQos4S5tr4SOE80NhJy51EPQEsRix63KsIOVKXaEHev3ZO5wKu5gljvQzMDRJQ3ShoLbqOTWkyXAIzXmCQS3MSxz9oV4PJslkgPnmGpVoNdiryHsQ22AGm6aKGtV2TBfc+/pnjmRPfMRdzOzNS0mOjv9QCFKjyGIpwuCWY8lwJUknjDDVc0/ARUdPjEZtAzYjQdH7Msg0xOFyCS8+0iWUI9+QJSOkdctqNpU05bsg2Q6r8GYUL6DVueRYMBDAKqOM66UcfRmOWEyEVaJC9LXabMqidLAqsR9FISmw9ljWzFO5ZTZRGWaNu1c4GMo/KLuOTKY6RwzsMqZT3uHAFm7S28XvssoLs6K6Ag3s97AsNFWmfch3DrY+y0fJEKj8LtaQzFXEhcN2RRfseb9APwfWfl545mqKh/CvcsW/lXDBC6fiCwcH0D8FUfUoXUqZufmG/Z6yZUUC8JeTSGN08K0NKiR0rJAzX8RIGBqX9qoAgFl8xiY7Y023YFClbwthPX9I6bsBvr6XsoX0qFoMePcA5YCq8vkIW5hUiIqSr2Ee8jK9h420wmOTLz7sdfekl3huD05jIS7Lj3lIZJOPLBHs/Qi6iaI2JM
 BUDh2OMt
 ZOZug8R773VWcQgilr7E+UGDx5/5BLv0f42JQYYXQQH+qDj6YOqrAWaNEaeau9y5f1Z455kapJq91vyRfnRjnO3QdBrszM18RxuR1/5S7mFHV6gO9UAmYzelCVqAQ2NcRLYR40/LSerBsg94vdv8B8nOaZ4z/rvq0K0bdPyFyCXQYIkl/eNJpxUbIPwF3y3z/qRBkaQ2vHU+5F9aUvpMHQBYCAN7iIJo5s5xg63s9HlYPZ/NzAYeG9EE/Lf6E91bSP+lHDhsmOnpQKHST24ztVemhBlP+CYLq/teAVvCPJiUn3+ACJ0EkmnVUKI2YJ03RPeX+Xp0Iao9GjPx3UPh5+mXL7E4yJ7axJPtIiUuObKX6ie3i/7ia+MeC233T4NT86QOuNxj3paq2AEbEf9Ml8MppytiUIH+FocYgvi/rf/O88ZOqlJ5whWEkcKJ5jzFC4UMXBxYh5eSk4Tww36S8O6NPdczrj2tMwjNMiDjUaVChsTxkzFBFQc8AtKqpDrZICL2KTq62Zkv0mjy0SF9nep1uZopiu/PsYtTgfnwWNy6nGWlsSqVxb2UfslICoN05y5gOZA6u8JYDDxZwLmGaMTaanp9t32h+F75S0UdFRVlL/FurZmc4U83tnD4NSrQ22JoO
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
 Documentation/mm/zsmalloc.rst |  51 +++++--
 drivers/block/zram/zram_drv.c |   3 +-
 include/linux/zsmalloc.h      |  10 +-
 mm/Kconfig                    |  41 +++++-
 mm/zsmalloc.c                 | 259 +++++++++++++++++++++++-----------
 5 files changed, 265 insertions(+), 99 deletions(-)

diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
index 8132cd70a61f..283d22cb8aba 100644
--- a/Documentation/mm/zsmalloc.rst
+++ b/Documentation/mm/zsmalloc.rst
@@ -16,11 +16,21 @@ pages act as a single higher-order page i.e. an object can span 0-order
 page boundaries. The code refers to these linked pages as a single entity
 called zspage.
 
-For simplicity, zsmalloc can only allocate objects of size up to PAGE_SIZE
-since this satisfies the requirements of all its current users (in the
-worst case, page is incompressible and is thus stored "as-is" i.e. in
-uncompressed form). For allocation requests larger than this size, failure
-is returned (see zs_store).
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
+compression ratio and throughput.
+
+For allocation requests larger than ZS_MAX_ALLOC_SIZE, failure is returned
+(see zs_store).
 
 Additionally, zs_store() does not return a pointer; instead, it returns 0
 (or a negative error code) and stores the encoded location of the allocated
@@ -42,12 +52,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
 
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
 
@@ -56,6 +66,9 @@ class
 	index
 size
 	object size zspage stores
+order
+	page order of the underlying allocation for this class (0 for
+	base classes, or CONFIG_ZSMALLOC_MULTI_PAGES_ORDER for multi-page classes)
 10%
 	the number of zspages with usage ratio less than 10% (see below)
 20%
@@ -85,7 +98,9 @@ obj_used
 pages_used
 	the number of pages allocated for the class
 pages_per_zspage
-	the number of 0-order pages to make a zspage
+	the number of pages (or higher-order allocation units) to make a zspage
+objs_per_zspage
+	the total number of objects that a single zspage of this class can hold
 freeable
 	the approximate number of pages class compaction can free
 
@@ -98,11 +113,17 @@ closer the inuse counter is to objs_per_zspage, the better.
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
@@ -161,6 +182,10 @@ per zspage. Any object larger than 3264 bytes is considered huge and belongs
 to size class #254, which stores each object in its own physical page (objects
 in huge classes do not share pages).
 
+Similarly, when CONFIG_ZSMALLOC_MULTI_PAGES is enabled, multi-page size classes
+have their own huge class watermark and huge class index, storing incompressible
+multi-page blocks across their respective higher-order pages.
+
 Increasing the size of the chain of zspages also results in a higher watermark
 for the huge size class and fewer huge classes overall. This allows for more
 efficient storage of large objects.
@@ -205,7 +230,7 @@ For zspage chain size of 16, huge class watermark becomes 3840 bytes:::
     254  4096         0   ..         0             0          0          0                1        0
   ...
 
-Overall the combined zspage chain size effect on zsmalloc pool configuration:::
+Overall the combined zspage chain size effect on zsmalloc pool configuration (for base 0-order classes):::
 
   pages per zspage   number of size classes (clusters)   huge size class watermark
          4                        69                               3264
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..95cec8b34239 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2070,7 +2070,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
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
index 18925ccb4adc..0fb6b73c4189 100644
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
@@ -148,6 +149,36 @@ config ZSMALLOC_CHAIN_SIZE
 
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
index f263bd2b8d46..171cb787fe6b 100644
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
@@ -115,7 +121,7 @@
 
 #define HUGE_BITS	1
 #define FULLNESS_BITS	4
-#define CLASS_BITS	8
+#define CLASS_BITS	9
 #define MAGIC_VAL_BITS	8
 
 #define ZS_MAX_PAGES_PER_ZSPAGE	(_AC(CONFIG_ZSMALLOC_CHAIN_SIZE, UL))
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
@@ -188,14 +198,45 @@ static_assert(ZS_OBJ_IDX_BITS >= ZS_PAGES_PER_ZSPAGE_BITS,
  *  ZS_MIN_ALLOC_SIZE and ZS_SIZE_CLASS_DELTA must be multiple of ZS_ALIGN
  *  (reason above)
  */
-#define ZS_SIZE_CLASS_DELTA	(PAGE_SIZE >> CLASS_BITS)
+#define ZS_SIZE_CLASS_DELTA	(PAGE_SIZE >> (CLASS_BITS - 1))
 #define _ZS_MIN_ALLOC_RAW \
 	DIV_ROUND_UP(ZS_MAX_PAGES_PER_ZSPAGE << PAGE_SHIFT, ZS_OBJ_IDX_MASK)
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
+#define ZS_MULTI_PAGES_SIZE_CLASS_DELTA	(ZSMALLOC_MULTI_PAGES_SIZE >> (CLASS_BITS - 1))
+#define ZS_MULTI_PAGES_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - PAGE_SIZE, \
+					      ZS_MULTI_PAGES_SIZE_CLASS_DELTA))
+#define ZS_SIZE_CLASSES		(ZS_PAGE_SIZE_CLASSES + ZS_MULTI_PAGES_SIZE_CLASSES)
+#else
+#define ZS_SIZE_CLASSES		(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_SIZE, \
+					      ZS_SIZE_CLASS_DELTA) + 1)
+#endif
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
@@ -229,7 +270,7 @@ struct zs_size_stat {
 
 static struct dentry *zs_stat_root;
 
-static size_t huge_class_size;
+static size_t huge_class_size[ZSMALLOC_TYPE_MAX];
 
 struct size_class {
 	spinlock_t lock;
@@ -240,13 +281,20 @@ struct size_class {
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
@@ -292,27 +340,28 @@ struct zs_pool {
 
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
@@ -417,7 +466,7 @@ static void zspage_write_unlock(struct zspage *zspage)
 	spin_unlock(&zsl->lock);
 }
 
-/* huge object: pages_per_zspage == 1 && maxobj_per_zspage == 1 */
+/* huge object: zpdescs_per_zspage == 1 && maxobj_per_zspage == 1 */
 static void SetZsHugePage(struct zspage *zspage)
 {
 	zspage->huge = 1;
@@ -498,7 +547,7 @@ static inline unsigned int get_first_obj_offset(struct zpdesc *zpdesc)
 static inline void set_first_obj_offset(struct zpdesc *zpdesc, unsigned int offset)
 {
 	/* With 24 bits available, we can support offsets into 16 MiB pages. */
-	BUILD_BUG_ON(PAGE_SIZE > SZ_16M);
+	BUILD_BUG_ON(ZS_MAX_ALLOC_SIZE > SZ_16M);
 	VM_WARN_ON_ONCE(!PageZsmalloc(zpdesc_page(zpdesc)));
 	VM_WARN_ON_ONCE(offset & ~FIRST_OBJ_PAGE_TYPE_MASK);
 	zpdesc->first_obj_offset &= ~FIRST_OBJ_PAGE_TYPE_MASK;
@@ -532,11 +581,20 @@ static int get_size_class_index(int size)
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
@@ -587,11 +645,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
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
 
@@ -602,7 +660,8 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 
 		spin_lock(&class->lock);
 
-		seq_printf(s, " %5u %5u ", i, class->size);
+		seq_printf(s, " %5u %5u %5u ", i, class->size,
+			   class_size_to_zs_order(class->size));
 		for (fg = ZS_INUSE_RATIO_10; fg < NR_FULLNESS_GROUPS; fg++) {
 			inuse_totals[fg] += class_stat_read(class, fg);
 			seq_printf(s, "%9lu ", class_stat_read(class, fg));
@@ -615,11 +674,12 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 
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
@@ -627,13 +687,13 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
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
@@ -872,7 +932,7 @@ static noinline void free_page_chain(struct zpdesc *zpdesc)
 			zone = zpdesc_zone(zpdesc);
 			nr = 0;
 		}
-		nr++;
+		nr += folio_nr_pages(zpdesc_folio(zpdesc));
 
 		folio_batch_add(&fbatch, zpdesc_folio(zpdesc));
 		zpdesc = next;
@@ -926,7 +986,7 @@ static void __free_zspage(struct zs_pool *pool, struct size_class *class,
 	assert_spin_locked(&class->lock);
 	__free_zspage_lockless(zspage);
 	class_stat_sub(class, ZS_OBJS_ALLOCATED, class->objs_per_zspage);
-	atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+	atomic_long_sub(class_pages_per_zspage(class), &pool->pages_allocated);
 }
 
 static void free_zspage(struct zs_pool *pool, struct size_class *class,
@@ -954,6 +1014,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 {
 	unsigned int freeobj = 1;
 	unsigned long off = 0;
+	unsigned long page_size = class_size_to_zs_size(class->size);
 	struct zpdesc *zpdesc = get_first_zpdesc(zspage);
 
 	while (zpdesc) {
@@ -966,7 +1027,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 		vaddr = kmap_local_zpdesc(zpdesc);
 		link = (struct link_free *)vaddr + off / sizeof(*link);
 
-		while ((off += class->size) < PAGE_SIZE) {
+		while ((off += class->size) < page_size) {
 			link->next = freeobj++ << OBJ_TAG_BITS;
 			link += class->size / sizeof(*link);
 		}
@@ -988,7 +1049,7 @@ static void init_zspage(struct size_class *class, struct zspage *zspage)
 		}
 		kunmap_local(vaddr);
 		zpdesc = next_zpdesc;
-		off %= PAGE_SIZE;
+		off %= page_size;
 	}
 
 	set_freeobj(zspage, 0);
@@ -1000,7 +1061,7 @@ static void create_page_chain(struct size_class *class, struct zspage *zspage,
 	int i;
 	struct zpdesc *zpdesc;
 	struct zpdesc *prev_zpdesc = NULL;
-	int nr_zpdescs = class->pages_per_zspage;
+	int nr_zpdescs = class->zpdescs_per_zspage;
 
 	/*
 	 * Allocate individual pages and link them together as:
@@ -1017,7 +1078,7 @@ static void create_page_chain(struct size_class *class, struct zspage *zspage,
 		if (i == 0) {
 			zspage->first_zpdesc = zpdesc;
 			if (unlikely(class->objs_per_zspage == 1 &&
-					class->pages_per_zspage == 1))
+					class->zpdescs_per_zspage == 1))
 				SetZsHugePage(zspage);
 		} else {
 			prev_zpdesc->next = zpdesc;
@@ -1034,6 +1095,7 @@ static struct zspage *alloc_zspage(struct zs_pool *pool,
 				   gfp_t gfp, const int nid)
 {
 	int i;
+	unsigned int order = class_size_to_zs_order(class->size);
 	struct zpdesc *zpdescs[ZS_MAX_PAGES_PER_ZSPAGE];
 	struct zspage *zspage = cache_alloc_zspage(gfp);
 
@@ -1043,19 +1105,24 @@ static struct zspage *alloc_zspage(struct zs_pool *pool,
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
@@ -1087,10 +1154,10 @@ static struct zspage *find_get_zspage(struct size_class *class)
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
 
@@ -1139,7 +1206,7 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
 {
 	struct zspage *zspage;
 	struct zpdesc *zpdesc;
-	unsigned long obj, off;
+	unsigned long obj, off, page_size;
 	unsigned int obj_idx;
 	struct size_class *class;
 
@@ -1154,12 +1221,13 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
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
@@ -1167,7 +1235,7 @@ void zs_obj_read_sg_begin(struct zs_pool *pool, const struct zs_handle *handle,
 		size_t sizes[2];
 
 		/* this object spans two pages */
-		sizes[0] = PAGE_SIZE - off;
+		sizes[0] = page_size - off;
 		sizes[1] = mem_len - sizes[0];
 
 		sg_init_table(sg, 2);
@@ -1200,16 +1268,17 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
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
 
@@ -1218,13 +1287,18 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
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
+		kunmap_local(dst);
 		zpdesc = get_next_zpdesc(zpdesc);
-		memcpy_to_page(zpdesc_page(zpdesc), 0, src + sizes[0], sizes[1]);
+		dst = kmap_local_zpdesc(zpdesc);
+		memcpy(dst, src + sizes[0], sizes[1]);
+		kunmap_local(dst);
 	}
 }
 
@@ -1232,6 +1306,7 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
  * zs_huge_class_size() - Returns the size (in bytes) of the first huge
  *                        zsmalloc &size_class.
  * @pool: zsmalloc pool to use
+ * @type: zsmalloc type (base page or multi-page)
  *
  * The function returns the size of the first huge class - any object of equal
  * or bigger size will be stored in zspage consisting of a single physical
@@ -1241,9 +1316,9 @@ static void obj_write(struct size_class *class, struct zspage *zspage,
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
 
@@ -1256,15 +1331,17 @@ static unsigned long obj_malloc(struct zs_pool *pool,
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
@@ -1359,12 +1436,13 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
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
@@ -1376,13 +1454,15 @@ static void obj_free(int class_size, unsigned long obj)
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
@@ -1493,7 +1573,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 
 	if (zspage_to_free) {
 		__free_zspage_lockless(zspage_to_free);
-		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+		atomic_long_sub(class_pages_per_zspage(class), &pool->pages_allocated);
 	}
 }
 EXPORT_SYMBOL_GPL(zs_free);
@@ -1551,6 +1631,8 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 	struct zpdesc *s_zpdesc, *d_zpdesc;
 	unsigned int s_objidx, d_objidx;
 	unsigned long s_off, d_off;
+	unsigned long page_size = class_size_to_zs_size(class->size);
+	unsigned long page_mask = ~(page_size - 1);
 	void *s_addr, *d_addr;
 	int s_size, d_size, size;
 	int written = 0;
@@ -1560,14 +1642,14 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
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
@@ -1592,7 +1674,7 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 		 * kunmap_local(d_addr). For more details see
 		 * Documentation/mm/highmem.rst.
 		 */
-		if (s_off >= PAGE_SIZE) {
+		if (s_off >= page_size) {
 			kunmap_local(d_addr);
 			kunmap_local(s_addr);
 			s_zpdesc = get_next_zpdesc(s_zpdesc);
@@ -1602,7 +1684,7 @@ static void zs_object_copy(struct size_class *class, unsigned long dst,
 			s_off = 0;
 		}
 
-		if (d_off >= PAGE_SIZE) {
+		if (d_off >= page_size) {
 			kunmap_local(d_addr);
 			d_zpdesc = get_next_zpdesc(d_zpdesc);
 			d_addr = kmap_local_zpdesc(d_zpdesc);
@@ -1626,11 +1708,12 @@ static struct zs_handle *find_alloced_obj(struct size_class *class,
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
@@ -2013,7 +2096,7 @@ static unsigned long zs_can_compact(struct size_class *class)
 	obj_wasted = obj_allocated - obj_used;
 	obj_wasted /= class->objs_per_zspage;
 
-	return obj_wasted * class->pages_per_zspage;
+	return obj_wasted * class_pages_per_zspage(class);
 }
 
 static unsigned long __zs_compact(struct zs_pool *pool,
@@ -2052,7 +2135,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 		fg = putback_zspage(class, src_zspage);
 		if (fg == ZS_INUSE_RATIO_0) {
 			free_zspage(pool, class, src_zspage);
-			pages_freed += class->pages_per_zspage;
+			pages_freed += class_pages_per_zspage(class);
 		}
 		src_zspage = NULL;
 
@@ -2175,6 +2258,7 @@ static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
 	int chain_size = 1;
+	unsigned long page_size = class_size_to_zs_size(class_size);
 
 	if (is_power_of_2(class_size))
 		return chain_size;
@@ -2182,7 +2266,7 @@ static int calculate_zspage_chain_size(int class_size)
 	for (i = 1; i <= ZS_MAX_PAGES_PER_ZSPAGE; i++) {
 		int waste;
 
-		waste = (i * PAGE_SIZE) % class_size;
+		waste = (i * page_size) % class_size;
 		if (waste < min_waste) {
 			min_waste = waste;
 			chain_size = i;
@@ -2226,16 +2310,33 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2243,9 +2344,9 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2255,7 +2356,7 @@ struct zs_pool *zs_create_pool(const char *name)
 			 * class because it grows by ZS_HANDLE_SIZE extra bytes
 			 * right before class lookup.
 			 */
-			huge_class_size -= (ZS_HANDLE_SIZE - 1);
+			huge_class_size[idx] -= (ZS_HANDLE_SIZE - 1);
 		}
 
 		/*
@@ -2268,7 +2369,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		 * previous size_class if possible.
 		 */
 		if (prev_class) {
-			if (can_merge(prev_class, pages_per_zspage, objs_per_zspage)) {
+			if (can_merge(prev_class, zpdescs_per_zspage, objs_per_zspage)) {
 				pool->size_class[i] = prev_class;
 				continue;
 			}
@@ -2280,7 +2381,7 @@ struct zs_pool *zs_create_pool(const char *name)
 
 		class->size = size;
 		class->index = i;
-		class->pages_per_zspage = pages_per_zspage;
+		class->zpdescs_per_zspage = zpdescs_per_zspage;
 		class->objs_per_zspage = objs_per_zspage;
 		spin_lock_init(&class->lock);
 		pool->size_class[i] = class;
-- 
2.43.0


