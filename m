Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ED54606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P66nSaeH
Received: by kanga.kvack.org (Postfix)
	id B244D6B05B1; Mon,  7 Dec 2026 13:42:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFC0D6B05B2; Mon,  7 Dec 2026 13:42:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A12156B05B8; Mon,  7 Dec 2026 13:42:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 815926B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:42:50 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 20795C0A85
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:42:50 +0000 (UTC)
X-FDA: 85518058500.22.F8AC554
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 73EE220003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:42:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P66nSaeH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796668968;
	b=wilw7Vq9GDFjA5pVDnNQ5bhIIJpmB5w84mxArefq5h3xicMospU8OFD/v6iaAla5dHu2Ap
	pt0pUwKg6yMAX57mrp6zAsk/kOTLw+LYItaqzCuuFA9xO2NmL4n/H3Q9iawo5Z8NfxrVtz
	NcX6sgPFn4MN8vD/x7VIOrIx/A5V0YA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FRHjYijXQjRSSPR/k18hg2QS7pJPQBisJMuuI3z7WXc=;
	b=SSFpz7+Z3bskZAO2Q+9/mUnfx4vDi6Qi/4EvajXN3G0cOjHxAu5HEZ5BYjWOQsp58EoPSa
	dEFoiFsZOTyn8w8LxGYJMEMsWVmEiRb/jH/M7lMGhZoXDJiSIWjcfxSBUbhbJ5Rn8OwDE6
	UWhXeN6IcAkA/smxLWi2aW6e/luhZHQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P66nSaeH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57F1F4040B;
	Mon,  7 Dec 2026 18:42:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1FB61F00936;
	Mon,  7 Dec 2026 18:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668967;
	bh=FRHjYijXQjRSSPR/k18hg2QS7pJPQBisJMuuI3z7WXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P66nSaeHjjwBOCQ1QUG+e3Kr39YGlEuhqDK16ukvDDfB0DiGXQbj4Qo6BilM8ceSC
	 hgxiy7SXrIJFF/aoBIPJKtlEo0GVTLjYwg+Y0G2S/buVnzSPf7aR1WL0cXM/pmcTA8
	 rFlTQD6uj3BsS/jmsrnuxyAnyFSxeYyAYaWYloBwHqJhkc1TsQtEZDjNo1QLIctVaY
	 Hah3fqCxbSWS/zAbDHlqR/jdRgyMDLniiLXYsTt6wU+ORuXXgl0fmZ7mgzM9raVLoB
	 zDIgDAzJ+n2Z6hIJE8qXtkSMTVE8uF2SFgPxI8jiscZJ33VPAzzhaBwuIW38vg8cZT
	 2MbpiZn2k0Vug==
Date: Mon, 7 Dec 2026 18:42:45 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
Message-ID: <axb9yK62wSqItol1@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 73EE220003
X-Stat-Signature: qs63s5yzq7g78me574bs4tk5ofe4bq8x
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796668968-907126
X-HE-Meta: U2FsdGVkX1+OD57ewEOCnn8TzTEaAAt/W3Soj3GBMwsu3XLcecl9ZVPa7kq5l4awi/ZqvqpDJ/Ecz79KEW7gD+2jHNJOOG+UAUR9WdQqX9lvHbM72UC8R94BcM0ruhDHEyXtS5BbySCjzw5Mrbrke9nQWq6VOiiH5uafOkmTfvDrmdF4/KwA90zLkN25gpLY/HkpLRA7y/8uY8w7qvgaWHpxmc7D8HKW4r/zwF5fzE0m+ZkUJZJBHdheA9sQBaKNz7N+I0sbl5Gv2irw8C/IqmiZ6EwpVbDqk3/FY3x0SCpMAJtJXzdiRP4DeftWlUC0EXD0voIbOqv+9t3Py8JStPucrUvvCbz/nVDSws9OCFL3W/i/7gW2sclnBIhps3SSpHWgbtmwvmGuUYpF7Oi3yedPS4RNXliLVJghvZQ0+YJE6BW8tVtYiIjlAqvPr3myvRLaecd3+iLlmeEWJdT38os4eQZw/+aX9gDkxj4eV1nohVZHA/rxS5/CMQdIAeAirEw5El2qEEbHwePIvpOB8oRGGOCOWTaCvXAEIFN4NXZvdZfDJP9hFZKd2fegr2YhhJqf0kaxcO1JKS+XSK9N2B6UkjuThAVCnXijj5/2dY31sNIvhxiEXApLpuOIXOa4X5HjIks8S9nXMX7Y7mLPmOgfnpFaNO8qxbbWxB3tIUtRiO9276nS24jsKJYHR0Dx2RE/RhiKUVft+nvybQ1fWx441VqhjcpPMPlueXL8U1Cl8U34+e7hVXq1VR1lYH1PGSuw0ObyviGyT8ipeAA0N2lx/g4hhsjDQjF4R8UJrKmncDOFk//Gzobnixm5nYYtI0YHjRyg/OvMLUGOb+LiCxTAucUgIxgyTL1pQWNOtuFK81KudrPOf3/RjqTXvt4hW4C+Gc5CcjbczkCQFi7M9ZS3lN4HrS/I6p7oNfAAj4PWPk8nvgpShs9ooX83rTsfFPhOcn1439DsgFnPj7x
 IRb+7gxH
 XVuvXCVMswXWQMqNPYvJZcsmKR/h4W0gOHrTH4bPo9TXiS872mDBq3SSXM4dVTex5R2yfH3n4FrAzv6t6TLXGracv2X6N2YS4hm7iPJ0Tdt8MdhwPBO5bgAQ1BDG0+hTbxB2it6qDea1ZzIB6aKhvbZp2mSgzhCyRuAlWNR+JXpZqRo7wXRSD22mEyD2f/1mB4k3hhklVKmoCMxJnj8YtYxN5wqVuH2m7/uC/CCwfC66Iokqaj4AxkbZnoddTuTrqRRF11yQLZXcHmzR4amV4aCRF81TyMJZ2c4/W8UmOJvv08QiNiSJpqarp1wVq8J9b1Xo93dIDYj63qCZlvzhBSqDJNH9JCI2Jmx6xwSt2+mMIsWHi+32ZmsnqtdgNhB6XnQxAvqehdp//wjZL3eJ5Rad8YJqW2Hakc5TefpeqUfzmsuY+Go5Abj+6tFI3IoVz0ZlY2vUP8bCDr8cGXKkk0dcHxIfNEOAyVQiyOK2ziHjzS+X7uTZgriMxTLcGwD7YK5X2zhIig1VWEPXoZAFo0nB+63d1P4/vLtP6zoILGeYOZfSSt4x16fxZYGzUs64zhNWIHENhrcvqwpw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:37:08PM -0800, Kanchana P. Sridhar wrote:
> Instead of querying mem_cgroup_zswap_writeback_enabled() in each call to
> zswap_compress() for large folios, obtain the folio memcg's writeback
> enabled status once in zswap_store(), and pass it to zswap_store_page(),
> which passes it to zswap_compress(), thus eliminating redundant
> computes.
> 
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> ---
>  mm/zswap.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cdca497ef8db..c0c00696599b 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
>  }
>  
>  static bool zswap_compress(struct folio *folio, long index,
> -			   struct zswap_entry *entry, struct zswap_pool *pool)
> +			   struct zswap_entry *entry, struct zswap_pool *pool,
> +			   bool wb_enabled)
>  {
>  	struct zswap_comp_ctx *comp_ctx;
>  	struct scatterlist input, output;
> @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long index,
>  	 * to the active LRU list in the case.
>  	 */
>  	if (comp_ret) {
> -		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -			rcu_read_unlock();
> +		if (!wb_enabled)
>  			goto unlock;
> -		}
> -		rcu_read_unlock();
>  		comp_ret = 0;
>  		dlen = PAGE_SIZE;
>  		dst = kmap_local_folio(folio, index * PAGE_SIZE);
> @@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
>  
>  static bool zswap_store_page(struct folio *folio, long index,
>  			     struct obj_cgroup *objcg,
> -			     struct zswap_pool *pool)
> +			     struct zswap_pool *pool,
> +			     bool wb_enabled)
>  {
>  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> @@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
>  		return false;
>  	}
>  
> -	if (!zswap_compress(folio, index, entry, pool))
> +	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
>  		goto compress_failed;
>  
>  	/*
> @@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
>  	struct mem_cgroup *memcg = NULL;
>  	struct zswap_pool *pool;
>  	bool ret = false;
> +	bool wb_enabled;
>  	long index;
>  
>  	VM_WARN_ON_ONCE(!folio_test_locked(folio));
> @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
>  		mem_cgroup_put(memcg);
>  	}
>  
> +	rcu_read_lock();
> +	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	rcu_read_unlock();

All these RCU lock-unlocks are annoying. We should add a helper that
takes in a folio. Can you slot this before this patch (untested):

(Separate note, I don't like mem_cgroup_zswap_writeback_enabled() or
folio_mem_cgroup_zswap_writeback_enabled(), these names are too long,
but that's a fight for another day)

diff --git a/mm/page_io.c b/mm/page_io.c
index c6824fcd483e0..d3bb5489da627 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -240,13 +240,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
                goto out_unlock;
        }


-       rcu_read_lock();
-       if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-               rcu_read_unlock();
+       if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
                folio_mark_dirty(folio);
                return AOP_WRITEPAGE_ACTIVATE;
        }
-       rcu_read_unlock();

        __swap_writeout(ctx, folio);
        return 0;
diff --git a/mm/zswap.c b/mm/zswap.c
index ae19e301fced7..3c3fbb533fa30 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -898,13 +898,10 @@ static bool zswap_compress(struct folio *folio, long index,
         * to the active LRU list in the case.
         */
        if (comp_ret || !dlen || dlen >= PAGE_SIZE) {
-               rcu_read_lock();
-               if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-                       rcu_read_unlock();
+               if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
                        comp_ret = comp_ret ? comp_ret : -EINVAL;
                        goto unlock;
                }
-               rcu_read_unlock();
                comp_ret = 0;
                dlen = PAGE_SIZE;
                dst = kmap_local_folio(folio, index * PAGE_SIZE);
@@ -1207,7 +1204,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
        bool encountered_page_in_swapcache = false;

        if (!zswap_shrinker_enabled ||
-                       !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
+           !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
                sc->nr_scanned = 0;
                return SHRINK_STOP;
        }

