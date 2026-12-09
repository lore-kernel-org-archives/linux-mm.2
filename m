Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5726B606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDlpmOJh
Received: by kanga.kvack.org (Postfix)
	id E82AB6B05B5; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5F116B05B6; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D95D56B05B7; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A9CA46B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 490AEA7BF4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:38 +0000 (UTC)
X-FDA: 85523491116.23.0A3C6EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8EF9B140002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YDlpmOJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798316;
	b=65/p9w9qJNIxTvAHJ4H6JzFk+R4aoBfFNKx4ASRL41mflDaovp6d5gwFI/3poaw8tfXmtL
	XHyfzHi7LYN9zubb773U2sdz2y2NJhFDz51iTev3mwdeRf55tI+6oLRVWhoDWVtbXrhRn8
	CYdG/LuBu09pUCPkNjMAEeDrzgJwrUg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798316;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7rmJz0kPknc+r2bnycdKdwGKzFkV8A1SH9Cpqnb6wGo=;
	b=1HWK8hFNAlCLj4Nevk/YJ3AOY2U2MvfwiRlnIM+/cDS/VZxKi0OLnABhAjGhFzG6WhNmKt
	/O+6ta/4JDp3NqqRO6vUWP2y+FT+tTiQZvqkU+TttghvPhoc5PoQNXOkSW9vSOfkl2tNMz
	OjvazCfWEJXYXYs6nRVfPWJfzEEw1/A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YDlpmOJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E70F612B5;
	Wed,  9 Dec 2026 06:38:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D461F0092B;
	Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798315;
	bh=7rmJz0kPknc+r2bnycdKdwGKzFkV8A1SH9Cpqnb6wGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YDlpmOJhUpoQVHksERvqD5C5sggdC1hoYBg2vknj9/jooc28fydrwGlFvbk5vSYcb
	 ub9AFT3ovm4qLTuwqRrL1ArGJIBOl9K/CPKxNfh/qsILzmzxbHdc3YQ+tuLb725F89
	 ZcbtUViHHHhP84Gy0blCDPxEjR0kmQGEuUSmowRZIL68Z/cokH6bSvuz4BaVEeXkAJ
	 onpwU1BvuqE8MfIma1TAXyBhRZI9zYv0AciPbD5tMl2t9GkYq6VMzN687p6kHkBVjM
	 35BpUoukXLsx/iCMNCbyemfy4BA2Gw6jGqZMTQ/42AgG0DYIZTMqMPoI4HPxmvMTL7
	 JEmRSMwQJKN9w==
Message-ID: <sashiko-outbox-258143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/8] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-7-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:34 +0000
X-Stat-Signature: yqw93buhkr1stiwdzfybquwqyamo7eyu
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8EF9B140002
X-HE-Tag: 1796798316-314331
X-HE-Meta: U2FsdGVkX1+xqW6sbggEhHMPJthaki9J4mdPfnX/eBc08LOWEgdXOrMuZVAXqczBWGrP9FaKASF4ZnWd5xE/OaBsBaW/eY8gFLVUDhZ5zRYYMtt9hOQ4QhmuSTGAMkrS/rL0UIkbSGllWXu0w7hzg/XBwPI8DjQXbVw9JStO+tYu1t24SHTv9kERsDV0Yr4RTqTPUkgxMR+HSU6/yu57NvRtOoRSvEwuP7HOPPLtIX9bZkH2pQ/efhrUqM0H79VBmjYW3j6/rQTcGyPoQK3MlBlBBffl7rclP+FMHqxwyQq6PX1FxwgWc2LcgIYE/iEXSoQjUSW7MLCXXUixcL479t5CCAMdKic6WNw3dQCRIKU0Q6gFYorYEIU02IvB6XxTQ7NaPBZ1FqatANfn+OeE1WpVND8CK6FsQARus641Jv+0VKTd8UZAY+ett6IdqzLiIQA5dEnwZYlgC48rDTLGagmQfSpTBuQIQyRypydKY97xl5aF/qFh/VJF13PlnODqcRxU11qOpViECqBl+/k1puxRXGF3yIHBJGsqRodRN4n6QDMYhxlFgVlBSaT+a6fy+okYLMPLVvVDCyjj6o3BOlV/rsbVwVmOW0FimxqCpCd6dDNfnf5Wyi1ygd8hE9qWwdyEUk3JLLLXGREaldIp0/7IEnPODrjfjhztzzhEC+xgGNiDgNlTbg08+MFisQCmScF8TtgdqTzvPypZikAhV0qLKUNuZWui73l5VCkAswW/Gnc0QgRE2CummtxA6rX9eW9wWCNzJ0MEc3AeYv6otFW+2hhXLQ/ZkS1vJB9tsOU6VqvzESG+k+Sy3Nx1A3SVnphE+LuhTKH5v9NmZygKTXGxIB1O/ZmF8asDIUx2M7ipKBGNdRrhZ2ilAjr1gZNQPx05rN6rQVZENsvaGChMhoCztZijIrPtcY8mHvqQu7jYwHDCToOw8hGahqAOBsd+roMT3dhTGUWhc6xzORr
 Mj5DHvSm
 wiuz2GhPJnLOkY/Mzd6TrAHJFS0C1y7NW5LXDP4TEipsvwqYFRQjVVa8THRnRKoOoCKZGQSbLRA3A+DxesDi/x48+JkwcJ0u5MViIvmKcanmbUYdrZyG/AMaP9WOoldGmTNPxSGZruwhE/fkXiyQ8MhAgyvE2zlBxqSiHvMoYXplA/QewEbhVR/sEbIGAa97SaIvrSCjft/4rIbAouHcoYcM2fGx4iBf6K6hnNHHPddiZATy519l0cABLJ8cz+VRd8SGO5TghnAVsKgT9mr/n11EuW2iydgRI9JNmdtY3+L7FzvzkKUL4/0jAeywGTpUxA+IiavpI5Hv6TIoKobgH/eC5NxwnmZSjrvEuLHpHMFaJ1yd8PGsRSUCzsYShNrx4oo6KQklgUX8HolsZ8B15fqhSxrZSVZbhIxOEUnTm9YX/sm7t1Ry0Ris5cZvwnqTsseQSVIh8IJcSwaLyAqtNEcaZXpu3TridhFtqIz3Uw31D4hRa5KHt21BXk3eqGjRdA8gDQIu+xZz+rNpRn7+riuExXBKTgTFpbFUcjB1ED1X/jUk11iRVTopzWsdhQ8udUUAL1SCy1b7Gb9u5FJQZjgD/83YHo0Ah6BDNsPXpHpuFLeO4Ju8QBJGbL/YPAfTNbbtjI0+B+9rCn8uaqOYiwx9qdQnR8+u0HyGIPt8jpw13y3TMK+eDEQvAJje2tMQCVeHtZ3HL/dLQXBeAsXDHRBVN6SpvsBu9wB+uxA7qGFASqgtyLkylv7mANB4AstUsXXbq6V3stwAjCR0aq+ZwVYKUjwLI8BEAh7JFl0nTQTq5ROxXl8GHMp/SxN1zMAJhN38B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mm: data race on length and referenced bitfields in struct
  zswap_entry
- [Medium] mm: kmem_cache_alloc_bulk() in zswap bypasses SLUB sheaves
  and spikes locks
- [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
  zswap_list_lru
- [Low] mm: zswap_cpu_comp_prepare() logs wrong error on buffer alloc
  failure
- [Low] mm: zswap: unused multi-buffer alloc and premature batch_size
  comment
- [Low] mm: zswap: unnecessary dynamic allocation for fixed-size buffers
  array
- [Low] mm: zswap: unaddressed maintainer requests on batch allocation
  and context
--

commit d719f195727b068c814e883ee867b84318056187
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This commit introduces ZSWAP_MAX_BATCH_SIZE (4), allocates four per-CPU
compression destination buffers, and replaces zswap_store_page() with
zswap_store_pages() to process large folios in batches using bulk slab
allocations.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index d8f65a1da60b6..175fa5b016b16 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -144,10 +149,12 @@ struct zswap_acomp_req {
>  	struct mutex mutex;
>  };
> =20
> -/* The compression mutex also protects the output buffer. */
> +/*
> + * The compression mutex also protects the output buffer(s).
> + */
>  struct zswap_comp_ctx {
>  	struct zswap_acomp_req areq;
> -	u8 *buffer;
> +	u8 **buffers;
>  };

[Severity: Low]
Does buffers need to be dynamically allocated as u8 ** when
ZSWAP_MAX_BATCH_SIZE is a compile-time constant of 4?

Both zswap_cpu_comp_prepare() and acomp_ctx_free() always iterate over
ZSWAP_MAX_BATCH_SIZE slots.  Embedding u8 *buffers[ZSWAP_MAX_BATCH_SIZE]
inline in struct zswap_comp_ctx avoids a per-CPU kcalloc_node()
allocation, its error path, and an extra pointer dereference on the
compression path.

[ ... ]

> @@ -226,6 +234,14 @@ struct zswap_entry {
> =20
>  static_assert(ZSWAP_COMPRESSED_LENGTH_BITS <=3D 23);

[Severity: Medium]
Can packing length and referenced into adjacent bitfields in struct
zswap_entry cause a data race between swap-in and shrinking?

In commit "mm: zswap: Store the folio's node id in the zswap_entry",
struct zswap_entry defines:

mm/zswap.c:struct zswap_entry {
	...
	unsigned int length:ZSWAP_COMPRESSED_LENGTH_BITS;
	bool referenced:1;
	...
};

Because ZSWAP_COMPRESSED_LENGTH_BITS is PAGE_SHIFT + 1 (not a multiple
of 8), length and referenced share the same byte and 32-bit bitfield
storage unit, while being accessed under disjoint locks:

CPU0                              CPU1
zswap_load()
  /* holds folio_lock only */
  zswap_decompress()
    __zswap_decompress()
      read entry->length
                                  shrink_memcg_cb()
                                    /* holds l->lock only */
                                    if (entry->referenced)
                                      entry->referenced =3D false; <-- race

zswap_load() reads entry->length before zswap_entry_free() removes the
entry from zswap_list_lru, while shrink_memcg_cb() performs a non-atomic
read-modify-write on the shared byte.  This triggers KCSAN data-race
reports and risks compiler load/store tearing.

[ ... ]

> @@ -778,6 +801,40 @@ static void zswap_entry_cache_free(struct zswap_entr=
y *entry)
>  	kmem_cache_free(zswap_entry_cache, entry);
>  }
> =20
> +static inline void zswap_entries_cache_free_batch(struct zswap_entry **e=
ntries, u8 nr_entries)
> +{
> +	/*
> +	 * It is okay to use this to free entries allocated separately
> +	 * by zswap_entry_cache_alloc().
> +	 */
> +	kmem_cache_free_bulk(zswap_entry_cache, nr_entries, (void **)entries);
> +}
> +
> +static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *=
zc)
> +{
> +	u8 i;
> +
> +	bool ret =3D kmem_cache_alloc_bulk(zswap_entry_cache, GFP_KERNEL,
> +					 zc->nr_pages, (void **)zc->entries);

[Severity: Medium]
Does calling kmem_cache_alloc_bulk() for 1 to 4 entries bypass SLUB
per-CPU sheaf refilling and regress n->list_lock contention?

Previously, zswap_entry_cache_alloc() used kmem_cache_alloc(), which
refills an empty per-CPU sheaf (~60 objects for a 48-byte zswap_entry)
via refill_sheaf() so subsequent allocations run locklessly.  By
contrast, kmem_cache_alloc_bulk() -> alloc_from_pcs_bulk() does not
refill pcs->main once full sheaves in the node barn are depleted; it
falls back to __refill_objects_node() for just zc->nr_pages entries,
acquiring n->list_lock and doing slab_update_freelist() CAS twice per
store.

During swap-out bursts or net zswap pool growth when sheaves are empty,
every zswap_store_pages() call repeats that slow path instead of
amortizing node lock acquisitions across a full sheaf.

> +
> +	if (likely(ret)) {
> +		for (i =3D 0; i < zc->nr_pages; ++i)
> +			zs_handle_init(&zc->entries[i]->handle);
> +	} else {
> +		for (i =3D 0; i < zc->nr_pages; ++i) {
> +			zc->entries[i] =3D zswap_entry_cache_alloc(GFP_KERNEL);
> +
> +			if (unlikely(!zc->entries[i])) {
> +				zswap_reject_kmemcache_fail++;
> +				zswap_entries_cache_free_batch(zc->entries, i);
> +				return false;
> +			}
> +		}
> +	}

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], zswap_entry_cache_alloc() now has
only this single caller and zs_handle_init() is duplicated in both
places.  Can kmem_cache_alloc() be called directly in the fallback loop
with a single zs_handle_init() pass afterwards, removing the wrapper
without adding branches to the fast path?

Other v5 requests on this patch also remain unaddressed: dropping
likely(ret) here, dropping struct zswap_store_context in favor of local
variables, and deferring the u8 **buffers conversion out of this patch.

[ ... ]

> @@ -873,6 +928,24 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, =
struct hlist_node *node)
>  	if (ret)
>  		goto req_fail;
> =20
> +	/*
> +	 * Allocate up to ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> +	 */
> +	acomp_ctx->comp.buffers =3D kcalloc_node(ZSWAP_MAX_BATCH_SIZE,
> +					       sizeof(u8 *), GFP_KERNEL, nid);
> +	if (!acomp_ctx->comp.buffers) {
> +		ret =3D -ENOMEM;
> +		goto req_fail;
> +	}
> +
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> +		acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid=
);
> +		if (!acomp_ctx->comp.buffers[i]) {
> +			ret =3D -ENOMEM;
> +			goto req_fail;
> +		}
> +	}

[Severity: Low]
Should these buffer allocation failures jump to fail instead of
req_fail?  Jumping to req_fail logs "could not alloc crypto
acomp_request %s" even though zswap_acomp_req_init() succeeded and
destination buffer allocation failed.

[ ... ]

> @@ -903,7 +976,7 @@ static bool zswap_compress(struct folio *folio, long =
index,
>  	comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
>  	mutex_lock(&comp_ctx->areq.mutex);
> =20
> -	dst =3D comp_ctx->buffer;
> +	dst =3D comp_ctx->buffers[0];
>  	sg_init_table(&input, 1);
>  	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);

[Severity: Low]
As reported by Nhat Pham on v4 [2], why allocate ZSWAP_MAX_BATCH_SIZE
per-CPU buffers for all compressors when compression here runs
sequentially and only uses buffers[0], leaving three PAGE_SIZE buffers
per CPU unused?

Similarly, the new comment in zswap_store() still says pages are
"compressed in batches of the compressor's batch_size", which does not
match this commit since zswap_store_pages() compresses one page at a
time and no batch_size exists yet.

[ ... ]

>  bool zswap_store(struct folio *folio)
>  {
> -	long nr_pages =3D folio_nr_pages(folio);
> +	unsigned long nr_pages =3D folio_nr_pages(folio);
>  	swp_entry_t swp =3D folio->swap;
>  	struct obj_cgroup *objcg =3D NULL;
>  	struct mem_cgroup *memcg =3D NULL;
> -	struct zswap_pool *pool;
> +	int nid =3D folio_nid(folio);
>  	bool ret =3D false;
> -	long index;
> +	struct zswap_pool *pool;
> +	unsigned long start, end;
> +	struct zswap_store_context zc =3D {
> +		.folio =3D folio,
> +		.nid =3D nid,
> +	};

[Severity: Medium]
Can shrink_memcg() skip zswap_list_lru entries when a folio resides on a
NUMA node outside N_NORMAL_MEMORY?

Since commit "mm: zswap: Store the folio's node id in the zswap_entry",
zswap_lru_add() inserts entries under entry->nid (set from
folio_nid(folio)).  User folios on ZONE_MOVABLE-only nodes (such as CXL
memory tiers or online_movable hotplugged nodes) belong to N_MEMORY but
not N_NORMAL_MEMORY, whereas shrink_memcg() still only iterates
N_NORMAL_MEMORY:

mm/zswap.c:shrink_memcg() {
	...
	for_each_node_state(nid, N_NORMAL_MEMORY) {
		unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;

		shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg,
					    &shrink_memcg_cb, &ctl, &nr_to_walk);
		scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
	}
	...
}

If a memcg only has zswap entries on such nodes, shrink_memcg() scans
nothing and returns -ENOENT, causing zswap_store() to reject new stores
and shrink_worker() to skip reclaiming that memcg.  Iterating N_MEMORY
instead of N_NORMAL_MEMORY would cover those nodes.

[1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com
[2] https://lore.kernel.org/r/CAKEwX=3DOk9rom97s1GbrdJHNLqQTj-C=3DiieFHnbtU=
VY7skO0DGA@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D6

