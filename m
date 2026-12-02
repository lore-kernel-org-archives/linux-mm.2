Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C78F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9FGt6Pc
Received: by kanga.kvack.org (Postfix)
	id B67D16B060F; Tue,  1 Dec 2026 23:57:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B17E06B0627; Tue,  1 Dec 2026 23:57:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2DE46B0629; Tue,  1 Dec 2026 23:57:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4738B6B060F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:57:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 720111C1C42
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:27 +0000 (UTC)
X-FDA: 85497834534.24.F1655C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id BCFD42000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:25 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K9FGt6Pc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796187445;
	b=q/Hp/rOGZnFc3czex3jrrUNXdoCHxIqRt08H4LuGLjKs3EOWTgesmbhhSVtFRoT7pZEXkE
	728TnFHqsG3KMRy3zMYsCzqz6ZEQk58znG+yGTmXrTJm3mb4WJP6upZ3oxaNkb+rSUVy2+
	1Z3tHb4i1cWhI6cQfbJ+jaDgfUNMF5k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796187445;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sLsJHuUOlFdg7HNMBXBMojdksZ7h8w2N8xG0PzyI5cs=;
	b=VVoB8gVYmMs/Outfbd/tuUP9EsDyvQcrAP3JAHOcE5Hg1OuVGqjDBb+abwPS56XIJssxIP
	FrsiMgUHaQ/oMJ48Dlk8npROQRDMZQOHntdCSWzU9v7+0Hb2PKGSjb77/9V5mtNXu+VdSW
	E12mT1S3pxKQF5XSQJCcIM+ic3ScPjM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K9FGt6Pc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AADE44245B;
	Wed,  2 Dec 2026 04:57:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA071F000C1;
	Wed,  2 Dec 2026 04:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187444;
	bh=sLsJHuUOlFdg7HNMBXBMojdksZ7h8w2N8xG0PzyI5cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9FGt6Pc9xHfS9ZTOPbLGKHGiKJ3CpkWrn7dUTd9iPYpXGPOoyVbqvhPLBVGlYADl
	 IFOhgWSNigRfY3BDYrLOWZsv1eZFcFfNf1LdjaPsy7HhG4aPsw6CDJYfaZdiraVd+j
	 DCxfe1SjOmGXID6Xn6IFUycEhERc/hFsMiG2SRjYgLk9scRF4Ditrp3CEz58xLZnYl
	 aBibN51RqD2QBweOBLvaqLpOsPg4P38WXS8LMh6Qcz/WDZzl0ZEsEFaclktEmoYV0F
	 UQQNLmfKrKI97VxIIlT6GBKbIlgFEX+kFb97qCsmcHGgbue7gpLBuueMQRiz0jNhD8
	 BrzIxOYlJvlvQ==
Message-ID: <sashiko-outbox-244879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 14/14] drm/nouveau/svm: add support for migrate on
 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261201045531.3622535-15-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
 <20261201045531.3622535-15-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 04:57:23 +0000
X-Rspamd-Queue-Id: BCFD42000B
X-Stat-Signature: bwip5yq5dbz5mgs77w3kbd7ox3hyx548
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796187445-296257
X-HE-Meta: U2FsdGVkX18EqL8Z+ya6iCBm9wp3cTBcAwa/FFq2ddyQ0Fg2XyZ+Dlc1ZmJ71KBp3EgMwukYYRFHHoIsKZvJ1K6hx7ivjGQRHIACnf8v4X/5UUZbkqx7hqPjpMqSd5heVjY+QPmbbi4UnDQLgTuITiiAsYow/FSL15ckKTQFi5fcH8UjGHyxCOoL0go9Gm0UEjHWkIBtm2EqOH0B6JmkgobCzGE5gL5t5/EhLIIQxJFBhVaqCXxAeOxSnzFHK/0sphudJ4iKDLJEqiw4A4uoj7et6YEv4++NBXmIXWeQvbmq4p/dVfFgMi2sd9bfF1pvr42zFmUjN7YMo3AvdHMa7lXQm+8habTOuSg3WmFyBwQrvwOnjuyUVMV/WRZanB2B/srxgbRdEGxDXEV05HwW+bs3MgzR5Fd0EHlNRgFx9szFakY/LQROSq9taD9/IeyJkItTsQIHTLOIpGdwUhs47RjfLBA8V69oaH8GCs9m6EMc2J48QjP+oJjRbCIQnlzFrrORecggOx+cfwAq4Ocvz6CuHdRupXVtsVzY8JlrFBnddpdxPCXpA8jiKrN/kty8uuv1arWqjQISmkfps/QZfAA4MiQEeTHTK16ARjOUvtH9AJIUYthmFxY1Ithzb52uMCs1Ty1LrfqWEckP7Fee3TYxnVpzceC8mzrimLWnzDRMpU83a7UxaGK++0/JBLq0tS+5seSClF7JDlt0y/Z73tWDzALhEwXAxqDBU29nlX2IckoMGkvhczn7imSfuHRME6myX2sIl8cp3hy65y88eT5mYJKDLr6V4sbzCV9iOduF0aWYtZgZDo20NyZCnMcAh2S31j9F6Pi2LkeTfdBauzPGbihA08tsLU0CeWIAgZjgpbwzSv+pT7QEmiEFvbAGhvRjFxTTEXCivvwB+lF/q4208jVB/IzVYbplWlPnG44yseC9MJKVt6tp6a2CrK9Lkn5SxZJsFXxt7toBJ+h
 gBWtMMHO
 7/mRLyObFriA4fOR1dTgxPOp2B2TtPs+iLhOhOPr3k0TreJQ2Lli1VR1L7/BuY+W8ibt8FHU7Dg01bZZhuMHe0VsLnNEp2132fR+tQ13PFEU7jdWSyQV2n65cLMgtNfFjZ6GvmHmeCuYPw7DYX9d5igWiOFDdztywqh4SoSSHvefgdHggmlXUVWHfGO3yH3nX3lOMqYK+3QKRpp0xuMvmhC+77GdwZfLmWfUrFFo5M0ZmCkTCQ1NqBvOBnfn5jzqx1mheD2TLQLrVyNdggQMxPrUjsXF50lHAKtNGG6bRUkjAMI4p79n3CT5H2vhfiHWk1LPMgAUvfXKKi2/hVQlBOMbYJOhzf2O6XhyNF5kpgtd9L0dZHz66Z/4GRQ/EaxxFEzQGI4GpdTBQ+41whc1RnYw84uEM2g6pTjrQhbGz4/2fdLYYNBoCSKsmlwGSA0eXjxU5oWazmMuxm5XmTIKJUEUthqnAfXCNoANMNWosOJX33wxjszIwwpSdzxFmXyFk8J0kN7QDq4mJorWhIP8noMfQ2uzoLbfq66c8rp+GkS2shDE5t/RzCbmcwv1yXpxhe8WW7RGle4nkRdVcfWgS8sfhAHkk+GkPWQDF70gGZxqg5UO14lo/whlZLZ+BBKjXXxa9oQMgFNwSLhxjjD54xgpLtnIj/DJPMNpnprzXTcDM9XBHGMIon8CLxo7XclJHgw4UdJeHy0IDj4q5AgT5g/lMO7W8C1mrEaLmfNu5hu4E4EQkguxbjEEaz/OI4fLBFVfIVxJe/ikWEf7Xchj/b4/bLNwoB8PvKCnLQvNRrrrsk9iopHvVHY+4ewRiACFQ+Zc5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/nouveau/dmem: unserialized shared channel access with TTM
  moves
- [High] drm/nouveau/dmem: unpinned DMA-mapped source in
  nouveau_dmem_migrate_abort()
- [Medium] drm/nouveau/dmem: self-invalidation on PTE-mapped large folio
  split
- [Low] drm/nouveau/svm: missing kernel-parameters.txt entry for
  svm_migrate_on_fault
--

commit 07015472583ba355493e1f5be29cf446dab4bad1
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

drm/nouveau/svm: add support for migrate on fault

This commit adds migrate-on-fault support for Nouveau SVM using
HMM_PFN_REQ_MIGRATE and nouveau_dmem_migrate_fault(), gated by the
svm_migrate_on_fault module parameter.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nou=
veau/nouveau_dmem.c
> index 36c44d3a3c8fe..ecb8397951c1d 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> @@ -79,7 +80,7 @@ struct nouveau_dmem_migrate {
>  	struct nouveau_channel *chan;
>  	/*
>  	 * Serializes the dmem users of chan (CPU faults in migrate_to_ram(),
> -	 * bulk migration, eviction): the copy and clear
> +	 * migrate on fault, bulk migration, eviction): the copy and clear
>  	 * commands they write to its push buffer and the fences they emit.
>  	 * Held only around those writes, never across memory allocation
>  	 * (fences are allocated before taking it).

[Severity: High]
Can nouveau_dmem_migrate_fault() race with TTM buffer moves on the shared
copy channel?

nouveau_dmem_migrate_init() sets drm->dmem->migrate.chan to drm->ttm.chan.
While nouveau_dmem_migrate_fault() serializes its pushbuffer writes and
nouveau_dmem_fence_new() emissions with drm->dmem->migrate.lock,
nouveau_bo_move_m2mf() accesses drm->ttm.chan under cli->mutex without
taking migrate.lock:

kworker (nouveau_svm_fault)       TTM move (nouveau_bo_move_m2mf)
nouveau_dmem_migrate_fault()      mutex_lock(&cli->mutex)
  nouveau_dmem_copy()             drm->ttm.move(chan, ...)
    mutex_lock(&migrate.lock)       nve0_bo_move_copy()
    nvc0b5_migrate_copy()             PUSH_MTHD(push, NVA0B5, ...)
      PUSH_MTHD(push, NVA0B5, ...)  nouveau_fence_new(&fence, chan)
    mutex_unlock(&migrate.lock)       nouveau_fence_emit()
  nouveau_dmem_fence_new()              ++fctx->sequence
    mutex_lock(&migrate.lock)
    nouveau_fence_emit()
      ++fctx->sequence  <-- concurrent pushbuffer and sequence corruption

Concurrent GPU fault migrations and TTM moves can corrupt push->cur,
interleave stateful NVA0B5 copy engine methods on the same subchannel, and
race on the unlocked ++fctx->sequence increment in nouveau_fence_emit().

[ ... ]

> @@ -984,6 +1001,262 @@ static void nouveau_dmem_migrate_chunk(struct nouv=
eau_drm *drm,
>  	migrate_vma_finalize(args);
>  }
> =20
> +/*
> + * Encode an hmm_range_fault() pfn for @start into the nouveau PFNMAP fo=
rmat,
> + * shared by nouveau_hmm_convert_pfn() and the in-place map in
> + * nouveau_dmem_migrate_fault().
> + */

[ ... ]

> +		/*Without a fence (fret set) the copy can't be confirmed. */
> +		if (migrated && !fret)
> +			fret =3D nouveau_dmem_fence_poll(&fence);
> +
> +		/* Commit the migration only once the copy is confirmed. */
> +		if (fret)
> +			nouveau_dmem_migrate_abort(drm, &migrate);
> +		migrate_vma_pages(&migrate);

[ ... ]

> +		/* After an aborted copy the engine may still use the mappings */
> +		while (!fret && nr_dma--) {
> +			dma_unmap_page(drm->dev->dev, dma_info[nr_dma].dma_addr,
> +				       dma_info[nr_dma].size, DMA_BIDIRECTIONAL);
> +		}
> +		migrate_vma_finalize(&migrate);

[Severity: High]
When fret is non-zero, does aborting the migration leave the DMA-mapped
source system RAM folio unpinned while the copy engine may still be
reading from it?

Unlike nouveau_dmem_migrate_to_ram() (where args.dst[0] is the DMA-mapped
system RAM page), nouveau_dmem_migrate_copy_one() DMA-maps the source
system RAM page spage (migrate.src[i]) into dma_info->dma_addr.  On abort,
nouveau_dmem_migrate_abort() unlocks and zeroes migrate.dst[i] without
pinning migrate.src[i], the loop above skips dma_unmap_page(), and
migrate_vma_finalize() drops the migration reference on migrate.src[i] and
restores its PTE.  If the process then unmaps the page or exits (or
reclaim evicts it), the system RAM page can be freed back to the page
allocator while its DMA mapping is still active.

In addition, leaking the unmapped VRAM destination folio in migrate.dst[i]
leaves chunk->callocated and pgmap->ref elevated without any PTE pointing
to it, so nouveau_dmem_evict_chunk() cannot migrate it out during
nouveau_dmem_fini(), triggering WARN_ON(chunk->callocated) and hanging in
memunmap_pages().

> diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.c b/drivers/gpu/drm/nouv=
eau/nouveau_svm.c
> index c519c28164fa0..a673952070324 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_svm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_svm.c
> @@ -78,6 +79,17 @@ struct nouveau_svm {
>  #define SVM_DBG(s,f,a...) NV_DEBUG((s)->drm, "svm: "f"\n", ##a)
>  #define SVM_ERR(s,f,a...) NV_WARN((s)->drm, "svm: "f"\n", ##a)
> =20
> +/*
> + * When set, migrate the faulting range to VRAM on GPU fault (default of=
f).
> + * Like the other nouveau parameters, it is documented by MODULE_PARM_DE=
SC
> + * only, and it matters only with the experimental SVM support.
> + */
> +static bool nouveau_svm_migrate_on_fault;
> +module_param_named(svm_migrate_on_fault, nouveau_svm_migrate_on_fault, b=
ool,
> +		   0644);
> +MODULE_PARM_DESC(svm_migrate_on_fault,
> +		 "migrate system memory to VRAM on GPU fault (default off)");

[Severity: Low]
This adds the nouveau.svm_migrate_on_fault module parameter without an
entry in Documentation/admin-guide/kernel-parameters.txt (or
Documentation/gpu/nouveau.rst); noting this for maintainer awareness since
it is gated by the experimental CONFIG_DRM_NOUVEAU_SVM option.

[ ... ]

> @@ -527,6 +547,17 @@ static bool nouveau_svm_range_invalidate(struct mmu_=
interval_notifier *mni,
>  	    range->owner =3D=3D sn->svmm->vmm->cli->drm->dev)
>  		return true;
> =20
> +	/*
> +	 * Ignore the invalidation of this fault's own migrate-on-fault walk,
> +	 * which runs in the walking task; otherwise its MMU_NOTIFY_MIGRATE
> +	 * bumps the seq and read_retry() spins to timeout. Other migrations
> +	 * on the device (CPU faults, bind) must still invalidate.
> +	 */
> +	if (range->event =3D=3D MMU_NOTIFY_MIGRATE &&
> +	    range->owner =3D=3D sn->svmm->vmm->cli->drm->dev &&
> +	    READ_ONCE(sn->migrating) =3D=3D current)
> +		return true;

[Severity: Medium]
Does a migrate-on-fault walk that splits a PTE-mapped large folio
self-invalidate its own mmu_interval_notifier?

When a GPU fault lands on a PTE-mapped large anonymous folio (such as an
mTHP or an already PMD-split THP), hmm_range_fault() splits the folio via
hmm_vma_handle_migrate_prepare() -> hmm_migrate_split_folio() ->
split_folio(), which emits an MMU_NOTIFY_CLEAR invalidation.  Because
nouveau_svm_range_invalidate() only ignores MMU_NOTIFY_MIGRATE for
sn->migrating =3D=3D current, MMU_NOTIFY_CLEAR updates mni->invalidate_seq.
Unlike the PMD split path (which returns -EBUSY so
hmm_range_fault_locked() checks mmu_interval_check_retry() before
collecting), hmm_vma_handle_migrate_prepare() returns HMM_MIGRATE_REWALK
and hmm_vma_walk_pmd() re-walks internally and returns 0 with a stale
range.notifier_seq.  nouveau_dmem_migrate_fault() then completes the VRAM
copy, fault replay, fence wait, and migrate_vma_pages(), only for
mmu_interval_read_retry() to fail with -EBUSY, forcing
nouveau_svmm_invalidate() and an unnecessary retry loop iteration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201045531.3622=
535-1-mpenttil@redhat.com?part=3D14

