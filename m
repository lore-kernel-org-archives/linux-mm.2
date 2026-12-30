Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6856E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo577KRl
Received: by kanga.kvack.org (Postfix)
	id 68BA66B05B4; Wed, 30 Dec 2026 05:37:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63C326B05B5; Wed, 30 Dec 2026 05:37:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52B5C6B05B6; Wed, 30 Dec 2026 05:37:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2BC106B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:37:43 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 85E52C0B67
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:37:42 +0000 (UTC)
X-FDA: 85600298364.21.FB96EE7
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf17.hostedemail.com (Postfix) with ESMTP id C043440006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:37:40 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qo577KRl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798627060;
	b=0jKuBbYy3cul8ke9EXu1RoEO3qYUoAaDdnVYjmiUELWGLLYgGjg8F7NTtbFdfqxGC0DHMz
	sHcswQd8nE6H+1pTDtbBN+pS+WzC+Swz5Lg/XKp/JAxJTE66M3xbE9EjNJOAdvKciDyEwU
	PDVUdEb9Op88E00ywsbFYNElLEyIm3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798627060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
	b=r8X4wNBxsw5eQ3mGV27YPqDvsisfROo2Ec7BETmS+4gaOU9PPCsy0Snnn8SfjwKtzKW9VT
	kJA+VlTvGz019FEIxsxLWVABbtDUKDDDmJYJOHr7xcAMrfo+pB4j0fxPP9vrsMj2G3xlns
	3nhsbvWv+hg+EnrMu18sWYOyJz0Qn3A=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qo577KRl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2978227a91.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627059; x=1799231859; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
        b=qo577KRlYqLUnAb9pqz2ZlkCYkcgYKyTrf5LoN/E/+qFb7KfRWLnIkdk5OPiedA/iQ
         19yVsmcHoR2flkEwoCi/B7khhPQV4QTKZaTcf+mObCRZ8T0tnHOz4VC2BTnYbYku3IsR
         8XD7WHU4Cpqs1hbSZ1Tj5A0/eeNxnW27mR6EOQQllp2kheS1oD1l4fk0adJu8uMR59s+
         qPkokIwgwK861SIX+uDP1EQKZ+WtfLENN+tY374s6e8jja7XRD95ZeRqZQyTik7XZXnF
         iyGktjrPb/xALDatE2DJCib7ErB9uShn4v15k1vSX2QjyY9H88Hzv2EK1t24XmUpRJeg
         /fRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627059; x=1799231859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
        b=kKN267UbcW/JzhCKuG/sZg+s18UWt1E/MgAXpkf23PwJVZSRR/zWsJny6RlOoaiPJm
         3Fp+mGYS1Q0Db4ffmoscA7KKBcjmQFmVYE0AsGR85mmKneJXHB2RkLOf48w/9qgSd2ZZ
         igwOZ1frel8+skf8pyFda9cWH1bzKMiJLCwZUAIhgfgG9S4Ivt5ho/t1UxYQdc4Ygzoh
         sML7bpYArfSgcDrsM5SIJmFuJY+clWNREnmDf8yXnPL/dVcdeGy/MyTtNoSTuxZAbqjF
         qwapEL8UMQJiQVaDbBvFz+/Z0+dWA9UKEqo6sI3MvCKxe2yF+Tr5mMvcoKhB5ZILpbyL
         RRUQ==
X-Forwarded-Encrypted: i=1; AL+hErEbt1RVVteQ31dhR4Zdz2xulktrDnIC+bpIE519hgHvVdeJtuCvktp+RFEyB+XmPfkgYBxxJT4BaQ==@kvack.org
X-Gm-Message-State: AB4q+uGE6588zGUcY54VtOg9WX95DySJMvb1tElrAQ+NlZWUGG+nC3Jn
	ppkoHFMgGI3H9FyOGRqDWoQF9f7ZHLd0Wa2pRH35ZYkh/sxRt5Po4mqV
X-Gm-Gg: AZFdTZfxPpznpZzM9EKa6MD8cPFTbzgskYqKiekFfxGxWhZEcYkSihelix/gQ89bSfr
	jimYz9kSZ4RkZOCk36Iq01DyoaRswY+UGdX7waHxi6M2l9xHNnuI5TTHo52cmHbYjTkRQyHPl3n
	VhV4GJA4TKX9dhmCPhdeACh0tmjGc6rJS+NocOfBhq5y8WsLT+P14IkwOQks17k9dcEGkd8EQVE
	FjBqApDPSghPqKg8wKMXWueZwB6QNthYdZa0weunDqJQa92hTxidwzpskx50ycwlqg8BpYdV3LU
	a3UCezo1Omlh67KKpDQJ8FpFX1h0hERLg2o2EucsNrNcJweMauSuTLilzPtnxGSKY/J0t4qTW1T
	SNh7FXsnyJjElKfN6R8cZ8MrhnJ9hQax5kt5kWrPESCsNvdoTwsf9jOTenYnn6JYhfFEhFyibll
	vw6lUaSkST0ODefPQvk3D0eTGFDl+bXafqfT87nc9ez4kE6QHqKNUBppBiWSocfX8xLqviTTwmx
	waGI8xKdvCtqX6YUdhGMcoyoJWsMNPqHtmmMyX+Sl7q2BE6xPDw3QOKWY/f6RmkeOrHi5THUHbN
	gBsRkz3t9ow4Z7Ewhbdg2iBb9UO+K3CIfT+iXM3JvLxzc32sqgBZT5QOLkOZgE7hhA2A6AFgbd3
	DmozWw65qGwmW
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr10415448a91.30.1798627059480;
        Wed, 30 Dec 2026 02:37:39 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm3608705a12.6.2026.12.30.02.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:37:39 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>
Subject: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
Date: Wed, 30 Dec 2026 18:37:25 +0800
Message-ID: <20261230103725.3728042-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ubh1a6ju9kwyh1i3dw5iirxpwsktqxpf
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C043440006
X-Rspamd-Server: rspam07
X-HE-Tag: 1798627060-499097
X-HE-Meta: U2FsdGVkX1+a6q46Gc7g+yRLjm8DTLBgtLVE2HmWQDzTFabCVvfw9OCJuE0eFjZa3DZKMj8cyCkF2eG+d20mrLLwy8ZXFmi6+86EpkuEu/PbQgAV6BYrLplMY8Wwu+YXrBPuVFmhPaXZqcU6rOTrnuJfdLBhFkJYEF1ofzMs0Nok3jnhQuoQC6OLhGySe/EUvdywTdkvpdodc4PralZ1jd9Eo7+D2zw4daDPbL+zDOUtmUaZ0W8zYKK+2JQ+ghFfi1ZumpX79DTFLRgR9KeIm6CVePt0seo8DtOgyinkk0g9Rh7OToW+EefEhnFqtgHJ1GGhXk8t7H8Y5qsRKFuxlih0gVb6mMYy5bhRhHhSSHqdcheXSiaES0+X+vYVURZMUvw3Ewjr85iYXFNp3Q9cseyBJ1KAUWf+Vv6G4SeHh2HSVsw+ryqjf4d8OqFQqrBQ776NL6tD3psUTR+nUoTadaPRokeXwhPfxDi+GVERx6KxRcZzp5Uhptn15u2CXGV2ZpFR1OPuOdcqMPNDBL+uI8/VSZpKtGQDfRpsUn0Z9ieZTgZcSocs3d8r/fHJjIsS/dOqArirQByw4X6fv7FTvP7vG+1GKhJv1y8y3lFCHecMfqQYB6535acsADhOssIhL6ycA4SJMpuq+5DdJNIdCR/9auGYrcfEFXl50nvE3hogkxXDPfzgzsViEGz4YnEjCVpA/eMTJwCYSbsH4+GXg4EhMGc9/Z5XZOF3VgckVKTDATKArT7MVSlD48w/tZnY1k/8wvJqQ4gr/mZhRa7xxtTU27/b1D/xLfTJgjj+ioMa4UHtjEOxX/Vm0IH7O4HTdbhcjKVaMJnsYc33zLZBMvSisclUMTB5YeVYRl7kfYnuSuktk6u4jU1UTIIXI3moeZ5X0Dp5PUrtzLOO+Nj2Ra23OpiwUwD7O/MOQbhwSSiZPFHtUp0Q9lP8cWPCjFAWgze2qLfncOvz19SLPyG
 tcCcYR34
 ezcapwkozsROLTn3wJog7/2K9zPyQVLgSrGVrIjvljl4ByUA3DJblpycBd1/nGMJ1bX7lgWBgeK5DeSeEHmLuCedzRthl0Rt7/KNaESNemjU5Xt/rkrUfGi6YSYOBYYk+LZmdDMSiMqDGLu6UTzcRk3CqAY+nfx3dsqBRv+dhmotML3kQZJgYBcrfzJSlmYeM8E+TbqMQv+jrDmqfpfGTzhTNYdQM/fNcSZj0ZUQMmZEQB5MOpQwDa+zEOkz643BrdWP/PROCEz4uNVoMtMWcA/6eVRIMjAS6+SQl3nwIhlf1l+1PHEeJv64gSgGeqp/UNKgZhsqbwwjsRtO9TiqZgoW5tIQkjiQ78DOoH8ZDE7/zrUxpAbkt2GHInR8hh4bOgXCDVkg/KRUuyrOHoo7sg/mBgYeppcaL3vkt3rkstPjXt6xnDeycLasvn/uxv7RKpSrU3I7cDk/tGhc9gftf2W4ccBmOletpt7CfBw6RbPeCAJH3LBmcF7p6kAFCYkqLzsyB02AEYw33ZfiOQyEbOdw4cwbXtpETVKggJ/r/KpfQds6VpXQcrrzhUk2b3YlWEW6Bmfp6QWTepxh3ldNGLj12Z4PGY3jgKJAf+VPTFnffJjV9T3BnHDy20in8IvTF7cxkG8d6a3f3Uj1n6asaiKMgPxw07VQshHS0mUeN+8CH3rrbK5NlTCKr6zjjApWdR8kM3oSu1kbZhxM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

Since commit 89f1c798647f ("mm/mglru: make generation page counters
atomic") converted lrugen->nr_pages to atomic_long_t and
commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
without holding LRU lock") introduced __update_lru_size_lockless(),
updating generation page counters and active/inactive LRU size counters
no longer requires lruvec->lru_lock.

However, reset_batch_size() still acquires lruvec->lru_lock via
lruvec_live_lock_irq() even though every counter it updates is safe
without the spinlock. This causes unnecessary lru_lock contention
after each batch in walk_mm() and after lru_gen_look_around() in
evict_folios().

Convert reset_batch_size() to run locklessly under rcu_read_lock()
using __lruvec_get_live() and __update_lru_size_lockless().

Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 include/linux/memcontrol.h | 12 ------------
 mm/vmscan.c                | 18 ++++++++++++------
 2 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 886ca2fe6210..29bcdb2f77cb 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1568,18 +1568,6 @@ static inline struct lruvec *__lruvec_get_live(struct lruvec *lruvec)
 	return lruvec;
 }
 
-static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
-{
-#ifdef CONFIG_MEMCG
-	rcu_read_lock();
-	lruvec = __lruvec_get_live(lruvec);
-	spin_lock_irq(&lruvec->lru_lock);
-#else
-	lruvec_lock_irq(lruvec);
-#endif
-	return lruvec;
-}
-
 static inline void lruvec_unlock(struct lruvec *lruvec)
 {
 	spin_unlock(&lruvec->lru_lock);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 1dfc383c559c..1deab2184ea3 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3796,11 +3796,15 @@ static void update_batch_size(struct lru_gen_mm_walk *walk, struct folio *folio,
 static void reset_batch_size(struct lru_gen_mm_walk *walk)
 {
 	int gen, type, zone;
-	struct lruvec *lruvec = lruvec_live_lock_irq(walk->lruvec);
-	struct lru_gen_folio *lrugen = &lruvec->lrugen;
+	struct lruvec *lruvec;
+	struct lru_gen_folio *lrugen;
 
 	walk->batched = 0;
 
+	rcu_read_lock();
+	lruvec = __lruvec_get_live(walk->lruvec);
+	lrugen = &lruvec->lrugen;
+
 	for_each_gen_type_zone(gen, type, zone) {
 		int delta = walk->nr_pages[gen][type][zone];
 
@@ -3818,15 +3822,17 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 			int delta = walk->nr_activated[type][zone];
 
 			if (delta) {
-				__update_lru_size(lruvec, lru + LRU_ACTIVE,
-						  zone, delta);
-				__update_lru_size(lruvec, lru, zone, -delta);
+				__update_lru_size_lockless(lruvec,
+							   lru + LRU_ACTIVE,
+							   zone, delta);
+				__update_lru_size_lockless(lruvec, lru,
+							   zone, -delta);
 				walk->nr_activated[type][zone] = 0;
 			}
 		}
 	}
 
-	lruvec_unlock_irq(lruvec);
+	rcu_read_unlock();
 }
 
 static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
-- 
2.56.0


