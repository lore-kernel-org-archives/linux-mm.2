Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 523B5606A322
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5y+MRvh
Received: by kanga.kvack.org (Postfix)
	id 4AAA86B05C6; Sun, 27 Dec 2026 06:22:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45C4A6B05C8; Sun, 27 Dec 2026 06:22:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AE286B05C9; Sun, 27 Dec 2026 06:22:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F1EFF6B05C6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 392E2140381
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:47 +0000 (UTC)
X-FDA: 85589525574.24.3943920
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	by imf24.hostedemail.com (Postfix) with ESMTP id 52633180010
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h5y+MRvh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370565;
	b=Lfx2hW7Q3u7BFAqpyac1Zn9yShIavL9ubPX71xDkJPpDUTS/9iw1lmbxLXoKj8DLC/Ze1A
	M9QN8pjMVUqJw+7ksQALHMpDTkWbUG+rAcO94K31+tFemMNcJHOiwuMp1b55ts+FzpPg/p
	PZovWRJb7EtcFGQ7vDekgwYNZ5kJ/go=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
	b=yPVuO4OSp6QKRD9iAuPmtWPbBp2LBONxS3jS/lod7/g1/v/ok6m5kSalXCbnwc+eJXCo6G
	YmLVwCvq/Nhac4VR3ykl8Kn5WAZ4Yhj3EfLviHGTmoj36/NRI+cpJzYw83O4TlScj3FpxZ
	eE3Tom0HBFQ/0E8xhnDgcFL1yuOl4ok=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h5y+MRvh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6395941c88.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370564; x=1798975364; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
        b=h5y+MRvhGMvUD5DXxqETThiA+HeeAqgORnVAbhZSkBemyxWJdwgp89CvAwpZKuQqLs
         ZDhpI8vIkkPpC7N8bMyckFcKaf3q7Pmyig0kOBZLs+u2kvH9slIjamSQOgc7itfTxfMR
         c76A+TOwboI3Xj1U6hMB85rATDH4iOf3kwllnbSbbfJvAFJ44ndzXEnLU3+rMLVbwN98
         Lp/PdJddVj/QjkLsam+UUv+1CRHB+WJjYtFgEKDY6hDnDIF5Y5Mlw79kwwyKOwNfjn0M
         pjLGbwKwhvMDZBQWM2Pe/57abfW45rFIrNGO48jiMksZZQSersL1LTMp4/EbU7ku5+fp
         RqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370564; x=1798975364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
        b=rXzgAnRTNk9J9BhP95HGvfeop/VyZzZXMryEV7ahruB/I7mzkVKlzx3JK9C7NnAKz5
         bZ0Sl/hbMo2QvKXWUclkWSinN4jRnZSvPqjoKO+djit1yZZ9dQEQFUY+QLhGBVTq0fxd
         YAiUHyu44z/2hz80J5PWowHSCgukms3tm2gC6y25MqSEK1AoHorGjx3J28GR/4PGL1M/
         qfvig2tdj1h0dqmH6WBwpX7ABh6DYu3E9SpOmlDmEoAASRHqBm5QyVO62MqtedXl4yLF
         HVA1UonNT8sttdxqU9tPCCHNgPFamsfCEqq4MIDT7WG7x1Wi0BRpbUJONE9BLlXi8Nr5
         9/mg==
X-Forwarded-Encrypted: i=1; AL+hErFzg5um5SDZY4NQK2F6xvBn5Ja8ctftPeVJvBLCt28kvszz05sFUSrzm9ovpf0goqppWSyPrY4/Iw==@kvack.org
X-Gm-Message-State: AB4q+uH6C9lZwp9TCQnCfHpUPvMZmXHB+ugXZT95a4iUBwJNKOfB9AGB
	+XmohdQuZ7DUxrV4UddQ0lK8EGEbfccTVp+aLCPDcsfdyOPw1fUpmxaP
X-Gm-Gg: AZFdTZdujgitqHwSDBIpMsRVx6P4X203XWuzBSQrHuv+DEcC8nAb2tZrAYxT4UPwzBr
	R1aNOozkp+VvPxu/BKtXPoLq/54obmfBTxy79g7kyPHx8l0UfJw+P3AEQ04c1+jzIxxTSZiQ1PP
	Llgp78mFLR58tZKVHHIcqHsAvL57HO+agL3Zo05EZVdLbt09NmfOTz7uqGS+NltcLw/LjerN/uF
	U1mfb1GlqtHbHdxs02Gy5UlfVoqHVXjqLePUru1mVmLx7RkWbhtJ9jK2sI2TFSev+/UthIjI5XU
	T7o8PCLHZu8ljsQ0Kj+artLxk4BQd0+eDy9XgQRBIZcd2Y6c3svE7MKL9g8Y46jzGcU38OQjme2
	BEM0R7sjODe1it2c+vQAd+n4IGRfdWlL/AA7Vvz06xccamVBS0DasA0fY0v3baNKicN5e3Yvu4o
	BfhyHoTXWbFDpHoX4IWmpCFvQmqHyzZQRdk8U8GwMV9fzik11WZsHbPqbYFsR4XALCFVCl5JqHq
	p+EV7mEu168K7a5JRoM7BmGLwDcqwHaLv+NXdi5VZwaBdGj+4K3KBZTZXbutMg9PJ4jEnWK7EOm
	zF1RJlA6kMKqXxxlfXAAagoKfyZKJ6Bigj/s549CATcrg06F7fh43xjVIZVrxqA=
X-Received: by 2002:a05:7022:b059:10b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c9b731bbcfmr16660959c88.18.1798370563982;
        Sun, 27 Dec 2026 03:22:43 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:43 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Sun, 27 Dec 2026 03:22:19 -0800
Message-Id: <20261227112225.32140-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3zmt97fcnis9ec5ysu1sp7y93ffd71qr
X-Rspamd-Queue-Id: 52633180010
X-HE-Tag: 1798370565-24804
X-HE-Meta: U2FsdGVkX1/zriLbj9MS1MfMsTBeTIfQ5A9kKH0HcTFOxe20QAbzOFiVGD5aSlDYIli7FMNPzfBhc9YWajPWngqVnhjRrNUFl7ZnrsGvqDbUaEFSg+5/egMMYIt7YOihbqKsR1SXZHNSSeEn2UmontHcGsjIET3NRMa8h0wEa16rRA/XFrQ338EMd4agKnZtsjC2yFW8p74Q4BtsS6R4ylZHRHdlKUu0VOlLEf6eawETjtUsIoG5W7on0HUdR3ZW2jIRs/p1yzlvr0iOWoBXIGYg8Dn+QbgAvuttSvo7fpWotJu5Qm7eggEz8qmcW+5LTdowYNqVgOf6F6zqAE+CmKVK5a4eDg6/4OeGGDNTZ+1qqYuXEPBJtsAycEqKUGo/LbH9RdTQGqtOrgTAwUzRq863AMfie1R6+BZ2RPORo3rVIQ0AkVHjkctaZm5veCjD39KBDwqRtDOv8MRZHREIXmK8alMJ8ScoUptB5Pn3xT12J+5IzyX8QQWElGvZkYT/lkTqTZVx5PTj2DAXEyLK2jx2OA+9ySwDbMbltQqY0cJyoUxJm4AGITvomTVHnE0RnXXFr18Z9sx6q73r6pV9Jae01Bn6iEggXz5+O3n128NXfDXd9/IzTQaUWQA7dAo7lilWdBLc7dXpXn005+sp+EYuCWSK0oTZFrinCW6Q8AB7iwjFTG4pfHrVS8T3DEwjgkrZtxa2KYdPozCt2k5wndxiX7MSc0D6Egm7u1FRiL1U5TCvuMj67t4TSoLIGstcdOSaRv2BasOExt7H8+zfNthgVVEoFYML4g7lf0fOt24ANlcvr8dwxNW5X7g3jrc6UqpifZdhoQyNpA47m7mNZby935uhfHcNOIY1SiaRUfUsDCfzZ7PPRXM/utjXLimFAiycKmfev8dj+EGgoc74+0bMP9Kcp7ue2mL0GZqw8q3f0Z2jr2oNgc3J9roEdu1hAUhW8xTcJxejguaqFCi
 KeGOBNew
 M4ERa9lrauJ/2WuIlxHmaHoRHyhKYyIFpXjIC1uarO2L3HHBTv8CzJu50vmC0dXmsxit98YBjKiOS+pB86OK2ZsSIx79virzfGF/5QegOPcZYgowebyKswWwiIq2NkNq91Hu1madhFx8rmOWsfB69shjaNDZncispEiqUO1QpexavmtqWgqO0kib57qSWrcve5x3mI8kn4MgNYQNETsHgZGBfXJkVyMomcfuY4NdXJAMZ/zF5RWAX/w6r3be8uI1CE7DaKZ6+kjPePjHpwoDBd+99sShJH58oO0+d3/f4oFfRf2att34ot+h96zoBCgUoGGaJnL/PqilJQG0d+l/MJz5IqM8JutzRHhknuaV8oLFFlI9/5FO+sxo6I8505yhFjU7s/Wlhm6ezMSgy+uZSVH8axHPbbfAoIizZxe6CmSZALM70iu9Fz6J+OnRVcixJWVQrj08j4IoS9a6MbA4k4R2WG+4WL/45H+dPH6yzDPu7ha/qNnRu99HEW19oRW9QyJB+jWDrIfJhN3TqhElfP6tPGOGyx4VR3CwHmfwJwKB5lHqO/3eiJG63IuPjCB7Z9tdEXGlzf9/erKZM1Zj/MbLBeSuVKMXLru5t5AOPSsIGe1x03pCuO9CJzg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With this patch, zswap_store_pages() does the zswap atomics counter
increments, getting pool references, getting objcg references and objcg
zswap charging at the batch level.

A new obj_cgroup_charge_zswap_many() is added to enable batch charging
of compressed bytes for multiple pages/incompressible pages in order to
accurately update the MEMCG_ZSWAP* counters. The size of struct
obj_stock_pcp is preserved for 64KiB base page kernels. To address the
issue flagged by Sashiko with a batch of 4 (ZSWAP_MAX_BATCH_SIZE) pages
exceeding all the uint16_t stock nr_bytes[] entries on 64KiB kernels,
per Yosry's suggestion, a U16_MAX guard is added within
obj_cgroup_charge() to skip the obj_stock lookup if the size being
charged exceeds what stock->nr_bytes[] can hold.

The zswap xarray "tree" store loop for the batch now does this, which
changes the error handling for batched stores:

1) Calls xa_store() for each batch zswap entry. An error here branches
   to a "store_pages_failed" label that calls xa_erase() for previous
   batch entries stored in the xarray; frees zsmalloc memory allocated
   for the batch and frees all batch entries before it returns false to
   zswap_store(), which in turn will call zswap_invalidate() to clean up
   previous batches for this folio.
2) If xa_store() is successful, the total compressed length bytes along
   with number of incompressible pages for the batch are aggregated in
   local variables.
3) Once all batch entries are successfully stored in the xarray, the
   objcg for zswap is charged, objcg/pool references are incremented and
   the "zswap_stored_pages" & "zswap_stored_incompressible_pages" atomic
   counters are updated for the batch.
4) Finally, all batch entries are added to the LRU once they are in the
   xarray and accounted, to preserve the publishing order.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1035.82         1007.25
 sys  (s)                       53686.77        51035.26
 user (s)                       35630.33        35599.85
 zswpout                       925089094       906676795
 zswpin                        594526209       576897700
 pgmajfault                    591823594       574281084
 zswpwb                                0               0
 high_events                     6464675         6296797
 mTHP_zswpout:
  32k                            1302661         1305489
  64k                            1009753         1012318
  128k                           1019156         1022938
  2048k                           440404          434497
 2048kB-swpout-fallback           134138          135710
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   30.77%          31.08%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 15 +++++--
 mm/memcontrol.c            | 29 +++++++++---
 mm/zswap.c                 | 90 ++++++++++++++++++++++----------------
 3 files changed, 86 insertions(+), 48 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index caef9f40cdeb..9d8eeb65cca6 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1266,6 +1266,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
 	return NULL;
 }
 
+static inline void obj_cgroup_get_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
+{
+}
+
 static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 {
 }
@@ -1968,7 +1973,9 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  unsigned int nr_pages,
+				  unsigned int nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1982,8 +1989,10 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size,
+						unsigned int nr_pages,
+						unsigned int nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..15d85645647f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2157,6 +2157,12 @@ struct obj_stock_pcp {
 	uint8_t drain_idx;
 };
 
+#if PAGE_SHIFT > 16
+#define OBJ_STOCK_MAX_BYTES UINT_MAX
+#else
+#define OBJ_STOCK_MAX_BYTES U16_MAX
+#endif
+
 static DEFINE_PER_CPU_ALIGNED(struct obj_stock_pcp, obj_stock) = {
 	.lock = INIT_LOCAL_TRYLOCK(lock),
 	.index = -1,
@@ -3691,7 +3697,12 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
 	size_t remainder;
 	int ret;
 
-	if (likely(consume_obj_stock(objcg, size)))
+	/*
+	 * Skip obj_stock lookup if @size exceeds what stock->nr_bytes[] can
+	 * hold; this avoids a guaranteed miss and prevents size_t truncation.
+	 */
+	if (likely(size <= OBJ_STOCK_MAX_BYTES &&
+		   consume_obj_stock(objcg, size)))
 		return 0;
 
 	/*
@@ -6369,14 +6380,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: number of pages stored in zswap
+ * @nr_incomp_pages: number of incompressible pages stored in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  unsigned int nr_pages,
+				  unsigned int nr_incomp_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -6395,9 +6410,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(objcg);
 	mod_memcg_state(memcg, MEMCG_ZSWAP_B, size);
-	mod_memcg_state(memcg, MEMCG_ZSWAPPED, 1);
-	if (size == PAGE_SIZE)
-		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, 1);
+	mod_memcg_state(memcg, MEMCG_ZSWAPPED, nr_pages);
+	if (nr_incomp_pages)
+		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, nr_incomp_pages);
 	rcu_read_unlock();
 }
 
diff --git a/mm/zswap.c b/mm/zswap.c
index bea3775e2489..aa4550207441 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -473,12 +473,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
 }
 
 /* The caller must already have a reference. */
-static void zswap_pool_get(struct zswap_pool *pool)
+static inline void zswap_pool_get_many(struct zswap_pool *pool, u8 nr)
 {
-	percpu_ref_get(&pool->ref);
+	percpu_ref_get_many(&pool->ref, nr);
 }
 
-static void zswap_pool_put(struct zswap_pool *pool)
+static inline void zswap_pool_put(struct zswap_pool *pool)
 {
 	percpu_ref_put(&pool->ref);
 }
@@ -1565,7 +1565,8 @@ static bool zswap_store_pages(struct folio *folio,
 			      struct obj_cgroup *objcg)
 {
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
-	u8 i, nr_pages, store_fail_idx = 0;
+	u8 i, nr_pages, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
@@ -1612,10 +1613,8 @@ static bool zswap_store_pages(struct folio *folio,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'store_pages_failed' needs
+			 * to unwind entries from [0 to @store_fail_idx).
 			 */
 			store_fail_idx = i;
 			goto store_pages_failed;
@@ -1629,47 +1628,62 @@ static bool zswap_store_pages(struct folio *folio,
 		if (unlikely(old))
 			zswap_entry_free(old);
 
-		/*
-		 * The entry is successfully compressed and stored in the tree,
-		 * and further failures will be cleaned up in zswap_store().
-		 * Grab refs to the pool and objcg, charge zswap memory, and
-		 * increment zswap_stored_pages. The opposite actions will be
-		 * performed by zswap_entry_free() when the entry is removed
-		 * from the tree.
-		 */
-		zswap_pool_get(pool);
-		if (objcg) {
-			obj_cgroup_get(objcg);
-			obj_cgroup_charge_zswap(objcg, entry->length);
-		}
-		atomic_long_inc(&zswap_stored_pages);
+		total_batch_comp_length += entry->length;
+
 		if (entry->length == PAGE_SIZE)
-			atomic_long_inc(&zswap_stored_incompressible_pages);
+			++nr_incomp;
+	}
 
-		/*
-		 * We finish by adding the entry to the LRU while it's already
-		 * in xarray. This is safe because:
-		 *
-		 * 1. Concurrent stores and invalidations are excluded by folio lock.
-		 *
-		 * 2. Writeback is excluded by the entry not being on the LRU yet.
-		 *    The publishing order matters to prevent writeback from seeing
-		 *    an incoherent entry.
-		 */
-		zswap_lru_add(entry);
+	/*
+	 * Each batch entry is successfully compressed and stored in the tree,
+	 * and further failures will be cleaned up in zswap_store().
+	 * Next, we do bulk accounting for the batch: grab refs to the pool and
+	 * objcg, charge zswap memory, increment zswap_stored_pages and
+	 * zswap_stored_incompressible_pages. The opposite actions will be
+	 * performed by zswap_entry_free() when the entry is removed from the
+	 * tree.
+	 */
+	zswap_pool_get_many(pool, nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     nr_pages, nr_incomp);
 	}
+	atomic_long_add(nr_pages, &zswap_stored_pages);
+	if (nr_incomp)
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
+	/*
+	 * We finish by adding all batch entries to the LRU once they are in
+	 * the xarray and accounted. This is safe because:
+	 *
+	 * 1. Concurrent stores and invalidations are excluded by folio lock.
+	 *
+	 * 2. Writeback is excluded by the entry not being on the LRU yet.
+	 *    The publishing order matters to prevent writeback from seeing
+	 *    an incoherent entry.
+	 */
+	for (i = 0; i < nr_pages; ++i)
+		zswap_lru_add(entries[i]);
 
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < nr_pages; ++i) {
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(entries[i]->swpentry),
+			 swp_offset(entries[i]->swpentry));
+	}
+
+	for (i = 0; i < nr_pages; ++i) {
 		if (zs_handle_is_allocated(&entries[i]->handle))
 			zs_free(pool->zs_pool, &entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&entries[store_fail_idx],
-				       nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(entries, nr_pages);
 	return false;
 }
 
-- 
2.39.5


