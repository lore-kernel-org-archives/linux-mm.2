Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6461C606A33B
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lcsFJeV+
Received: by kanga.kvack.org (Postfix)
	id 3DF8C6B00EF; Sun,  6 Dec 2026 00:29:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 390446B05B1; Sun,  6 Dec 2026 00:29:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27F576B05B6; Sun,  6 Dec 2026 00:29:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB3706B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:29:39 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3CCC480767
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:29:39 +0000 (UTC)
X-FDA: 85512430878.05.E9595AB
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5EBF34000A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:29:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=lcsFJeV+;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534977;
	b=YpvjRFzO+XbdwOjGwfTfBhZgle7ycd4c4xbhXmWhsrhcKIcn8dA6k2445Y+lt/3YSdWzKD
	P2dXKmbqRVFAkImfEmlkkC3WQRVct/xHa1yA2mHImnqenYJr/bMKzAZUdkJkO+jlNM3X71
	4bPjg3W6FzWv1OzvYMt4QK+GhSdGGLU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RPN4BgDo6oBOabWj6AhqEBfA78OWYW3wPwfmvHH3e7k=;
	b=K8nuRVoL1X+phdYKeh0+R5aAgYpOohWJIWXWuZNzyDrjL2EqjXqSo/XyaYcjGK3KtWbPO+
	UhodmEqKbecEz6B8X3SE5mj53V092WZdnKQvbxRCLkm9F/pXtV+IWkCL9QikXLrLkX3Kw0
	RPYDgaSUtkWX9NKNio9HeAbD00LdLis=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=lcsFJeV+;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2846673eec.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796534976; x=1797139776; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPN4BgDo6oBOabWj6AhqEBfA78OWYW3wPwfmvHH3e7k=;
        b=lcsFJeV+Xf0ZMFQ8C7WzHu/f/+P20cA6NnT/Sy90hkPIauTeXzIqHdncHX0puIbrp0
         Kl+29jTE3bzMP9NgYPonEV5DTACheRBxw7YfCkBeYZjRe7sQ6GJoq8dkSCh00I4eleji
         TjKnKmMOBAGiX20nFxGaAaZ8XtHFG82/QjRE0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534976; x=1797139776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPN4BgDo6oBOabWj6AhqEBfA78OWYW3wPwfmvHH3e7k=;
        b=f4S9EGkOZlhMjjR9IRq8tQqpXMG3bfAXnmgSq1F2JR6wSV7aUH3VnckSXVmVFev5mC
         sP32TP/4SmLox3U/rri3gPi902VAfC2tz1wy4+NL9DVQDQQdo6Lq6HU96w4tBDx0XIOD
         w82QVGW1NvwsMTRyiRuGPzGTXS9o+XJUyNTlEYLhPkdwyfIM1rB9+XzlLC4LAAkSjA3u
         vK0BQdgItrosv7XdUD8eqkJtOcwGkmWuancfPSEHCNStRhU0PGeaFjdh67Oj68fELO1S
         Pz/3EHejPM4b1+kr4eRJ4u4TOS0BlcR7nXlgJ/OxahE0wEMRPqofP9Ba9op/D1Slc08x
         sjJA==
X-Forwarded-Encrypted: i=1; AL+hErHUp5L3hzEfAlLVjmmcHIMUIguBeFCpK03E2NvriPkFbFinzbxOTUfDN4s5m3uoJMWtxd600psjCA==@kvack.org
X-Gm-Message-State: AB4q+uEAQEPLxxPJqe80HTYvw/I9TN1zNulfe14tzAkg49yIOQaOhojN
	u21MD2WOzLDUapsmPZvygtjlnJMupZMerb2x7qCKdrX2VTxiwzCODduFlNFc8WtbdQ==
X-Gm-Gg: AZFdTZcQmXwbuIF842cwErUUo+FkugSxyNxAxkyTWuXSV0jRhnUEFhrIAlLTNaH2mtN
	NZ/BCxn1eAdT+wccWX7Q/fdkT8gnyV1dWWAw2W3oox+zvsMwK9Bw2KLU/aZ1O6hGt9i+RKLdEse
	0BYXBLtVRg7vvyuE5fLhcSffOwUb0FiY9FLwyO4Vsh0UvM5UTcYmNCepA/HIiCGMBU4BkJXoFv7
	/eqHcUZ5E30sOtL5suiHVfphVC+kkwwPwNjjfw14zbYn6U2eKMbkyW/9SHINw+UHhym7b6qgxLg
	jKyQcVouZ8fHBT09PA1RSnpaE8Q4A3xiJZNTrrbSKfu/+JdH9We/1mdCUu42PzLj9cZRdTKXlcI
	Scjpm24HdCoHBlVosD+r2nggROelcDfhBF5E7ygS8DG4XKsmO1+yL6I8Hl/gon+uYkzabul3XXv
	cHGyCZZ3qkr3sBK9DUO5ePjYjcu9PBnQOreTawDULrwzPFOXrbYUb40+hLL+divYktoOENJvO+X
	sFDKlPxixg5vAi6fHATc9B4j5GnRz4LmfN9krL+cTqYpQFqHMP01JfuaxbDv8DceMXjaN05QbVk
	6M6GcV+FkQnmFgPx2a5YSX0quBhxV8WYHvmx0YyWdX3wggXVAe07TWymij03W7jY/NcQP6aVL9X
	V5/Vf8WET4vMriwprng==
X-Received: by 2002:a05:693c:41d6:20b0:387:4c40:b799 with SMTP id 5a478bee46e88-387521e1c46mr6717712eec.39.1796534976031;
        Sat, 05 Dec 2026 21:29:36 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm30169471eec.0.2026.12.05.21.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:29:35 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Barry Song <baohua@kernel.org>,
	Minchan Kim <minchan@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH v2] zram: keep the hot statistics per CPU
Date: Sun,  6 Dec 2026 14:29:06 +0900
Message-ID: <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261124001128.7408D1F000C6@smtp.kernel.org>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5EBF34000A
X-Rspamd-Server: rspam03
X-Stat-Signature: pzdehthf9kykgzmgkqs7g1qp3pm4u99p
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796534977-346272
X-HE-Meta: U2FsdGVkX1+L/GboQyuxpeSly2NdU2/rCj8ezgSY/mugWzoU+co4fOOvBDzZGGT9xRy8oLs8FNZXdBHVbs9JsDSLQDCvRi4c29D5MU5Yfqq6pucrWhZO+gB/+a6jBSCZz1QFOwvOuNbxQT9cZlj2QBMHxIMtyWITBSI5DjVjk/Sbhgx8/DP6Hnj1/Uk3BsePBpshlcswNIfBfeEENUp3RcF0Ex9yXjYao+nmLiNXkJqp/AEiK0RF/G2uFBFA82LBokWChEgN40i34PpQSaH+6gf348ag1/fHwDssw/wGzNDIW7yQ5ZWKD48fNMt/urEnZnDVLwlWoUoAS3jbGVUnNgFATmjx8lzucK9lqY3K61NERw9MWdmkOzBrFSMvX3g4fHnYXdAXLFku4kXe7zYpBCNUkHjheVilGKB7pl0NVh5sd28M9NXGn4NKADBQtHpz7pgqaGSkjPr5cPhjcgFovPDzTaDcchvvGiEwCkjQNzrRzhEfAzIwGLrTPnFMnxOHrgU3IFeGdpuP0VdSO+3t6cS8N6c72bpDOwihmjbjYN3WU9w5WFcPckK+y/6a2xVPRAnY92VNwO4OHuyl37HLi4LgKUaSV4PNF1SGsL3CFs4S77RaCFsvWtmUTDPvHxR2gkRSnT5Q1uRxFjj2cxM9t/BgPFZTQ/decfOnd7w7JErpA8B9/skvN23QNbKlAis/g2bJn5hKkLJW2bkSwkJKq0NmzEpCGvxUa35l2GijYEHJHiFxXj4UvpmIo9dwco0Sx2mborhfxxAS+6ry5Rkbdbf/Rvq2R795yy7udC5xh+m3Wwryyos02HMlddV9Eu8t7ZPHUS6X+X31SC2w1zUnLjJLnSWBpOkteTWiFM0JUNXw47ooUFZTJih9mXs38EO+aReK0RkOQiZ+iEK+i9nzHqJBmJnh1TE9CtOkYRt64zDjrvDhByh8GjYctUC9YZqNKpGb9kOUIZXqIhDFr42
 +rLckgyH
 liskojvWnJHhNCHYYRXC4QcPhRvNYB794EI45xFCZH54d4qVsDmEk2deMvyXhs5XjBjhlKzD9snB1oUvo3cfdgNgjYF5cSwmG501QWLbBLlA9VSvITYfW2nW2xoV3aLiRy8c7lYmOFY2nSkQDdgg08idrRETSgumNGkqZBcaPF86de/zm288WAIuovYDZ85l+PGr5kRA+GcU/Vf8EdJXQFxgpmHvUdAxoJx7bnu3OR6rW/cV03orZgr9z1nJKvhwt2/k36Zfh9ggMGtsjYF5aU/5fUtSjAoPbxwSadC6Xyn5upStMGSesNv1pLo6SOLtdQWJEQCWs9ytSiEw02JT1spDEDOynzwkqP5IMoQ0HrjSpYH8rmGLKvr36CMxJQ31H3x2aQjyBgWWzwdlJvyFwTRipxMSrkaPPyb6jX6o5EzNfnKanC7NfUC67D37kPmBEQ6baYiSsDpgF2Hk40SOpPhpp9jMSgmZ4q5c+Xnz979ST/tCJNqVBaazftzk84vB00DGiLI8+rpMp+X1S5w8CZ0HTAnNYJYqHstY3fHtUffkMGDFGPB+MYIT7GO0+EblXvSkTE9yAw37rD4nhDwpRXk6mmpvj1qRiYIdoKqZoID/so73x8pNKX/dbkByqvDygp3sXIX2381+FziGoD5P5pS/jWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When several processes free swapped out memory at the same time, e.g.  on
munmap() or exit, all CPUs update pages_stored, compr_data_size,
same_pages, huge_pages, huge_pages_since and notify_free stats, so the
cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
s64 + u64_stats_sync updated with preemption disabled.

munmap() test:
                  before     after
  4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
  8 x 128 MiB     14.82 ms   10.09 ms   (-32%)

Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 116 ++++++++++++++++++++++++++--------
 drivers/block/zram/zram_drv.h |  27 ++++++--
 2 files changed, 110 insertions(+), 33 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 2ff75b4d3e42..0d585f01e7c2 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -95,6 +95,47 @@ static void slot_unlock(struct zram *zram, unsigned long index)
 	clear_and_wake_up_bit(ZRAM_ENTRY_LOCK_BIT, lock);
 }
 
+static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
+			  s64 amount)
+{
+	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
+
+	u64_stats_update_begin(&stats->syncp);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
+	u64_stats_update_end(&stats->syncp);
+	put_cpu_ptr(zram->pcpu_stats);
+}
+
+static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
+			  s64 amount)
+{
+	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
+
+	u64_stats_update_begin(&stats->syncp);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
+	u64_stats_update_end(&stats->syncp);
+	put_cpu_ptr(zram->pcpu_stats);
+}
+
+static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
+{
+	struct zram_pcpu_stats *stats;
+	unsigned int start;
+	s64 val, sum = 0;
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
+		do {
+			start = u64_stats_fetch_begin(&stats->syncp);
+			val = READ_ONCE(stats->stat[item]);
+		} while (u64_stats_fetch_retry(&stats->syncp, start));
+		sum += val;
+	}
+
+	return sum < 0 ? 0 : sum;
+}
+
 static inline bool init_done(struct zram *zram)
 {
 	return zram->disksize;
@@ -942,8 +983,9 @@ static int zram_writeback_complete(struct zram *zram, struct zram_wb_req *req)
 
 	clear_slot_flag(zram, index, ZRAM_IDLE);
 	if (test_slot_flag(zram, index, ZRAM_HUGE))
-		atomic64_dec(&zram->stats.huge_pages);
-	atomic64_sub(get_slot_size(zram, index), &zram->stats.compr_data_size);
+		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
+	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
+		      get_slot_size(zram, index));
 	zs_free(zram->mem_pool, &zram->table[index].handle);
 	zram->table[index].blk_idx = req->blk_idx;
 	set_slot_flag(zram, index, ZRAM_WB);
@@ -1940,7 +1982,7 @@ static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			"%8llu %8llu 0 %8llu\n",
 			(u64)atomic64_read(&zram->stats.failed_reads),
 			(u64)atomic64_read(&zram->stats.failed_writes),
-			(u64)atomic64_read(&zram->stats.notify_free));
+			zram_stat_read(zram, ZRAM_STAT_NOTIFY_FREE));
 
 	return ret;
 }
@@ -1962,20 +2004,20 @@ static ssize_t mm_stat_show(struct device *dev, struct device_attribute *attr,
 		zs_pool_stats(zram->mem_pool, &pool_stats);
 	}
 
-	orig_size = atomic64_read(&zram->stats.pages_stored);
+	orig_size = zram_stat_read(zram, ZRAM_STAT_PAGES_STORED);
 	max_used = atomic_long_read(&zram->stats.max_used_pages);
 
 	ret = sysfs_emit(buf,
 			"%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8llu\n",
 			orig_size << PAGE_SHIFT,
-			(u64)atomic64_read(&zram->stats.compr_data_size),
+			zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
 			mem_used << PAGE_SHIFT,
 			zram->limit_pages << PAGE_SHIFT,
 			max_used << PAGE_SHIFT,
-			(u64)atomic64_read(&zram->stats.same_pages),
+			zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
 			atomic_long_read(&pool_stats.pages_compacted),
-			(u64)atomic64_read(&zram->stats.huge_pages),
-			(u64)atomic64_read(&zram->stats.huge_pages_since));
+			zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
+			zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE));
 
 	return ret;
 }
@@ -2059,7 +2101,7 @@ static void slot_free(struct zram *zram, unsigned long index)
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
 		if (!test_slot_flag(zram, index, ZRAM_WB))
-			atomic64_dec(&zram->stats.huge_pages);
+			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
 		clear_slot_flag(zram, index, ZRAM_HUGE);
 	}
 
@@ -2075,7 +2117,7 @@ static void slot_free(struct zram *zram, unsigned long index)
 	 */
 	if (test_slot_flag(zram, index, ZRAM_SAME)) {
 		clear_slot_flag(zram, index, ZRAM_SAME);
-		atomic64_dec(&zram->stats.same_pages);
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
 		goto out;
 	}
 
@@ -2085,10 +2127,10 @@ static void slot_free(struct zram *zram, unsigned long index)
 
 	zs_free(zram->mem_pool, handle);
 
-	atomic64_sub(get_slot_size(zram, index),
-		     &zram->stats.compr_data_size);
+	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
+		      get_slot_size(zram, index));
 out:
-	atomic64_dec(&zram->stats.pages_stored);
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
 }
@@ -2260,8 +2302,8 @@ static int write_same_filled_page(struct zram *zram, unsigned long fill,
 	mark_slot_accessed(zram, index);
 	slot_unlock(zram, index);
 
-	atomic64_inc(&zram->stats.same_pages);
-	atomic64_inc(&zram->stats.pages_stored);
+	zram_stat_add(zram, ZRAM_STAT_SAME_PAGES, 1);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
 
 	return 0;
 }
@@ -2291,10 +2333,10 @@ static int write_incompressible_page(struct zram *zram, struct page *page,
 	mark_slot_accessed(zram, index);
 	slot_unlock(zram, index);
 
-	atomic64_add(PAGE_SIZE, &zram->stats.compr_data_size);
-	atomic64_inc(&zram->stats.huge_pages);
-	atomic64_inc(&zram->stats.huge_pages_since);
-	atomic64_inc(&zram->stats.pages_stored);
+	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, PAGE_SIZE);
+	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES, 1);
+	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES_SINCE, 1);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
 
 	return 0;
 }
@@ -2354,8 +2396,8 @@ static int zram_write_page(struct zram *zram, struct page *page,
 	slot_unlock(zram, index);
 
 	/* Update stats */
-	atomic64_inc(&zram->stats.pages_stored);
-	atomic64_add(comp_len, &zram->stats.compr_data_size);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
+	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, comp_len);
 
 	return ret;
 }
@@ -2546,8 +2588,8 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 	set_slot_size(zram, index, comp_len_new);
 	set_slot_comp_priority(zram, index, prio);
 
-	atomic64_add(comp_len_new, &zram->stats.compr_data_size);
-	atomic64_inc(&zram->stats.pages_stored);
+	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, comp_len_new);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
 
 	return 0;
 }
@@ -2726,7 +2768,7 @@ static void zram_bio_discard(struct zram *zram, struct bio *bio)
 		slot_lock(zram, index);
 		slot_free(zram, index);
 		slot_unlock(zram, index);
-		atomic64_inc(&zram->stats.notify_free);
+		zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 		index++;
 		n -= PAGE_SIZE;
 	}
@@ -2819,7 +2861,7 @@ static void zram_slot_free_notify(struct block_device *bdev,
 
 	zram = bdev->bd_disk->private_data;
 
-	atomic64_inc(&zram->stats.notify_free);
+	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
 		return;
@@ -2860,6 +2902,8 @@ static void zram_destroy_comps(struct zram *zram)
 
 static void zram_reset_device(struct zram *zram)
 {
+	int cpu;
+
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
@@ -2872,6 +2916,12 @@ static void zram_reset_device(struct zram *zram)
 	zram->disksize = 0;
 	zram_destroy_comps(zram);
 	memset(&zram->stats, 0, sizeof(zram->stats));
+	for_each_possible_cpu(cpu) {
+		struct zram_pcpu_stats *stats;
+
+		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
+		memset(stats->stat, 0, sizeof(stats->stat));
+	}
 	reset_bdev(zram);
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_limit_enable = false;
@@ -3084,15 +3134,24 @@ static int zram_add(void)
 						  BLK_FEAT_SYNCHRONOUS,
 	};
 	struct zram *zram;
-	int ret, device_id;
+	int ret, device_id, cpu;
 
 	zram = kzalloc_obj(struct zram);
 	if (!zram)
 		return -ENOMEM;
 
+	zram->pcpu_stats = alloc_percpu(struct zram_pcpu_stats);
+	if (!zram->pcpu_stats) {
+		ret = -ENOMEM;
+		goto out_free_dev;
+	}
+
+	for_each_possible_cpu(cpu)
+		u64_stats_init(&per_cpu_ptr(zram->pcpu_stats, cpu)->syncp);
+
 	ret = idr_alloc(&zram_index_idr, zram, 0, 0, GFP_KERNEL);
 	if (ret < 0)
-		goto out_free_dev;
+		goto out_free_stats;
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
@@ -3134,6 +3193,8 @@ static int zram_add(void)
 	put_disk(zram->disk);
 out_free_idr:
 	idr_remove(&zram_index_idr, device_id);
+out_free_stats:
+	free_percpu(zram->pcpu_stats);
 out_free_dev:
 	kfree(zram);
 	return ret;
@@ -3183,6 +3244,7 @@ static int zram_remove(struct zram *zram)
 	zram_reset_device(zram);
 
 	put_disk(zram->disk);
+	free_percpu(zram->pcpu_stats);
 	kfree(zram);
 	return 0;
 }
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 724f8ce6709b..bcf4280940a9 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -11,6 +11,7 @@
 
 #include <asm/byteorder.h>
 #include <linux/rwsem.h>
+#include <linux/u64_stats_sync.h>
 #include <linux/zsmalloc.h>
 
 #include "zcomp.h"
@@ -88,15 +89,28 @@ struct zram_table_entry {
 	};
 };
 
+/*
+ * Updated for every page that is stored or freed, so kept per CPU: with
+ * shared counters, concurrent swap frees bounce their cacheline.
+ */
+enum zram_pcpu_stat {
+	ZRAM_STAT_PAGES_STORED,		/* no. of pages currently stored */
+	ZRAM_STAT_COMPR_DATA_SIZE,	/* compressed size of pages stored */
+	ZRAM_STAT_SAME_PAGES,		/* no. of same element filled pages */
+	ZRAM_STAT_HUGE_PAGES,		/* no. of huge pages */
+	ZRAM_STAT_HUGE_PAGES_SINCE,	/* no. of huge pages since set up */
+	ZRAM_STAT_NOTIFY_FREE,		/* no. of slot free notifications */
+	NR_ZRAM_PCPU_STATS,
+};
+
+struct zram_pcpu_stats {
+	struct u64_stats_sync syncp;
+	s64 stat[NR_ZRAM_PCPU_STATS];
+};
+
 struct zram_stats {
-	atomic64_t compr_data_size;	/* compressed size of pages stored */
 	atomic64_t failed_reads;	/* can happen when memory is too low */
 	atomic64_t failed_writes;	/* can happen when memory is too low */
-	atomic64_t notify_free;	/* no. of swap slot free notifications */
-	atomic64_t same_pages;		/* no. of same element filled pages */
-	atomic64_t huge_pages;		/* no. of huge pages */
-	atomic64_t huge_pages_since;	/* no. of huge pages since zram set up */
-	atomic64_t pages_stored;	/* no. of pages currently stored */
 	atomic_long_t max_used_pages;	/* no. of maximum pages stored */
 	atomic64_t miss_free;		/* no. of missed free */
 #ifdef	CONFIG_ZRAM_WRITEBACK
@@ -132,6 +146,7 @@ struct zram {
 	unsigned long limit_pages;
 
 	struct zram_stats stats;
+	struct zram_pcpu_stats __percpu *pcpu_stats;
 	/*
 	 * This is the limit on amount of *uncompressed* worth of data
 	 * we can store in a disk.
-- 
2.56.1.987.g2ec0ab4260-goog


