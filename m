Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 379F3606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpKR5DHW
Received: by kanga.kvack.org (Postfix)
	id 2DAC66B05B1; Thu, 17 Dec 2026 10:51:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B0746B05B4; Thu, 17 Dec 2026 10:51:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C71E6B05B6; Thu, 17 Dec 2026 10:51:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9A7916B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:51:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D7DFBA02CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:51:00 +0000 (UTC)
X-FDA: 85553913480.05.6F70573
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id E4A942000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:50:58 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FpKR5DHW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797522659;
	b=3vMtFZKpzNhHPgyob7cvTTaQQ82QDVRX1m26TekgZq0ASNfHR3ZTyV4/mnu1ydE4uduQK0
	AbxrmVzOgGPL5YlwAD/doox+qReUlKiYe050oZdPbP4ZAGkcvPSlSdYB4iTb903/5I4F5H
	UDhARw5B+GXo5nvDvOI0/ENL/Wgvafc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797522659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0aoiNznbxl07JsSTBpi0ghK8gFBfo6sKZoGO+L2JA4M=;
	b=CHj6aNJplMQYd3yw9ASYPDuLfJ0/MLn0XK8bBRZXCBTvMNzfWmQH2KAVzzSSDAQgFxRjRQ
	3CBgOUrc+1hL4qCUzhGPkbDBa05lS5OIGmoC5xZcdqx/cCqt/KOVQc2JN7JbGVWwdvyzDj
	3HfVh2VJzeQB7k6p2LYq87wpdp8PaJg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FpKR5DHW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 483EF62808
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:50:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B821F000DD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522658;
	bh=0aoiNznbxl07JsSTBpi0ghK8gFBfo6sKZoGO+L2JA4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FpKR5DHW0DOSHbalR+8gwfVWstXd2do+7BTgz3hGLJQbVKBsxA0OPuzTxMPVD1vED
	 V8jepWKtqKMR84cuPdNRNcvgowgswb/vKQvBofQ23+p29WtuGpzD+sa3HnE+BNps+o
	 8wwGOVNjqJO9GwiWCKpvlULmp/ob3eANOBED5BrKnG12kLb+wZj5OD1bek6g0fS0UA
	 eXVdJaIILw14ZGX08CYvxvPZkykeUax8Bncw39M8kfPF78DcyDRLUtkVvAfWNxtx08
	 GGKVF04PWhHY9ZJs8AVUn38Cd9lWdMIVEB0U0QMH7fe4HDDY8Bw0CPQcjrdlQcy2y2
	 m8RQ2MyZUax3g==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso169225766b.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:50:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGWeaVXTfwXiP5fValJF+HUvQRmHkVHxL30W83KgnP7MDbYlkuw6bji1RtUUE4Cq5d19VLDf3KJA==@kvack.org
X-Gm-Message-State: AB4q+uHn1bvhSV5KckPwu8fJVtg9JLKeAoHfiQ0OL1xBxiDUND3ngD7A
	yxJIc+tpN/8PhCiK3CTHC2irlAov/+quUHaB4ypGsj9nxLGNr657Z9fdAmbh6SlgKKCmt5giXf8
	1jphuAnAP7DCa4uBqWB4KE6z7apb5ri8=
X-Received: by 2002:a17:907:c389:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c56a37554b1mr156296366b.37.1797522656871; Thu, 17 Dec 2026
 07:50:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
In-Reply-To: <20261217141511.3973653-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
X-Gm-Features: Aa3M54qXhPi32XvRGsrAoFS21IBlyWVrzChpN_8HnSv-ev5Ds40dJm7gdU1m7J8
Message-ID: <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E4A942000B
X-Stat-Signature: 5owftwim9hdcy3j8nd9itny5opyewmuj
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797522658-943826
X-HE-Meta: U2FsdGVkX1+ODRsO4eauxWZUrHNxcGdgGAcWADbFiyyDjJdQLwV8WiGkXJp6kkxPNpgUoOWCDyuxUeuCUMPuJSWzVbl6w1a5T3QvrLY29JX6Q2ibRG817WMAd6Gso3LjjTng8UTd0M7TO2PmZjjke2grhi4Jg30/tRN1Gb2td0paxfqDdSS/SQxZPes0w8g9Ul9TVN4pzSWXQZUePELpC0zwk1ql3ibk8as2QeEOfN8zm5xVXz+0jDf/GKwy8IWsghQoUQYCrCYAWVSRdWqwjcq3KALNPAwoLGUy9Gyx3sywLr/jbi/0jAGJiszOQmnXLOi/JXwJfhS7yH9uBdUheqn1Y3mIlOdR08oovNQHLR6kq7oO3u90C46H8Qa5oTCk9dJWLafgYhO75B6rhlMimVr8rEG0Y9b05yqMEjUwEqEzfvJ32QdOiksPG0UBv5LAonGQ0TJ0IjqALz5VbH+Fg4HvvYXQv3uqqKVXHH68cZBJ3+gUQ7unEZ0WY91U5pw/ljH/i3jMipsAbC9mToEkBbOgNPacvfReWqnkOiLAe7j+FufT99UrgrHm1gObxurg3gzidWdMMjIT3JO4GMZB4Y1WY6r2a7pMYHA4eG8sO+LJKZYugD8KBHGhEZbVh0O0Co8gPQ7eYod5l1MkM9K3ptMFpRJZmo4GqIggeEY2Gv0NmI99OoBW7c2WxD0xpvEFPVx/ojafABa8l9YyE99N1wXaUDpHNva61jUZIwFAUc+m5QcCP74aN8wMK4l42r1WSoGrvDwI6sKruYg/r9sdmSb1dyFc0yukAfnjt9TXtOijFz+NWlhmuqnMQZNGjhxXh2/EU3iQP/vILHt1Y0CkJ7Jb6PSQpCTVxgtJyfAZjyITOlKvm89D+cnC8MRZxkmWO2nbHOOM5kiIdnAqugdSgWtyCl8dd1Z1T1e/W5nfaEv15F/tJltFuSSiJ93ezOcUS3SZRQURxrG9Ca1J9zV
 OMRaxTA8
 GMT4O2ql5uZ9hWsfZTWJVARPhRM8DQTCMWTgBg/g3ZO8cMq2h1LJXCzlmcSV5uwtwnFMZnj04G8tHvKCkmEYEqMOQrXPUEAS5PJq9Dza/TKHcKiMh90bmkm2gOubiU6heBIhN/1qC/z3TK3Hm8QDJ9su9hlDF7OCPDFlCOWCQnpaNSbf6DElsr4FzgbibPj6rceZfZwSH+xT78VrG5Ypq49RbicOxDwlzCK6cQutpQSiDgPhydIT3H7hqY298vlj3sSmwhSCE82GU8fx40IHMJ/JvJHJJ647CXZP/dT55aRtWLTOd14vp7JMwwu1n0DjnS82OjmFC7wFTa8Ir3yDs6pMvl6qA6TUU9U+Qol9FMntNXOvGA+HivFlWYTRP0neToBazLnY4YlP7WUrEw7IXT2rWCDtFBHfHvNGncvQpmiXLo5FD3l4OdZ7QFc1SFYajQ8rrBg/YfnyWt4yW6xfdBvJ5dH0/ztNwkCw/8r2weC2oZj4ZT5QGJoMIWcx6YRlDgHalh9VQD3ec7KEdMFDGuV6sLVZOkBI3drWyv+PRDFiUbTg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 6:15=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
> shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
> ancestor. Checking writeback alone would miss the host above, whose
> workload has writeback enabled but writes nothing to the device. With
> the shrinker on, most stored pages can end up written back to the slots
> allocated at swapout, so keep free-first there. Everything else keeps
> free-first too, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects, or
> writes back when a cgroup hits its memory.zswap.max limit, may merge
> less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
> v2 -> v3: https://lore.kernel.org/all/20261208214248.2212252-1-usama.arif=
@linux.dev/
> - Rename mem_cgroup_zswap_max_is_zero() to mem_cgroup_zswap_enabled()
>   and zswap_folio_skips_device() to folio_swap_to_device_likely(),
>   inverting both (Yosry)
> - Keep free-first while the zswap shrinker is enabled, since most stored
>   pages may then be written back to the device (Alexandre)
>
> v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@=
linux.dev/
> - Keep free-first for folios that will likely be written to the device:
>   cgroups with memory.zswap.max=3D0 and swapout while the zswap pool is
>   full, unless the cgroup has writeback disabled (Nhat)
> - Restore free-first for hibernation, which has no folio
> - Drop Nhat's Reviewed-by, since the patch changed significantly
> ---
>  include/linux/memcontrol.h |  5 +++++
>  include/linux/zswap.h      |  6 ++++++
>  mm/memcontrol.c            | 21 +++++++++++++++++++++
>  mm/swapfile.c              | 20 ++++++++++++++------
>  mm/zswap.c                 | 30 ++++++++++++++++++++++++++++++
>  5 files changed, 76 insertions(+), 6 deletions(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index c683b1a15ae5a2..72b049473e7d70 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)=
;
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
>  bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enab=
led(const struct mem_cgroup *m
>         /* if zswap is disabled, do not block pages going to the swapping=
 device */
>         return true;
>  }
> +static inline bool mem_cgroup_zswap_enabled(const struct mem_cgroup *mem=
cg)
> +{
> +       return true;
> +}
>  #endif
>
>
> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
> index 94746fb71bb65c..24a8c68946f64c 100644
> --- a/include/linux/zswap.h
> +++ b/include/linux/zswap.h
> @@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *mem=
cg);
>  void zswap_lruvec_state_init(struct lruvec *lruvec);
>  void zswap_folio_swapin(struct folio *folio);
>  bool zswap_is_enabled(void);
> +bool folio_swap_to_device_likely(const struct folio *folio);
>  bool zswap_never_enabled(void);
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>  #else
> @@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
>         return false;
>  }
>
> +static inline bool folio_swap_to_device_likely(const struct folio *folio=
)
> +{
> +       return true;
> +}
> +
>  static inline bool zswap_never_enabled(void)
>  {
>         return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b75a61ddeded58..63ed5ea7eb4c03 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6462,6 +6462,27 @@ bool mem_cgroup_zswap_writeback_enabled(const stru=
ct mem_cgroup *memcg)
>         return true;
>  }
>
> +/**
> + * mem_cgroup_zswap_enabled - check whether memory.zswap.max allows zswa=
p
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage. It also do=
esn't
> + * check whether zswap itself is enabled.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: false if memory.zswap.max is 0 for @memcg or one of its ances=
tors,
> + * true otherwise.
> + */
> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg =3D parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return false;
> +
> +       return true;
> +}
> +
>  static u64 zswap_current_read(struct cgroup_subsys_state *css,
>                               struct cftype *cft)
>  {
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..37a05fc58c7bfb 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1025,12 +1025,18 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
>   * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * of a swapout batch contiguous so that its writes can be merged. Folio=
s
> + * that zswap keeps off the device don't need that, so fill nonfull
> + * clusters first for them to keep the swap metadata compact.
>   */
> -static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> +static bool swap_prefer_free_cluster(struct swap_info_struct *si,
> +                                    struct folio *folio)
>  {
> -       return (si->flags & SWP_PAGE_DISCARD) ||
> -              !(si->flags & SWP_SYNCHRONOUS_IO);
> +       if (si->flags & SWP_PAGE_DISCARD)
> +               return true;
> +       if (si->flags & SWP_SYNCHRONOUS_IO)
> +               return false;
> +       return !folio || folio_swap_to_device_likely(folio);
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1180,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1210,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         }
>
>  new_cluster:
> -       if (swap_prefer_free_cluster(si)) {
> +       prefer_free =3D swap_prefer_free_cluster(si, folio);
> +       if (prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> @@ -1215,7 +1223,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>                         goto done;
>         }
>
> -       if (!swap_prefer_free_cluster(si)) {
> +       if (!prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 6a66b898ab4706..1159f364887506 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -129,6 +129,36 @@ bool zswap_is_enabled(void)
>         return zswap_enabled;
>  }
>
> +/**
> + * folio_swap_to_device_likely - check if a folio likely goes to the swa=
p device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still store or reject the folio for
> + * other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is disabled, or if writeback is enabled for the
> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enab=
led,
> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> + */
> +bool folio_swap_to_device_likely(const struct folio *folio)
> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return true;
> +
> +       rcu_read_lock();
> +       memcg =3D folio_memcg(folio);
> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> +              READ_ONCE(zswap_shrinker_enabled) ||

Both of these can be checked before holding the RCU lock, and we can
use guard(rcu)() to avoid the temp variable.

But why are we checking zswap_shrinker_enabled? The zswap shrinker
won't writeback folios in a memcg with writeback enabled, so why not
just mem_cgroup_zswap_writeback_enabled()?

If the idea is that writeback being enabled on its own is not enough
to make writeback likely, then we would want to check
zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
am not sure what's the intention here.

zswap_pool_reached_full is transient, unlike the rest of the items we
check here. It could be a sign that zswap is heavily used, and even if
it goes below the limit it may hit it again soon, but it's all very
hand wavy tbh.

I am generally not a big fan of this heuristic, but IIUC this is just
temporary until vswap lands, so it's probably fine, as long as we come
up with something reasonable and not too tailed for a specific
situation.

> +              !mem_cgroup_zswap_enabled(memcg)) &&
> +             mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}
> +
>  bool zswap_never_enabled(void)
>  {
>         return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_=
enabled);
> --
> 2.53.1-Meta
>

