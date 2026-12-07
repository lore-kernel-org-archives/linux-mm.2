Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EB36606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODSo+869
Received: by kanga.kvack.org (Postfix)
	id 191136B00EF; Mon,  7 Dec 2026 13:29:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 141D86B05B1; Mon,  7 Dec 2026 13:29:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02F646B05B3; Mon,  7 Dec 2026 13:29:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D82726B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:29:19 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6D3FC1A04A0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:29:19 +0000 (UTC)
X-FDA: 85518024438.04.4F6A2E6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id BC2791C000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:29:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ODSo+869;
	spf=pass (imf21.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796668157;
	b=hyP+4b/mt2xqHdwhsDz1Y74oSP2C8Hi9+9LemOQUTleFpAmgJeegxR7uZqjO+tZtwk/yfm
	TIQ6Fl46bxLu/VCWncaoJXjOecew1eb4g5P1MeQowYVaqbkEG9u8NEvewmhFaoATgbqcpr
	ofsQx0zFaKm0A8cCXtCSYH97QpuDLiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7wLsImbQRFtwPhliVXE5TauestNY5wasfA49fvkArkY=;
	b=h6DVs2UIg0Rl5pqiRFgLY+LpfLweclCFBFvqA5eM3AcZksqKC7WRf3TuCxbrJwftOB8KwR
	3GV+n2yuuhH2jFO8I0ZhzTAIaoHFs+FUKaF/D0bXl0Hr5u9u17zMMbki8yP8lKgy6gmMXx
	hYTHcrR9WMJhgqPReDchnnVOmmBiGQI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ODSo+869;
	spf=pass (imf21.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 422D2620A9;
	Mon,  7 Dec 2026 18:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A30E1F00936;
	Mon,  7 Dec 2026 18:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668157;
	bh=7wLsImbQRFtwPhliVXE5TauestNY5wasfA49fvkArkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ODSo+8694U1sIt2xg6OGlKqVoBfTCoUnXY7qI3WfhZ69JPTm+FV2pGKgzLbLzpHhz
	 Q6Us9LSMPtWbB+ZWzDZhE/wrGLa5fhKpgogufwe91mQy47ukGJCK5ah/r33Je9+h1f
	 iPSWlJzl+WT12zlrdFjTgcgoMNSt5I43EEgjQinwpcfyD2/6O1LBtI06UU5vUY22K6
	 JXL8PeL7+QpjJUnA1/Ch6NVlSjqilOmfX5pNTsSU5Hx7gpuyfilSgunu4nbTX6qETV
	 dGBKWWnlahFwWbfcsy+Il0UpRtPrHr4R3nwpMvRIdcBOhdWyLTB1pphx4YUuOToPho
	 aBQuVQJeLVMCA==
Date: Mon, 7 Dec 2026 18:29:15 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axb6gMP7W6ZCgrXS@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BC2791C000C
X-Rspam-User:
X-Stat-Signature: y33kdsgkf8f5qmp6h8p4mz47jpa6hozo
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796668157-941350
X-HE-Meta: U2FsdGVkX1/aFvCZrmruTaGB0nA0IWSgnh1/E7JW1P73JqAQhyE9UtypHtJ2veAUbbRv+nzh7ABo8TBJt5VaWJTxePx3iSFyCcrhWB/Xvl2uRhaZ5pFdYWJWQH26OoiLyqZe1Twt6L4zS/sU+VdK3n1NJmcgdXfpZHd9/CUfn9UZayZQFCwFBsnO8SOfiaE2fOUm9RIHuTSsembW73zWLWIAXuHhQ9VeiUblEhHUmUGSKxW+oXiVRc5v3NVsrabz7JIzBxskQqjW+55DasfV7uEYu13ukpJlUhVT0Ku8bcSZF5FTnA+Bb12iJMiV9tI97aB6FodhSULtEKjKv/fSFTvf3s7Dj/VpdRqc0vf3+dxGGODYs8lwZnHfmB3wdlOhxjo53i7gpZMOjcnSXix9Y5fdcE/E/Jw/w36nPk5C2yhLngO9QJ/bRAF+pRVeiIJkSMz95xolW01hKPWpo/JDPHuISvuSQYF4iTa48HLO+AsLn6Fva6b9ABw4Ah1S8t39tl209CT9wH1xpS/eDt7CpmO2Dv2vj2c1ZSYxArSG7e5TRcP0dC0UpBqXiGoTh5O2VqJ+qCs38dzlwuohbm8xa0VvcjOyO3BoRyWMifeFzP0BMRZUFjnekkDqkwYj4Y7TytDYYgDDgjnHSxPhDOUsdwj0Gh+F1ZBYHAkN4khKOYSWYNVw3Mx5Ja/BcMolZrRuyPb4gMgLW1iJk6+J8+xvMSzX6myWtS5X2gqtUvj5mAQtkuvMX/opqajh0wfPNSzLsmGwIEtlwiNi1NMKiKHv3YtYYlY9H6nDhNBnMfPZNTK75YrCycRBpNmonrnKpsSu4goB/DkxRBFmhKuKRlN1lVIViEGEzYo1q8q07J9+sBSYnSPJvIr6t9QU8ygArzmwDhzGJSon4tM1sJaFDzZ+UV7mImHsu5Df7iH3k2BqtKp/rP5RumB0kKn8976XyGmB5l4+pExqyr1t6j6K+mm
 N81vzdpR
 neR+TMDkEFCcK9fW6RGhJXXtFjEiFsA6XU6DmPMGcde33rh+BgfkHBYb5PpjZuWHLE3gT8WkT6P3p/9DLwXjs1X7YwQnFw+SCn269rVaW7TdeZs6EaEs0zyB9VPf/bm0QnirYDi8BIrgdAVR6DbU595ATq7YdaPmYyJxGnfe7E69Dhc3ph9w4ckW3xdiDmyg+Nnb8ZztdZSaFvoFPfRATaqlNs0tuQKrqE7jCs0jGC+f9R6F4bMRG5A+uvSOB8anbsRc37EVpb3FFm1hRs3jMyHC8vqZT1E5XZ95QjugAp0+YtoUopLnjDfkLwuEnZW63xkiYMK1vT25U1ELPnTp57NvvWHCiAjDo61hq4VX1Mzu1FTVRywLC8kG5jrbE5y7bv6Vzl6O3H86ZBGZeAGoZKXRHeSD4h0Fhd6KpZVaDHuy20QoOXnRdsVrtxcnEjDJk/Qz1YAkziqilXd1n8sLVJMfZ3NMA4L7EOO8RWWSmrzazTpd+YEHKMTtq2Yrf4qFV5z32Nrmk0EykjhXcH/hod6swfFqrnTQx+cc+otbFkxwXTYPdXjnKypI7Zdq2brW7c6SgDRS5PjsmCG3UQoxcWjYoG4ppIgabcupr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:

Please drop the '.' at the end of the subject.

> When storing a folio in zswap, save the folio's node id in the zswap
> entry instead of relying on the zswap_entry being allocated on the same
> node. This enables optimizations such as batch allocation of zswap
> entries for large folios using kmem_cache_alloc_bulk() that does not
> support specifying a node id.
> 
> Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() to
> be node-agnostic.
> 
> The size of the zswap_entry remains unchanged as 'referenced' is lumped
> in with the 'length' (as it doesn't need a full unsigned int anyway).
> A build time assertion checks for the zswap_entry's 'length' bitfield
> being large enough to represent PAGE_SIZE, which can be 256KB on some
> architectures.
> 
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> ---
>  mm/zswap.c | 33 ++++++++++++++++++---------------
>  1 file changed, 18 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 9ee20b576eff..cdca497ef8db 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -181,6 +181,7 @@ struct zswap_pool {
>   */
>  #define ZSWAP_FIRST_POOL_ID 1
>  #define ZSWAP_MAX_POOL_ID U8_MAX
> +#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U

Why SHIFT? I think BITS is clearer? ZSWAP_COMPRESSED_LENGTH_BITS?

>  static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
>  static struct zswap_pool __rcu *zswap_current_pool;
>  
> @@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
>   *              logic if referenced is unset. See comments in the shrinker
>   *              section for context.
>   * pool_idx - id of the zswap_pool that the entry's data is in.
> + * nid - NUMA node id of the original page of this zswap entry.
>   * handle - zsmalloc allocation handle that stores the compressed page data
>   * objcg - the obj_cgroup that the compressed memory is charged to
>   * lru - handle to the pool's lru used to evict pages.
>   */
>  struct zswap_entry {
>  	swp_entry_t swpentry;
> -	unsigned int length;
> -	bool referenced;
> -	u8 pool_idx;
> +	struct {
> +		unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
> +		bool referenced:1U;
> +		u8 pool_idx;
> +	};

Why do we need an anonymous struct here?

> +	int nid;
>  	struct zs_handle handle;
>  	struct obj_cgroup *objcg;
>  	struct list_head lru;
> @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
>  * lru functions
>  **********************************/
>  
> -static inline int entry_to_nid(struct zswap_entry *entry)
> -{
> -	return page_to_nid(virt_to_page(entry));
> -}
> -
>  static void zswap_lru_add(struct zswap_entry *entry)
>  {
> -	int nid = entry_to_nid(entry);
>  	struct mem_cgroup *memcg;
>  
>  	/*
> @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
>  	rcu_read_lock();
>  	memcg = obj_cgroup_memcg(entry->objcg);
>  	/* will always succeed */
> -	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> +	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
>  	rcu_read_unlock();
>  }
>  
>  static void zswap_lru_del(struct zswap_entry *entry)
>  {
> -	int nid = entry_to_nid(entry);
>  	struct mem_cgroup *memcg;
>  
>  	rcu_read_lock();
>  	memcg = obj_cgroup_memcg(entry->objcg);
>  	/* will always succeed */
> -	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
> +	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
>  	rcu_read_unlock();
>  }
>  
> @@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
>  **********************************/
>  static struct kmem_cache *zswap_entry_cache;
>  
> -static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
> +static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
>  {
>  	struct zswap_entry *entry;
> -	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
> +
> +	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
>  	if (!entry)
>  		return NULL;
>  	zs_handle_init(&entry->handle);
> @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
>  {
>  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> +	int nid = folio_nid(folio);
>  
>  	/* allocate entry */
> -	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> +	entry = zswap_entry_cache_alloc(GFP_KERNEL);
>  	if (!entry) {
>  		zswap_reject_kmemcache_fail++;
>  		return false;
> @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
>  	 * to an unrelated live pool.
>  	 */
>  	entry->pool_idx = pool->idx;
> +	entry->nid = nid;

nid is only used here AFAICT, so just call folio_nid() here.

>  
>  	old = xa_store(swap_zswap_tree(page_swpentry),
>  		       swp_offset(page_swpentry),
> @@ -1928,6 +1929,8 @@ static int zswap_setup(void)
>  	struct zswap_pool *pool;
>  	int ret;
>  
> +	BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <= PAGE_SHIFT);

It's probably clearer if we put this where the entry length is assigned?
Or use a static assert right after the zswap_entry definition?

> +
>  	zswap_entry_cache = KMEM_CACHE(zswap_entry, 0);
>  	if (!zswap_entry_cache) {
>  		pr_err("entry cache creation failed\n");
> -- 
> 2.39.5
> 

