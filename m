Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8B01606A33F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YVKkf83M
Received: by kanga.kvack.org (Postfix)
	id 7D1086B05B6; Sun,  6 Dec 2026 03:49:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75AAB6B05B7; Sun,  6 Dec 2026 03:49:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 623B06B05B8; Sun,  6 Dec 2026 03:49:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2F87C6B05B6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 77DA7C03C7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:28 +0000 (UTC)
X-FDA: 85512934416.04.FB7E3AF
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf10.hostedemail.com (Postfix) with ESMTP id 934D9C000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YVKkf83M;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546966;
	b=nrF2T894Bze3iIQQ2pI8Ecv0dCiBxQQJvYFk7Jd+wqJkBImmihTgHtRsqUAzdPwPuSEdZ3
	KJnhfJoIBJlWcrD0x0KQ1rZZ5cgynk03muPyvSsm9Xqb8VNj1KWwGQQcp2G+vBtmSgn0i3
	9ovEPRCMrdKaK9SuphSZj6pPYkmwfEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
	b=3geTgGb+CHxBDl7tx1bY3SgRyjoGokTDLPHqIp/qh85+1SeCsw7b3PdcpAspCkqd+P+zIN
	WDEPkRz3yps76y7amvNVL50fUsqMZYXD0kDaSaUeDbrhbu0jeEW0NhXJZdlhN1f7NVZ0F2
	9l3o9O69vH/iyQafYeY3yM4zih+I9eg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YVKkf83M;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso2928446eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546965; x=1797151765; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
        b=YVKkf83MYN4WnqlAeqgANuOsjQDXIscsVZ8iyGxaOZc45cxpDSKoUHokI1kNdUtnNv
         XCnBUXYGWCzceJHa6ADP5+ZGPo9Eao4xSqIIUeW95q4pXwdcckSlR2RlMPr23vk8SvVi
         NztmSCUZ5gSRtwZoUfeQAoxwpuK1lWuy5ZP2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546965; x=1797151765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
        b=TkbIZX96V+q6G7gdF7u/uwhEfPDc9ug5L36UcaVGRWHOfZnZB22KASDN7zCq1vpyjq
         33840FQFUibz6paPtAx3pQsv+55IsjL0FPXg5m3wyfF9ykQl1RKEbxo+sOGFWtuDSIbm
         wEhcS8o/xUSAlCyg4B1CF1N0Sj3mNjOHqpJP24yfd6ayxIhCkL6k19R3Fg87ljVesooE
         fE1pLw1SjEXy6SZ3WmC0BG/suTXDUgIDsSW4EFxHTs1BcruIi5/71acl66j6G/jv7PYh
         AVaHrLF4ozHoF0ixDWDwu5y7gJGrDehql8GHljIV/mXFpMSK12/hWfwUCONer1U1jM0d
         9PAA==
X-Forwarded-Encrypted: i=1; AL+hErGWLundXBKuqtHBCkKmCzEdhgHKjDpYoa2RU5xB81xg/OYv+nYViNPpVNoyyKMNy1ddWWnT4N+saw==@kvack.org
X-Gm-Message-State: AB4q+uEZIntiQRvrdWItMps/VC7BVKuaxFPRNmMBWGPWNWUynr2PNRIv
	uQPZZvP7oCw7g2BbjRBlA3Ne0KKU9xV0h/Wt13Nsm9FwY87GpPKgpb57B5vAi2Ckhg==
X-Gm-Gg: AZFdTZfC8h3HadxuDxrD/7bBiNSVRJbtt/bgdgQQpbKDmZz2+az+98gznzi+zCCCfMj
	QPmjUAki1HtOhl8KJg00obR4ehTbIWuT2ODf7DwTjLjzXmH63YCCp9a5v9/4n/F8w64th4YgSHm
	1nYZ7h/eBrdYeX//Ks/qxlilY2PyOUStyVO+d3PulCZNAkvDkKPSPIJxBV4/kvpSguByKSxYv9X
	LewifVxyuT6QOdifR33ziZj9z8R0pmFVHMl0RjgEx2iPOQKG8Ptaz957c9VrUqOde6CqQMT30Qk
	YQQ5USigF8aHu4u7q48G/w4kArK0auycFcrkA1B5jkv7JzrQ8VKHhm8Ak79o+eDhmeUeGXR5DbU
	/NS+JlnLVcU3EqbpeMzV/C9lQVtk1NRh6FVxuZtZnevBORFhQI5bAwL79TpPyZ3oKlHksjFdWvd
	o2xb++Y9TgB1rFMBidLuq91l8XFa0RbyVPAiwflYm0dH1w/SxWN9mTN3z6ivE5g+9MJN59oPT1u
	l+Ri3fABek0lzW5Ddw6v6IHaUyXw88Uw5DLzZKr6436Q8NrMrLag9JkumN3U7h1aUvgxVUCHlwT
	ta76+mCZ+A2xnZlQo80Je0KjOissU1ZCMJ5qVMgT0DhLA3rFvxI+NnFJ7dnvHm1eaWstcbDAk4N
	xCO6YdyPd3tzeeUNeGw==
X-Received: by 2002:a05:7300:104:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38752154100mr7126802eec.16.1796546965380;
        Sun, 06 Dec 2026 00:49:25 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:24 -0800 (PST)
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
Subject: [RFC PATCH v2 4/5] zram: add compact_threshold sysfs attribute
Date: Sun,  6 Dec 2026 17:48:53 +0900
Message-ID: <20261206084905.2849666-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 934D9C000E
X-Stat-Signature: ydxiim1r9qt6k3e9pby4m38xeigh9eks
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796546966-940245
X-HE-Meta: U2FsdGVkX18ymQRYBDJAdXTV21gYMkvLAdkHAaIMUu+qFNAnkjpbXgGywp/TlI1avDeCXnxq6l/z2tlweyD0EzZ0J1Mz9Zg9b7ciK0L0U/TqxY+/MsHcVvOZaY7c2odCSvV8nYxtlI9ZwgTFypTkcOJUgpLyeDmP5M3EePz432G0zL7/lWkMrP/VgFT4CD7fJDi1YOpbb0VYowGzBm3vFc9m6PRlxaFp+HEPEvwqpVmKbZ14wD/u4cXW7FCQX6uid5jXIS5cxEj/1coIha7EIu8329aMYjk8X+l3g9xSbX7tg+H9FBGqvaVL+Uz13YzsYNiQFx8ByglithiJUZWBRz2R0VixWbBRpuwK1DVxjxc6dQdgOur7EGSClLYrQNh530jg8saSO/tV4kRcO4hwi3L9Ks18JvTzMk/PYTDX2zns8WM3ovoux0sVtMQg4vAptukuTpIASOYi4VzKjcnvuHt/yBlMCQxhiQecklSYXbNFSgu1GUGBI49Iv0pptrIsRe2l/0Kbn1WpDc03G7Q5TqpXLMRjOFXLfYsr2DOTIzdF735B3L0DC8Z0p67ha2+ECzqXwr2NNH0HmWN+4P9NttlgstTF0j/GVgiIgvRuzoXVEWgJrZRXjal/hXLX/Df4vwMVM4aZ8Hv25KAHyXDmlRtwzBHDZX/09IIdkSZ6jYPUB1oV8VGLdlw5iG9JaAfuVsweiPxcHg0FloDwfxOW5y92evxFYTOqLj/16iQzhfdvQyKY4qnBVRMIKb/YHXlNFtW/VGFGoOuQgyBS2ujxkKUzAtgXUqfncgSYbcVUR0pxJqw9+mojrSr06WJL5Zq18OQHATv1+/WHtGHqiFTEmoX/IF6bWzx8GRCDtsfXk0KZDoTMqpCyOl2SryAzs0hmsVL9u9W2syKE3h8+pROGGKmPXj5x4yCQnbdob9WKzt4oMyUXYO/nBIIhmrQS6zQioS0oigLa9PdtGOM38DK
 Y6XIA2ns
 ikELHjGI1qGAntGBH7lMCpBTR7eFutCKaIzTlDFkNLwGrMNaAJMayUaoWPrDDCapHmB8R/MYoGrGkzxXSai75apWCCF9jFFODh5PlbgcuEyoQV1IEyvXlkZlFFa1DHfqyIRuTizDXvtam1hooY3BBXL3SNiIZVi2oEbfqBxyt9BNRmgjFgyPyUtmpVuSQzeyP7zEU6k7rJmWaPK3To3JKrbwQ2zx8o7ezH90vEglXaw34ZF4W1tBq+pqP2sRO3wEFBZWWbezaCyTUzWO/ugVT9ABaSyhb+wZzLGOcsRr8tpr69OlSpJ3zdZWlkhdyhJAE3+iF5NGXuRkQ+4HD4go2Izmh2crVaWUvXd7HK/mK3q89sU5CPsP228gYyMRlAescfl0eSmULkWvdjZooIl7AkiWQF2YDgpVHA2k1m2WDBr/RhZelr17Qg3aCIFLCmzcAx6vEMqkvHWlwxcwC6pt7Cpn0GzI2wkQ8rxUIdi6InCYprJbTtAqe8MC4k0ABp43/9L+4zo3hjEfsBTyQVUAEU6W75eaiPP1z/CVwZO0tiWJKXTZGbBhxXlLPq3/wH4TZgNZsCzK4CaG98xoZjuxQcsXfegST1mMgh3V9f5KymwyK/Tq7hDVHpRhH04NXY16/s0H2rrRS5E3wNlJ3SWrhLhpN7Cc+Jz3RVB/yxGfdSF5M0HQ=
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
index 0d585f01e7c2..e2a45783e111 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,41 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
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
+	if (kstrtou32(buf, 10, &val) || val >= 100)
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
@@ -2071,6 +2106,12 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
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
@@ -2907,6 +2948,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3092,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3120,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3199,7 @@ static int zram_add(void)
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


