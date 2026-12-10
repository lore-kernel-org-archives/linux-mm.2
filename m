Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD040606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HL5OF5xo
Received: by kanga.kvack.org (Postfix)
	id 802806B071D; Thu, 10 Dec 2026 02:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B28E6B071F; Thu, 10 Dec 2026 02:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67A216B0720; Thu, 10 Dec 2026 02:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 203F76B071D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:17:33 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6904A120653
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:17:33 +0000 (UTC)
X-FDA: 85527217986.26.9420CDE
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 68B3E140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:17:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=HL5OF5xo;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887051;
	b=A0/Mketw9chr0qcJz+Mbs9Ge2jsE61XTncHngkIetWcGoU6/u7IsC+JGSfg0s3jMzhSCbQ
	ueYP5/Nq0IFUmQuNVXi6rInwDYi3VxREgofd15D1/9+r6D7U5SFEevZeSRfuBnKEw/iJYa
	vqyMkUDsECeKwhXKB+U7PZDGUHLD8JA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
	b=z6fq6E0l3fZsFPXAaK8O0OKscrj3BK0GP1ixz9inHngROBW9yHERUEwnPl2D5j2uDsMkIM
	MmMgZNamfeHRn3u5dUvw3IlE800e24Z9opaata01OiLes05Oq+qwuDIt/ONgniXWoiZ2iv
	YIU2zDV1738oRqg/HI3ikc6gnKCzvrk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=HL5OF5xo;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so330316a12.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 23:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796887050; x=1797491850; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
        b=HL5OF5xoAY80Fw1SMFzHnnrfAg1La2F3jw1XIrTaJL8n5Zx1v75Ur2Yqgar5+Shp20
         B03F4ioOwgTq8QYxu8xvdNuJYrBv0AW3xDNd8binpKBOqF+o7GIyVi+4K6dW+IveH78M
         yzmysElT7LJvwTVaADHMUGwjepA4tV2z0TWA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887050; x=1797491850;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
        b=wsV0fccfIDcB1rA/q6SdUBCWIW6JW3V2FCMqwUuOtzOv5Yqk7dCROaXHSDsgLQrfNb
         Vl/1mFxWksbKpuJWM+Ci9zBoHOFSw8VTa66UmGr8IZ/aRpRcUh6ruJ7yW3yOFSEPg4Uo
         xr5565nWtL42EFce8NgSh4ri41jHciolLkjvPe5aj5Kar+84TbCJtPMLrCssLvj80BXl
         5zU7Yuhvaa23MH12cg/DMUA6exhJP2fU1tyzs4T269NMm9YDiTp6Sm2glgcIvx659L7V
         3XQWCI1CosG+HlH0mdPtxZALfgz28a3u8avOTJ8VMM6Sv5KUizPE1LFct7yxkJK1tT/C
         vOjA==
X-Forwarded-Encrypted: i=1; AL+hErGOQRLuXX9Y18nF4QH3rUufjHRozHlMfbVHRXQApwzSd81E+BSVHhTVENR8N05GMXkQZRZ1+CZfyg==@kvack.org
X-Gm-Message-State: AB4q+uH5kVxh2jgGEYayHNNiMEqv50oAqJDFMzaOyDOyHn/2IAbHK/Qg
	0YsKH79nJCV3Jrtmg45ohFR72qPgSFOBCiJ8pfVEZo/NJLANNoafaQECTKQVbA7u0Q==
X-Gm-Gg: AZFdTZdNkeB2kMvMJwz8SXgM1LkeSKqI6mCQhAyij4KLh7Ghn6IYzuiPgbUSmJ4YhR8
	b4Mm3/iGiwVbci7GNwETjdjVSCr3z3T1VDrvMVM3x04ptXHndrugQkK2ZKOK5qH03We56lRnuF+
	bsUdeYlV9uR9Q5ia7DCvwxll9LC1npbtnei21t1qeSx0P3KoN/Nb1M9DfJ53NJ6m12E1lPsL0eL
	OhRlufZWV+MWVFvwWTc4kC4UHxz1giVvkHLWDv4DcqERfWpknO3q4HophLVPYZRrKwc6yfd65PJ
	5rbATQehSH0NINWlgcYwGCMDv8Lnn8gkwFMrjNoDYwZwk0/UOY57tivK4r95BO0Z+Yj68AwXAvu
	EG0YmVJJ2hhzJrAWRqdXtESa2ZuSmCRG4AYP2EApOebeLRzGivypV/Ja8plB7BoPW6P53CYooqE
	BDrJbqPZgCOLmW8pcxkX+vrvQj/FfTKTQZKBJKE8znC5bKpk1dyjWWHwYHfMD0uZvDT+2/qnl73
	LoNgsLkq9q0AaTPMW4tzOrVPaA1nj9XnBDNy74oDOohWUUxWZsMgorfn/BMSWGOxBiY6cZScFu0
	cWqh7OG/Oydzd3jeSAQowwH+6AtbFZPpE4d4PF7tp/dMOMu6Jnu58QvfJ9e0w+rZhl5U0A==
X-Received: by 2002:a17:90b:1c8a:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b86f394e3amr5074767a91.63.1796887049869;
        Wed, 09 Dec 2026 23:17:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1288611a91.3.2026.12.09.23.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:17:29 -0800 (PST)
Date: Thu, 10 Dec 2026 16:17:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axpJNUH6zh4WysSw@google.com>
References: <axlgXxHq494C22-B@google.com>
 <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Stat-Signature: om8b85gzdry7xtihr7r9d1tb1xsd9xat
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 68B3E140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796887051-798060
X-HE-Meta: U2FsdGVkX1/Xr+tAiULcxq9HI4xbCi27sKb53NWfF2PZRJfOjRw0uJl86j3eHWZXz3fXVM7Fg9bGCr5UlryCNsRT7x92iY477VA143w/IG4+k+m8VD9rkLJ3Tjh41UfzIT/eRPQ191cuHTWBFHJ6bxs3wvGjo0ISl6AxCrf9Vzpz79Wiv+S1MWEZmF5RcQT6MXe+QhsGgvnynhqzo/yZawrApzB32v9wEFfeR9ZSbjqtV6tegUFJAk6x/4q+b3ZsY1DhYYMLraZvc7DWaGrWfQ51W+A7TVPb03F/nfXNnrkyvJ+rzzHbNVMrw49MRLkeBgGuW4mUKkr3dJznvb8AgIov8ltfby1sBZgdCa6siI9+JhJ5Y3rK1OverITopsellnEhA/Y6aysEbzafSGmR++VnVcn4QjR0t4y0k3/8VjVsfYYZiApUYMaw1/Y8awREzE7idCXh71erHNVNC8ym8pC5vkkYpmnYKxnJij2XEVRvPhQfEt4/PESndBxKIzXIVe/y+DxuZb1lr+4Z5NiTW3yM5FajctnaRfTHkuJ4XEPPnqEOet4nRodi2+nkxjQhKvRyUx1Rz4u4qrwOZIYJB3J3yS9VPXPFM5UWnpT/m0B6pbVrdUpQfWvFRvItHD6b9sG7zc1TEKzDAStxU8PuvTeGyoB9Bb5McfSZkN2yKfh8Yh6VYuxmKO/nl+aWnO3R7zQ5MEbCWOhEXQmmMu1G22j+OiVhtOmfzGFJ+4POjBPUsbjU0STuwOCH7mhszvdNsW2Xjge4hEPMzztvl7E477dQoNLlG2RnJA7MlxGTJvGaXf+ezH4R41y7ttcLi1sCU4NdBO27PedFdaxc975lRDy7y2Ah0l6d1DQLTnzp8t3UNCM/by1h7GlACXOAYkm8dUPangsxhirWBn1bYZQak9MTAOhZVCwfEzf+YcuzvacKvcA/q4Z62RnYlr37dI5usMQ/i3MW4NOVXinUmnk
 bPhCBJCR
 CaKpyXeotw8kjq8Yv0VaPPAKTt+uLmSY08R9REyQVeKSr44oHX5QcSXlbpzqZhPgI7IAr8Q3/5aCMdT+qnc62zf0nBTk/Ke7vuG6moCb9ByEYYLL7nEf+UFU9t2bEVYkTQsK9eYtUcIXrFKlNMyDI/PeV1Mi3cW8xdAsP7WE/1WH746wENpfAUDf8knsThbsuXp5Gjw11lIFhYsSrPHYzOIDV04AKuvXVpazndQSPkhmTriEFhjLFqHb9IYF9wjFy5GMLxPCtL2t5UkxSEfzI6bYl4DAO0tJCM3L0DUUGfZqOOdOtdSNQTnKR1A2xDZimQS0Xb2SFCpXNJrdBMcjMCJt80AmfFwYu6stUIQgGbeA5781msvYGv80+uGZ2xzJTuCEMWEQbqpHH8nYqgsAAQ4dSRlgopB8pC6btbinqdpDsoeCiTrzhS3D3DnQWju3iJJ9d+YDBfAsVPBGoCTWkCNOKFZDJOWyE6HEi5NYt4e3OU6lMVhd6BQlL17U7Q0DWNG81G7diYXD87gsOZEmQVuq6MsuBdWL+LugGEiPo1pIhNTCPD/FcnWa60EeJ2ntsWIm/pfD47u6ENJ1I8CWDL1ECQCEN2Tz/V8j0I+c8pop4rE8T3gjsxPPcPguU28Ar7ImR+vUcJJMtzarlyTkM3bwS+xJvoWB2hohirVy6DQpcSOv2ox+o71WwkpNyXccNlco5chQ9BZlspytSClBKAujgHZxqtqgIPys6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On (26/12/10 09:59), Nanzhe Zhao wrote:
> Hi Sergey,
> 
> Thanks for your quick reply!
> 
> It was not until Barry Song pointed out that emails from my 126 account were
> consistently landing in spam folders that I realized this issue. Switching
> to Gmail as the SMTP server finally did the trick -- glad it made it
> through! :)
> 
> Those 20+ recovered emails were likely from when I was working on
> "mTHP-friendly compression in zsmalloc and zram based on multi-pages",
> which is currently still fighting with feedback from Sashiko...

Yea I've noticed that monster series last night :)

> > Hmm.  I see.
> > So fixed timeout is not that bad.  We probably still can do something
> > with the backoff, just need to think what.
> 
> From my stress test data, it looks like that. In real-world Android
> workloads, we often see mixed scenarios: when memory is under low pressure
> for long stretches, we probably do want the compaction work to stay backed
> off to avoid unnecessary worker wakeups. When memory pressure spikes
> suddenly, 5s might be also too slow to catch up with bursty fragmentation.

I think I'd rather drop backoff right now.  It's pretty difficult
to get it right.  Or to even justify it at this point.  I, instead,
focused on reducing the amount of work compaction does.  I think
it's a reasonable tradeoff and we can revisit backoff later, if
data suggests that we need it.

On all my tests this seems to work ok, but I'm still building the test
infra tho.

One cumulative diff, not a v5 yet.  Please test when you have time,
no rush.

---

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..41ad13aecec5 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -57,6 +57,16 @@ Description:
 		allocator zrm uses. The allocator moves some objects so that
 		it could free fragment space.
 
+What:		/sys/block/zram<id>/compact_threshold
+Date:		December 2026
+Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
+Description:
+		The compact_threshold file is read-write and specifies the
+		zsmalloc per-class fragmentation percentage threshold for
+		deferred background compaction. Valid values are 0..99, where 0
+		disables deferred compaction. Default is 5. Can be changed at
+		runtime.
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
diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..7c689135cdc5 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -12,6 +12,8 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+#define ZS_DEFAULT_COMPACT_THRESHOLD	5
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -54,6 +56,7 @@ size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..cc7af3cf1769 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -42,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(5 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -264,21 +265,18 @@ struct link_free {
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
-	const char *name;
-
 	struct size_class *size_class[ZS_SIZE_CLASSES];
 
 	atomic_long_t pages_allocated;
 
 	struct zs_pool_stats stats;
 
-	/* Compact classes */
-	struct shrinker *shrinker;
-
 	struct dentry *stat_dentry;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -432,6 +430,9 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -541,18 +542,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1489,6 +1499,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
+
+	/* Created a hole in a partial zspage, check if compaction is needed */
+	if (fullness != ZS_INUSE_RATIO_0)
+		maybe_schedule_compact(pool, class);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
@@ -2005,11 +2019,41 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
 }
 
+/*
+ * Return true if the class's reclaimable objects (whole zspages) meet
+ * at least @threshold percent of its allocated objects.  Since every
+ * zspage in a class has the same pages_per_zspage, this equals the
+ * class's reclaimable-to-allocated page ratio.
+ */
+static bool zs_class_should_compact(struct size_class *class,
+				    unsigned int threshold)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+	unsigned long obj_wasted;
+	unsigned long objs_freeable;
+
+	if (obj_allocated <= obj_used)
+		return false;
+
+	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return false;
+
+	objs_freeable = (obj_wasted / class->objs_per_zspage) *
+			class->objs_per_zspage;
+
+	return (u64)objs_freeable * 100 >= (u64)obj_allocated * threshold;
+}
+
 static unsigned long __zs_compact(struct zs_pool *pool,
 				  struct size_class *class)
 {
@@ -2017,6 +2061,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2024,7 +2076,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
@@ -2075,7 +2127,8 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	return pages_freed;
 }
 
-unsigned long zs_compact(struct zs_pool *pool)
+static unsigned long __zs_compact_pool(struct zs_pool *pool,
+				       unsigned int threshold)
 {
 	int i;
 	struct size_class *class;
@@ -2094,6 +2147,8 @@ unsigned long zs_compact(struct zs_pool *pool)
 		class = pool->size_class[i];
 		if (class->index != i)
 			continue;
+		if (threshold && !zs_class_should_compact(class, threshold))
+			continue;
 		pages_freed += __zs_compact(pool, class);
 	}
 	atomic_long_add(pages_freed, &pool->stats.pages_compacted);
@@ -2101,6 +2156,11 @@ unsigned long zs_compact(struct zs_pool *pool)
 
 	return pages_freed;
 }
+
+unsigned long zs_compact(struct zs_pool *pool)
+{
+	return __zs_compact_pool(pool, 0);
+}
 EXPORT_SYMBOL_GPL(zs_compact);
 
 void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
@@ -2109,61 +2169,69 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
+static void async_compact_pool(struct work_struct *work)
 {
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
 
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
 
-	return pages_freed ? pages_freed : SHRINK_STOP;
+	__zs_compact_pool(pool, threshold);
 }
 
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class)
 {
-	int i;
-	struct size_class *class;
-	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long obj_allocated, obj_used, obj_wasted;
 
-	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
-		class = pool->size_class[i];
-		if (class->index != i)
-			continue;
+	if (!threshold)
+		return;
+	if (delayed_work_pending(&pool->compact_work))
+		return;
 
-		pages_to_free += zs_can_compact(class);
-	}
+	obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+	if (obj_allocated <= obj_used)
+		return;
 
-	return pages_to_free;
+	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage ||
+	    (u64)obj_wasted * 100 < (u64)obj_allocated * threshold)
+		return;
+
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
 }
 
-static void zs_unregister_shrinker(struct zs_pool *pool)
+static void init_deferred_compact(struct zs_pool *pool)
 {
-	shrinker_free(pool->shrinker);
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 }
 
-static int zs_register_shrinker(struct zs_pool *pool)
+/**
+ * zs_set_compact_threshold - Set deferred compaction threshold for a pool.
+ * @pool: pool to configure
+ * @threshold: per-class fragmentation percentage (1..99), or 0 to disable
+ *
+ * Deferred compaction compacts size classes whose reclaimable pages reach
+ * @threshold percent of the class's allocated pages. Setting @threshold to
+ * 0 disables deferred compaction. Any pending compaction work is cancelled.
+ *
+ * Context: Process context. May sleep.
+ */
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 {
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
-
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
-
-	shrinker_register(pool->shrinker);
+	if (WARN_ON_ONCE(threshold >= 100))
+		return;
 
-	return 0;
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	cancel_delayed_work_sync(&pool->compact_work);
 }
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
 static int calculate_zspage_chain_size(int class_size)
 {
@@ -2207,13 +2275,10 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2356,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	/* debug only, don't abort if it fails */
 	zs_pool_stat_create(pool, name);
 
-	/*
-	 * Not critical since shrinker is only used to trigger internal
-	 * defragmentation of the pool which is pretty optional thing.  If
-	 * registration fails we still can use the pool normally and user can
-	 * trigger compaction manually. Thus, ignore return code.
-	 */
-	zs_register_shrinker(pool);
-
 	return pool;
 
 err:
@@ -2311,7 +2368,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2392,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);

