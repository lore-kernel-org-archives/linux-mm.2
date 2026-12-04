Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37C6D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P9VuKOwc
Received: by kanga.kvack.org (Postfix)
	id 130FA6B05B4; Thu,  3 Dec 2026 22:51:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E1ED6B05B5; Thu,  3 Dec 2026 22:51:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F13B06B05B6; Thu,  3 Dec 2026 22:51:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C03236B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:51:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 06FED1A024F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:51:52 +0000 (UTC)
X-FDA: 85504926864.25.A135A88
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2D79640005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:51:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=P9VuKOwc;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796356310;
	b=Wgq02mPVW/0ZDIcaGIVj/87JcH06PAOCESy2QL+he9cPEolf/xFYCqYsJJdWU+0ZcaSuRz
	g6GO8jPWNXIvxz1WEAhj7PYOrp2KkVx09bJ/443u1q+YrOflYDb3k5AZZPHX1ugIzKplT+
	A9b6cqCciDorzrlq+fzkeUJY8teSwa4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796356310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lyj2+O67vSBW7GeCffjXHbE8xo1dTMJuNyR/k4r0qSc=;
	b=dEzQSeUHtkhZ6UBK3pSlS34EzJG5QNq+4j/fWPthGyo4V/dWOnQVJEGjxg6/jiV9QEt2B0
	jOihWzuPWW6/RVkVlc8UOdnMr7umZgOL5rWzz65iZsdqXe4LmxrwoDIeEJod/QCk42Jai4
	TlrXpSpuwkOHXYSXTtp9nCiCOwJ/Y6g=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=P9VuKOwc;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so1048589eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796356309; x=1796961109; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lyj2+O67vSBW7GeCffjXHbE8xo1dTMJuNyR/k4r0qSc=;
        b=P9VuKOwcALgav1XfUmdQ4o6fYq0G1wWXkn4c3YRWqgsvBHkpfmiOFxkw2Ve8qL5+Ec
         Su9jRoRpCXFsVDGMx6I5FgRCgCCEIdUxAMAhWvTr7wNKHsOS5QXYqxu3+dIc08+V9pA0
         157GakckoWzKVBBCZtSsKwCOoU6JF5/IrJv8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356309; x=1796961109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lyj2+O67vSBW7GeCffjXHbE8xo1dTMJuNyR/k4r0qSc=;
        b=Uj0yzWZfWdrb2BsKdRLPJuY/estDQKdYv1HzQmy6Q2qsTZGVOJGa05TjYn8nOAH3dd
         /YyIuZXbnXo7kKgXkMBdyNj1AESfPgdVz3FsbzUjjFHzfKwoAC9Nm/JXmc2tdhwc4ljB
         NIbZYa3kDM9Sq+Pim9bbryNKv4oL1mahv6pBKc5ixtBxQHoAv2BEzEAEfw0xJA98arVQ
         fnqoDV6oqF2EcIoYO4thjIT+Lld7LJeKKn9IC81aa/88Ke+NqCB40D25btg0xPYquwrY
         A6p73soLbh2KzIiznz2pLcr5s9CUJ67BX29SC8v403lkqejDv3/inJ57TY3efjuAKIu6
         tp2A==
X-Forwarded-Encrypted: i=1; AL+hErGEF5zBjhDbQf0SXjQqWd/PWmgM2P5nmjxUoApo8j4UREwoTinfEXB9cDpL/2vPWNz6oGIG8e9UdQ==@kvack.org
X-Gm-Message-State: APuU4Z/X5NEPftJynC3fdcdjIRFmISDy6EJgO2mOffY9OVakJ7c+Md9e
	zRdzJQwurpQ8kYJUGogAucQYEdet4zydPP2+z6Bsk9e3nK0jH3ruXCnHX5HAazFWNA==
X-Gm-Gg: AZFdTZfOMNn2zRdow85FqvV2YEb3MZzrA6Omb5wUWWcfMrmHM1Hnr9/3D0tZIU4C1/b
	gSMYW2ToOdSC/BewRzfEh1I+Jq03cSp13md1IstDiHJ56aY7xp94Mw45CHOAsoO347Ke/RwAL2y
	DtSqs5QSAaUygg8xymWSGTh97pPV7KIljUmCfx3nxi9fS5EpSU1NePBUjyHMhjqmahYDLFM0ENp
	+Z2+wGInh7HxJ84PK8Q0OQpkb8F5EoHHq+efwJNLQQnTltscS0Xc195Yz2Xr55ks5h/z6QQS45i
	fx8yHQBCgHNnmZYNC9Suc2trB6w445v6bNUTDKRm2QXiW8rdIGKkRJHDKBLht7FXxEx0uJO1uoE
	6BGwAEi22dWp6Szv9WSCjYp8cwyVRN13ZjzBhIVisvNAq7Squow5DXLWztRCIslltohpycEWWCD
	nyiAWJ+qFx3yPl3MNZ5aaUrh+gwT6tyAZFZHAK8u/d9UZIgI3XdT6ykM5QDrSITghMoXKjUJT2R
	KeS9ZO8M/E0NBuAnw3fkSeN6pDqPiEcCCMqY+Tc42ZX0HNCayos84ShS/blVgUdDqP6uPsMaZjR
	jFX018Qc78DGGyUt8ZtEnRTq0STmKEEw78rwAX7UQPj8uOY8Qz66g1MZ9Devl3hzAoei
X-Received: by 2002:a05:7301:6198:b0:386:954f:7c18 with SMTP id 5a478bee46e88-387521e5467mr726778eec.31.1796356308858;
        Thu, 03 Dec 2026 19:51:48 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b1d8:8dc2:95bf:66b9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm2519587eec.13.2026.12.03.19.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:51:48 -0800 (PST)
Date: Fri, 4 Dec 2026 12:51:44 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axI4Om3xVmMSG9R7@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Stat-Signature: i3g81fuy7i6hgq7f5qim3em9hyat8qgp
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2D79640005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796356310-575147
X-HE-Meta: U2FsdGVkX18M+nJrf0HnUVb8/9QiLF5YcR8A0KlBLb+VJAdLIMl6jooUXqEFvBQBVwva/e7D01SuDGbxq+1eXR4BPreAkQhtGa+wzo9KQzd2OITVZSsCf5baKxdN6FL3KoIGZk84xIxxIOwlqISeYD8iHHVBzVmsSWhvEicyk39ws4Zn6MjmGbHned4IK+qUBAW3DTIuyRm/fDZu/Q+GVfTxXP5ZHQfDBaVvTZzw2MgnnCHlV0X/dkp4r/djFgXAWnBoSz7C4SPpWgAezEw/Cr9yV8Cgddq55dwyhUbUhVGuBaA1370t4l21xn2KJCk5IXhZC+hzJ4Vp3IBn4bJXWjNeNe2tkdaKp/1HOJXQuSCpT0k5olmLHpEu7t7s9ljT/NB5cCZLeLZixyqHGw3r93r2HqnmWkySQAzGVwu+atNsypNLWNtmJHOvGCRIyekdSsE/WcyODyEQ6WBWS4Fb5isZdjedIA+04g5OobkCSmV8AjUOggjS6Tg6pLy3dMTrwJ3zfiKOMYGbYKX9UxkXNu410kmCcGozL5GY5/DW6Q7CsfuMS7h2xDULMFU2no7e7Km0dFTCvvxgCfJwwdG7grBd/cRRsb2mMcI01rEla1dLQ4YQn2vQytqYmxHS4orkfXQINJubuLJEGmJi9ivGu+BMgzDqloYzuiODuJyWty8N20C2Fc6RvCnXH0pLFz7rULF5iaCltQQZ9IIUw82H2AQAq8FVMouOXddJ6CxwQEfZ+h7mQhmsOv4obC2ruafqg9bhrwYZLD76wnJM/FOJQIsCPcdJqixEd8ExH4TBSHPc43YRNnicF5FlhIlufGkhSQAkNEhFn1sXk9rMdy2SfP5GtfXOfYc2cLn6GFgGVyY2mHaEmphKs8GQLLbZniPacYT4sAfiv2RQnQvl5RXBErhhKx+ROHTiI6GxM0d5aWoXcW4dj8sz3a8KS5NcgDf57geV14sOz8VBVzEDJHf
 rnSdNhb1
 uf1XzBu/n9dbATLqpodPHjlPQaNEGpWb+ufHfNQSqMTEuTZjR0XDdOmAQ2jzo2ZDEf4r38KptmScQFXk0QZmHBgtYz7G3AQozRa81enCn+fP6Fe0s9xmQp9817Xyqi3f2D8a/Y45T7J53Hh62IjWkGxenZICUwLcbMsGri0LEQAHozoHvSInxOHjzpG1gapi5eo7HodyIb/Qny8PIb4OVjhCvF5rCI/dozYM/FZbBqkTkbcliIS4p6J6a2YO1tor2OostxMWoAI1CwSqH1dL8/HzeTzmg7xfMkbj31LoPu3Z+T/bplUZ22M8T5g0YRI8B37hzLcW5o1jCbPajsD3BF5T1kDCJTd7GwB02U/aKYE+mPWhaGO5ajF+jLDxFDrsYBL5iHHYJv45iwdFjJofNCcQBINTm/qZkZLyDvn0t+NB3vrSBXhNX9NGb+xnWhiq0DVUWIu1I5KIC63gUDsA4B6eUr5pPPJVZuRMHp8wrkBHsvthDUW6jgihDzb8QaEa3evWQsV4UV+c2ZyF2GBuAD7zu977QN7hJl3ThHUTvo51dkYDWZYoyTIDVPZreMl0SrlvyWPMpBhZ3ueh3n03ZJfaWyujTZaFFkkYnxOsKq5dA4kIVwWVlLPIxDJlv5MuLxwqvqm17yMs7TcIHTtEbKLJpFpLVJw4c2UsbzYsNwaz0LL1e3Lnj3UPOXOgStqpGSaQZe5Xv0SdGuIv94g8YXPh29dHl4foFfydu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 19:13), Sergey Senozhatsky wrote:
> This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> Pixel 6 fragmentation numbers [2].
> 
> Removing the shrinker avoids mid-swap compaction stalls, but without
> any automatic compaction we risk regressing memory footprint on systems
> that do not run a userspace compaction daemon, and on systems that do
> proactive swap-out without hitting memory pressure (no shrinker
> triggers).
> 
> Replace shrinker callbacks (now removed) with deferred threshold-based
> compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> configure or disable it).
> 
> Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
> Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]
> 
> Chris Wiseman (1):
>   mm/zsmalloc: remove shrinker
> 
> Sergey Senozhatsky (3):
>   zsmalloc: introduce lockless zs_class_can_compact()
>   zsmalloc: add deferred threshold compaction
>   zram: add compact_threshold sysfs attribute

And just as a follow-up, here is the current compaction timeout
exponential backoff patch, which replaces a static 10s delay with
a dynamic delay in the range of 5s to 80s.

---
 mm/zsmalloc.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 920ac07443ae..72c4152c65d7 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -42,7 +42,8 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
-#define ZS_COMPACT_DELAY	(10 * HZ)
+#define ZS_COMPACT_DELAY		(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -273,6 +274,7 @@ struct zs_pool {
 
 	struct dentry *stat_dentry;
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
@@ -2156,26 +2158,39 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
-	if (!threshold || atomic_read(&pool->compaction_in_progress))
+	if (!threshold)
 		return;
 
+	if (atomic_read(&pool->compaction_in_progress))
+		goto backoff;
+
 	total_pages = zs_get_total_pages(pool);
 	if (!total_pages)
-		return;
+		goto backoff;
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto backoff;
+
+	if (zs_compact(pool)) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
-	zs_compact(pool);
+backoff:
+	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
+		WRITE_ONCE(pool->compact_defer_shift, shift + 1);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2198,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2199,6 +2214,7 @@ int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return -EINVAL;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
 	if (!threshold)
 		cancel_delayed_work_sync(&pool->compact_work);
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog


