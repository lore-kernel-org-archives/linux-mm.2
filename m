Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A92C9606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCt8eIHi
Received: by kanga.kvack.org (Postfix)
	id A831A6B05C7; Fri,  4 Dec 2026 17:09:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5A586B05C8; Fri,  4 Dec 2026 17:09:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9978C6B05C9; Fri,  4 Dec 2026 17:09:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 724566B05C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 161301A03AC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:41 +0000 (UTC)
X-FDA: 85507693362.12.204FF0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 74E5312000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:39 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WCt8eIHi;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422179;
	b=bpWmAVXPhcQ2GubEVYL24TBtsL5Wh2Ye7/3u2bXY33rTa3+DQ3a7RaXLeMVLOfLxd+WGfa
	e/7HrE8X6Q9brRI23fYShCATTF0Fl0+OnCMEtuhplUxLsxhw54Bpmgq2eB2xIjrc9x5CoP
	RbYlR3nahT/mMW8au0HFCjhwPzLpOew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422179;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2cf9GHt9iqA0kwCcs4ZJjIJCbkIIKrFiKX+EEO1N1mQ=;
	b=4MlqwHV128B1q19t4KpkuS6Abv/H7FwDAmhllJZ9LiMmmmhed2UXjDifr3lxVUUDV22qmO
	Ju3eKMCkpdnRmeMO3oW/nVfJrXg88QNL3ul+kvefeoKpm3KGeo2LGe5n0Ef7McigeMvOFJ
	rtUqQDSe4k9dupEQnr2/62cA+i5ddjw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WCt8eIHi;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E1AE622D6;
	Fri,  4 Dec 2026 22:09:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968691F00936;
	Fri,  4 Dec 2026 22:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422178;
	bh=2cf9GHt9iqA0kwCcs4ZJjIJCbkIIKrFiKX+EEO1N1mQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WCt8eIHivrqpLMaOBVlgE7FueH0lXL9kgCyToaoq1fn70zs67TxLCU7DsZSBm048i
	 ++h9AI36ZYbMOxRau0pAn9Y2enfeA8jlYv9Umi2mh3L4luo6ste3w+hjfAnKzDSfbJ
	 b4MRgWrpgFHs+zcSe26M6VEqNK4L8KqLRYJ+WF5QHPIS+n4OP9tHG0/zOIIpdUkssC
	 T3J4XsHD9fvCBLszsWscafaAG/0lowxeUam5oeJIw+ElG2DPMdEIgH3ip08i6gbLpY
	 BfBPEG40T2Av8YF0CVSovBOORXzBBqxz3jTF7HNu05GriQf17LHmFfIUzYP75mwXIV
	 7FK0Bc3GPMFsQ==
Message-ID: <sashiko-outbox-250736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 18/20] mm/zswap: store compressed entries only in the
 vtable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat Pham" <nphamcs@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Michal
 Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Arnd Bergmann" <arnd@arndb.de>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 =?utf-8?b?Qm9yaXNsYXYgUGV0a292IChBTUQp?= <bp@alien8.de>, "Jeff Layton" <jlayton@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
In-Reply-To: <20261203220010.1302207-19-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-19-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:37 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 74E5312000A
X-Rspamd-Server: rspam03
X-Stat-Signature: c3o8zkg79kisdt9rwhqjft89f34tx7fp
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796422179-761654
X-HE-Meta: U2FsdGVkX1+hQvXKEyTleYKXi/Iz1eicENGCVrc5tDNL1xVMaF+Z1Nd6CiojuoohHVrErCUfuc78F7xM8QJawatx9vllJJ7ObCTeW7EeNIXSOSG+GT6hchAvu8Q/v4T2Atl33jbJUoqHIjU8Z5jgx/qY/PyF1ZJU1PzKF1Z8SL63ZbItdjABfacmZY6s9OOvzj40ep2Uf3jcgewn4PEf4nVk3Eb2eM2U8QDMdSU3Bvt9e/rDF+XDA9i0WpzDNbp0h7NmtH3NjGU2ecvRkHFBAravKQ6Wwi+UZKal3ApwQlvdQkczJvTFlE1lW8cEzciOq54v2RAe9Fs//U70TafCcrbXMXHxfu1A2oLKNix9gzLQXuSalDNgq4HzFcx/fyHSsKSkyu5f4G6QLEbXvBLVjuBj9m9LG0sI4ii2LltWRaM+ZM+OYngLT4uz7uzXjgPIxNaZod/4qcWY0LhPGSbhJk2Nk9vMrOfqwJLZz/CjDjckcF7x5M6V6yjrcIxdr4X2OT79itQOm2hD+1+umWGI8qU+qVvSec1D6knVSXbbRK5I4o9+HGGLcTENbFHtKYN/uNB2OWMGkc2uI2K3VcMNaCds7xKhct58D75eoTG9YaOD1xNHvZGW9NNrN0ScjRDFSO36efshxqFKsTZjwZoNQmrOiG7zBlDER4sCUFjGjtzNPCatGhy32JLMCRJ8Gv9jge/O900bDuiRO9x/yagm8iLcUtZCZqThe4wseCO4lN1jqTO8/b6+Dm3BUczoHTpWvlt4G7XS0pNXdL5FtxxhkJuqzpayQ6dVA6JvlIfHx1gtjwunAzPiEqxmM94sUNfOTz1vatV8cZMy5xZMQxmnD5Ceb/DpFkRoFOYAG+g+Hmqayi2dRzntKCRv8xJjbMkDwW11tOnMXmolnsesjm2RP2Rl6C2ohbJ890p/LNIMur2zTGkdI4rq0An3ttYXS29lbYrYrQjuBU+LsPeagc6
 L+U76RL9
 h1Wecwg6IMokJPjJBsStiSICewQXytRgTxMsIPnXYoYom1FqsGWOm3djGqx+r1+eqBH64/8dWeP0h58Mzm+4Cirj5H2lhnu5Y6jf6O/b0V5OW4HqepbPUbpDFh8BuRsvJp8YXYK82obb5z/fSCtOPQwhRtlU80R3+tg7vwWg5mHXRTpDQHyjdB9h1hacFWqciMoWOj4kdOGuNJz8nMyZOzY7xySY7fzVfRo9IRdBvo31Ekhao7bM2vM1ez76KCOKlUCzS6noQ2IW6qAqediWzbCRUBM+j1E6igFy8iRZ5k07e7G1gBeBFBzXYJiVL6uZrCOFuYVk2DgwmEFR/tjhQvZrWmHySfFHrIJytZ3Ng+hTTfaynvQCR8ctyy9kCskZg+S7NmElO/WxT/B2g3v3Nqm5NxbZ6YdMypD9waWPZsEd36uSBWyjjyAXwAE7Ivf99Rru2PIVAc4zz79yntKp60meplBJ98p4eL9gBeBZCBrfMguBeu2567eBmZUOh+m+wLLWJHg+NykGO8iXbGxH35TCzr53D+I4wgYKgMQHIO5kQtS2Az+ETr3XTKKGhYUA+usHH0jNE79OAHW/AR6/rydTj9PP6ssVom7Ynhq/fHstRHura3i8MDuxyt+0cxMvvcVIg6OwAfVSmxl6jdF34E7zMfYi68rW1+9hJGDPj5bkMm1o4/g0kpPtGhDGtYx1s0IaMSS7LIfcB1crBObJDkZJD7i3r9w/VVc1TfHObyNIPXGYQ9EsQwup2RHjiFgNR4ZYRGg8dEH5eghgLyoNmXQ6dCZmVKyMevI11iZcIQ4uGEUi0LJBENvSA8Yprq0pmEF4v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/zswap: zswap_is_present() drops zswap_never_enabled() fast
  path
--

commit e9187c725f7b2b69c83eb8d861f7957d165a02ed
Author: Nhat Pham <nphamcs@gmail.com>

mm/zswap: store compressed entries only in the vtable

This commit removes the per-device zswap XArrays and switches zswap
lookups, stores, and writeback validation to use the vswap vtable helpers
directly.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index e527a34e52a80..c4fb6af8b3008 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1756,32 +1692,15 @@ bool zswap_store(struct folio *folio)
>   */
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr)
>  {
> -	pgoff_t offset =3D swp_offset(entry);
> -	struct xarray *tree;
> -	unsigned long index =3D offset;
>  	unsigned int i;
> =20
> -	/* Virtual entries have no native zswap tree. */
> -	if (is_vswap_entry(entry)) {
> -		for (i =3D 0; i < nr; i++)
> -			if (vswap_zswap_load(swp_entry(swp_type(entry), offset + i)))
> -				return true;
> -		return false;
> +	for (i =3D 0; i < nr; i++) {
> +		if (vswap_zswap_load(entry))
> +			return true;
> +		entry.val++;
>  	}
> -	tree =3D swap_zswap_tree(entry);
> -
> -	if (zswap_never_enabled() || xa_empty(tree))
> -		return false;
> =20
> -	/*
> -	 * A pinned range is at most SWAPFILE_CLUSTER slots and is aligned to
> -	 * its own size, so one tree covers all of it and a single lookup is
> -	 * enough. Scanning only part of the range would report a false
> -	 * "absent" and let the caller read a stale copy from the device.
> -	 */
> -	BUILD_BUG_ON(SWAPFILE_CLUSTER > ZSWAP_ADDRESS_SPACE_PAGES);
> -
> -	return xa_find(tree, &index, offset + nr - 1, XA_PRESENT);
> +	return false;
>  }

[Severity: Medium]
Should zswap_is_present() keep the zswap_never_enabled() early return
before the loop, like zswap_load() does?

Because vswap_si does not set SWP_SYNCHRONOUS_IO, every swap-in cache
miss in do_swap_page() calls swap_entry_synchronous() ->
zswap_is_present(entry, 1).

Without the static-branch check, kernels with CONFIG_ZSWAP=3Dy and zswap
disabled still walk si->cluster_info_pool and take ci->lock in
vswap_zswap_load() on every fault, right before
swap_entry_backend_has_flag() locks the same cluster again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D18

