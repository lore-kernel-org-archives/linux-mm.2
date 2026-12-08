Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B231B606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDDiwAI7
Received: by kanga.kvack.org (Postfix)
	id 2057E6B05BE; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18ECE6B05BF; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CBCF6B05C0; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CCD586B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:30 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C93D5C0BAA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:29 +0000 (UTC)
X-FDA: 85519859418.23.4D1ECD3
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf27.hostedemail.com (Postfix) with ESMTP id 04AE840006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YDDiwAI7;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711848;
	b=t0SrI/rgRRPN4qGhMbKWtmcCzsjStfAiRTAagssGIM4EeLZA2JLq3+EtHPQmWyvjtoMvKi
	XLZCh3DwCbiH5k211oPjdimA32JvM9a2lLsvNkMRnFw4hhPkfXIXUlyBSezW0vO5fZZsSG
	s7XM1Y+p0iaaAlU8c3BCWn0SguhYY8I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711848;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
	b=Sz80FEJkJt3NxnS/EzEZqO+TgjQpmmyqVSmz+hdkWrX8DX3YZZn/+rr4kPbg/PF+vsQj0g
	F0rO4oER81PbwdfSogoIm4oZlmg3RCMXlxiG9V1B5g2NtOgIW5Gc9zZ/tDRTEPzGS6w5cw
	9Y8Y58BK/HBkIkabborl0cMhP1UUXgQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YDDiwAI7;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso7474020eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711847; x=1797316647; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
        b=YDDiwAI7dfix8W8KPOLENNoPPNUxARJRUouiFhtgamVwZqTvWm0rW3CCUQJowdtEG2
         6LR/6IOfLIH+uth+VH9ErNmAefbPZSGz/ui5021HEJnfm/uspbJw81agO7hZbqbOH8hf
         cJ/z7n/qkDSp7QCrbXWA0rK6dqSDy6VSUp2bfJy1Tu4K2hOhkAI+VzqAjYI4N5Cn2C8U
         ySQoh0s54Z9MNC0wDCWJZ4G7HsuSBLTK5KKnqma/FqnXEOHNN3f7IUM3QECrjuPTO0Ih
         m7jEhgYDyUYcwuscBi0bxvNMYV2AUSku7ZegD6fs+6eJXeXbLaYVlFymbLmJb6d1v2Im
         EUjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711847; x=1797316647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
        b=n1um3LjORlROsLo8caJqVbcT1FWYWFvcGst/qWfyMclFkpg8JGBdyCoO+KgKXAPShK
         i5hqlc3j+bJRjhyjkOXkP+tB29CR5qVj+3aa4qYMOeBDALWO9KMDnVqZ4YNO4Nhy8fJS
         B8NVsy4KYZaJeCMdt8BAiozYLI/SMUWUODJvJqGPjwR1XOc0rc3vxCrRoSo0RB1aId7/
         J0Fwl4rUlQ/abmRZ7xjylYPtU1amp3pMUbWeMTeipuJmTSix7ht9bSUNwo4UpECGLJHw
         KxFRZ94HIqag9WFCp0aP6pbYFo3VLgg2YxWvC1PS56K2a40s5tnrHDojvMJsq0M5Fd0C
         pMMw==
X-Forwarded-Encrypted: i=1; AL+hErGAkr4xoenE0+GK1QLa3TEfE4Wg/B0DIwApdO/Yi5iK4YGk+sHNHCTWKxIahQWHRTBMEfRTinRjKA==@kvack.org
X-Gm-Message-State: AB4q+uGKelFQSV1aXesCL1hIJ1g5cSNIprDMRP/c5g+qkoZibibay/sq
	6E2vM6ZaP8Rn/VZBiFlocAqRIPAQiY1xTl2puiN6j7e+ktVH4busckao
X-Gm-Gg: AZFdTZdeIcKemgzI5VUgsR3Slki4ImXS/6x2/5zkJdu/mMDyw2d6tPvqH/64WaDv8T1
	Geffd4A0yTxT0S552F01QJxJsMJyYdmimkLATVLbWm1temLW+eaoPcSZWSg5fkQscBE+SeipieK
	5yHVI16EeD3xoFil/Ql7QR7eP2iEV4vXaiRQBFjFmQOhvmx1mi3z376cFgYFiiIPpFFP85L1lB2
	ZmDuBV/kqXW2X/mu2LeEPHU6OYjNcuYhrCPLtYoVgelNU52G6OP4JNR4fmDBI0JG2WIcEbdKvq9
	UhEp7wXChmxIHGFhFXuQpCs0HjExVBQSQ63BQrB7vqcbl0B4If6wWif3bltZHgKqtfmJXTpI25U
	sx0wsmY3huMBUKshaL9vjCC8x6kiHymnp6TO8fGVjb7QMW11RuFkyhuItIkmSoB68PNG7WY3K3o
	6s2AW4ar70NEvUgrXS9M0MOQ5HMpcWaFFQ0jNCYNfnS60SU8uOKODVkmAvZ5VhoFhrX2/Jj9oed
	UBTOz0E/lFOxNKDWLfZLF6lsmsbEoGKGYAY/Jbu6uNwpbCO2Fy7MxQtLbcnZ3C6oKHnhwMHxM5w
	uqHt83wfznpfe/m72rjBM20BPjqf5pceBz066yLgkmEpvas7Bugv8FMiHAPDmoA=
X-Received: by 2002:a05:7301:4712:b0:386:b351:d5eb with SMTP id 5a478bee46e88-387521608d7mr13370288eec.7.1796711846549;
        Mon, 07 Dec 2026 22:37:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:26 -0800 (PST)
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
Subject: [PATCH v6 5/8] mm: zswap: Store the folio's node id in the zswap_entry
Date: Mon,  7 Dec 2026 22:37:11 -0800
Message-Id: <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 04AE840006
X-Stat-Signature: z9ic1besdancycftp9kayo6kaqyzawq8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711847-538298
X-HE-Meta: U2FsdGVkX1/uiP34Xp7TbcnXF5gTA1TeWK4j6WzivZDx0YZoJL7cxPc0NO4m+x55eOUv2AjRVnshiQyoRW9l05QV0KMVIhBF+r4NKYippIp2wg3BDJ1UOn+D2ur3ZOLzIoC3fkSzhDGLlPYYKdmAeVjIldJAffjdtIXXZCmJZAAcqSJl6MVBl3CfATn6bO9Vyh6B8b8XFEVnLN/3eClA0e0aa9qTF5Z3HgifYdddIVO9/UOxk/LSg5FJPG2hM9lf0iUddq2vMbH2CiKtUBSYMCAz3qW8b0gyomL8yVUfhn3BVKs0i8eJmRKl+yO6dphM1Icbi4YcK3FlBlsXBSFGtCCADLDDm/w/3PB1v+y0ZU0F8usCW5ZttQrxELIYDQHzQf+LGe1l+oczrupiukofnxbnm4Yyl3dSYn9q0lsbjtHHBgJEs4UB9MBXfHLzucoXEHMbaZ/Fl4U58tOTp4BZN7WWtBVWoGoGgUsG4Wl/xivQ5wWI9os4vV0jq0TkbROFWHiG4eYGVoEPwKbY45WdzTOWwVlLrwWJHGWiEaDxEOpYA/jwWw2rGEaQ/liBoyS/Q8xq9Y9mWS9kYD20UMzYcg3Pfq/2n/ruLAqRu2uRo9m0sBhdB59pEvc0yFI/rJfc4+WPHlhJ8w/70R9xNum70QdQutyCNjd0turPUL//18ifMeJJ5v5I8O49aaIQP5vb+MK+NqJZNA9vLWdhHyaiQ+alQEpssBOtT3RmR9+QD2LTwr4qhmNRA2RRYYetGR2V3kpP8nvmAOetJsRMr1h/Cnj3rEgoWDeDXCTmcnB9Zstc0ipT2G52xOMG4l8qKHZAP2+PO5sej/pZhkLvd2OpHX9LEQS4G3wSo3lHYzfYhMxgtSMsi/UN8X9idwMcdUP0Y2ukTcPUPkMtHC8AAb4tHf1PeKEMHtmROIzQleA7ItVEOdKfaKht4bVO+UhZDUj0uAsv/6+xrliLLMI/cLN
 UjWSSHD1
 i/+Pq7eeUzh08F9/URlAR+QdupddfmWWEcSRNF0679/GVi0XOdsHG0BFxeRgVEBHCuTeCm2eu/E0+hOB3F4eAvlKVbfWKQinkz47rOJ8Av9HNLU+jyZ34LJ0nZ7zqvH2lPTYXcUd1abZ02mmQFprmkVkPXZy0nH++VQ4hw3S5GaPFESCf01JiZ5vgbhWxX+N0QTTPKd9W4H75PHs/UbuWYdgiDTLrLhxWeedxB4Ya/ccVKV7k7Y//7ABgoFu1vimNrFhlSMocrOELaLTCiCQrvFEFaa+bNHIbgZyXtW0ESO7gcTts8MJGGMnK/WZQDerWBLTfNGNTO1CryVjg1igyItrmEl/jKtmZ8Q7ZQho2VlTJdfv2ZYjDGWrmzGsB7Qti7VQc7ksQJQLZTqveFmUkCDL8NxqeDyafFd4SFGe+0FheH/tjAmHQgof+RJoi876qK4DMOPI5zJb/jdla+vFkSA7jbtLO2Ji168ALS4BE1brhlQAl/Tt5mrQPRhhrCwtM3TkozwMbrbwjnpqc1kGAvosDqIyDdcLMfNF+tgqXFd2i+Q+YP+Q1hduaqUQs+GL8Owm6fMu9IS765uRaxuF2Zsd0cl2G76ymHwZrAzDQV+/BapPLu25CMcaZ2yeYa3xZ4U1vJDr5quyHduru6P03F3NuQh3BhFibA2/XDzswklT3Ah7HUNaWZOn+3heUGfDwyfHOqAd6793uYf8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing a folio in zswap, save the folio's node id in the zswap
entry instead of relying on the zswap_entry being allocated on the same
node. This enables optimizations such as batch allocation of zswap
entries for large folios using kmem_cache_alloc_bulk() that does not
support specifying a node id.

Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() to
be node-agnostic.

The size of the zswap_entry remains unchanged as 'referenced' is lumped
in with the 'length' (as it doesn't need a full unsigned int anyway).
A build time assertion checks for the zswap_entry's 'length' bitfield
being <= 23 bytes to ensure the correctness of struct zswap_entry's
bitfield packing.

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
Acked-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/zswap.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 1def7fdcd800..d8f65a1da60b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -181,6 +181,7 @@ struct zswap_pool {
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
+#define ZSWAP_COMPRESSED_LENGTH_BITS (PAGE_SHIFT + 1)
 static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 static struct zswap_pool __rcu *zswap_current_pool;
 
@@ -207,20 +208,24 @@ static struct shrinker *zswap_shrinker;
  *              logic if referenced is unset. See comments in the shrinker
  *              section for context.
  * pool_idx - id of the zswap_pool that the entry's data is in.
+ * nid - NUMA node id of the original page of this zswap entry.
  * handle - zsmalloc allocation handle that stores the compressed page data
  * objcg - the obj_cgroup that the compressed memory is charged to
  * lru - handle to the pool's lru used to evict pages.
  */
 struct zswap_entry {
 	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
+	unsigned int length:ZSWAP_COMPRESSED_LENGTH_BITS;
+	bool referenced:1;
 	u8 pool_idx;
+	int nid;
 	struct zs_handle handle;
 	struct obj_cgroup *objcg;
 	struct list_head lru;
 };
 
+static_assert(ZSWAP_COMPRESSED_LENGTH_BITS <= 23);
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
 * lru functions
 **********************************/
 
-static inline int entry_to_nid(struct zswap_entry *entry)
-{
-	return page_to_nid(virt_to_page(entry));
-}
-
 static void zswap_lru_add(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	/*
@@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
 static void zswap_lru_del(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
@@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
+static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
 {
 	struct zswap_entry *entry;
-	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
+
+	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
 	if (!entry)
 		return NULL;
 	zs_handle_init(&entry->handle);
@@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
+	int nid = folio_nid(folio);
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = nid;
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5


