Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26EC2606A685
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAwAWXK3
Received: by kanga.kvack.org (Postfix)
	id 15B246B05B6; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10D396B05B7; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3C906B05B8; Tue, 15 Dec 2026 03:42:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DF9F6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:32 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 86F60120E87
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:31 +0000 (UTC)
X-FDA: 85545576102.01.E22C538
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9EDED2000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAwAWXK3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324149;
	b=gYRsWbcCgmTBHaA45AzXerJcdPL9f11m7LNiapeAPjH6YieAgHq1MlcXw2SpWjmr3bONDK
	iQdk2sPMhFG7q8P9wV/yrIrSJV8IJpo7L6PWn3A2CqUqbtBCH+Fu6zJZ15jJDlcLWvCHhb
	lKRg25RZ2R1KlQJEfyTz3CDVa4V844Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324149;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
	b=B7jiek6DwCj10BdYhZ2BHZMnVKL34uwhNXrzcbGT/2y4nbTVJq1GdVGN/d3TB9YcawCdDs
	bTAEbVx06vUOvuy7MP+Av3tW0ZImhP4F+JCw2RGGOBZ95myE0izANKHeOArh79yRkor33I
	/JSxsqZVvftQzRztjc1IzeEvkRWHjOo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAwAWXK3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so519058c88.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324148; x=1797928948; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
        b=mAwAWXK3cnha6kD5T29cae2fZcMDll6ELkv47ls0o9kuAmuhdZwGQPN+ywKm96DDEX
         m8sFWRBIyCY7I/YBLeC+GzLTnIlGycV6qK8Jl3ELVzBsBwOZdGJJW2zIEoKOCQg8yKC8
         VXOK9bx8/B0IXfg/hVbIZTgs5LXwswPU0a+hVlG3ddtJDQQxChiMCdzrXMLZLDIevuGr
         9mDWtvWXZUCeyNNEiJZreAFtT7xmUIWKUtPZaQg651ONvoRO4LicU0goktceHtg5i4gw
         KzmwCIvMiXbqmeWiPiJu6ILODgzYaiDhWRLTeEGbEdpo+1JktSqyzI/5xVF798hOgHlY
         MB7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324148; x=1797928948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
        b=jziayjNxC5HbRK4Y2oX/EOiAlPpMjT14qntiFBStFDoMCwRXArGmT9Y5hVkYtbHFqk
         ahsy/PYcIIMv6x9k8uz5yU6CasBqWeudcW+ZPsXMHgXh4/2zpB8kp7LvT5UToYhINwCn
         oJ8WTXbQnpHrhFDssmmwUFeJmqAyeQ9F1V2moFuhWmh3biGXb5VxoqXUSpdcB3D4igUy
         LlCXyc8LzBnFoFy0So8e0xTo+vtUCHP6MuV2l6PzWMPIXlDJx9/aLDsDP+OiqG872HlI
         tBtyqvJY7grXBrNpr45V8FWH3c8wzm8n23zKeURldfkhgEsAQcxaV2dAquv9/YEDweop
         HIDA==
X-Forwarded-Encrypted: i=1; AL+hErEk+BteWYXjsX2P9zihmMg8RB25DY/hoy+K0oY5/YZrgKhGa0NX/83qPsgdjMydvvlpgDv6TvR1GQ==@kvack.org
X-Gm-Message-State: APuU4Z/8JkkwwWPHlvSnBYAxXOfotGInUFM3YtXsvO4dHF/pn3FBv8kw
	tlDhNPkt6aPOLMmFFTxRnIrlY6IkPEdUVitui15qaC1yuGSrFfvOhjWF
X-Gm-Gg: AZFdTZcNc7a3vhkbNGhvWl6OGVZwRglV0PmAi0mUt8LTplhrzdb8fM0zox1MnxlqsMz
	DNaMlG6MA4IeKCKPX/ZEgH8g2aXHiuQA6fzIwEUN3WC/RGbJCHpmLoRaFquRunU49TPjT3wMCeu
	woUp7ttoM/r4ha8bOvAlWetc7IGn+7DHrcBsWZAnqOegafgqEcT+iMFSxQaM94u5BKLh3924ye4
	QnjFmZ98OYhYuXJgn3iwW8JoZkIuBNvdpJDrzwckZWec4Lf++x8GMAI/TL2nTgGQ1pMEgb3eaA9
	CNgKlebs3mRL0DvQRrZadN+Ds4AnF5InN/s934De4syKJX/Jz1o9Lp6gcdp2wdK9SKBZyKcKaZV
	DMjkDOmXgKXSbXGL2aFOkqBypqbZld1hZdUKChntJo2rWskhpHtEu5Uw3QAafTb5FnAj6iNsOUt
	tNebEn1TPIf+FQJkvpNN6cVsGq32hliQKRUEvgopqvFYIsa3UplnB7Z29318d1DjsovVNgTTCaG
	jMnG3/yriQUOmuTszHs6ApBXrl4HqujLXHo53Ymt7kXKfOBA8Tsd6rGkEgAEIhsnS9wDNEroK4/
	BdjTeaI5yGoTMt1+eIGkYpQLVLdbfRomESAickfgGA==
X-Received: by 2002:a05:7023:c9d7:20b0:1b6:1fd3:dece with SMTP id a92af1059eb24-1b783bcb038mr1192473c88.7.1797324148215;
        Tue, 15 Dec 2026 00:42:28 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:27 -0800 (PST)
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
	senozhatsky@chromium.org
Subject: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Tue, 15 Dec 2026 00:42:10 -0800
Message-Id: <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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
X-Stat-Signature: gszne1tuqegzad8g119psbca7qgrhon1
X-Rspamd-Queue-Id: 9EDED2000A
X-HE-Tag: 1797324149-817120
X-HE-Meta: U2FsdGVkX19eJ8v6TEw7dnAzPMj9tAIDhxFPOGDv4QvFpuMtvv4MjskyPuTa983IHvN1iCHJ0cw96qvTbLsMC5S+kATNf2qMIGBEzDEQIFaONwJt+9bzYdRePOOmN+qwrkdCXTvJuaY1ugP5s/fn94KrliNAD5YQiHyi5fLcgDD5ismwXhWmnjeMQN/uN6fMgskBfehs2OMpFoYVHm+hSFhPtj1vKLY8Er/Q19QGYzXXV+vCgMOIDeuJmZjllfdy/z6aVX5dY5sIZ9RH8zfqvUYx8FYp/jmdlK8ZpIxGCOTTgeQ4Vx6xkgi2hZZsUnY0KIBVZb8+FKqlZVfnS5L0gUMDNnkLeeTdPzy6rdIV7u4zqmw8AMRuFqaLorXm9JkPVtuQYl/hO4bmIpRUdBvbChjacqERCQlmxbPkc1/5FJ9VjNkBrsrOg4eUvh141JJvBeTgLuxsYyUN80qanSYJeiQLzutJ5l8IV5zz/gyHorf8nunBVm2Hql1QdKNIh5KlN9NUrjQlLYtsUxi5J0ajVCC5Ze9HhhitbYtHip2DlAZFDmjcsFgNMpxXJW8pJ9JXNiZS/3rXSec+B+gc84tvkgoEWFAVZGZz3y9iaeSOdKTghQar7mSFEN+aCm+ue+H6+aHrchz1Kh/qmgcjguO2bgzVO7dhJkQHkgeRJsU+zOK8FQ9As+QSZsZFqAMhmfG4eOm6iV8h17q+amgF1VSKtQ4tFoy/Dk3bnUvgd2ZvvarWDyC4HEpPUFeXlMVoCNOSc1orU3MZHp47K/oXD91elj8STl9kbpsPqoc4F9vgLKqwR9WiSEcj3cD5DLVfXe+7XcAgCrPURPZHJWqb9NMqdAOxXYDWFweai9n+TMsKcNi6OtH8onNL2kkTrGok0lK7gpVihT+x5f6LSB0GYtEcJ1BA3+GAn7rP2eRLIrAa5qMO7xISN0l8Z/3KCQ8C8NYSyjdO4YHLKWjEG7NeXDV
 hXoEuRCd
 DC/Fe/iINlzhdXrsbhk6xmohk/EiEMv6nIqV/vkJm8b9tr41n2qbPT1Ch6cZa+/4OadcK6U1raCXIBadW6rPJlkJogKxo69CKTrQsKSxzCTFSmTYAlyhaoIegSWFo1N3FcxYe4HMuIgt35R3DKdjTXIUYoLqw8wTVtbo4nf3jw5gY+NNTq/9LAoWUs+cBeflZlKI4vURkRrAm++cP9lFBtIeyt6vCKBaYBCVdDpS8RALwlp4liMoMnLAHN2wc5Y1LUrTLF4zTzE1iMY152lmev/ZlPn1DXaGUh4ha5XGsUTe1o0KjjxEEWV4Y+H+YMt2Wv+17iJ+Yq3g/dSrz1pa6n4U116mzORK9gPaOXoVpjlZ8UHTYi+nfxBzmn37DT/agbJzylC6YKkDQiuXKRyF29naVGTq5cpZz4izz67VLfUsZ96ZZ6rgFhux5+C0DzPbksOBlKKEmpcKC0TzoQnLw6TprEzdTvMcxcAxtzrY0FmD4GILgilVsRtNysxtFJUXcIvdlSmU0B91i1R94ScuMdLmYVh9FV6pNFMLcJiD14rdpzQHJzMJIvsGAVAaraahUPMxZZEV8doah8Z1G0JnWgCEa2tXzJq4Sd4qoGG4+Ul0hETHymoZF0x/7HQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new obj_cgroup_charge_zswap_many() is added to enable batch charging
of compressed bytes for multiple pages/incompressible pages in order to
accurately update the MEMCG_ZSWAP* counters.

With this, zswap_store_pages() does the zswap atomics counter
increments, getting pool references, getting objcg references and objcg
zswap charging at the batch level.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ----------------------------------------------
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

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 13 ++++++++---
 mm/memcontrol.c            | 16 ++++++++-----
 mm/zswap.c                 | 46 ++++++++++++++++++++++----------------
 3 files changed, 47 insertions(+), 28 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e58506977552..535776ce4455 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1249,6 +1249,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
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
@@ -1951,7 +1956,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1965,8 +1971,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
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
index f077e59a339f..cfc888ba912f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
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
 	struct mem_cgroup *memcg;
 
@@ -6374,9 +6378,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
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
index eff1b4bf1a1a..434bf0a63448 100644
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
@@ -1560,7 +1560,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	zc->nr_pages = end - start;
@@ -1627,22 +1628,10 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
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
 
 		/*
 		 * We finish by adding the entry to the LRU while it's already
@@ -1657,6 +1646,25 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		zswap_lru_add(entry);
 	}
 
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
+	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
 	return true;
 
 store_pages_failed:
-- 
2.39.5


