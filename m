Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DBF3606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYNyPvpm
Received: by kanga.kvack.org (Postfix)
	id 464696B05B4; Mon, 14 Dec 2026 10:52:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43CC16B05B8; Mon, 14 Dec 2026 10:52:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 354316B05B9; Mon, 14 Dec 2026 10:52:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0E7F76B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:52:02 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A41EF160193
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:52:01 +0000 (UTC)
X-FDA: 85543029642.14.3F76DD4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id BAE09180010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:51:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYNyPvpm;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263519;
	b=PQtsHIoGT70pi1fTXnsFEK94hSWsyNZWTqZGyCKIji/uXVdfhnLqzEfm5kH4v9umymQbm/
	Kcdt1nvL0QMsmI0kSjZ5BI3zyfr2i+j0HNYGZ8owhQr123dvKa+RrrWR/Mvi1wt6zdNYzG
	YRRdOTayr7SNmH5WVXc2j3Pe7ACGOmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dBtO4Ul0YukoOBd1YQRAkgnlXs51o3saICMRsq+539w=;
	b=KsHlt+a19xLrrLkAQKHUMC5O8ds0WFAM1UsI6YBBHxkerg3KRhnEuKOj0+xlO0XCYJcHPy
	JhMNh7f9VCA1SGkYvc9MoHWDaMfd5Ap5y+wVWprWAX9RQekQmN+al5w0qnxnAMGM4WgdYj
	TRKD9JHw0qMqEgHGM42JlXVyVpqjK3Y=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYNyPvpm;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CCE061DAA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:51:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A881F0156D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263518;
	bh=dBtO4Ul0YukoOBd1YQRAkgnlXs51o3saICMRsq+539w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fYNyPvpmBKGzNOIOdAbCho0Gt6A1BBkjEjtsZhLRZvqZZl2HRu3quLJouvP0m4t8r
	 8+5hkS96CTdgphNR2M3o3VJ1UQ/KIYI+6vJLYel6+AQMKJYvA3G+up5nmYgJ4ooY5o
	 pu/D0fUBaXtae5fR/as1IYBdTOS/ncbx8dIX+NDcpbgBxU3hDdYwXFLLP0neGjAyBa
	 2p0aBxsLjt/x8G5ywewxsmgQ0zRC6rMrfJfJGg57HF6YxpcpOll1sntkXcQwNVQ09r
	 /NTM7YNqLp1qbF33kxMU5a991n/xd/mMjxSZ6AhEpdEZYfQ085q88OlOUy6RTwwpjX
	 ldVMSqfpYGafg==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so518118966b.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:51:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWT3kenh1Z19pIy9YIEEF8yqajyj8Y5IyLC/b7ZKw2dc3lYdeYzizF0yG4gwln0s+vdnAyO4jPfw==@kvack.org
X-Gm-Message-State: AB4q+uEUySsTOd4m5BcpO5mC1SImfwc4yfBYmzxSr35X/JOEktuENgHS
	l1LMOOTn3nvd0OyJ+wIUosOm1yhWq/et9pRWMJUTdum1gfRpgCmIF5cG22/ONGsJpvRHxGyTemJ
	2FkOGzWQHSm866HIBsGbzAu0fU46M2Hc=
X-Received: by 2002:a17:907:7293:b0:c55:7bd0:6418 with SMTP id
 a640c23a62f3a-c55edb0e2e6mr541562466b.22.1797263517654; Mon, 14 Dec 2026
 07:51:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
In-Reply-To: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 14 Dec 2026 07:51:45 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXBieIn7mGv1m9a5kUrGR4DS-ap4eZFWZJJgBZo6Cj1Jpta6LUw512rbg
Message-ID: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Kairui Song <ryncsn@gmail.com>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: mcppn5bz9gnmhrd9akfoeminepu7g118
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BAE09180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797263519-382007
X-HE-Meta: U2FsdGVkX19tMI25CJGKlGZCkzexcoob5y5B1AXjMiFOLL1C2Q/3iSh1zq30eBjsaPE2vyh/DGB57Ut1ipZIzsAft4TJwsP6+lwCoqYJYdrGNKrB1bn6IQSJ5KQXLwTWzIHJY34j+nyjy2Lk5Hyy967kOeBPOMFQPAGuoVntRYdnnDLH6FK7AHaoo4Uv3brpllzgITKnl70BBhr9WUkC0gs4Nl9J2FiGKW+SL+8s5eechUjHHoASsriqcPqeaK/IQTCIGErc/fTXT/nNwAdxRfOQ56KNu7R9xwWG7u3oVRzpycH1ysf75qn7s/QUf1btlJbO3HLZy+wCRnn8YVu87tx6C1uQQEKYdSKMhyiFizztUlKMTN8kXYMW/g2HrRU9v06bO0bm/Z43ViI1Jsc6/BTjg0F9DDAu3/Dix8Naz4GTNhKP+uuNo1887alzSP9+BwVoYOEYkAR6ktRkZ5if2+W6J0PLTG+/CkaOq29DLRy6829dzSONMLUNT62REpR44W+R/M0v+SCGjUOCKbaHPChyJTCvlvzrTK6ktfAmV2r4z800TuHy+kEPSOFIpVBpnAwOLPE8ES/OanJGLEqzwlgC2Ct4AaTzUEInyfJW9I1JKlmCyUcoePNHf9AWMVp1lo05UuDJKj3RQl+L4FsOhHiBTs9wpLTL+tJ8N0lDU6hhMAykv2HPcGq1sDcualPJncYBV2hOtN5WJrXZAhSnNDzQ+qHPrpcf7uYaUtY43N+LmVZjstMp9JM9AKeRPBkUAv4J0JlQ1OUJezfWqWYhOEXcCLuvlzvQaiNOAcPAPXZQ+rWtTC0Yf/Gi3CJgGbVyPPNNF1aarEdEKK3woy0QlG5XlwshAhRBzBFREJSjTOwCeM0sAgdO/qww+AyoJholjJHMzUMAEZKTYq6FvJG1yqODKlpCbnA4HrATIYPBkNnTV5dOoQjC+TyzSHIrBUXOsotucj298OhKjIn2Yk1
 uGAhGSk+
 YqK/NPkJ5lqDc6EyROhONC2A97/gLt5/CgDcfbmMqYN9htGGLzNPGbzN+gtxI0hCT9ro80Sey6pWjpkuNjYRbTmtP+VgxJo2O2TAXTo9ptrmDMXsuKyr/xFwPt38z2Lm9JHteBUbxhE0I/TL1D3GDHuYiYn28jK0Rs0YOpu6bbG9wYutLLO+N1qBuIyqGeyBKSzdWaFKvQ7joB7gkWSJaNFZhJuTq8kCD4I5HvR6RoVXaEBiNQvLkPbZv7p3IP7BwiBCJKp7VC9zMaXRRmfESoEXxoiyH852o+02/y9KZpcUMDga6JL/IVCUGd1eAWEsSSF6gwgsAaGzMyJ6Ru82w4lWbTq+d5xUnLDTgWp7nRfjNQM1ULK1mondtGTeBLIPfCvk6rnM1MOsDcidsLkftBDLpEHLUyM6OqcnvRql4OYQcGhZRFwFXqRfc5wjsy6yikqYKWKiZB/cof57lQ1N4aXK20V5LxYpBbzr7rgDQU5iJwOtC889+/sGSFnMwrAtucHct+HtdDgxdw21KdPT+c3pVnIJx4SkQ1UjO/py+ftNYvrQme+I2VEFCSeEcxAujzy3QhmXMfMF+YTle9ejj+1y8a8VsXOnWnhUMAo5IcbvSyEnW20VSzajdl9ZqwWvhGQhjnXgn3jyq7lkoJJqTG3Z6HVf+4/is9TMwazyeL0XOKnfcaztS5hiC2ZEqwCIzOMMOKJXg5iWGwMwr4qZmRwRNNEpUeDLKpPpmoZeZd9oB4v+5JR2UTiB2lwBabKqTghsariOIaeEFkd0qOSmTjPQbUo12szHtKEdV9X/RsBzRznzIXQ/taz/Q6d57eiIz4+0D7eMwhvUAmsbYnCo1E9f6OXye5sO8+Xe4cEN1DPU5CYKhN3pME/sHvlrjaW3mQEmFa3C8uIXmPDWrRUGM0c5F2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:13=E2=80=AFPM Masaharu Noguchi <nogunix@gmail.co=
m> wrote:
>
> zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
> via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
> runs in softirq or process context.
>
> However, when zswap_invalidate() is invoked from __remove_mapping() ->
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> swap_range_free(), the caller holds swap_cluster_info::lock via
> swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
> zswap_entry_free() drops the last reference to a decommissioned pool in
> this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
> with hardirqs disabled.  Calling xa_erase_bh() then invokes
> spin_unlock_bh() -> __local_bh_enable_ip(), triggering
> lockdep_assert_irqs_enabled() in kernel/softirq.c.
>
> Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
> zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
> xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
> caller's IRQ state.
>
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

Please do not send too many versions in close succession, especially
to just enable the changelog. It's fine to note that the changelog
needs to be updated in the next version but not send it right away.

Yeah I think it's possible for this scenario to happen, although it's
not very common to have multiple pools at runtime which is the only
way this can happen AFAICT. We can fix it as suggested in this patch
by disabling IRQs when accessing the zswap pools xarray, but I worry
about having IRQs disabled when zswap_invalidate() is called. That's a
lot of work to do with IRQs off and I am not sure if it's actually
required.

(Adding Kairui and Shakeel)

Does __remove_mapping() actually need to use
swap_cluster_get_and_lock_irq() to begin with? Or is it just
__memcg1_swapout() for the swapcache folios?

(Separately, seems like __remove_mapping() needs a completely separate
path and/or helper for the swapcache folios)

> ---
> Note: An LLM (Gemini) was used to help analyze the report and draft the
> patch and commit message; all changes were reviewed, verified (W=3D1 buil=
d
> and ARCH=3Dum lockdep test), and signed off by the submitter.
> ---
> Changes in v3:
> - Point Fixes: tag to 2732acda82c9 ("mm, swap: use swap cache as the swap
>   in synchronize layer"), since __zswap_pool_empty() already used
>   spin_lock_bh() before the xarray conversion (reported by Sashiko).
> - Link to v2: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v2-1-=
ce8a498b9797@gmail.com
>
> Changes in v2:
> - Fix typo in Closes: URL (appspotmail.com -> appspot.com).
> - Link to v1: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v1-1-=
361b5247d372@gmail.com
> ---
>  mm/zswap.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index ae19e301fced..c36503ad8aa0 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -163,13 +163,14 @@ struct zswap_pool {
>
>  /*
>   * Live pools keyed by id (1..ZSWAP_MAX_POOL_ID).  XA_FLAGS_ALLOC1 keeps=
 id 0
> - * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_BH make=
s the
> - * xa_lock softirq-safe: it is taken from __zswap_pool_empty(), which ru=
ns from
> - * a percpu_ref release callback in softirq context.
> + * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_IRQ mak=
es the
> + * xa_lock IRQ-safe: it is taken from __zswap_pool_empty(), which can ru=
n from
> + * percpu_ref_put() in hardirq-disabled context (e.g., zswap_invalidate(=
) under
> + * swap_cluster_info::lock) as well as softirq context.
>   */
>  #define ZSWAP_FIRST_POOL_ID 1
>  #define ZSWAP_MAX_POOL_ID U8_MAX
> -static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_=
BH);
> +static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_=
IRQ);
>  static struct zswap_pool __rcu *zswap_current_pool;
>
>  /* Global LRU lists shared by all zswap pools. */
> @@ -347,12 +348,12 @@ static struct zswap_pool *zswap_pool_create(char *c=
ompressor)
>
>         /*
>          * Publish only after the pool is fully built, so lockless walker=
s
> -        * never see a half-initialized pool.  The _bh variant pairs with=
 the
> -        * softirq-context xa_lock taken in __zswap_pool_empty().
> +        * never see a half-initialized pool.  The _irq variant pairs wit=
h the
> +        * IRQ-safe xa_lock taken in __zswap_pool_empty().
>          */
> -       ret =3D xa_alloc_bh(&zswap_pools, &id, pool,
> -                         XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID=
),
> -                         GFP_KERNEL);
> +       ret =3D xa_alloc_irq(&zswap_pools, &id, pool,
> +                          XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_I=
D),
> +                          GFP_KERNEL);
>         if (ret) {
>                 if (ret =3D=3D -EBUSY)
>                         pr_err("cannot allocate pool id (max %d live pool=
s)\n",
> @@ -436,12 +437,15 @@ static void __zswap_pool_release(struct work_struct=
 *work)
>  static void __zswap_pool_empty(struct percpu_ref *ref)
>  {
>         struct zswap_pool *pool;
> +       unsigned long flags;
>
>         pool =3D container_of(ref, typeof(*pool), ref);
>
>         WARN_ON(pool =3D=3D rcu_access_pointer(zswap_current_pool));
>
> -       xa_erase_bh(&zswap_pools, pool->idx);
> +       xa_lock_irqsave(&zswap_pools, flags);
> +       __xa_erase(&zswap_pools, pool->idx);
> +       xa_unlock_irqrestore(&zswap_pools, flags);
>
>         INIT_RCU_WORK(&pool->release_rwork, __zswap_pool_release);
>         queue_rcu_work(system_percpu_wq, &pool->release_rwork);
> @@ -499,7 +503,7 @@ static struct zswap_pool *zswap_pool_find_get(char *c=
ompressor)
>         unsigned long id;
>
>         /*
> -        * __zswap_pool_empty() can erase from zswap_pools in softirq whi=
le we
> +        * __zswap_pool_empty() can erase from zswap_pools concurrently w=
hile we
>          * walk.  rcu_read_lock() keeps the walk consistent and each pool=
 alive
>          * across tryget().  xa_for_each()'s own RCU does not span the lo=
op body.
>          */
>
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261212-zswap-pools-xa-irq-9b8e74c959e7
>
> Best regards,
> --
> Masaharu Noguchi <nogunix@gmail.com>
>

