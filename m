Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 992FA606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbVArFl6
Received: by kanga.kvack.org (Postfix)
	id A98E16B05B6; Fri, 11 Dec 2026 13:19:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A49856B05B7; Fri, 11 Dec 2026 13:19:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9866D6B05B8; Fri, 11 Dec 2026 13:19:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 71BEF6B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:19:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F040F140791
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:31 +0000 (UTC)
X-FDA: 85532514942.12.83CD4A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 23CFD180012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:29 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RbVArFl6;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797013170;
	b=p8fImhW1Pas/K3Tz1QhTv+CpTvAE69DFr7CsFmxy86VkXzbYFFZlUDjaXnTHrbv+DXLrnr
	JknOS3+cPQ4Srb+ibCt6Zktaf0J/1gGSBCnvZlr0EZ0o2dDY5qMRVAqmBBAYH3K9Ll0mc8
	HywAHFSoAnk/aY+hXaOUjW+Oy4M0nvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797013170;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qUNvXLthkeLeZPV/ydumgB7lEYyZhZ2abAp9gqdUsbY=;
	b=x9Rdx1VnAekIwXazne/XbDDxdpBOwhQgdCTJnArqW/gNkWw/88tEFzml6Q4TVA/en+H1+8
	YNoiGCaaZfJtxkKQLxPYm37jar6/qLNIMZpdxLDOuznR1Fevs9k4FxTLKKRNHT78jHW6E0
	NbxjSxq0mGXUsY1HOYF8Uy4ClCwTGnw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RbVArFl6;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 933F361FD8;
	Fri, 11 Dec 2026 18:19:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF521F01562;
	Fri, 11 Dec 2026 18:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013169;
	bh=qUNvXLthkeLeZPV/ydumgB7lEYyZhZ2abAp9gqdUsbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RbVArFl631YCr0YfYDmhF8jxMGMT7uEuXNXbkDcyTPC5fIBKorMj+3XYl/1s0S0t6
	 qZ/zJwM6ZsZsrx7UGsEv3HxtTwXwD722M8wp4vaZ9Lwb8xus8bFNl9FcmMigy+AnNN
	 rwVObw0qmPUJZduNai+2L1rjS49/QubSABfDb0Jm/t7p1W9jZaYwViWDUVFSugcu6Q
	 aX77yjeejunBIrTCAs4kD2qefMMPAcrGdsjJk+z+lDtTBna5hIT1GdzO6kgnGBAbW+
	 i340+ZRF9hL//a2nl7A7OPy1fm2wlQ3PxHhm88jjiDfa3QO7f83QBaAzpraLvLYVt8
	 Q8RHv2sfqzm1w==
Message-ID: <sashiko-outbox-264268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units
 in an xarray
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konstantin Khorenko" <khorenko@virtuozzo.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Dave
 Chinner" <david@fromorbit.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Harry Yoo" <harry@kernel.org>
Cc: linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:19:28 +0000
X-Stat-Signature: 936qnb5cuhc47bm3khkf8cx7ajf95ycb
X-Rspam-User:
X-Rspamd-Queue-Id: 23CFD180012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797013169-634349
X-HE-Meta: U2FsdGVkX1/JTGgfwyifUerEDhDtBDf/OtoYPRVcSaY8VKof7kefZaViMIez+HYXBoAlonSdjU0CSVQUGHAOWZKlWgy/A8Zxkn+xrRQ2bJlzR55VtH/IqhSzlU4KJQYJ076JRr6PZSEz6DFsXvZtubceBWOJdZ2P4G1UBRUzqbu+9LlPeOcIZKd3Wi5yW/lEXUPZWBM9ucX5UhpMd+nrWrV7QgOPC7+4S+IbrpJElofNCvKhozMrxLlQG5fN5K6BviNHvYRwD6unEsFdtyzKc/A8AhNIowJeL62aeV+sV0lfx4M1/5nqP8Wn3PGKlN5G8lNNZgInKVgXWCNhAwrJy3MrxTF+QpL1z8rUq7WpbAxcBMn73dZ9yv960OrsDtYHUuFDZktjtPUfZXJ067QE7hclhPMHHueS5R2DANALxW7rbVz2233bHdnoAEtOdUZAa6FBlwJzg606pnLut1c85d5FtrIsSYVFHE5rrl+GZoDhuTejn9nTP/T/JSlg6tsPD6nllx8SaEKfDVoo6MP4weWhyHTRByF0iVMoJuhfNTFf+HD9KT6Ti2JHOkvem1gagWA87JID2hdGwe2t6TCAf0RsXtRsd2fKu3QpuzNSNqowugMKQfI7RCg60GoIMA6pthV4YEJXuOJBpGhKIDenkPKAZBDDBlSSUDVr3yjEPDYSlS3M/wtFXkWPTQIIrBzTjbtCak3J6h8GTXVYwt7atHc91eidRs299caflgQXlkh39QFefRmANKthBBGppY3KzDi7n844KunsTFC63/UMkiD/KpZXS7YErgHZju2JXcitmXcYDxnF7DWx43R+rG5y+3267gfiprxT66EUcW8PiKMPmSaj3OcsJ7ghI52q5xbTAtcYEElcHMbdZyJOA+PHbW7+Wsm0IOEcd4RUBKJAIQkdaMOuoIKi/ZwgAvou/MBalCScvLfdm9M0TyWHK51S2TwFex28Xkk8x/gK9c/
 29oE68y2
 ArXEtzM4xXgjow/qMR9crPC2vuv16go9vZXGmYwe4uBEQSjLNdGF6RAdX9mFCdmE2qOAvjoHbOGBkWZJUrwHg+e1EFHNyM4Rx3UnQkz4WCa3RPywLicdb5i0BgY8lASyGgBB21LUslwXpWZog9qisQLteQHt3xoigPp2Aj0IyKIdWg54pYdEgd6Oa9moGj4VV6ID/HnjTkyAiKIkZSl5vdQK4CR2cot46UuXuiOd6wcLJnrZEPxFyM7qJtq5h5JSYWJ9sCMYk8VX85jreV95KziqNx5PtiUpEicKL+nJzsm7LdWYDwp/9rIKkRamTBn0pAFb9WNVvn37/8tkwuUR5kCaFVuTbzVIm2jg2EGzYrppP/wWYieeUCJqMIIVt1FyTWOMw4Lj2rhC/FLhho/WO0CPumNdArb4EbEyDVmUMexaNO46djmQoKKWb71Kr9m+l8WOZhEd/pQB28Wap9Di1ulrWwY/57V5LMflQTwFiBAd7HM5+baYUlxfLvgA1c77VWoMGRK1e9WRUHG1Es63qjN8LnxB/CMpgJ4eMz5oRnHNOTmgrlCEYx0FhdRMC9IGB+EgxfOf4Pa2ohnZ5DEUDIM/40Ymr/hOHP+BPixc4meADOr8n7cE1pIrvn4hMcAbG4A3soKda6uTulI0slcd3ub1ZUzRv4wTWDz/6Egf3Rg7a1SyReC0VCdj2L39srGFT7652eLNYvxl4ia1HTDaXnH3JNwSkupf2+duHcsY4/Uud0/wsZ+3sHMI3WDUEedZRbkn8yta9+TD98ssge9RQmVZ6KofiuKviRR4NL3hijXEVs/z/5gVqHPyH8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: shrinker_units before objcg spills memcg_pn_read_mostly on
  PREEMPT_RT
--

commit aaa1bfb2ce070ffc610a85315402da799d0535d2
Author: Konstantin Khorenko <khorenko@virtuozzo.com>

mm/shrinker: keep the per-memcg shrinker units in an xarray

This commit replaces the per-memcg, per-node shrinker_info pointer array
with an embedded struct xarray in struct mem_cgroup_per_node, while still
allocating shrinker units up front.

> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index c0833d853da1d..1835c5ef63f31 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h

[ ... ]

> @@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
>   * per-node information in memory controller.
>   */
>  struct mem_cgroup_per_node {
> -	/* Set when the memcg is created, then only read. */
> +	/* Set when the memcg is created, then mostly read. */
>  	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
>  	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
>  						/* use container_of	   */
> =20
>  	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
>  	struct lruvec_stats			*lruvec_stats;
> -	struct shrinker_info __rcu	*shrinker_info;
> +	struct xarray			shrinker_units;
>  	struct obj_cgroup __rcu		*objcg;
> =20
>  	__cacheline_group_end_aligned(memcg_pn_read_mostly);

[Severity: Low]
Does placing shrinker_units before objcg spill memcg_pn_read_mostly onto
a second cacheline on 64-bit CONFIG_PREEMPT_RT?

Under CONFIG_PREEMPT_RT, spinlock_t embeds the 32-byte struct rt_mutex_base,
growing struct xarray to 48 bytes.  After the three 8-byte pointers,
shrinker_units starts at offset 24 and pushes objcg to offset 72, doubling
memcg_pn_read_mostly from 64 to 128 bytes per memcg per node.

Every folio charge reads pn->objcg via charge_memcg() ->
__get_obj_cgroup_from_memcg() alongside __mod_memcg_lruvec_state() reading
pn->lruvec_stats_percpu, so this adds an extra cacheline touch on the hot
charge path.

Placing objcg before shrinker_units keeps all four hot pointers on the first
cacheline, or moving shrinker_units into memcg_pn_cold keeps
memcg_pn_read_mostly to a single 64-byte cacheline on CONFIG_PREEMPT_RT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-prep-vs=
tor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virt=
uozzo.com?part=3D1

