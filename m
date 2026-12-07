Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB2AC606D997
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TzX+q1IO
Received: by kanga.kvack.org (Postfix)
	id 683F06B05B5; Mon,  7 Dec 2026 06:59:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60E9E6B05B7; Mon,  7 Dec 2026 06:59:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524C66B05B8; Mon,  7 Dec 2026 06:59:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D79B6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:20 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9ABBE14087C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:19 +0000 (UTC)
X-FDA: 85517041638.08.B072BD3
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf17.hostedemail.com (Postfix) with ESMTP id B2D7340007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TzX+q1IO;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644757;
	b=zlLiUB22UUFlDP4kks07/1z+SRMSEvrlCCPLVSyhBNyTz6NHtp/kHpv9H6D0+dwa8Gd9mT
	YQB61oVwn8BE//OJxsG3ymHFj3zPx0SRXmCJehm72Wgs7BWPomPDW9sxnpkndRH3MamoPF
	mcBqpMTkGL9AptVePiquNZ0H1fsgQjQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
	b=ZRObrkTW9O2KE4ckiUFo6Crw5K5udvbYqxK+6NbC04SaBZb6fst0opjWTGyglfMeAf7/Oi
	uQ/IfLJz7g0Oo0PTbbdOmIyxGNf57xaBL0EcnwToLzWSR4p5Ww1GB2ij1uT2RpU9bL/IvS
	CM38AmRGjtdKgd8qzKD7iDia0YY1DDI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TzX+q1IO;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so4938620eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644756; x=1797249556; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=TzX+q1IO41Fi3nsSzueiR9UszRMt53nRopJe/ARcxry+6c7rbqViMHVs/6FlzCpQpI
         D2voWXbL+4oZ5KAWALwjw9tbXlsh9Lqy582qFI9gHssb3u0/p/bHlNyJPqry+IYqJ3N9
         tW/hKGVnTUkbMzIrb6VRKX4f42EgGno0HUpF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644756; x=1797249556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=i206E9F5gcl0z0qr4cyTHGmVxthPKbfRUzkq5jdzihHanpGYuFrJnMg0A24h8OeQXy
         40XYm7+lgWDhI/AFvk7m+Lavzw8vL6ljU+p9AP0e0qNeDXfoyrKf7YssZKXn8h9tMGH7
         NF3hql4Q3t1XM1735ky1XSSTbgGeVbxMm6ozzuPrl6VXjz2QjxBCKmWrDX9TBF3fa/Bd
         0TeNRbgAjE7/NUUoHcUgr6xvAsDW/5h2ciq7F/9Ns4kxVoC8BxEfA+n4s9P20wvD5Gzv
         WsT1RVOLJnpsLgDLs5v86azmJyv2LZ7mJTQwcoVp35o0LAjiogR5FzakVQBaOcbruLLC
         MO3Q==
X-Forwarded-Encrypted: i=1; AL+hErGK2rXxzoPHRBkocwIKwVbJk22MZ7t2TIj2i492sNyVxbEm+PrkOHjEskr0OaiOvN0T9zaDPz7wVw==@kvack.org
X-Gm-Message-State: AB4q+uGgYAcoXGWTzZv4jgJc7tQ0kHCru3JKiehVwYI8JqjmoktVppSl
	dwaC6WXxR3BcEcGiCzw/9N7dKXwTg+SMxPmGbrKyoB7ptFu7hBtFDFqV6Tde9oOxNQ==
X-Gm-Gg: AZFdTZeFbAz95mB567moOZKVf717XaOM4+1B0ZhMIO9U7LyIWNFjoNEgn2BAce7wKKP
	yvOjR1Um0P56Uf2VzeWz+lIfXFhA0P7zhMhO3DgB0+X2jRr/uU7XVOEC1cF8dW+dSaJxNt+XSGQ
	l0eCaUAd6NMkGeX0DmLnZwPU7dQ38D3zoS04Xua/fwWgt2V3ROLV0YGYcP/KLR0eyTl5ggB3rSh
	+ytdTAlHrfuCRXm+pC+7/b3980OfGV23JL0tmcR1M1N7Q2oG55RCr1ZOcCEXr3f5Rw3jYUZZ5q8
	I+LFle3nbOraEYmb02y614klviFRSrJuhtwfQPSEY68jT7RmzFENZ5qRIbnfv9owVMD7rTQZULc
	zxvOBAeBvasq09K9E8vD2DenZgDwOZTmseP/A7wI32xmCLIKXG9UetLziicSz/pM4w98b4E+IiZ
	T3I21vgz1vAG4Du0s/KOt5ZlrKcU/2XDr12fcJskKhLXG0FkwXnuePlm6q0LVLtI9hOaRdZ5Gvn
	zaAXBUT4e1pAwZrKOsrM32h6ji+yOdxJPE+lnAHyVfJWz04wqsdoK2I/AqIdSSGGRUyxKCOr1Ky
	thXGB09+RxNod3EQzEF9DoxVIgxDW2Av312lp5riVcqjkuPFj7IYK2nOZ46gtvjE/ICytYzUpVV
	ZB3chUFB6IpFxLgz8dg==
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr10347477eec.10.1796644756406;
        Mon, 07 Dec 2026 03:59:16 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:16 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 4/5] zram: add compact_threshold sysfs attribute
Date: Mon,  7 Dec 2026 20:58:41 +0900
Message-ID: <20261207115852.49249-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B2D7340007
X-Rspam-User:
X-Stat-Signature: idq5z53pj9bywe93y1efajcuam4obpqz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796644757-316631
X-HE-Meta: U2FsdGVkX1/WpnMrQxl1iJWmDRiQ0EBB7D5rD/v9V2WUzsODsjmcOuySMeWoN4Z940UUH0uWYYup9gwfHcWlg+o/fibJ2k+4i+r6dDOYVDKU2fKKMcBSiszNKenLCXBVNaKQLYLm6C6X4vb96/FgR9wl9cXQkkjhqi+SYGt1Hbgp3yhZqv5M1D68P8L+eMBi4gi4iOhD7+QMxZ6Pw0rP7k285qPEkPb2/6O5uP1AEdUr9aZTbxrCeFCQyxAztifCikj9GcrHH5If42wxHqfykxF7kMqCL/SwI0THpaCEY/GBO/WjmVA1hUxAk4lowGVQJdapww59CalHY0y/TvwUSjpCpMfhcelrqKLgSv/4iDiUWC55ZLlW5/vny77069t3pcdthBuj1RDs0N4YnqRZaVR+Cq9eurpQtZyXTNp9yg+UT3bFG83+sl2JM+FRP7/rh8TddVF8rq7IJKe7oO2I8yaFRdKPhBgQMIFRM9lfJUOMJT2A+Nao2awCBg3Jhxso9aT2f49Oc4PdGBGW2az/RXqd/Dl6B9HzksExPkJa3XihNbRcZc1+AOQ9/RfFOYcpXNeIB4tmM2CNfxGhb8UfaMAqB/vLCqjA1/mPh+A4eig8/jFRA8tmgtlwS/kJAT1B070zR0RqEGtQSpt0tg/Sr0SsGru46f/LlzzSRjnm0X6mvdn27CRR0qVMH0PR7wzunghhDeqWndrubK9urqTr3xovzsezbdi7XrRoNz9fGmT67lq3ifXrH/uxnlSBx0pD6mdwwq5bIbEHjCZ0g1yC1ObziZA+UGZ8ivTB/oUFIG2wiEBKp/HCMArs0yGijB13Zok9pdtTBbfsRyRz6t8OZYbXARaP7iQ5bK9FiOD8JjU8oAzGYFoB0ERlvUXjNui7Am2UdQVly2BwC7rM1v7PDXlF0UrRlPyScI6vy7NzNc5Sjh2xEZwgW63WSxnitKKw8kQyJwtxOH7HGa6sUGZ
 KIl+qQ/Y
 tpBg3zoxj/MVUKlCCmpigLoGL7FbE2T/0xqvVjgVDzQE6jTmuFhyaOGz/YJ31J9Gk0Rg9OkEW5IaU9X+dzrTga8WPM32/Rv0jueeeIaed7btGUZtsq+kFZ2bzoJ+cLXrEkQsr+mkUL+5uNDmZ9879S1F0QGxPqqbObZObQGG1aOnKLwtxQaUIsYvWP9hx9lRGaIKpADcAE+4dT0EQ378lm3jTXsmLqt/Z71nKbHvACMyt55gyQXJXd7GWgLbK3gi/sOFy8mQFWAe3rQt2PfoV03ZC4Ld6yKcNUuR8M0GGXCkiCFB1PRKgsE0JZkrEZgugZrT5g/tNjPLDWNdtp7SpIYCr91VLrKzZRubP11XOe3s2ql4CJAtAdyqGLr3J11hBqSM3XGAY6HnpfkHQeELWMJj0963qwWx8rXFpDnpDrsSEtl72WkDBDVZP2xwZBdXYo9af5CF18gZomljXEeOB0R+L7jggchFeMk9oYSu/EWgEXC8swuwqtUuRgw/zRUaNKlGtv6eJksTjfrHD83C0RZue4/XVK3fX/4rdqLsMIGyTcI175uwjYV/H2O1JhbrJuVgwjzdIZPexAdXwPWwT0wBmrVtdRW1/9srNlea6wDRepeFCdHduVp3kDNsXHO14kKKNx96Ke+JJdCToTfUWljRk6XgMKSm4Nv2eYDoFDxvrGwo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a per-device sysfs attribute, compact_threshold, to configure
zsmalloc's deferred compaction threshold percentage at runtime.  Also
disable deferred compaction in zram_meta_free() before bulk-freeing
slots so background compaction does not run during device teardown.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 Documentation/ABI/testing/sysfs-block-zram  |  9 +++++
 Documentation/admin-guide/blockdev/zram.rst |  2 ++
 drivers/block/zram/zram_drv.c               | 39 +++++++++++++++++++++
 drivers/block/zram/zram_drv.h               |  1 +
 4 files changed, 51 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..9b3041d71407 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -57,6 +57,15 @@ Description:
 		allocator zrm uses. The allocator moves some objects so that
 		it could free fragment space.
 
+What:		/sys/block/zram<id>/compact_threshold
+Date:		December 2026
+Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
+Description:
+		The compact_threshold file is read-write and specifies the
+		zsmalloc pool fragmentation percentage threshold for deferred
+		background compaction. Valid values are 0..99, where 0 disables
+		deferred compaction. Default is 5. Can be changed at runtime.
+
 What:		/sys/block/zram<id>/io_stat
 Date:		August 2015
 Contact:	Sergey Senozhatsky <sergey.senozhatsky@gmail.com>
diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b127..0c18b7fd144a 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -254,6 +254,8 @@ compressed_writeback	RW	show and set compressed writeback feature
 comp_algorithm    	RW	show and change the compression algorithm
 algorithm_params	WO	setup compression algorithm parameters
 compact           	WO	trigger memory compaction
+compact_threshold	RW	show and set fragmentation threshold (%) for
+				deferred background compaction
 debug_stat        	RO	this file is used for zram debugging purposes
 backing_dev	  	RW	set up backend storage for zram to write out
 idle		  	WO	mark allocated slot as idle
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..87398c6bba90 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,37 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
 	return len;
 }
 
+static ssize_t compact_threshold_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	guard(rwsem_read)(&zram->dev_lock);
+	val = zram->compact_threshold;
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t compact_threshold_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t len)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	if (kstrtou32(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram))
+		zs_set_compact_threshold(zram->mem_pool, val);
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2046,6 +2077,9 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 	if (!zram->table)
 		return;
 
+	/* Stop deferred compaction before bulk-freeing all slots */
+	zs_set_compact_threshold(zram->mem_pool, 0);
+
 	/* Free all pages that are still in this zram device */
 	for (index = 0; index < num_pages; index++)
 		slot_free(zram, index);
@@ -2071,6 +2105,7 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold);
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2907,6 +2942,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3086,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3114,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3193,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index bcf4280940a9..3abb1fb1cad8 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -144,6 +144,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	u32 compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
-- 
2.56.1.987.g2ec0ab4260-goog


