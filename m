Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B36EA606A680
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 12:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/ArxE1Y
Received: by kanga.kvack.org (Postfix)
	id CC78F6B05B1; Tue, 22 Dec 2026 07:12:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77B16B05B2; Tue, 22 Dec 2026 07:12:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B18F06B05B3; Tue, 22 Dec 2026 07:12:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 85DAA6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:12:03 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F19E3C18A3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:12:02 +0000 (UTC)
X-FDA: 85571505684.28.24FEAA9
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1E5CA140008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:12:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="H/ArxE1Y";
	spf=pass (imf26.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797941521;
	b=8hakSYp1gCuDX8/xE+kbfLyp5Csk5/xZl6vdXng3G0CdzQfJtJ7WSaFVlDPOdEsrUHPk5z
	oramkF6nFlTi2/K38WZ18Nl+4jPHXDCg3B7RRjxyBHD75SJ1g/v5t3rOYnWGqDrbnwj/mv
	kAe6AHOhVclnwn+u6OtV6klQ1e4poM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797941521;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
	b=vMqGtl88bvC2u12gU83jZhuyZVa1xYhsbxUGCgXiKPnQ6sL5gLs7Krk0JXFtOu9IzFG1U6
	xFNvUWnuQ7ZspIDpS1l6EdimAD9+ofO87grVTN33Q+ZzEceqROinsmWuUL/tfwEVqo7n70
	3f+NMUV4QyZBXJlSY+256xyORwHKXqE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="H/ArxE1Y";
	spf=pass (imf26.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so368168b3a.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941520; x=1798546320; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=H/ArxE1YOCWta41K0JJo59I9Hd/bQ/HclKshcgKqA0itLqGCNQtwDcsGXaubualNiN
         BmmwW5t2EhyJJUFeGrVj57Vp0EKY44/BDfDbT5xRTcWR0IV+oXMtbuKvTX0I+5KHuhT0
         RL+/Jc+tENR6f40Oi7Vxztf2CB34YNs9F1I3imaiem2yUlkZ9X7hCGnltQdbZPMRC1L6
         C04PcgNQfmYeZOOz042P+gDV9frhTXoy7RefN59bD6h5f/ghUwTdtaFDGsXp3bQKpC+L
         EqTIaI6fioHImbM+JOS/0fCUxtZehHGOTjR0SBZclBwjiDIViFwAaOIwmmwXNz1Kg5fy
         sLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941520; x=1798546320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=JNmUcF9WWNRJfFCKkjvPzUib7577CVqyF/ttz48Nyy8VU3OfxfRLaxRM8IyzxP2J6k
         m592rYdB3qCq/jmrrco0DW7eFsdTqidhsRCFyia65lNfUBXocvd4Bu8DHJYq5CP5ntHv
         /J+2Amh7SPPkn9kxQY5wwEAHZsgd3wDDmtx4Tuu3FODkDdn0CwqAn2tVcXcKrg1JfLWS
         5n0JTwtTvmfx1UYjk2utI+dXIgVN05+Oh/7dfxo9ObP1eY4fkLQjU9h6B2c9d4Yh8OJM
         UbzFiJeK6LpfVWx1JfvkqC/cpLOgRTX9f22R6OerBsUvn9OxymIwhanJRMT3rqQnB1DF
         kfag==
X-Forwarded-Encrypted: i=1; AL+hErHrlbV+1rF820TV7frKoZSI0KG55De/Wk9/98eZ1JiQmCAz3Fi1P9IjqdSuVi8zSnjUb7lkE5xjKw==@kvack.org
X-Gm-Message-State: AB4q+uGd0j5ESfolhULO2aRlbbYV/o6VuATSuZI4FAzGYpcriO7CnHld
	U6ncTUvKdGswKoXi6Ds/9Vc+xNWjm4ny/CGazbcfov0Rkp42Lc69iUS3
X-Gm-Gg: AZFdTZc0bc6814eLmy4LVKjoGAF7yzG+/NXjNv6p7uJsb9CEBr6FDRCjqF81RhEh5th
	4dKwFch4dKR45IJFu6vfxVXTsPj1/2XXQQZvhdNNIHfHsoTO3BWsm7VB+J9VTUXJKKDvJRtecs0
	szeQh6lL8eO1rCaXTpqeKNxX17waEmQ93//KgXutQI+vUr/ERyM4yr8bZGtB0eujRz2pqQpP1aM
	2F54qNXSDLll0iX1z0YM8MRyaNuyFwbsNS1jjhKfPcFwx/IC6YRlj/3CbDxlBl75EXeElaZo3py
	tQEOifghc04fp3xCurhi/zIgWGpl1MCEnMROzxEMBXLcav9IsXrlEtfm4Fjdo2XRM1iNbC5uTQN
	M+Dv3nf1d3GShI4tYw9wUOgIuHi8nkgRVBM2oqKewsCQ3a5JPsLSKyYPhy+FQ+2jqeh/Nvd3V/g
	rHNJaQMHeO0GG1g4bRZtYLwrgP1QuOM6gPKqCpOus5kx7qy1vcSYaWY+hoFC31ZI6xTfhYlrzRE
	32ErHbzNoSEqEqtrFtABEDblnheXF7qBy6MKx0j9xsqTiMRA0m46UuvdcL9zMkKlEhveBtPCiv1
	6PuQqV6mpojmEPpF2AnR2CW6lJV1+C/NbIkl+CX1ic8zYW/SbUF334+x9Yj9Hkqobbp7q1VN7iW
	KNA6/ldRnbcAxk6HDEUqk
X-Received: by 2002:a05:6a00:408e:b0:8ef:5962:8c4e with SMTP id d2e1a72fcca58-8f2749f6572mr1474913b3a.0.1797941519828;
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] block: add BLK_FEAT_NON_PERSISTENT feature flag
Date: Tue, 22 Dec 2026 20:11:45 +0800
Message-ID: <20261222121146.209419-2-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1E5CA140008
X-Rspam-User:
X-Stat-Signature: xj148638bo5cxh76uqfcsg6x3j47ogu8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797941520-322803
X-HE-Meta: U2FsdGVkX1/1+Es6zQRZZcDNsd+jIj/SUYQNlSFBD0+7sCztsmY20SDToVJMRkp4goxdbk14yyZ8ncDJN+tCPmsbHbNgftAGN/HSyGDOfxAV87htze3haOjU4hSI38WzNQtMvIbu0D8y5RbTeQKv8A2VhoeCO0SInEIFRelQxc3ilejUnxkvux9ox06zYSUO8OysswBUSbQEEELV1YsLGv1Vs5h8ol/6x94+vw5kIsPAC6oBH2mo8/ITh1mGsVniBejrYpktWFDS7/k5gnGuYls89+zEjSnPeMWrKFnsNeYqP4iKBgdsmAeXSeD3x3Y069Rc8Qa26rJ9nL+iFRzaGgNq32lIni+HrAGbCjyZWHzZeOQG9H0ae3eg2J9DIsD+fFAMEvXfaDLVQDxS+oI7GsE8o5LrUDJ0uBlvjG6zR1iB0tuaJLuxof0RzXmk7CK3+1XHy3p4n3oJqsvOBF55+4wtRGgyPc1dLb07ebTHmwS4UNxWNMkcZRPa4Und3qNsx93Wdd+lt0gejHgQLo4zFXwnzpG44G3Qm1914d36JBaAz8y0dxhzRyFj9LGPNFhzHsO8HWfz63MiVg6+tEVw0cgPiDKVysGaUpt5eVHglE08mVRiEatzaaewWXpXFVmr//3nh+cko95p0IT7jJOlDBW/QnoWXLb3KCzNyMsXbhzpZjyFL68OL1Oir1X9q9+TwoD4tjDbydE8kmPlyN9FNIbj5PUJtJAqVXzovVv9hBeLALz0459dPAx0oEzsN86YnCaUDy+Gl3y4gGHgWYK0LKzaP7ghYvBbXqFX/JncaXF23i2bPipXAT6IdEDpEk/aVBQ/jZdbCuBZJQPTONS8hIpf5GuqVWZc9rh3YnmmVUSzepJpmBoUHMXGFtO5DRXdoRDf8ZjWCDJ2Swwojg0x81akJNznlTFMZDMme1scuYi8XjwkL5a+6j/B54/MJxaM6csNB6QWZcCTzC6YUJA
 LJ1Ht9mC
 BBP2ity87xzpCD/LqPww9mSnumWUGLQLdnBEoHpbFMGjjQfvZ4WkqsFm03I3IC5zUZPlkIy6AuY+QusBVeWZ1M3ontoWLZQxAusAKJLzf3IX6OuKwD080h0blxgNI6yR5HBQcWuDL5oOAhuRNvoqMOPDUaG4zT27QKFuuKj1G2YA8Of03gvwjPhMR4PwV4YiTeyOaUkwBF6rOqgkpNdfH3Kg3dDw368T1DIXGI8y/D6oDLX2WXcK5L7Nw2P2/M+osiCGGQoRRtNlpMvT2Uubwu5Wlsvq4Y2oiSQGoks8P5VkwSqtSZWb/Iur5aGKcsTv96AivGV8nbNfmZqQjgkWjH/zOOGz5az2odYGNSnK3q5T6mtSLbNmxfIibjVC6wV6DaB7Z3cf1yyR2Ee07iZXHMmS9STNDACUJq7MzFVhehAH2e+cxpgcHnkMaQ+sRLWFTzwiDfHYzlZPDAZHK+89URreKPRWRTCa9xpj5PUUDQHnF/ItONsFRPTpkSM9BYto4JDiWZ2Z/UOgdsOWVN/EiuVp6YUxSZVX8aRoGI5oe2UtgPVQdGYQDAoubzhiaMrT4vUd/u/FYFdcTvd4adHzNV/8lXWLKyhWM2XkUMfEBZht0vhtOYOpKD7zoddCAluBz/2mhpU8MMcQklrmkd8EvBxgCLAC0ZiXBCQDg1Z3wURNh4U74R/lv9pYx6KauRXEKgCMW/PzlLUjSfnA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Block subsystems such as hibernation need to distinguish block devices
whose backing storage does not survive power loss from persistent
devices. BLK_FEAT_SYNCHRONOUS cannot be reused for this purpose because
persistent NVDIMM devices such as pmem and btt also set it.

Add BLK_FEAT_NON_PERSISTENT to queue_limits.features and a
bdev_non_persistent() helper to identify block devices whose data is
lost across power loss. Include it in BLK_FEAT_INHERIT_MASK so stacked
devices such as dm-crypt on top of a non-persistent device inherit the
property.

Set BLK_FEAT_NON_PERSISTENT on the RAM-backed and virtual drivers zram,
brd, and null_blk.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 4 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/block/brd.c b/drivers/block/brd.c
index 00cc8122068f..92b6b14f3486 100644
--- a/drivers/block/brd.c
+++ b/drivers/block/brd.c
@@ -310,7 +310,8 @@ static int brd_alloc(int i)
 		.max_discard_segments	= 1,
 		.discard_granularity	= PAGE_SIZE,
 		.features		= BLK_FEAT_SYNCHRONOUS |
-					  BLK_FEAT_NOWAIT,
+					  BLK_FEAT_NOWAIT |
+					  BLK_FEAT_NON_PERSISTENT,
 	};
 
 	brd = brd_find_or_alloc_device(i);
diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..725303c84abd 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1968,6 +1968,7 @@ static int null_add_dev(struct nullb_device *dev)
 		.physical_block_size	= dev->blocksize,
 		.max_hw_sectors		= dev->max_sectors,
 		.dma_alignment		= 1,
+		.features		= BLK_FEAT_NON_PERSISTENT,
 	};
 
 	struct nullb *nullb;
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..b2c8bf80e445 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3137,7 +3137,8 @@ static int zram_add(void)
 		.max_write_zeroes_sectors	= UINT_MAX,
 #endif
 		.features			= BLK_FEAT_STABLE_WRITES |
-						  BLK_FEAT_SYNCHRONOUS,
+						  BLK_FEAT_SYNCHRONOUS |
+						  BLK_FEAT_NON_PERSISTENT,
 	};
 	struct zram *zram;
 	int ret, device_id, cpu;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..2d9388679e1d 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -360,13 +360,16 @@ typedef unsigned int __bitwise blk_features_t;
 #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
 	((__force blk_features_t)(1u << 15))
 
+/* device does not retain data across power loss */
+#define BLK_FEAT_NON_PERSISTENT		((__force blk_features_t)(1u << 16))
+
 /*
  * Flags automatically inherited when stacking limits.
  */
 #define BLK_FEAT_INHERIT_MASK \
 	(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA | BLK_FEAT_ROTATIONAL | \
 	 BLK_FEAT_STABLE_WRITES | BLK_FEAT_ZONED | \
-	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE)
+	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE | BLK_FEAT_NON_PERSISTENT)
 
 /* internal flags in queue_limits.flags */
 typedef unsigned int __bitwise blk_flags_t;
@@ -1400,6 +1403,11 @@ static inline bool bdev_synchronous(struct block_device *bdev)
 	return bdev->bd_disk->queue->limits.features & BLK_FEAT_SYNCHRONOUS;
 }
 
+static inline bool bdev_non_persistent(struct block_device *bdev)
+{
+	return bdev->bd_disk->queue->limits.features & BLK_FEAT_NON_PERSISTENT;
+}
+
 static inline bool bdev_has_integrity_csum(struct block_device *bdev)
 {
 	struct queue_limits *lim = bdev_limits(bdev);
-- 
2.43.0


