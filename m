Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD668606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9FGzmQB
Received: by kanga.kvack.org (Postfix)
	id E063E6B0669; Fri, 11 Dec 2026 02:21:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDD9F6B066B; Fri, 11 Dec 2026 02:21:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA5906B066C; Fri, 11 Dec 2026 02:21:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A68846B0669
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:21:22 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 38400A09F1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:22 +0000 (UTC)
X-FDA: 85530856404.16.FA1AC35
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 59608180003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=F9FGzmQB;
	spf=pass (imf16.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973680;
	b=BkzZpVlhc9WoJ0Iv7B7B+wUEZOaUsoKl4kqE2bdxXH1fgMQouUWiJIs7KZ9Bq/AK1MnTBd
	A9SRXRIRBluTCpCmoWEoJR0TCDJf5aYosVMQeLKyxyysprZSfP6Cq2xBjNj+q/P8xqxEum
	blMDPB/MOB9JJVDd5YTZCDU0pYNU6Tg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
	b=NmZE5QKUt/WrsE6hgqGG+cyqO+jkxLwiOKAQb8Uug0rnFXWetgDRnJvoYTiZRhLFM2GtTs
	nLZydMLGAzLSVdWQksjw38hTgMUhApXj8VcYxjsldOtt8T1jmPP5TiBjTeRltXR1YJC1WD
	5eW3kNwQbfR+UNOQsZH3jcxdH2XfwYo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=F9FGzmQB;
	spf=pass (imf16.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2382bf051so283466b3a.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973679; x=1797578479; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=F9FGzmQBMe4hhAvODHEn7DQcaVWgsMB6cGWc85ITt+/YlTPoAsHsk+Eqwmy+j+nszC
         du7YvL6JUJxbhWCiVa4JhZyq7N7LdrhJAWJdbDTcEECS19n8wB6wAUF9NBI53hscNNJN
         Q+eAA61j32CtmuqihTUoR/BTNmhENfsujVw4iOtyYVDU9vSj4dGbuFGur18E57kk9mq6
         bRnVAqVr+vYtJWgw1yu68aBN8372MDO9Y8/dkfoBa91LUuGoZci9+/7QIeWC2kIlfoaM
         ZLTFOYv8FvNqt11EiZAv7CXohMT9L3fnI7FILwUU2UvUXuprl9c0VO47BxrBuzhyfW8g
         kkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973679; x=1797578479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=T+ULsBWUhuWWN0ImJx2iwU098reLL35VxWXpG2DRddknuLY5S43ASG66hn+NzEauW4
         gsRMgo6hLMLjk1q8ye07TdYLwCyO8W2Nc6aNQMb5n6ly4zDnJLl9MLxdcSHzXmUuOI+Q
         lQpLfwBpr/mKMkkdv5H0Ld+YcP/yhGFazT3gmlLF1DL5bwPoO7fWTA7lTUanVdwdGdYN
         8AkEQb1FZ/iWBYamcrPeWgPphxCuy8U40bA8k5ETxS+QSQuZZz0ejd7fWtvH/jwk5KBO
         czgrUtGPInS9KqQjEwCQPCUr11PN25TEvY7o6WfRx57jHvmcy+c35b5HjUndM1hQkWzY
         Lcxw==
X-Forwarded-Encrypted: i=1; AL+hErHOjdkIZD/5dedvmuMZI/iBHOF9k73OAKg55eCGb8DKkMvItJLIGSsJMO/kqWDjieNnwMq1tkaq6g==@kvack.org
X-Gm-Message-State: AB4q+uEQ8GreYoGCeT7l4xT7ny3bO8RnVLR5f+94pZ+FZduWp4IHsTcs
	+zX0qkAUSAvHnQ7ePiJr6tfrQcM5iiT8IhX7BmSgGG+VnXwBKEW2Alh/
X-Gm-Gg: AZFdTZesq1uBGFVVrtffYKsQRRrlwZkCXRE2ojRNIHBRrpnKcg1RLsqEK4x5173uFiJ
	lmkT32wbYba2jZCn+6mcnI9U8iG2UdVUbNPXc35/WDE0FOKczxYn8YLNsFhrgTBOpdVPjomyiAx
	gmWtvouCwCgwGq1RiHmjtTDugKet73oh7029wKe4ngVJZMTVxeI82a2c0rR/qOish7aGfls6C2q
	Kz8S8eZmA+aw3ius+sAp44uRalnx58R+GychBApJb/0UlLR6Q90PPOIXh0HoCcN1A1bCoyDmnyu
	4hnUV43n/uRsBgWf/xSSbsdrd9USDsbaKUIlrwU8BLouLZhR0LyxTbQIMDD/6Kxjzi88h+BbKf6
	7mNG+WE3KTRxiVMBinr3fctKDrYueaEKePyeJAFzOeKpI0/THZIkpXStZ/V89nvfPaWsjcXTiEf
	dAArR4l1KkFqQMe+zC50D9j/LBYC3TWFcl+y/nnJXsWftyV6jnU/9SfO9OgKRe3ESCijXT3KwUn
	6SZFLu1H2Q3QlSCniwlOArDGswj2uNLe4zP4oghXUbkto8IpipjjuoOq8myk86h+dfOO6p2O3Ye
	RMJfVOaX0CScMcJDuSBYJDcnwb4sWDff043OJ7MzeoJAGGNljg==
X-Received: by 2002:a05:6a00:3c94:b0:8e1:ee85:22ed with SMTP id d2e1a72fcca58-8e7c809cb45mr1888680b3a.36.1796973679090;
        Thu, 10 Dec 2026 23:21:19 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:18 -0800 (PST)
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
Subject: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
Date: Fri, 11 Dec 2026 15:20:45 +0800
Message-ID: <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 59608180003
X-Rspam-User:
X-Stat-Signature: jneypkowakkh8t1if7xd8w9e495kzq7o
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796973680-448346
X-HE-Meta: U2FsdGVkX1/dR4duMV//bq2uVP0yIweSErHagNb4NkMUGFAIZjGnjhRaHTLLYsnTRks0/ckV7oBtvnpgi1mIxXPIiMT1BsTB9aQM5+4fd32q5+LX3Lao0EhY4E7Jzs45IXOoeXjIxURHIQbtjHA+dVPoy2v4JRijZ4rBecPSf/uRp+vEJPQX+HFfQ37nOEY5GBbMXcTFsG5yTiZVL3d9TB0aG+ZG9q94zgMdYXdNywWS5e/SB8HuqaiB/VKEXIxBx/kuTFzDYiQixhJGOa5a8NdjXvp0ovnWv13GocVS+H2TyJzh/VoR1JtaHw5XzDqmXk1fwnIR3e1ZrYlTKwrcXCoVQySnvKWd8upTC1bVynPDpvkmFupMqlVhQd+wUVxBa1HDjOA0Xm+aMUcmdTul8oA+ZAPbpbV/PKi3TxlhRme7uWVxGNB0cORb/KNKGVfflBFt/i19SfdWXCV3slXkz4MvlwjKBtikacopf1TzEGVgeAItC/5+hMsgGaYJUX6zMiwS8RjIw5AOQ3lStWijIqQSwUs2gjTPqZO2hz9RsBLQBHlj3Gb8/W1ZgYugYypX2Z/JyiCPM5IBCc3DJlDuPm8FNH/YJV8b+6xda0li4SL3k0IvZuCZjJfayUbF/ZMrFBiomqR9SjH/cVN+4pzR3LVq7pbdI34dI/FkLoJw49UKuYldexMRAWx1hstF5y3giy+V9yyFctTd8AC/0YKWRjrLNdGkd7MEuoEZfR7cvn5i0WlFgZS4nCBWm1W2ujXL3HKj+16QEOfT3VZM3CUgPbXjKQGs+eeQM2wNs9bvRqf4m5ZeZ0ySNzJ/Ftd02BpTIh13hMIEHF3B4NiQTEz7pscASRpHwyfa4ZLczbGyIFb+/htHd/Ai0r9Rk4ivbyWMna4xFe5UgqGdX36/GFyCvav6ebIoJNQWHOYVS+omhPPUKydNYZ9+SyX6rAsuk8u/rbfPn0MuFc6IoVDHQKc
 IUDMoOvk
 WzjmFBs1VgAFGNm42LN/7eiK/AiAC2sIfQAWlcwct3gQe01BPtaFIo4PDt46n7GGtcqN8q3SPsP3kgzCEOp6lTU6uG0KEbzBzwms1524EnbmLiRvxGy4W/MMTHFVn0BCm1zWUJ4xqIw7SmFVk0pV2qMkDgOPJtnWyxac7CI7OVDw3m2advgWG8fdfUhxAbTlAZ07l5lekhiDHDH5wI4MQRSDC3ydNw1uqYkozJKsNt+0iXerdJo6m0fTDIt0GstgaLEGRWSaldhsCiS/9lHrJyxqmVdatT2BB6x0dkMEoh4Bbjl+3lbQjexnziqSnuns959+YSrWls0oX/Th44Rnq1RMMIxZx9+ck88uy4oIFfsNuejmAwjoO9Ec2UDn44QoN6iZlK1BOzqNxY+sawoOGEJRen2J9kMBwtghdvscRNw0VGMN8LA0jrEA55FNYhv5Ti/Ye+RL8r9PzynLnWP9hOqjByAeGEe06wGRxtrutBRoOa5rILMkAwdgjEp62nbCSSps1CdqDOo80hDM5sCfsPX6EgCNO3SmS66U2wdeX1GETYdwvl9WFJe/+WdsRq2QAOJkAaH4e/HHMzwHGScQ9t0CrQIQiGn6xIyOKt2lxHdqHtkYeD433YazXZH4irbWwHCJd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

Currently, __slot_free() updates the zram statistics for every slot
it frees.  When a range of slots is freed together, the same counters
are updated over and over again.

This patch lets __slot_free() accumulate the statistics in a struct
slot_free_acct, and callers commit them with slot_free_acct_commit()
after the whole range is freed.  The statistics are then updated only
once per range rather than once per slot.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 78 ++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3413ed45fcc4..184eae3486d2 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -182,6 +182,15 @@ static void set_slot_size(struct zram *zram, unsigned long index, size_t size)
 	zram->table[index].attr.flags = (flags << ZRAM_FLAG_SHIFT) | size;
 }
 
+/* Clear the size, every flag and ac_time; only the lock bit is kept. */
+static void clear_slot_attr(struct zram *zram, unsigned long index)
+{
+	zram->table[index].__lock &= BIT(ZRAM_ENTRY_LOCK_BIT);
+#if defined(CONFIG_ZRAM_TRACK_ENTRY_ACTIME) && BITS_PER_LONG == 32
+	zram->table[index].attr.ac_time = 0;
+#endif
+}
+
 static inline bool slot_allocated(struct zram *zram, unsigned long index)
 {
 	return get_slot_size(zram, index) ||
@@ -2088,32 +2097,45 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static __always_inline struct zs_handle *
-__slot_free(struct zram *zram, unsigned long index)
+/* Statistics changes owed by slots cleared with __slot_free(). */
+struct slot_free_acct {
+	u64 bytes;		/* compr_data_size */
+	unsigned int pages;	/* pages_stored */
+	unsigned int same;	/* same_pages */
+	unsigned int huge;	/* huge_pages */
+};
+
+static __always_inline void
+slot_free_acct_commit(struct zram *zram, const struct slot_free_acct *acct)
 {
-	struct zs_handle *handle;
+	if (acct->bytes)
+		zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE, acct->bytes);
+	if (acct->pages)
+		zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, acct->pages);
+	if (acct->same)
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, acct->same);
+	if (acct->huge)
+		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, acct->huge);
+}
 
-#ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-	zram->table[index].attr.ac_time = 0;
-#endif
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index, struct slot_free_acct *acct)
+{
+	struct zs_handle *handle = &zram->table[index].handle;
+	u32 flags = zram->table[index].attr.flags;
 
-	clear_slot_flag(zram, index, ZRAM_IDLE);
-	clear_slot_flag(zram, index, ZRAM_INCOMPRESSIBLE);
-	clear_slot_flag(zram, index, ZRAM_PP_SLOT);
-	set_slot_comp_priority(zram, index, 0);
+	clear_slot_attr(zram, index);
 
-	if (test_slot_flag(zram, index, ZRAM_HUGE)) {
+	if (flags & BIT(ZRAM_HUGE)) {
 		/*
 		 * Writeback completion decrements ->huge_pages but keeps
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
-		if (!test_slot_flag(zram, index, ZRAM_WB))
-			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
-		clear_slot_flag(zram, index, ZRAM_HUGE);
+		if (!(flags & BIT(ZRAM_WB)))
+			acct->huge++;
 	}
 
-	if (test_slot_flag(zram, index, ZRAM_WB)) {
-		clear_slot_flag(zram, index, ZRAM_WB);
+	if (flags & BIT(ZRAM_WB)) {
 		zram_release_bdev_block(zram, zram->table[index].blk_idx);
 		goto out;
 	}
@@ -2122,34 +2144,32 @@ __slot_free(struct zram *zram, unsigned long index)
 	 * No memory is allocated for same element filled pages.
 	 * Simply clear same page flag.
 	 */
-	if (test_slot_flag(zram, index, ZRAM_SAME)) {
-		clear_slot_flag(zram, index, ZRAM_SAME);
-		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
+	if (flags & BIT(ZRAM_SAME)) {
+		acct->same++;
 		goto out;
 	}
 
-	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
 		return NULL;
 
-	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
-		      get_slot_size(zram, index));
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
-	set_slot_size(zram, index, 0);
+	acct->bytes += flags & (BIT(ZRAM_FLAG_SHIFT) - 1);
+	acct->pages++;
 	return handle;
 out:
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
-	set_slot_size(zram, index, 0);
+	acct->pages++;
 	return NULL;
 }
 
 static void slot_free(struct zram *zram, unsigned long index)
 {
-	struct zs_handle *handle = __slot_free(zram, index);
+	struct slot_free_acct acct = {};
+	struct zs_handle *handle;
 
+	handle = __slot_free(zram, index, &acct);
 	if (handle)
 		zs_free(zram->mem_pool, handle);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 					  unsigned long offset, unsigned int nr)
 {
 	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	struct slot_free_acct acct = {};
 	unsigned int i, n = 0;
 
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
@@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 			continue;
 		}
 
-		handle = __slot_free(zram, index);
+		handle = __slot_free(zram, index, &acct);
 		slot_unlock(zram, index);
 		if (!handle)
 			continue;
@@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 		zs_free(zram->mem_pool, handles[0]);
 	else if (n)
 		zs_free_batch(zram->mem_pool, handles, n);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static void zram_slot_free_notify(struct block_device *bdev,
-- 
2.55.0


