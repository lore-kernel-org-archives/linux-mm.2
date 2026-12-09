Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A408606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oHf4fMCG
Received: by kanga.kvack.org (Postfix)
	id 0D8166B05C2; Wed,  9 Dec 2026 01:46:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B0056B05C3; Wed,  9 Dec 2026 01:46:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE0636B05C4; Wed,  9 Dec 2026 01:46:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B38406B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:28 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CB3C41602EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:27 +0000 (UTC)
X-FDA: 85523510814.27.469B5B8
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf04.hostedemail.com (Postfix) with ESMTP id 0ED8740008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=oHf4fMCG;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798786;
	b=ZwTwnFPsXD4u0vflM3sH3fMo7RvFPFDrPs9F8t5wQL4GLcH5/wWIxDeC0dNMZxRsYAVj2n
	1A1uH+6WadMRCP9dAMCxmdAncLJQaGOX52FGcedrR0NWphUd5z7NWqCpzTXpE9uNrhbrVj
	2NAq4pQ3qTqBxb4fCW4VzL0YpxQ3Gqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
	b=KtXqn1Le/ab4MkUCJv33o9ucx8wuTm6JnIYAhOXUiG6FIKX0ULpGSbDeTBOdgQP/Np8fI+
	zPO5uJjIzlfPwOG4z2hFnvu7GyRktsQDUJ75SvCr95mdGWrF5XayFunh8dIDZg1dQdzPRq
	npZeZIO2TMUPDnmECheeTVplKmlHGrA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=oHf4fMCG;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f066274caeso2722925ad.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798785; x=1797403585; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=oHf4fMCGf9j5lGB4+smLAd5d04+gu9V8ZWwZQQYQsWi6SjEzqFaCqe/RPCAD7bO3rQ
         bfRcWuPavvPdy5mSjqcxJhK/N98zfqH3gZ8R2O2uWh4/hpK249JH9o1vMOkb9CT1Be/6
         /37h6AC6KFj3aUgufRrjZQYHZHReBcs6LAW3M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798785; x=1797403585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=jwRUjBmML3eMAEBvtP19jG0ciM9oKE+InkEarT/vo8Se3enkyJ70l7BpedSqCWYp77
         8mNCFK/1zRNILxH1jWex3mxptV2k0nfwdWhp9XiSzm9IbI7ZadnOzSEC/zXEFSjizThn
         dpcxAtwWFMdELe2n5iCH0pf7QsM9Q0dTCSEvZCEssuWWHw2V1DC2hh5a80icF1Tglhy1
         OY4QlZk24glx2gvFvmi9QlfeFlUp3HK5Xy/E5kgcRYPob9X7Op7W2Ke1pqqwbjxedDIf
         YZ9H1lEsBJTgsXzdYrXE91m7mikz2Nqgsz6jj67jxIa3uERiU4oWJxDIVeebI57KkWfj
         P4pA==
X-Forwarded-Encrypted: i=1; AL+hErEUjneRL/zIHUBaGFJettbAALAT9ov/3Dezs6NVMPKCo0JJCPHHEWZJxpGeY1M94/F78oU7mj0TLQ==@kvack.org
X-Gm-Message-State: AB4q+uHiAaGvRpWUvkXdzRrxRuy3jtwXPyd5O9i0O1oKxJareFf6ZrdO
	MfCNZBvhdeVT+XnHuZ5JKTJqym5z6sQNM3DdPmO0pMmfQNIc5uqOqLfbuvkHU81MJg==
X-Gm-Gg: AZFdTZe2fbPG+25N9ohKxTGZhzeny0/ecIk+RmnrhMJDgbik57inR7snFS83N6MrGvc
	O/bBkzXboGThwZnc4DhL7tFvW6tNGYOvYlte2rm9ED88cuGqqOzWpL7qMad6R/WinHuDKLysW8P
	tz9ztCWKqdhPsUNq4vTLwGyJnzTrGg1QKPwYzNMFefrxOpsIhGz8bDNaZ/nNvPLfvUPItsqTqlH
	YRJd+vW4+mKNxF75QgS0i8D5aHcERd0giN2UiPYWeLUH0PsNJUkQ2LlgC4Wlc8SSbz/r7bGeMhV
	xD/j4FSanwcOFnQZkMapVkXTkimJIP1Ecfs29SEvEhTfUKQb2UVMOvTitadJmHIYpQgChbVEsjB
	Wfhjkm9TToYjXPC9a66WeDMPWpV1pf0r5SzVv40ua5YYGk0YytId5pIvFpgARspXOXYoS+NPb2c
	WceiBMFYYuzN+KzmpZY2b9YALF6THFSa5JFuKGEmk/RZv+ilqX5xrqvoKPbTMWGYIi1MYQ9Wqrh
	XOYW4iiFMhjDUtHBSQdrVciOOw7B87YUp4u5tjIj4jqohm4xaU+zBfp7TVQ2YRFkGuLKHky3nsA
	8Zl4lN2dB6KLndLtuu2C+por7zW74ZgeTTjaIY4Dn57I11P1cnSF9YfsdL2tBROcfyAcT7KAyN5
	dtgqYhrTkpy7Zv0RY
X-Received: by 2002:a17:903:1986:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f42c57702fmr19454405ad.22.1796798784888;
        Tue, 08 Dec 2026 22:46:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:24 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 4/5] zram: add compact_threshold sysfs attribute
Date: Wed,  9 Dec 2026 15:45:41 +0900
Message-ID: <20261209064551.1637354-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8kkhrgig7wcecx8cpohuw1sorg6cw7jh
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0ED8740008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796798785-826645
X-HE-Meta: U2FsdGVkX1+GpsC49pIq0rYdvBJUH+1ODpL7oEWPihOX0xry4pnbBwiFVG80yMMNRE6Fihpqj2I9BJb75e+xkcoS2OjCIDpFWr1ipZqGZf7QMO4Sc3UYigThZG+mSC8ZfmpY31ZObfqyIy8fPdIDnt6yawq68SzKb7pSSAxqlIQpC4UCdva2zsiR0ybtiitpXmipC2ekA9U0pboQg6QVAeWDqVRqpV7+6lGk56SMMGxKo9NopVF4laVU5IXESNjxtqXmOjmFc3q6KUThWKkh/laFo1VT9mHGcEwM2xDOSX6T91odKurbUzpKUeFC8rmVP9w2HI/YgcT2GQ6oGECztAqGyYm25xDbjV3krF2EuVeGRPaIXMq5H2tEWhrw8CLk3YOYO1z5hf7ZwgAcwTaQJGdjfcaoDIPz7uW3TV6YEkJFYnzwd5nT3gfil1lTxcHVzzfs5i4gWoSI1nP47F4HNfbvkNYCGImYqtmG34AFrkSrAWlAU6X4YvaKfzyhsa7b2zX1AR4BwJJVAq3CywVYlgqiKBkaiwnkjipQeIoLpDffCn4ncJ7HtqoN1HV6V/b/dO5jtCTAqkUBiupl78UuO0aVG3P3yBvA7fqo72MC1plMK4AlItK7ZmXhbUzhuCPMi9jKGeg7EIhdYLIM/XNGmJnD1yN2ittzo0o3vjyffI5pMeiBP3jagz9QaKgzf0DTzAFjKRq5Bm5GrFeaBIQJaMV6ELmPXLeiKaTlbst19uzu1QqGWuX3o2L4PvsdhZQfnwVMLq+KoF/IC/OrgaZyekclk19Jr8imvh2VEJt8caJSsKk07Dz3fiFHhlBKy6zQtMEtcDHQfvv2UYfE4R0cXp/1Fz7cqJHbqtPZkB/nLbRth1z9U6runMHL8TmhNHt4pdkzLG4eOuPdOX0r4Eke1DD1KYPmX6+xUl7fbqfXW0kgpXIdxFQH+WM8/nv+awHuX6tUHsh1G0HbR0Zp10v
 LUDcekD6
 ebBe5edZBWQ8tkbSLpG33Oj5SCyYCnaXRnMoK4Q8bIeLLMi9X3ieSTkfmV6i64IC5sPwxM984hccvnmCpefU/JI97oztZSf7Qkwn6nDa3nL32fAvlS4nTc8LRryNy4d8QB9au9uzGBNtF+Wd0iFnm546HFoy8AEwdkrPYcBMjG/zv233P51arLSXIvSJdR/ruVqZkTAaOCSvpW2zZJADj8ImaUXy0GbYcrJ5slloDO3bQQqVrAeUGsUnll5XIzSoiAhRESDqT2f4fYwi+PT5R5amTmw1ZgIwmuJ7S2TLEfHVUlb9NS2yb+2wvx8Uwk1tcsdm+EKagVtypX+5HodZeE9VbHSGERXxJDZspbljEpEfNO6JfwpwWxgeZtDvtnLriG+qQXCOUiegnKLjb2dOitSSlwa7s/bENOx/OU3p8J9K0UWiwb/5g2WrExSptvNGy7vE8YhseKhw7VfcbwldNe+0gvdFcV13ilZniEU8epPSJu88m4h9gSkYfYwb1yXmHQleRQ5+6X0Kz4O5Dy/DD04uwpZB3ZVEa6KQkpkE11zaGHxGGmjD3GDhjUH3QaAQPdMzTNnG2Usng/Qpa4DX5PO0Ig6DZ+FVOJQAaAunynwReEdmShVlVR8jtxGel9AWuKz8Dn2hgCcX/XFCW3CfpuBqf2RCTe+x4xHIw3MihzQRPyWE=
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


