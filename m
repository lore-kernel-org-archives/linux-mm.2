Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAD21606A69B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KKfHyqZi
Received: by kanga.kvack.org (Postfix)
	id B01966B05B8; Thu,  3 Dec 2026 05:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD8C16B05B9; Thu,  3 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A0636B05BA; Thu,  3 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F34A86B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D3D701605F5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:33 +0000 (UTC)
X-FDA: 85502262426.12.2FF4C29
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0698740007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:31 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=KKfHyqZi;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292872;
	b=dVMdkMMiUQm6vag/twyCddFZ4QQjfUo1JgesgRiwI3dB+4bLLw4crf6p8NsPVpigHOEq0i
	nesV1ycL0Xi+4CW0uG6RNPfQIAI+/5bgJXz1Od/ysHYVzOqogPGNA3Ktjp6K74OnJn3tjW
	oPakh3+aNaTYXesC0HHCyoriu9Y9EDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
	b=B1ocTDJ9/Yc5fPwS2DLNrlB9/PPA0GudGg7dyiERwZx5vFIYxD66kMqL9Dwg+Ncu+9NFej
	gztIkjHI3sTTTW5mLZLnMlfE+rTJj7y/jlJMgmZZxr6nEoWGHwhzFgr9h0g/8kCg8r5wMt
	IjmIq0qLKxutwui4dZwOob967TaJNPc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=KKfHyqZi;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11457276eec.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292871; x=1796897671; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
        b=KKfHyqZiTCMhvsfgO5i5uYoTck+9VwQ6rZovcrqgz+PQBVVcMJsLDBhE4B6pQNX4hp
         PgxdFS8BxtEFeA00b2ScVdER37GJiVgJ+r7RVm/UIJ+OMf7SMzKLzD3Vqf6/2N5AKJWm
         //OYtk6TkLslr/LINTXxJHG/g1x0aD+1T1yJI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292871; x=1796897671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
        b=Mvx3CzoaQTO2oarvct0W44/ibHWFb58KzTsw5il8C1HiTr/D+VDH6dquzWhrqCRn1l
         tBDe3mfZPi4E4Q7PRdkDvnuZt+AWufUBZ/epM0apIecPuBoAjx6g77lFTbvls74trovV
         YSom5M4CkVq6L/uUQrGktmG+3yT5P2ajYWEffUDFFTnIa2PLHmOYWYYIfzm6FPjKu4UI
         CBawIirFNlhAzHgROgy9wWWgSMbE9f6RVFRz6xxYgcV6KYFEfbXZgicF0mq6rtRKnPUJ
         Lwj6HIqi9AU8uB6eXZx7sC2lmtFo+0XwmtYfTfhYxK9hX8g56t/t6hxmx84nJwKGPe03
         yAIw==
X-Forwarded-Encrypted: i=1; AL+hErHKmIywGl+05BWg0HfH42IVrPgLXAT3zmRv++J+AnX0mn8BOce2nkdox8SVuiYzF7mLz+Jk0fkUMw==@kvack.org
X-Gm-Message-State: APuU4Z/rbrlg78CRbei+R9WG9R44hUxn5jDlEbbIXut88TiPCD88BuuS
	7IPLtaWV7eX8CgfdP/sXjFCxw9FlUNmMJpPcR3X0IvandwTqhXiQLO9PfmKqEzE9Og==
X-Gm-Gg: AZFdTZfakz0r+LS/u2k1OtULt4Z4K0t9OsqgLzWotCCRhDgaYQPjH9xhcMZPBXwD/jI
	pdWRyKJ6gOsowbF0P+wu/8HQG102r9j9eF2oK/GxIAIE2oM0U4yS3AiWbFfNWr8rcqrqRNqcJ18
	VkMOi0Uete1sw1qbYqX5L+thLnS/Fj3oogpSfeimMB4KDWGMXzEyasgp4i7VTfwHQVcOP4R+GvR
	/Ch5JMjrSN88cja9DOIn2scyWoFzdo8VpnI8gFeRW8WTnfybms6GRvs34uGobew8FETEjBFPGNq
	9oXhT9f4DUCNgKtpos0IF2DnnxNhfrFUYnk9aVQugdvTP+FsjeKLhBQ+gNGd3APDRCQxjxRWZAT
	C3eL5PRdavFZ6Opjyrh+Iq4vuYMGN+Bea5luIz1WvFsDPdxDi7vYJQy9STEoc8FMYQsQcXpBlHE
	z5aYfkOoatHVCCPqfW2f4gULhjRcNvIHlE5BXU3cE2741/Gef3xplxAec9Bfo9zvFECB7DoEocO
	AGgwSecCqrXAYQNH8bdOBr1WoBDQKIBUXxioQkrwi9V+y5iR0Ue+v29uH0zYUXxfPMm5x5LRc18
	0huWcCWRo0X+UX7wBZCfIU8Gm685S9U2MW+lCCOvFzQZ2GlwUgCiwQRUDNCLtgDbY/8L+0+455v
	6e5OyGigkdmGQ3s7JlQ==
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr38096398eec.14.1796292870730;
        Thu, 03 Dec 2026 02:14:30 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:30 -0800 (PST)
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
Subject: [RFC PATCH 4/4] zram: add compact_threshold sysfs attribute
Date: Thu,  3 Dec 2026 19:13:37 +0900
Message-ID: <20261203101411.3609533-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mabrrsqb5myphuaf6ncot6rjjbqsrt49
X-Rspamd-Queue-Id: 0698740007
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796292871-736676
X-HE-Meta: U2FsdGVkX19OjGZ2w4sIL8sXJauSZlW3lveBTtiL8Ie+SV6Viz43W/xxMGzhe4huy6qR3twfll0+la/OH6dH9tPqMZCUS1DVUM7MOvP1O0Er8Bn7Ocf5DZdeBVo848FKhUmeCR6qHyAiCEER50Egl/2zm86q2T6mweQlFdFFX31DDPuX2iXwmtur4PhwGWH3LO4+T+T6l3K0DptnqBzvrlOjTm4783nKg+pp9wMWVlhRqcXbM8ASaS1Ygqlnel6LOPzdms7o6ONUQq9MfW7wC+AR413yxNCL48dqwaYLMqpO1XGHfxfRBKZRMT+BFrvrJW8qyUQqRFNymBltXIr65lgGEjLgwSEKajoVpXEKr36PttzCh/0qI1TzVmx4zdNoFs5RXDViIXlMZnuh5pOGp5gYolGs0Wd+bgQYnJUpZYMgjWurnXYIJkVa3R+5QDFWIAla6TWmTR5emCXVtvq4lmlZSa/eCvwNxcBtXZiIoOts9d1xvEQVKZgKSrABb0TrOr4TVpiNOt+n9VKUsTVENMFWTjuRuw3JWfIJLNIut/ykjSWIlDXMJVvFqYwibu94bZj8AEEt4O6zh0D4YqtPl4Ky9RjUw59tvo4pIKcmGczA57FcaXIWa7nBJ/UMmL6ZwOpCk/S5wc1VtqJfWe8BPciiQRrgYAI9NOs6Osh+OlPR7JR9xu5XmgkZwAjW65wQQAuTBm1raT8wLASql+KE+WJ76klZf4IyovBbo7isCsPz6yLOUYnUlLnrCUZ/o8BZcc9B2yPFX40EjGCAvKP/H3rafTLHQr4HFSrwRtbjMTwFyLB73nbEo+U2iAdMqEHOW1V9ckw4uP8KGCUzqI/CpZi1ue1SqtOB+9/C+EjCtO4a+lGCNGc21pJJcmDhC03ZEg7LkrRKDoD2vvf+lL0HjtLE2eoF1nX5IqUBRlkW7bY+qheEF66fWP3lIUY+o0slmFuSNiAKQ1SH9utZz9p
 iWm3Ov0i
 U7rRJExEqPAlPre8XE7pEjBgr3L3yg1Z4fXvkDFnLRK7Eqk3mUj7UbqYetkm2aYhMIwWFWxAsmNoOU3mMc3NvYGImP950bxDxcJ4HJvgB3OSrQ1s3cIKtp/6k61Th7+k1AT6V/84UuaDCycsx4yFTS3/0P/88EkdbP9aCGBxaUIikkQZbkrnBvfC6LNc2Lvn4sj7K09ugpEWMOhYkgBjecmjC8jjIrV0KQAMeSA1Bfy0Yo+Z4yF61ivQpxCsMxITiEZ04PpHpwGFObYb88uhFO0TenTu0tKtEROwUKA0eSwB9nUv7qkCncDc7jm+b64ffR/9dGVRb2C11Z+pcdmGaWjWdc8VkEkQccr/rFMitu3c52lp4nhztt5HC9fykNdHHerGfSEhRWOsIhCAS8hlQNIBDm5eUuDz6G01Ksfdm7nrX8L//o83xxVVHvlTHCEbE+/tB9nzAvSxEI/Y44Lh9yqNTEiFOiQ1jiIwAGGxTa++LV8hlLsGKJrpebYrI/zHVm3H/CwomKHeq1IHIOpu3nb1wFrBRM9+mmlBlRXyXyA8EJPJpbCJHwOMqWnsKjjOYVEdrZRnEu8wnmMKf2cTdz7Eqqs/wWf1e34QNgZw1KO4YByx/hPIF0noMvBrtfLeaOtuVvwhrZTSMFQ2Fp+4G5yjdnfZJDP3Krj+o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a per-device sysfs attribute, compact_threshold, to configure
zsmalloc's deferred compaction threshold percentage at runtime.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 Documentation/ABI/testing/sysfs-block-zram  |  9 +++++
 Documentation/admin-guide/blockdev/zram.rst |  2 +
 drivers/block/zram/zram_drv.c               | 45 +++++++++++++++++++++
 drivers/block/zram/zram_drv.h               |  1 +
 4 files changed, 57 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..84a924f4e8d2 100644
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
+		background compaction. Default is ZS_DEFAULT_COMPACT_THRESHOLD;
+		"0" disables deferred compaction. Can be changed at runtime.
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
index 36873b655d66..058aa089a18d 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1962,6 +1962,41 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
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
+	int ret;
+
+	if (kstrtouint(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram)) {
+		ret = zs_set_compact_threshold(zram->mem_pool, val);
+		if (ret)
+			return ret;
+	}
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2062,6 +2097,12 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	if (zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold)) {
+		zs_destroy_pool(zram->mem_pool);
+		vfree(zram->table);
+		zram->table = NULL;
+		return false;
+	}
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2898,6 +2939,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3038,6 +3080,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3065,6 +3108,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3140,6 +3184,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index a3fa6e3d007f..86a959f594ae 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -143,6 +143,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	unsigned int compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
-- 
2.56.1.987.g2ec0ab4260-goog


