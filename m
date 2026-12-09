Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36ACE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR8TJ5j8
Received: by kanga.kvack.org (Postfix)
	id 5CA786B05B2; Wed,  9 Dec 2026 13:10:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52D096B05B3; Wed,  9 Dec 2026 13:10:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41C276B05B4; Wed,  9 Dec 2026 13:10:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 218CD6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:10:34 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B52411A02DA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:10:33 +0000 (UTC)
X-FDA: 85525234746.29.26BFA2E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 194151C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:10:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WR8TJ5j8;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796839832;
	b=natfZbAGwfUMCCbkSVTLrH8DRYQYTasYAzMO2O+KnriZsryUaIHX+fnq/X3T8j5pyXqB1O
	Ju/z6YKoS26SnSGLEFY+IlhuzwqzT6j7/t1cS0d9iw8FP4l5paTiX6xT7A4lC8f1AkCjWA
	L628vyejPSD68jdM+koKx0M+bKsLb+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796839832;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+fIYlMUdQdmJCkNELPsk7PigcyYjcInCB3mOOM1MlzA=;
	b=Eh+cupGb5HF6h2UBZT/zDIx0c3J7aBAu72JRemPF/Ul8KUFYD2/iUq9zyDNZBesnTGvBRa
	6qxa5xCTGl9/h1OGy9q0a08v9sQ/qL2ClAK6ZzbKTuI/WLwXdq04YuuAukxTX+NU+QLdhi
	l1OpqCqvytTWbQDLI84j52LGQb2ER6I=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WR8TJ5j8;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B72F560DB6;
	Wed,  9 Dec 2026 18:10:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2251F00A04;
	Wed,  9 Dec 2026 18:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839830;
	bh=+fIYlMUdQdmJCkNELPsk7PigcyYjcInCB3mOOM1MlzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WR8TJ5j8wQBg/BZGCej+BDf2ALcUN1mQTgbjpxL+F0co62IgpHJwt7rpWzXYf1YIQ
	 gWE18ZyqA1mqSa2GsJ3J28h+Q25jaotvx4eQl4O9W2Nj1nUjhzuYPtOCLL2rYfOJWF
	 aUTCFWtJMRFrzl6iduVWJne4CAak/xsM3/yBO2MxS49DRooeIHDMO3cXkXUuJHxtU1
	 POIAWiUp0p2QGAo7RedGcSDZOc9UjyAJW4hQqoU7VDiA4jH14/2CnLNxXsgIMWzOWs
	 yZXIkhBlIivCpKk7tOAI8lKO9O9TJCY84su2M+bJr0rOOxTCNyq5ZCW0Fz09YUuOF7
	 d1lSCUh3J5ZeA==
Message-ID: <sashiko-outbox-259330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk, urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
References: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:10:27 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 194151C000C
X-Stat-Signature: ihw1r87fcrgwd534kw3fc8tpi871aqcz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796839831-12251
X-HE-Meta: U2FsdGVkX1/39AmG/12ylOr+9u2uBEK4dtzdFBIWye6i/72Qs6LN5kTKMr4PHec1p680/Hvwvpt0YOSZNAvCRtbcfZv5VOHBjbBN7yGqWDeSXiukZ92MQb9O0kCBkwzC3Mx9tpaDXvSUIsXpmJSLDS8QFqZJX0o5kBz3oqNH2kMXZhkrArk9rAunYPh9EsZS6Vt8L3pVfsosNTzHubBBIgyHledyLm+XJTpXc9+nDCtWDtYto7lgTJZCUbBIl8IIm/TjkFOzGlc5GiZfHxTVRIXT7Vz35SZNiqTcaKRBp1p8QtGtakeEKk7NQwkdjmMOiqxuuH/n7guoxNQA0y37TCMa9prU+c3u7nU5dSavKNZFFYjhUX5DfwFSqUu1PjIP49QyXeabiaGI/iHlf+klzTIh6M55CmQ4TO36eZjg0jytF9Tt8LeqAP0Iu/FS1ut+xJPKYMnpC94wW+jM511CcUedQDdVIxfBDSwfA5XsCyhpIHZwTLoCZPnC+6N4+6deznFmS8LUFU+aDzJTuIDUyIsPQY1l0TigP+cHDbo3BeKfbNr3pBpAQZJzS0iyTqwQHqAV+eQyZh/aOlafPcWSKKMPDKLdyhzengmlR2pI3YG5HgofU5FtDHXcoFjLsvBpt5YWhSx62vDa67/2V4foiCm05q+jysqTHauLQLBpF8ffIvjsz7x8AnN7tLssCbOyzUWe3dPsEovFcos0ucOF1DmDRiAbTyE+/eszCeC9WRAcSiTnvlMPKacONCyo44qBMmk7iirEr/CefV+txAoTqfRjySI0dp2/psw11sP6OrMdy1ITTnxJf1PnkBL3gx83he3Db9v9ekpLcMGRKZiGlncr4l6dGvWHsqIEy3tn/kta1N3ReN5LbOgaTIvryh9yN9hfO1ovSA7Loriuj6qv5H0fWvnyeIsVo23lb8r4z6TvRHULYSqiAPPthiCdjrDCePtuhL1HjlMPOhUM2K+
 MX1BNlgF
 O7gu9aewKCzSo2aPndqxDqOo+a2cDSbd42DTAtDiXy5aYzrlDSjTP2xvvZwVw1NkzbIC0HWR3FEo4Bi8CrfOrjo9J/l1aKFpU+7R/v99luqVW0vneGmfiKhdQ8QS1Epl0I4kDkE+oSluKZ7M+D8gsnJeqwZWL8dU1uWGTVAMa0GT6jPwMRx+KjcmzPHH80WzZ1sagyvxnnOJmq6d4zbws9/RqE/0k71qvxdE7t+cQ1N7c3hb2jzi+E+AGt4vY21AjExcelBqJgMapqAnSsEG31jHotoBxPUPEiyhAu2dUbRdf2ySue+jj6M82k7Wknu4ng4GreMRxZNA1Kd+/qP05EC0SmtBLnYwpcTtVMi9K6aBlIXvz+U1NsqhTApaGtBTeQB6hud5NjgXbu0HdFGZmexHLD5L7HLnl1GVjvUBvoWfCDalS4X5xSZMlV3lLx5G9/qOGi4wiZZ1qseiJgnN+HC3U2DmTexLZ6ls2Jtc76EpXfodDq/a6Vfxu+7GRZ9dfzWWUIDUrpof8UHQCu+LqoTuWx3eV+mVuyRAPR8FB3LO6l1xzdi0MAXajxEn8DQ8rSIYzu0/JcQQO75p1xxLNm1Igan/cLEO4vk8oH1ZSMPYWahlj/zaZrV/BKReJDH7PWKjmWO+1J/BYEpJ3ZgtAHiJykLtxgNSIh5om6jI0fAsO8blD6AWk600Yjx6LhwqRPeAkBsDfZkyFGmohMWgVh9tkPB89Ophg4ZktbiTS8QQdR7eSpSpo5v0cAJv+AjoihB/Gz3NJgo7Y6y7mSh5BsH2UXwCphy2jfLbl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: memcg: use-after-free on borrowed objcg in
  __memcg_kmem_charge_bulk()
- [Medium] mm: __memcg_kmem_charge_bulk() bypasses per-CPU stocks for
  50+ page batches
- [Medium] mm: BULK_ACCOUNT_MAX_PAGES < 100 breaks MPOL_PREFERRED_MANY
  and vmalloc
--

commit 7c65899780e891f73d69b04f97da20bff922c712
Author: Chris Down <chris@chrisdown.name>

mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator

This patch enables __GFP_ACCOUNT support in alloc_pages_bulk_noprof() by
capping accounted batches at 2 MiB and charging the allocated pages through
a new __memcg_kmem_charge_bulk() helper.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 5b6e9138c2e69..e37e317c59956 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3385,6 +3385,47 @@ void __memcg_kmem_uncharge_page(struct page *page,=
 int order)
[ ... ]
> +unsigned int __memcg_kmem_charge_bulk(struct page **pages,
> +				      unsigned int nr_pages, gfp_t gfp)
> +{
> +	gfp_t batch_gfp =3D (gfp & ~(__GFP_NOFAIL | __GFP_HIGH)) | __GFP_NORETR=
Y;
> +	struct obj_cgroup *objcg;
> +	unsigned int i;
> +
> +	objcg =3D current_obj_cgroup();
> +	if (!objcg || obj_cgroup_is_root(objcg))
> +		return nr_pages;
> +
> +	/* The objcg stock takes the number of bytes as an unsigned int */
> +	if (nr_pages <=3D UINT_MAX >> PAGE_SHIFT &&
> +	    !obj_cgroup_charge(objcg, batch_gfp, nr_pages << PAGE_SHIFT)) {

[Severity: Medium]
Will this single all-or-nothing obj_cgroup_charge() bypass both per-CPU
charge stocks for batches of 50 or more pages?

__consume_obj_stock() does not consume partially, so obj_stock always misses
above OBJ_STOCK_PAGES_HIGH (32).  In try_charge_memcg(), consume_stock()
rejects nr_pages > MEMCG_CHARGE_BATCH (64) outright, which hits callers like
vm_area_alloc_pages() requesting up to 100 pages.

For 50 to 64 page batches, freeing pages individually via __refill_obj_stoc=
k()
flushes 17-page chunks into refill_stock().  Overflowing 64 resets memcg_st=
ock
to MEMCG_STOCK_LOW (32), leaving it at 32 or 49 in steady state so
consume_stock() also always misses.

Every alloc/free cycle of 50 or more pages then hits global page_counter
atomics across ancestor cgroups, regressing multi-CPU scalability while
stranding cached pages in the stocks.  Consuming from per-CPU stocks first,
or charging in stock-sized chunks, would preserve stock caching.

> +		obj_cgroup_get_many(objcg, nr_pages);
> +		for (i =3D 0; i < nr_pages; i++)
> +			page_set_objcg(pages[i], objcg);
> +		return nr_pages;
> +	}

[Severity: High]
Can objcg be freed while obj_cgroup_charge() is blocking, leading to a NULL
pointer dereference or use-after-free in obj_cgroup_get_many()?

current_obj_cgroup() returns a borrowed pointer kept alive only by
current->objcg when active_memcg is NULL.  If current is migrated and its o=
ld
cgroup removed while obj_cgroup_charge() blocks in reclaim, a nested accoun=
ted
allocation (e.g. shmem_writeout() -> split_folio_to_list()) drops that ref:

CPU0                                   CPU1
__memcg_kmem_charge_bulk()
  objcg =3D current_obj_cgroup()
                                       mem_cgroup_kmem_attach()
                                         /* flags task->objcg for update */
                                       mem_cgroup_css_offline()
                                         percpu_ref_kill(&objcg->refcnt)
  obj_cgroup_charge(objcg, ...)
    ... (blocking reclaim) ...
      current_obj_cgroup()
        current_objcg_update()
          obj_cgroup_put(old)
            obj_cgroup_release()
              percpu_ref_exit(ref)
              kfree_rcu(objcg, rcu)
  obj_cgroup_get_many(objcg, ...)      <-- NULL deref / use-after-free

percpu_ref_exit() sets ref->data to NULL and frees it, so
obj_cgroup_get_many() dereferences NULL ref->data->count (or freed objcg if
an RCU grace period elapsed), and page_set_objcg() installs a dead pointer
into every page in the batch.

Pinning objcg with get_obj_cgroup_from_current() before obj_cgroup_charge()
and dropping it on failure (or taking nr_pages - 1 more on success) avoids
this.

[ ... ]

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..1009dc4c502b5 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_m=
ask, unsigned int order,
>  	return true;
>  }
> =20
> +/*
> + * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charge=
d once
> + * it is complete, so it can't be arbitrarily large.
> + */
> +#define BULK_ACCOUNT_MAX_PAGES	(SZ_2M >> PAGE_SHIFT)
> +
[ ... ]
> @@ -5261,6 +5264,10 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, i=
nt preferred_nid,
>  	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>  	gfp &=3D gfp_allowed_mask;
>  	gfp =3D current_gfp_context(gfp);
> +	charge =3D memcg_kmem_online() && (gfp & __GFP_ACCOUNT);
> +	if (charge)
> +		nr_pages =3D nr_populated + min(nr_pages - nr_populated,
> +					      BULK_ACCOUNT_MAX_PAGES);

[Severity: Medium]
Does capping nr_pages at BULK_ACCOUNT_MAX_PAGES break MPOL_PREFERRED_MANY a=
nd
vmalloc bulk allocation on 64 KiB and 256 KiB base-page kernels?

On 64 KiB kernels, SZ_2M >> PAGE_SHIFT is 32 pages (and 8 on 256 KiB kernel=
s),
which is smaller than the 100-page batches vm_area_alloc_pages() requests.
Under MPOL_PREFERRED_MANY, alloc_pages_bulk_preferred_many() treats a short
return from preferred nodes as exhaustion and falls back to the local node:

mm/mempolicy.c:alloc_pages_bulk_preferred_many() {
	...
	nr_allocated  =3D alloc_pages_bulk_noprof(preferred_gfp, nid, &pol->nodes,
					   nr_pages, page_array);

	if (nr_allocated < nr_pages)
		nr_allocated +=3D alloc_pages_bulk_noprof(gfp, numa_node_id(), NULL,
				nr_pages - nr_allocated,
				page_array + nr_allocated);
	...
}

When local numa_node_id() is outside pol->nodes and an order-0 accounted
vmalloc exceeds 2 MiB, up to 2 MiB (32 pages on 64 KiB kernels) is silently
placed on the non-preferred local node even when preferred nodes have plenty
of free memory, up from a 1-page spill previously.

In addition, vm_area_alloc_pages() exits its bulk loop whenever nr !=3D
nr_pages_request, falling back to single-page allocation after the first 2 =
MiB
batch, and alloc_pages_bulk_weighted_interleave() skews node weight ratios
whenever a node's share exceeds 32 pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/90c77ebc66d42ed2f9a=
1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name?part=3D1

