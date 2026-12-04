Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A9F9606A33B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2gusO7K
Received: by kanga.kvack.org (Postfix)
	id CF47C6B05CA; Fri,  4 Dec 2026 17:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA4BF6B05CB; Fri,  4 Dec 2026 17:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B93AF6B05CC; Fri,  4 Dec 2026 17:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 63F436B05CA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:45 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EB0A580626
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:44 +0000 (UTC)
X-FDA: 85507693488.28.5BB52F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4E143140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j2gusO7K;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422183;
	b=n/nw2d5hvS4R5agExv86jVUxcPxH+CUDqbTZvdiLwpx3taKut1VLiDmfzOChys3rf36FN1
	1Qm5jAnPyI9BS6a+HcuGtcI8XqZKdk7xdFXlHg4FOS9g175N2ORdKdR2JSjoS2wzhePaDM
	xs7lxXnjYYWFchqDWD4yWc5Jl7PY4GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422183;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=viWqgsXHI1qRP9cm5KeyfoXH1gj7LwpdwcXYZDbpAn8=;
	b=mCbqMnGyOU1XNorTgQq448znSzcO3wnaTJWaGKHiYTF72RKVrrelmc8VJqHkRqGWt7nl7z
	KdG4WLv9/Cf4u82ayBQxhrDtKcXMSTBMX1IMhNU+SJk+9sGVcIaFZVcuSXLZtd8IIrmAdD
	S3cI/rEMA+aKYJjgZS8R6KQC/U9t55I=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j2gusO7K;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D543D60CFA;
	Fri,  4 Dec 2026 22:09:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2D31F0093B;
	Fri,  4 Dec 2026 22:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422182;
	bh=viWqgsXHI1qRP9cm5KeyfoXH1gj7LwpdwcXYZDbpAn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j2gusO7KcQrGQ8yd7AyMr2cCMeQqlaBwzkxuDgyO7Tonac1s/J/bLMOE0us3LwEd/
	 i9nz/TpOXKEN4b8zy8C2MWtasiTK/Xh9jYNJ8ouavVPUIVdxkmCjtP3yx1VKPjDWc6
	 rfn9z0WyFKGodsOJv/bW+6p4Qtx18yxQ2uii+rQCyz4YvtZUCIyLmSllKY/VMNCs9L
	 8pxD0gTnAKjNxf0wmBAnzSyBiV59L2G25OQwg8toT6PBGNklvOp+7mzarMF39qa4oq
	 H94W4V00ARJpKYpZpo1sJ+Tr5NLjFM5e/CXjaRpU2wLYVm9uvBx2xveSz6vSj/HUXd
	 ReXCGxTULpQ+A==
Message-ID: <sashiko-outbox-250738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 20/20] mm/swap: move virtual swap metadata into vswap
 clusters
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
In-Reply-To: <20261203220010.1302207-21-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-21-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:40 +0000
X-Stat-Signature: jx5usu14ppimfq8xwrw694cmbeio9chr
X-Rspam-User:
X-Rspamd-Queue-Id: 4E143140007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796422183-571876
X-HE-Meta: U2FsdGVkX1/8FZ50IAzr1992GInsa0ZHM44vrqWBm/IXDPnwXZvg0LnHreDu6kppVOh62h39qefxQRHYVrMqI1gacv31cGDOd/eWLeDwwtCkS7vLp1MBiQ/AkHetN9LxLsnpXjJCsOXPaDvY6LeceoR9yt12qCtzoGl9w8ya+I9J38a9YuuTSiiysXok3DhOpNZSVMhmoCiudSwb9V+NOG3LXDibkLMoAJKrZN4543mBFPmlm0g4jQhlNzGJlNFOziBAgMz8y/H8Yvg23hURhToE3o43cU7KKM4pwRsIfCvLZkIqOXeMv1ROzbYcENUfFoXKD5EhoTmRpdZiBm2T44Rj6Q5NO9ZBAVPH2DUyMppzAYhhoqw5j45oyVoDWYBittvBHeC+CNxv2eKXulBLeWLzL0qRry++i/SJN4sF1bhbZHy+a/0z7mFd/pd4TOUj84JWSSspzoNAXDJjHotVtpKloeySdNUiyuPNN37scStQb2qZz4Vr+k7NE5b2WrRZR4v/rqFjJPlWMVmeRIyqsRNdUs1LO0ZKSjGZs4h/qmKkAtkDSh7HzpHFOwTFh79BZQbJSSMYJ3r79Tma4PkffiaHfrMKv74v33tTsztM4Jg6uj5DLVYcMZ4wXUbFtey2QgZ+ogZ2Dw9O/W13G4jPjfnyOHS+rbCy/OO8KRDcfBkgsiXqcYVhR6G9D1FK/18/1BgDX1HAOiA454b0RFp3v78kageznjL/09TNX1lWviatSF8dH1e0admX8AOX3HgctVUtzARrNZpgiV64BYflbgwth9Eh6ff1bUeDPgc88RJ63xBRN4wi3wP/XRKKrwYCrAxQDxknfhxufFg2Cvfws9ikBbaZGiTRNnDrxIoTcnc/ylB2gG7F4tgca/gQNuzm4EGileRJRebSej9VTaWuFJMElbcZYFcOczkqnMKbao89X3jqN9k5GK/azssmdiTlPr+/R4JdIkeNCNK4sGf
 K4zkEc13
 Sw1idDk6Gio1qC4nwfLJMocVbdiRlaNu3nRztHdCao5E5guj0/axBv3Ws4Oe50VQ4e2iqpJfAZ7jbqn56zUD6vO5zBay2lYKgPHRGNxTQLMVXVVQLTqbt48EfAzU6U+x6fw/RA8RnHotveSBxHvGVYdgnA3SHTL+/z7DhqcA3qWZUCoYcAbgR+dRhNYsJ0NyCjmE39GPY1uGcVnTjWKHMOTBxpLr4UIKc7ckNM76nFbPQMAlmCxzHkFNB65lSBv1B7V5k1FpLSP/OlI9KXwWO5hxH1lXS9oajTn+PTbaR1Qihaf6r33KhvxxPMMYH1++ZUaykktAizOtr3Fy3bRLPB151uXEPt4Fv0UNElgbinrbdo/CZpjqqYJrB5hTL/YEI/oSif1NqO1DnwWthUw6P2FVlUjU8NFlKTZ/H6KJrAasX3/70iP5IngMf0V5tfHWzVdW73jndoUqa0MFRbO04NwEjMrXZc36k6YUKn3c0DKBkpdLGQXUwOVW3zHo5GaihL+3nrvJCOSIaNcgoPWxwX7/aLHAW1xeZVLr4Qw0p8+czA/THT8qhZYJESA+iK3+hpHIoygZUGAw+m5DsYH0+r88reZZmtO4EZpum/jJh9pc62Q1SIvn19kLGi8XfiL1l7b0ZmI3obsFj8dw8J7JFyiPsMeut8/HuABbkl+nhhKg5RLFWxW8+V6f93mZM8CfSvm4PhubY10jOwiH8nh1fVF3UxSG70eU2GCmShLrR3FEUZGZPKqjaQZT3qPKFAQl97VgSLEt7Uq5qVxXU6CMLWQHkdWslqQbVaYU1w34sTptjJXkvySetxl4WxQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/swap: swap_cluster_info_dynamic places hot pointers after
  rcu_head
- [Low] mm/swap: vestigial alloc_si and lock in
  swap_cluster_setup_bad_slot()
--

commit 7eb961b95873a58401088b4f4bf51cf685713031
Author: Nhat Pham <nphamcs@gmail.com>

mm/swap: move virtual swap metadata into vswap clusters

This commit moves the cgroup table, overflow count table, and zero bitmap
pointers from struct swap_cluster_info into struct swap_cluster_info_dynamic
so physical clusters do not carry virtual swap metadata.

> diff --git a/mm/swap.h b/mm/swap.h
> index 0d87de6eaddfc..1bf4821cdfefd 100644
> --- a/mm/swap.h
> +++ b/mm/swap.h

[ ... ]

> @@ -72,6 +65,13 @@ struct swap_cluster_info_dynamic {
>  	unsigned int index;		/* for cluster_index() */
>  	struct rcu_head rcu;
>  	atomic_long_t *virtual_table;	/* Backing pointers for vswap slots */
> +	unsigned int *extend_table;	/* For large swap count, protected by ci->l=
ock */
> +#ifdef CONFIG_MEMCG
> +	struct swap_memcg_table *memcg_table;	/* Swap table entries' cgroup rec=
ord */
> +#endif
> +#if !SWAP_TABLE_HAS_ZEROFLAG
> +	unsigned long *zero_bitmap;
> +#endif
>  };

[Severity: Medium]
Should rcu_head move to the end of struct swap_cluster_info_dynamic to avoid
pushing these pointers into a second cacheline?

On 64-bit SMP with CONFIG_MEMCG, placing extend_table, memcg_table, and
zero_bitmap after the 16-byte rcu_head puts them at offsets 64, 72, and 80.
Hot paths like __mem_cgroup_swap_record() and __swap_cache_add_check() now
always cross a 64-byte cacheline boundary between ci.lock and memcg_table.

Since rcu is only used on teardown in __free_cluster(), moving it to the end
keeps the struct at 80 bytes while packing the hot pointers into the first
64 bytes.

[ ... ]

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 3f6c56c51c2c0..a9ee5bd1f86b9 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -910,7 +918,11 @@ static int swap_cluster_setup_bad_slot(struct swap_i=
nfo_struct *si,
>  	need_table =3D !ci->count;
>  	/* Need to allocate swap table first for initial bad slot marking. */
>  	if (need_table) {
> -		ret =3D swap_cluster_alloc_table(alloc_si, ci, GFP_KERNEL, false);
> +		struct swap_cluster_info_dynamic *ci_dyn =3D NULL;
> +
> +		if (alloc_si)
> +			ci_dyn =3D container_of(ci, struct swap_cluster_info_dynamic, ci);
> +		ret =3D swap_cluster_alloc_table(alloc_si, ci, ci_dyn, GFP_KERNEL, fal=
se);
>  		if (ret)
>  			goto out;
>  	} else {

[Severity: Low]
Can alloc_si and the matching local_unlock(&percpu_swap_cluster.lock) be
dropped from swap_cluster_setup_bad_slot() now?

swap_cluster_alloc_table() only uses si to take outer allocator locks when
locked is false.  Since vswap_init() calls setup_swap_clusters_info() before
publishing vswap_si, bad-slot setup can pass NULL for si in both cases and
compute ci_dyn from swap_is_vswap(si).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D20

