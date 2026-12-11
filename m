Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FF14606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXVXXOwV
Received: by kanga.kvack.org (Postfix)
	id A0E706B0667; Fri, 11 Dec 2026 02:21:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E5D46B0669; Fri, 11 Dec 2026 02:21:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FBC16B066A; Fri, 11 Dec 2026 02:21:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 691C76B0667
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:21:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E56A714092F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:16 +0000 (UTC)
X-FDA: 85530856152.08.43E5580
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	by imf25.hostedemail.com (Postfix) with ESMTP id 16474A000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DXVXXOwV;
	spf=pass (imf25.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973674;
	b=8FqMh/dwjuzFlB8r4ATkhAwr/IFLRrlzLGKYhxNEA5YYfbE9HqFjm9/051Hg5Qygkbi2fq
	vj8mRxfz96cXQsh+ompGL99kLgYnMs0LTjqAzbAOltfpKceIQG+HSAeEtuuYCZmWltydmu
	KmnP8lLgDZGW1xp31r8J7hwQsFihCiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
	b=waQe1FAkP+yQKtx3yB5sBT2UaC00Rim4VdHX9I5jiMVeDny5Rzfkr/T8538SIPOKlZZ2vN
	x1gVddCODE1jT7pJ9yMh3pTHfwBLo+Q+3X1W2polmg/iZckWrN9UjPEXbj0Eq80RkGRK3l
	KK2FY0xR6sC2VBTIg+oAGeIN5bS+n6M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DXVXXOwV;
	spf=pass (imf25.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so240556b3a.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973673; x=1797578473; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=DXVXXOwVtWhREruOdA5zwmbUJWMJKu3cxPimBwf+GHV4DC5QprOGy7SNW5+WF8bmae
         5gjA9CfqJYFUtKyIVMKhZk3TtTYtPHun9P/vy8P6xWzzbt6KKUtGpyRrMT0PsL74PPgl
         kESrWqUhP4eWshNGNhUTEIlXztJcWE77efPRG/4n6RwMygCOYUNTHonCm+HoP4Jtdwa9
         gqyC9udyIIqxDPhV2Q/hmeW63pXep7HValCn2/vKOOmxKXEkdr2KMIeJQK5I1HuHrB2u
         G5YEVPmVBTGviBL4HDbD73lypXnah2o/M1c6iqf/NGAFbuLj8k4NHUYgtVkASQuyuodJ
         GYtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973673; x=1797578473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=OmJq34q7kUYCRcheS0hkE9soT5Qh4Mbf2fHKSuGgQUuauhfBdoyRvVrVWWnuXPSrfs
         Ca+1AeKNhdWMm2gO9SWcqrkvOepNZByZhOCddVDhEDv4gTTVJbfe4psdUkblLM218/BI
         YKiwTJBszIt97i/JOzksvDcm7S5lMdQUYxCS9kTOwkLsENqzKISUrTl4F0/v35L+eM/c
         xLrGv7eyFs9Nmsq8Qh57X0Xll5Cy7Dj8GmsiRcm8bQOzz8ZD9JwqE1BpGiswGhhTJy2a
         yIuWnk86BSNLjxLZ7Cx9/WeWcO+NFDz3pb2IxQFiHvkfVcu71A45ao/NiX/kURtgOUAL
         wIew==
X-Forwarded-Encrypted: i=1; AL+hErH+gLypxHxvdg+5If3zARWdh38eFeTPOYccUi2Qp1uG6go3F5N1D7iH2NAZC2ExUuj0NXQnRViyIg==@kvack.org
X-Gm-Message-State: AB4q+uGeGp1I8pdQbaP62qP4BtYAK1bN2Oeb/jSP66BgAy3TMPpUUPKF
	uA5aHbdaA7WvkHsVWWRN+c71vLYpzHq/ZTf/yYPGEnTg1EZabvLT5gPi
X-Gm-Gg: AZFdTZd2UZllmCEy10QqoQOXoh1ogspyMhq0XChsXt22+RSXYDs+lxZJlloQzS4N7HG
	rLCSdv4MgGfkEb9lLHpnHPEBOgwQ0v430VZGg5LnpnABf+wRrLPj1inr4XVWp2/DXb50ZMcVOXi
	BQMQsC9nZpzsTEN1LyVhzpjY40A76bZCue4DltVuxv3b3107ImmfvmajLs2s3JOh6dK7ImbESmq
	Qb3wNOgY94LACeDoA/XwHbdU46ijlnlLvEbferWyjbA1n9CfJq4MkXffbXytAoKuXYJ7Zqgc/i4
	efJCZCpB+cJQvyn/pKAk5QLXLJJwQO92VxHdJ+S99+u6wt/b6QzK3cjqS86HP2A2OHuLAVplX1O
	n2l3d0PGQz7cHQ/gUDZIsN68Es940vhsMCYvjC6xvjwe9W7kfle2aCT4+z16XKQn98B4P9iKVv3
	e3y/5qr/mtBv3JYHfrt7q0GkgMHNiDNH2w1GVlQAqdif38NJERp+kggIh2QlitmPBT/VK/0JghQ
	dNwdRQl7j4HaexxLDdI3U5lFiZMWoOr8UPNiRxELznM1RABBnpHI3flk4Vyemsjm7dGbS71zbNu
	e87b2xWCmxHrU1ObDA7zP2STopFxvnxK0CsHJezzpxPa49zCjw==
X-Received: by 2002:a05:6a00:b88:b0:8e1:cbec:c9d2 with SMTP id d2e1a72fcca58-8e7c525d596mr1994120b3a.36.1796973672887;
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
Date: Fri, 11 Dec 2026 15:20:44 +0800
Message-ID: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kh7iwea67e7isfceh9m7b9nqgm5ihysc
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 16474A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796973673-341795
X-HE-Meta: U2FsdGVkX1+vIpQhxuevJdMdzmLhoU3f15iTBLg/q4kDEj7Dl3Esx72228WFGxXGk2Cv0U4gRy9qVHQFPr8CLpqfrtJ/5Oumz7aTEZcXFFUePMpkouigS2toMToqJMKw5I+3pfdBqTFkVb7JfjKDBmXfP7iuuNWFJHKeGLv0XF2zFYZ0UYz/j2azP8CFiAmKRoUY4x69tCmbMc1B3xlQMD3EhBosERwORZ+gNFEDcNVkgHh43UyOv3iL56Bxf8D8SBSbQUrchGpWhuhMeyJM3+HcU6IhcrTZwRyvQhblyPrXwZTQ2KaNgxuUb/s/9OaB5IQghUNOxYRxORganKlapUqo65FLUTNcct8TFjCXWsNbkqIdEEjPHC2CfRl7SXijggZt7vmhCVjMkSl0AJuknV5opUj5PVRw+NlLFpduX93b+caLKm2QTod4FyDPE/BBbud4cp73w/AYBbPp9BQe6yxZn+uA3jB+b4oF0L3o1WPqHOgnmaLi6CuC8LRD2maWVxFe6v8wmMdTeZ3siw4UfwidFPdfnqu+TxEX1UAdC4eLWBIXVjLbtdeYrJi+LblgFlZ5xwgQ9of5nfx9DedWAKKD8mei/ktaLF6cTpp1udkl7iLsqxzPzsKGXnM5hesoBBFiN3Y0YWJhs+3XPJpGb4We4cXw022PcP/KltfG/nuTFIoPY9jwQ/p7DcFXVQZEuhvlIkWgI6T0IgiSW9Tb/BuF45S99A+qMLXUQa2To8OKNydlvflapli/5az74grqulj2sZm7T+dDUZi/S0CfvcDnB6rx6CVWlXzW4ReMd2sqDzS9SH8Arxnz/xHehfrFOneZBRlyXocyuIQNBABH5WONuooHPahpvHLB7XwieiArmv2TNV7qs4NUz03tejJ9RkGmCzTDSVteY6FH/3O6TC1/ukj+WQDVNOSTz8HqoaOtvP2rlTcvJBr+a1P1YIppG24PiLjcY+uqD6RdLws
 enVraeBR
 7+OMjqBAr9GhVh3gEnJ0lnfViIHtrrGtjubdizRGjZqukl7q//x94SHHzERUO6fryhBHp6GLEvZRmHhY8RVFQJzUHmnJTfK5g6tj4a0kJEqitHUKRJ74bxhl9ysk+v//X5y8nV5WnU/fKXj/ftRi5fF6cSvAn+oUKDWFiTbSUdqHOX15obaW3conQQTdEu8xTQIciEvbefNVC58BWJxkj4tLxGPKYfOjURBwOoor5SmSZ3ygt0Ak6cM1e/FGa2Zi/u92xwnzera2YhRxRsDyLUnGWxLuyz/XhODXy9JT8QuF7HMn9+m9mMjUrcYWCSwGuLXP0JzREuEFWs9V1liJBR2uxhxAaximd/pDoD2koXDpWb4jx/XaikwXgE4s/VB2pzTgPDem91FKDrTxkiOT1pfL9lDKKvZ5Z+IinSePBr/Z8Lh/V+Xc7HgOscxBB3ALvnerrSxoBt34/YtO/QmI3SK6DsJ3JMWgoK1zeLepnfJWHwfkhpYZ1h6dYSuTQtiRyhQC97ROGOjP48KCidgthO38J3YqiJjOFEHcSBshH5prUkMZYSJxiYDJb2O1DzIraoMcbtUqOVaJYQQUz+dyhgIN+QP7WXtoSOZs0+G+0IHKAQ3MKkyfDPSgxVOEyyN3rTW4a10BSWmBnsdPR3JlXH/FuUFvmRYUL2kr7fnpgbWnzBlxbeOtIuI2Z8VlHgQkMFYJkOTIqoSj32hUUDsufck3w0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

swap_range_free() already has the freed slots as one contiguous range,
so pass the whole range to swap_slot_free_notify() instead of calling
it for each slot.

zram_slot_free_notify() still clears each slot under its slot lock.
Instead of freeing each handle right away, it collects the handles and
frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
 include/linux/blkdev.h        |  3 +-
 mm/swapfile.c                 |  7 +++--
 3 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..3413ed45fcc4 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static void slot_free(struct zram *zram, unsigned long index)
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index)
 {
 	struct zs_handle *handle;
 
@@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned long index)
 
 	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
-		return;
-
-	zs_free(zram->mem_pool, handle);
+		return NULL;
 
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
+	set_slot_size(zram, index, 0);
+	return handle;
 out:
 	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
+	return NULL;
+}
+
+static void slot_free(struct zram *zram, unsigned long index)
+{
+	struct zs_handle *handle = __slot_free(zram, index);
+
+	if (handle)
+		zs_free(zram->mem_pool, handle);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
 	}
 }
 
+static noinline void zram_slot_free_range(struct zram *zram,
+					  unsigned long offset, unsigned int nr)
+{
+	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	unsigned int i, n = 0;
+
+	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
+	for (i = 0; i < nr; i++) {
+		unsigned long index = offset + i;
+		struct zs_handle *handle;
+
+		if (!slot_trylock(zram, index)) {
+			atomic64_inc(&zram->stats.miss_free);
+			continue;
+		}
+
+		handle = __slot_free(zram, index);
+		slot_unlock(zram, index);
+		if (!handle)
+			continue;
+		handles[n++] = handle;
+		if (n == ZS_FREE_BATCH_MAX) {
+			zs_free_batch(zram->mem_pool, handles, n);
+			n = 0;
+		}
+	}
+	if (n == 1)
+		zs_free(zram->mem_pool, handles[0]);
+	else if (n)
+		zs_free_batch(zram->mem_pool, handles, n);
+}
+
 static void zram_slot_free_notify(struct block_device *bdev,
-				unsigned long index)
+				  unsigned long index, unsigned int nr)
 {
 	struct zram *zram;
 
 	zram = bdev->bd_disk->private_data;
 
+	if (nr > 1) {
+		zram_slot_free_range(zram, index, nr);
+		return;
+	}
+
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..6e00ad2f2477 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1589,7 +1589,8 @@ struct block_device_operations {
 	int (*set_read_only)(struct block_device *bdev, bool ro);
 	void (*free_disk)(struct gendisk *disk);
 	/* this callback is with swap_lock and sometimes page table lock held */
-	void (*swap_slot_free_notify) (struct block_device *, unsigned long);
+	void (*swap_slot_free_notify) (struct block_device *, unsigned long,
+				       unsigned int);
 	int (*report_zones)(struct gendisk *, sector_t sector,
 			    unsigned int nr_zones,
 			    struct blk_report_zones_args *args);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..fae4be6da633 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
-	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
+				      unsigned int);
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			si->bdev->bd_disk->fops->swap_slot_free_notify;
 	else
 		swap_slot_free_notify = NULL;
+	if (swap_slot_free_notify)
+		swap_slot_free_notify(si->bdev, offset, nr_entries);
 	while (offset <= end) {
 		arch_swap_invalidate_page(si->type, offset);
-		if (swap_slot_free_notify)
-			swap_slot_free_notify(si->bdev, offset);
 		offset++;
 	}
 
-- 
2.55.0


