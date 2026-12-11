Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E5A0606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWJNe7fk
Received: by kanga.kvack.org (Postfix)
	id 22DEA6B05B7; Fri, 11 Dec 2026 12:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 206786B05B8; Fri, 11 Dec 2026 12:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CEF66B05B9; Fri, 11 Dec 2026 12:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C9D396B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:58:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 02E2680B31
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:51 +0000 (UTC)
X-FDA: 85532462904.07.600A29C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 52E8420005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:50 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWJNe7fk;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011930;
	b=NZQ77PiqpywZ612Ll9w8oBH9vSrHjPXdl+RxGzeiZaeDH8+8E5+OqYCr5TP/X4od3DqRtl
	qF/MlNwQgaCYPLVjqvrLE5v9KpIXnpRwt6ZnSnmMtY/SD5pUg5FqxWv4aaKSJMRRRijUh0
	bJD2jtGyM/UhRGR9GnzI9TVp0gHgUxQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011930;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x3hmLGJB7gjbVgraxxVyjWOaP/MEzYhY5I9xTuN3fYM=;
	b=qjv6qK+qFJsjPHA3/wet9GbuwVGJ9LAr5C4ZIMqRmCWI0Tx1NX69J6n/FULvqGdTArjbNB
	Rj4KHhVmveQ9IZMlQnd5n3sjCtSFNxYaIlvZJVfREq11+3nQjQa+CBrlfLFavVbVDziFga
	wrDix0rBtjseSQgNH7TlwMVm6Qsw2Z4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWJNe7fk;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1C0E6127D;
	Fri, 11 Dec 2026 17:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5D71F01562;
	Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011929;
	bh=x3hmLGJB7gjbVgraxxVyjWOaP/MEzYhY5I9xTuN3fYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aWJNe7fkwZTiFZSny+WIoOjzokF8VAVycS6tMRehEu+yatY/rFhnJJRaXNYerC4TD
	 iNyKwKyUkF73nkJasrhab3wek+QYE1TFHj4GzTNGBRaW9/EYUjK4Xa23iebBTEoXqq
	 05HfCMUzZW+PWP+N+YsESELS12eKZLuZ3jj3ujCgj7SmWcuF25npwc6SQS4tXonfsK
	 SQ1zZbSYkzA72FVXfcGuY1yGtfz9+egVVl83d9be8TgrrNk1XZko5eg1QOcueZbAhy
	 8gLMWsrONMKZrEt8bJwmcXwS1vLyaTuqEC745sVJDoIHCJT0o3gpx48/wcrbV/zxQa
	 gAErZBpsFtZnA==
Message-ID: <sashiko-outbox-264198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:48 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 52E8420005
X-Rspamd-Server: rspam03
X-Stat-Signature: asi44rmjk58m161kukz1ypwz7kd5g9gz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011930-649640
X-HE-Meta: U2FsdGVkX18212FpXByg7WUpx5k0NX7UeniUxSpVjjt4AK7bBDi1xTMuw4ToY0frvt6ZxUZdAC7BnepgY2SwhpP2LClb+YP3a3jrfWIwsPwoC8BSQHBSWpqTQISyRzO8CE3MwhODptA8ZEjOJHxnTkpFyXHWwFHmOrFO3+sQcYYewARgdau826o8GT9zrK+Za+e/KWtSeoDzZ0VWEoNCQIFHOOvbCkC8VQ0rxZ07Y/KOfAoGc4kViRJdx9ku6kX1NKFLvpITlPWiRqZgStN5wzYorALGameF8YOqD+jzWyH6dvL4euTkJIHw9lXb4cmttTe1HBvCoXkS5Cai1ztlFv84NC06enpFJ4KQobuU6+migVK3LSfrTSF45JHKbynRY5D8g5IHgM8Ul78k2AFdOrS4aScKQXStP2SqxYAVAPHPlnyCpYQ56CRVmRQF26lMUOD5jcnyp6aejzwNZvrC0A1n3V0gnArSNT4Je9IGaAr7Tv9ccgNsOqiD8DsRL3w88wlM3G9bJoZMkKy2D61CsIcVp/+yL5gIJdFByfcd98LV+irb93d8eA4LLLqtFaWHbDktc7vMeL91jjy/w9uf8SnWZ+BMszmjXUtKHiOxNyNa8PiYJWvFLwUfLT0lmzyc5hrBoJePvISed6pTkPL1hHWDKL8wKZkUELy14rksTpXAa3eCztQtSh5EzACZI5hsLIm1iJlkMtjVSvbpIzuH6u4s0FPF09iBwR7trK1EUF9eNmK8cdDWYYx4pU5adq/0DgvYJC1HANrzsteayEnXQyaI4IZ6oc5O4/W1pG/rDNZ7L2M2L/75sZPffh+lXs9DqErfO9P3f7hNYkNpQyWuHqvPjOBBmYT0mXnVeHdhgZeC96pt3qqv5Mf0fkz0yrYXD78Q0+uajdk6AXQa0zTBRNKGqn765efY1fYiIY0oIU+lZX/uHhjFE4iVQ8ghX7d0OAIY+h21mOE/+y3/cc6
 2qC4Wrzx
 dlrJEl7uvlmJxuvlgVVFZzsWxPdyCof2/oizNxYd8SsUHG+EWR01J2lj07mYC/JHs12ngAfWf82HZvB8lA9R0HuJpKWYGH5TO8eBZj0wDAPwwL46to4aRdZXX/D1oSilqaNOG9oEBh+ZGQUtomninz07jmqqEUwEhgd5/a2xgN1voLdlWXvr0sERfp3vEW/Fw6WnA5lAPNJ3KzTbxLzphDJ4WskXg3omPFjMJXIkegoWqLLNul7DdwNaItbGLBI+HafsH89/eMPnQ2LRNyJE+t7hJM6yVIWxsjhn3rUUwkVdL7OdTDmJfCExciUJPkLacGwJXisR+vZAs0FCXb09g1EGDGjbOx0N89WyULoC/26TsKlbmlRJcJNAn4SwzonMjkHBz7jprcI/JXTYc6XPK7M8lr/Q/kyg9dlJCEAewgdo9/SvFYNwOXTAMTH8Ve2Jf8QoOumHAVJm+LE2vptEh+xjwYfnfE4m5FlGHGgb+RJ+kDkfVq8/vfaEcozJRYs2NagckLOBeStU01lHkLi3xt4f41qV0QEsDenyZHvV6s7C1b6zLSxr+09+9lssmQfdMOj4KKtUaH3bAONVSclXcMWLb0A6g3vMBtYktzqDJqzDfUBGzjFAUtHDBYF9KhrTlEbWkqtaYywSfnpePdbGUZV8Gq5ff9zUDPpxRXJfpNZ1dzc99GVgZc3EJ4bkrYPzKbxsjb/CxwULTFE6Pj62iBxWC2dN1ky7ZI5/C+TlSngRlcjTuF/Jn8X7xhYE7cRqwFzfhYKIdpob6Da3CFFvKTi73oK1kK5TQW0WZL2h6UN2TjVmSNnWNzn7D9ZKm+8+r6SrJPg+XzdFH5RCYuVOAWY9s9SU+oWQfvgjT4QsgZiLzaMBFZi9CKrJeC5tpsi2KrF/D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] optee: tee_shm_put() frees direct-map-zapped pages on
  reclaim_protmem() error
- [Medium] optee: init_dyn_protmem() restores direct map after failed
  FFA reclaim
- [Medium] optee: missing teedev->dev CMA area breaks lendable-dma-pool
  with -EFAULT
--

commit 26c476b0775633989564656ac98d1579986148dc
Author: Vincent Donnefort <vdonnefort@google.com>

optee: Unmap dynamic protected memory from direct map

This patch unmaps dynamically allocated OP-TEE protected memory from the
kernel direct map before lending it to secure world and restores the
mapping upon reclaim.

> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df4..b6f698e254213 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c

[ ... ]

> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
> =20
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret =3D zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret !=3D -ENODEV)
> +		return ret;
> +
> +	rp->unmapped =3D !ret;
> +
> +	return 0;
> +}

[Severity: Medium]
Can zap_direct_map_dyn_protmem() fail with -EFAULT when a platform uses
lendable-dma-pool?

tee_shm_alloc_dma_mem() allocates pages on &teedev->dev, which
optee_ffa_probe() and optee_probe() create with a NULL parent and never
bind to a reserved-memory CMA pool, leaving dev->cma_area NULL.

Because dev->cma_area is NULL, per-device lendable-dma-pool nodes cannot
back these allocations, and single-page pools (size <=3D PAGE_SIZE) bypass
dma_contiguous_default_area in dma_alloc_contiguous() and fall back to
normal buddy RAM.

When can_set_direct_map() is false and any MEMBLOCK_PTEMAP region exists
globally, zap_direct_map() returns -EFAULT instead of -ENODEV for pages
outside ptemap_ranges, failing pool initialization.

This also breaks EL2-hypervisor platforms that previously relied on
-ENODEV if any unrelated device defines a lendable-dma-pool, and
surfaces -EFAULT instead of -ENOMEM on default CMA exhaustion.

[ ... ]

>  	rc =3D rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;

[Severity: Medium]
Is it safe to jump to err_restore_direct_map on every lend_protmem()
failure?

In optee_ffa_lend_protmem(), if do_call_lend_protmem() or
optee_shm_add_ffa_handle() fails after mem_ops->memory_lend() has
transferred ownership to secure world, the unwind path calls
mem_ops->memory_reclaim() and ignores its return value.

If that reclaim fails, init_dyn_protmem() cannot tell that the pages are
still lent and calls restore_direct_map(), which re-establishes cacheable
direct-map PTEs and runs dcache_inval_poc() on secure-world memory before
tee_shm_put() frees the pages, risking an external abort or SError.

[ ... ]

> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_=
pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool =3D NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
> +		rp->unmapped =3D false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:

[ ... ]

> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem=
_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool =3D NULL;
> =20
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped =3D false;
>  	rp->protmem->flags &=3D ~TEE_SHM_DYNAMIC;
> =20
>  	WARN(refcount_read(&rp->protmem->refcount) !=3D 1, "Unexpected refcount=
");

[Severity: High]
Does calling tee_shm_put(rp->protmem) after a failed reclaim_protmem()
free pages whose direct-map PTEs are still invalid?

Both init_dyn_protmem() (at err_reclaim) and release_dyn_protmem() skip
restore_direct_map_dyn_protmem() when reclaim_protmem() fails, leaving
the pages unmapped in the direct map and still lent to secure world, yet
still pass rp->protmem to tee_shm_put() -> dma_free_pages().

With init_on_free, page poisoning, or hardware-tag KASAN enabled,
__free_pages_prepare() immediately dereferences the invalid direct-map
PTEs and panics; without them, the next allocation reusing those pages
(such as memset() in dma_direct_alloc_pages()) faults on the invalid PTEs.

Like dma_direct_free_pages() when dma_set_encrypted() fails, pages whose
direct mapping cannot be restored after a failed reclaim need to be
leaked rather than returned to the allocator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D9

