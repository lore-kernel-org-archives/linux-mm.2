Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4364A606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFf9DrvS
Received: by kanga.kvack.org (Postfix)
	id 950A76B05BE; Mon, 21 Dec 2026 01:43:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DA246B05BF; Mon, 21 Dec 2026 01:43:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F0A06B05C0; Mon, 21 Dec 2026 01:43:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3AE946B05BE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F3217121399
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:03 +0000 (UTC)
X-FDA: 85567047846.05.772B86E
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 351F2A0005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:02 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GFf9DrvS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835382;
	b=gsOfZhr3iQnAAkfrmKVYMiwsbIwSUzkgEpo5gCmK7juGjgu5Xd1AY+whlWV9N6K+T5jBek
	UZLyPCJaLFb+ZKI51v5ho2jSwcfSspZbSDgTvnOGVtYivTXg0oDmr5uJ2wtDaRiZrR9TNV
	EgTV7HRXbVMEMjgIOXLvd8PQeFa1i00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
	b=hCGyzMbCrpKT9zEwgiqI+528hgfWmhVDLvn2H1k/TBzW71vhVqZAdPsQdr5dzMWpoz8xl/
	7cXvwvUuPq5sFRzrI+koSthZPgpW+ukbPqrrE37yjwx9VLF0Cqg/x/WkFjqFLmgxPJEaKf
	CLvW+H3Rfqt1QvsyHZpIICHdxzkymGo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GFf9DrvS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso3135046eec.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835381; x=1798440181; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
        b=GFf9DrvSH5wPydqFg4omqnKYjeJzpH9GooqmOBhiYz810hRxyvhudKUHNBoo/sC8bi
         zWvZXxCaHewOEOybLvvr55dDR6EY1QTR8F4yJz9fGKbV4WJl6E/fZd7yUgHvd68JqoeU
         nsvT7An4gEjMn7BJeogdt5aDxnEjdmyNtcqI+Ujl1M2QgXM3Dqp5psQOuoIXHoSeDIGt
         JmNoj1rDDmhOMnuq/F4yI2LsEHDeIghchhvDB+dMJtjl7PRoSEIYICNCt7Zm8alK2c3K
         1RkfOwcRXEpQYO11ah/udNerqwwR5L4gT4v4nuRCb0vybMhh5iocTPckPXAa2u9vZY8I
         W5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835381; x=1798440181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
        b=1/bS8XVJSz//LCWd1P1bAM3wd5KnFKuaRlzwOw8XHMR2hY0wie9O5SQX9nXBG/UOdy
         3gSatcMpZzW/x0THLKxEuIwquOy0bAiOlNyUoT+OwyuLGVXyzPBv6gsyB5N0bTzoU2oH
         xd59rNB7mUTa2dAGyvE1gvA6p2GsiYhKtC0W1EtISDt20/1lbyj7/7kpM9PwnhL6Mkje
         MO0femzI4bBwSGi2mIaT2ss3jR9/bDwtUiVM42S67D5A4Hbancybbv3AUbRm07dxld52
         sA816T2Ry5FbeYo/MZCFqlunn4uRShcSZ7kIXvTk476Zt7mPKjcbk8G01FXVjuvuwTQ0
         GQfg==
X-Forwarded-Encrypted: i=1; AL+hErGOPnVfvkNUbV6C9nBfzSj7atlKS4uiCBSs05BrmOZ50NstPqT7MFEQzCJsX7F/iuaWGLyP5nhW5w==@kvack.org
X-Gm-Message-State: AB4q+uETFKRtngAzD+hi93Lb//0W9a0E8BX36NtuNcHzrfNzi3J23Z+G
	rrLDwuiCe88ZtPuKw/UL+4Wy4Ura/vUyWheqGWBgMmFxs/YJb91mV1K/
X-Gm-Gg: AZFdTZfSnD0bxNCxRSAQ09/kUR4e4Cn219eEVnqJ7GODHvCSdHgPPz1uGt8lbVGp5Z3
	lx4uWdn1QUcO6VGPOQkHf13UZZL2gV2r0tXZOOXr3izOp6YqOLQOvhC12eIrYJ044X2KMzV36oo
	9yhKxUBvSwn5WrAZ1TgxmbLL5F4eZykiVyYFyl6akDWsBjCn4uNbqMkB9aBVRQ2qd76l8WhCtGn
	5ZlG9Nv1c0XEv3aGJXXYdEYC6YZQIOHuPKyd3kia4Yu8piPzd2CffJ67dWyqMGuRKcfPJ4b6DWp
	Kf6wHvXqcK1ixK48rZSflWajeJOmggrJuIX3vO72FF7VAvY2m5z+zX8c3/NiYu00ByC7Nj5bUI8
	IAc/WTm5lD7biWK1oDKN1pTRYEV+UpV6trzcoeE800GPFhn8QXhgnlzhZ2MVblmTMK6DbbtOzBe
	GDfxVfPrKN2PZLaTyOk+SDnZ/hphiMxr+I8YfiYINUy23WRzxRtsyxSgoxKi96jDxBP6ZK939gX
	0rD9D+f37k6r11rKaOi/LfYRdOCJWEpaBaoY6K9IL78mVmReIPHcWEkfayV/aeKUnrB+O1hXuJ7
	juhXTQI4+GBcHMl4q0/WFj4DkRf1qcf+kmIkoO9sOtD09z3433LTmx2pdzwRHAc=
X-Received: by 2002:a05:7301:1926:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38a9a30abf9mr9591537eec.14.1797835380919;
        Sun, 20 Dec 2026 22:43:00 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:50 -0800 (PST)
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
Subject: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Sun, 20 Dec 2026 22:42:32 -0800
Message-Id: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: c9ioyumqdrjtnz5a6j5suz7icn7sx5k8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 351F2A0005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797835382-393312
X-HE-Meta: U2FsdGVkX18T2e/lh62TUp97u6QSw2y38A8PDFKm3Ejrwpz9uV7iDqaMD+fVdUURNH4hspiNQtxUV2iChDCaPVHC2y3biCmiuWpDMyWcjf5qd/Ier7KpOF5SfoY4A/FWHo1sNBzz4K3WsPU3SVXkmRYs6vdMIPgefEoC8tqG9cliqoHnQXh1QtYo0I3pd9LkkH/oZrD9FQfIMw0DYdXxgTJRcWqFUT/VqUv6O98xent6y8S4/w06l4pMGVn8nPyKojlL/VBryTcX+uOqqxuXqPI3PK4QFRic8L/0H+vdluNHedai0BzjDKBtvhoS21wFTI/IhQ0Bl/S+as4qwqQA5dErP9gxrqw/6IcvrDO4PVJxu0elwfab6G7XPdKxPidr9bSDchcoIulVkh3DHbAL8FiZnV6+B19cWABbzgGzBPh+3qUTNfdetg9vHkFXAMeJPig/hvwdkP4LqneG3Jom5onP8cB+Cn9ee/8JGmoKaJVIa1gAjazc4ekXbqYSfAoOG5Ss1ToZfbMWfTXKQlsKRfePpm4vqj+NtIXgS69hr7mRPvD2zew5Kw8CQouUVTqKhgHNpTEoUVAVHiqxV36yzez9xj1b7WxOljPW8BGSSaiuWRUVv9FCma2W5jJEMQbok2p7OLVT5lwtTeN77ltGeLlzLLyEpDF+rXZFGH8wlFffrso+dLAzRCnlBMTe5DaZZKB5iY+n/ay/q/FCtHQN+XnQOkrcN3HIGCs4n9vZfkQe+MaCT95hvbk9XdGaaZfHh8f6zr/94Q+IPU0GthFg+Pv1DtJeGtcYldcESxu1Z37GsGFLqH13LyW010gxg662JoMIyUwjybhwPeYMLWTnnIMsGWfeNoGNfM77VANuw/trUKjcRi7elAnyfbqvRMDDb7rA81m/BUDXxNdAMZXAXX8itHSZRJYSz7rpIzWrIYfQvF5DkO35MSKnvejNot5pKhuVYXJipgnzMVl06KH
 fdTQQEmI
 v8ZOOeTTuhpyZ8L/DNfLZ11J9g5XAJrG7KPj6OMMb11q4DYhWBJF/16WhxLFbve6bEmGvZdam2kkzKAkMyJ2eBUXN6BjnMIsdW39Zs+EgU6274FsmArLBbrmdLgzE98ewKdKB03eKOSeD+ucG15WmveYaJ/6CxjjKYwNRMDO00OMBS3LlZtEjIBIj1QmYIz4uiRokyXwMIJjlVJvOHiHsFOnsg7KW9Y7aCAS4+A/VvoyY5t1DW6v20c+xMjmzPiMxD/xeq5Ad5drEWmL12jsWZ0DMfFwqiLNrEybq6iQYKiM02AEm88T9UGrwwRi7ja6/9V6PyF0rkQQcfCV3SKVCTjCRr0nDTqsSFmTj6appaOcx1Qs8AfrUEBbLo2FEHdzn2i9ZmcGY8Pli+R56CbLz+biqoJ6JTc/8LfpPd1BpLBLmP82xReVgjhcnIbaIqzYLhFrnwDi5QldH+TNWQTlIx43oh2vpxxduBWrnJr42lTD3atraOS4jcJkBotas6/SwiwZApH/zuDnXCKk3mY1x+N/aoXK8DEDjtSf0dqtKyIs9A98eT3viKBoXerr6APeusCtv5m/LaE2cHXyGCSNFMQHflFqA1KVPi3WdyL55009JDhZsrxRTHyJFtBP/oPAyrGgG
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
accurately update the MEMCG_ZSWAP* counters. As suggested by Sashiko, we
charge whole pages directly and pass only the sub-page remainder to
obj_cgroup_charge() to preserve the per-CPU obj_stock byte cache, which
is u16-bounded on 64KiB base-page kernels.

The xarray zswap "tree" store loop for the batch now does this, which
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

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

 -------------------------------------------------
                         before          after
 -------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,725.2198     3,731.5372
 CoV Sys time             0.85%	         0.63%
 Throughput (KB/s)       63,329	        63,260
 CoV Throughput           0.88%	         0.71%
 zswap_store()       2,271.4653	    2,265.9400
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%	         0.03%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        15,925.824     15,850.314
 p50 (us)            16,801.496     16,713.317
 p95 (us)            20,269.154     20,199.495
 p99 (us)            20,591.615     20,543.885
 Calls                  922,600        922,607

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.155         29.203
 p50 (us)                29.068         29.114
 p95 (us)                31.695         31.709
 p99 (us)                33.533         33.509
 Calls              275,130,861	   275,170,246
 -------------------------------------------------

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 13 ++++--
 mm/memcontrol.c            | 32 ++++++++++----
 mm/zswap.c                 | 90 ++++++++++++++++++++++----------------
 3 files changed, 86 insertions(+), 49 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 968789451035..de1df6da511f 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1248,6 +1248,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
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
@@ -1950,7 +1955,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1964,8 +1970,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size, u8 nr_pages,
+						u8 nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339f..13bbbaf5b75f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
+ *                                from compressing a batch of pages.
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: # of pages that were compressed to store in zswap
+ * @nr_incomp_pages: # of incompressible pages to store in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages)
 {
+	unsigned int nr_whole_pages;
 	struct mem_cgroup *memcg;
+	size_t rem;
 
 	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
 		return;
@@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 
 	VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
 
-	/* PF_MEMALLOC context, charging must succeed */
-	if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
+	/*
+	 * PF_MEMALLOC context, charging must succeed. Charge whole pages
+	 * directly and pass only the sub-page remainder to obj_cgroup_charge()
+	 * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
+	 * on 64KiB base-page kernels).
+	 */
+	nr_whole_pages = size >> PAGE_SHIFT;
+	rem = size & (PAGE_SIZE - 1);
+	if (nr_whole_pages &&
+	    obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
+		VM_WARN_ON_ONCE(1);
+	if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
 		VM_WARN_ON_ONCE(1);
 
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
index 87613267985b..e16a1dec7c1b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -481,12 +481,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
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
@@ -1571,7 +1571,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
@@ -1621,10 +1622,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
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
@@ -1638,47 +1637,62 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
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
 		if (unlikely(entry->length == PAGE_SIZE))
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
+	zswap_pool_get_many(pool, zc->nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, zc->nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     zc->nr_pages, nr_incomp);
 	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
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
+	for (i = 0; i < zc->nr_pages; ++i)
+		zswap_lru_add(zc->entries[i]);
 
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+	}
+
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5


