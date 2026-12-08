Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88C6D606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAekq1KK
Received: by kanga.kvack.org (Postfix)
	id 909496B05B5; Tue,  8 Dec 2026 03:54:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BA3D6B05B7; Tue,  8 Dec 2026 03:54:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 781A66B05B8; Tue,  8 Dec 2026 03:54:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4C15C6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:54:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F2044C08E4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:54:52 +0000 (UTC)
X-FDA: 85520205624.04.75626DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2FD5F8000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:54:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LAekq1KK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720091;
	b=IcGN0dNFCdKR8IfYyedBaDugU7I/6Et/j/wjCWei2tv1Dbc8wZ1aAUkiJNUb1R7tHZl/I7
	RACdy0TYoc7biD5gLo/ERT+I/YSegTiEIuWaXU167itdFt8rxuZ1k0bDtyJIZrjw7zKBz7
	ds4JmZDO3co1rJdvFt4oNzXniVr/F0c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720091;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3tpQGOtxfE9bQry34nn+6MmZKrljrBBYIwHhPF2Dl8I=;
	b=RbteEJ/QY7q2PUCFD7JRvAVuUgxJWje/U3rKSfzkPTwmL2+28qnzQqNxBrRAmMzTNH2A1n
	OZOffmuHV6ThkKFd+3PDecmGB9eL4Oid1+n1LLdI63Uh3JhMQxFshof9NQG5BYZ4Hn0mht
	jjWwSjwnJle+htOfDh+JmYOGfiOCSdg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LAekq1KK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 21BE943A07;
	Tue,  8 Dec 2026 08:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD701F0092B;
	Tue,  8 Dec 2026 08:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720090;
	bh=3tpQGOtxfE9bQry34nn+6MmZKrljrBBYIwHhPF2Dl8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LAekq1KKa/p69Md1XpS0Hui3/MU7Eyirg+i4a4/di3cufsgcD1wnjlvLA4IX5e8f6
	 VVvF7GbcnPlP2JJmNgsu+UyEHxN9ttaqwCwW47+CfHy0m9KXl4ENSMcQtxljK/kyDl
	 LLeFkiRHNAxX/uKT8cqLc35gu8SYN+LMBcgxN6KidRbMbTkmhDXiaSrodiq5O4oXpN
	 s+i2qoMftaKfHTAIkdtpj/UwbSLYHtexeu9QTCX6Fa3MiPSaeCeC00TVAD6wuuzFSl
	 kB+zXnBIYH15qzJHhzIOtXduGo/OKge1ghK5+v+u1Ja+u3srsG0bwTU80a4krnNpy7
	 TBFDJpnK79fww==
Message-ID: <sashiko-outbox-256026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Ying
 Huang" <ying.huang@linux.alibaba.com>
Cc: "Dave Hansen" <dave.hansen@linux.intel.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Rakie Kim" <rakie.kim@sk.com>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 08:54:48 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2FD5F8000C
X-Stat-Signature: cwbpo4u8s1wfbneomruj1we7ne4rzo4b
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796720091-242895
X-HE-Meta: U2FsdGVkX19LSDU43N4vAoIu+rMzNNjZta6o55OZwx63BnVjl3X9QHhtCiIpOsrvOiQEwOuBzfy9ylTxjUS2KcRibBywXUJWSbpVFRwVJDzpAoeUnyl5uEdiPQNGvlikashY/Vz+xMPMmz9DYMFQXjpHvCrniy82mZ0QrKUo5Wg11KfK+V4ClxMwwFniwPHmhsoni2h2ow78eaLe83x/r0aGEA9QXlsVAhgY3kykGvlXYiSPhqo5YarotU3f3DJp8Y0oZqS3TGpRlqQV6Iad/bgXEh/25v/4Ujnk/bX5eo8wkJmEWkQVaf0iqegxJ5FRgQtBEoiK8CqOCSK667d/seu1kkypdaZYDraqJwJrY0DxntuuMTvm29fJOHHSA+GIdheDowFk4dAcefHI3Wzm4scTB/S+X8Rjm4O0jvjMPxRJKL//on6w5ZJOeHJmKDJMvpm5f+kAT1YdFgPzMRy0b3kyurAEkLrRlYMouJ+3nJG0+Le0kpPbKBjSUgMnqV803QdHWtuYptQODutOYmGYUDmIWpS3O5G43Vr1rh3ch3L1h/KP2Ti2FliaobFKxnrPo74gd2MspTNtK9S4/8H9FLTIgxH9Xd2Dko+Scz9cT/1mnzwIKFyfMAakps/BW9G1tyal7/kuUsWPWYUwNtQGZKKqavc2yhJfpbodcD2ZNdxHAt3nZ0v9NsogNTxvBioPTDTo88JtYNH8bGUR9fcqivHe/i9d8xM+ULnY8bobH+DA525pLt/vbfg1glS5wzIwWoaA0lrhL1Wi4bEvdQmZ2Czd0gxAY7A2NAUa0FbqCdfG+JP+cm49G/uQHnRJnGlVP24Ua1lwrFh3pYvwIWqc7nrbTqSoVv5xPEUoTLzIeuX5z2jba6K+AZjS9QlqOHu0SvVvCFU4hOs5o4dfjHgQYiOWyCpajgiCAfIt2HhtrVyFTOBuBmLbKrJZYx6WzAPIvjnH3IWFT8kBghtwC8e
 zM4auGP2
 AyxZ7zFmvvvwhQmFX9IAxYPCOCVS3UGrDDGT0P2uRZm88TG9+cwcpIO5RmqR05odikiqn7kYjwz36hUd2OBHGzJVJXieLc99WI+D1i4pbEJTvONHGHvdm9qyWX72Qq8izLf421oKVoRr8LwS0p+bBu/Yygp4/k9g7uHW/QYWsc7oKDwXHg+jriflVWfqpFhg+3sy67jvLkMYrhWd73IaazWQnJ8oyxfr9gNndjKzpTdtxOz13yrGzZZ4imrXa46gmEp/fEY1HNVSsXucZowo8cxY5Df14x5cvV/2wqixjwNmzgh6ltQy/jnXASFzMAFFE/Fqz6sbxSs0bbh73PthgcOYvMqqAv7OnfTCWddCqYuiEglhsHNmy9zPhJhvnCVzERvR7f5owoGL5HRvobMCjliMtMAO3Qliz3fnZlZCaSIodYxzufEFXdqHP7fPy04kV2uwtEMOMDw0fBNfFr6UsFv+6lImNEnL3B8hfT6lNiK8YcjRYIUFNRUrFwH4CNr8uENOD4PMsR3jnWsuJcmye1AquODbqSisfIyo3ofQL3pO4kxYQmhCZH5HDb6sxLdhStux865i+8wa9e2Ah4YoVbb56dL8VdaaB0kAhlVUXUUVGwCmlQTqPAzfvRN5KqcLswjxStjKuer6rMCtJmDVMEJv7oyxVvm0UmWEw6YUi8o+R6kg0FWjE0/ufr28iHeq3IvMse1c/Dp0PjYVHBx2n8b4e86U08qu5G7qLkWgKLxtQiz40sZnjwyi73oyLboR35ErIgF9GjRr2JZKb4FgA70NAqSWjD0ddUzhuVG/BkhU/5lL35aX8OYKYz5jXpayrxFWRysvcYZOlKsw7TNVreY4iOlZ03pR9Z3ce
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: prefer_swap_to_demotion() causes cross-tier aging
  inversion
- [Low] mm: lockless watermark subtraction can underflow in
  prefer_swap_to_demotion()
- [Low] mm: mailing-list v2 changelog left in commit message body
--

commit 5a5bf1871f1906de86e39e9cfa0af512bc8acb44
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/vmscan: don't demote in memcg limit reclaim while the node has room

This commit skips demotion during non-proactive memcg limit reclaim when
the memcg can swap and the top-tier node has a zone above WMARK_PROMO
plus one watermark step.

> v2 --> v1:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Use a new iterator to check the limit against WMARK_PROMO + step,
>   rather than using pgdat_free_space_enough directly. Thank you
>   Ying for the suggestion!
> - Factored out the check into "prefer_swap_to_demotion()" to make it
>   easier to read.

[Severity: Low]
This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
the commit message body rather than below the "---" separator, so git am
will keep it (and the reference to the non-existent
pgdat_free_space_enough) in the permanent commit history.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..9644f89d6ea44 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_contro=
l *sc,
> +				    struct mem_cgroup *memcg)
> +{
> +	struct zone *zone;
> +	int z;
> +
> +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> +		return false;
> +	if (mem_cgroup_get_nr_swap_pages(memcg) <=3D 0)
> +		return false;
> +
> +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> +		unsigned long promo =3D promo_wmark_pages(zone);
> +		unsigned long mark =3D promo + (promo - high_wmark_pages(zone));
> +
> +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> +			return true;
> +	}

[Severity: Low]
Can the lockless watermark subtraction underflow here?

promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
zone->watermark_boost without zone->lock or READ_ONCE(), while
__setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:

CPU0                                CPU1
prefer_swap_to_demotion()           __setup_per_zone_wmarks()
  promo =3D promo_wmark_pages(zone)
                                      zone->_watermark[WMARK_HIGH] =3D ...
                                      zone->_watermark[WMARK_PROMO] =3D ...
  high =3D high_wmark_pages(zone)
  mark =3D promo + (promo - high)       <-- unsigned underflow
  zone_watermark_ok(..., mark, ...)   <-- negative min, returns true

If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
__zone_watermark_ok() assigns mark to a signed long min, so the check
passes even with zero free pages and forces swap on an exhausted zone.

Separately, if balance_pgdat() decrements zone->watermark_boost between
the two helper calls, the boost is double-counted in mark.  Reading
_watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
with READ_ONCE() and clamping the step at zero avoids both races.

[ ... ]

> @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *=
sc,
>  	if (nodes_empty(allowed_mask))
>  		return false;
> =20
> +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> +		return false;

[Severity: Medium]
Can disabling demotion here reintroduce cross-tier LRU aging inversion
when the memcg already holds colder pages on lower-tier nodes?

prefer_swap_to_demotion() checks only the top-tier node's free watermarks
and the memcg's swap availability, without checking whether the memcg has
reclaimable pages on lower-tier nodes in allowed_mask.

When proactive reclaim or earlier kswapd pressure has already demoted
cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
try_to_free_mem_cgroup_pages() still scans the local top-tier node first
and directly swaps out or evicts warmer top-tier folios.

Once top-tier reclaim reaches sc->nr_reclaimed >=3D sc->nr_to_reclaim,
shrink_node_memcgs() (and try_to_shrink_lruvec() under MGLRU) exits the
lower-tier walk early, leaving colder pages on the lower tier while
warmer pages are swapped out or evicted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085435.4189=
472-1-joshua.hahnjy@gmail.com?part=3D1

