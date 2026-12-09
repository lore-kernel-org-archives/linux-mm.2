Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 720C2606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO9QZKrI
Received: by kanga.kvack.org (Postfix)
	id 984286B05B3; Wed,  9 Dec 2026 14:26:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 959856B05B4; Wed,  9 Dec 2026 14:26:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84A906B05B5; Wed,  9 Dec 2026 14:26:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D95C6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CE9298051E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:53 +0000 (UTC)
X-FDA: 85525427106.20.8367939
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 266F74000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:52 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VO9QZKrI;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844412;
	b=HwBp+kEB6IbaHn2BmNBlemvqw2HTNqyru8HH8G/tZZrsmQyjLEme98TJfTSJEUtDiXz633
	WmwTGUlwXVR/FofJrMbIiqJrZnvO2rm93Ydh7UNSYZbFM8xzgZ34xaHreZW7Q7IOjx7xOO
	Tfr03uF5UiT2V6PA4wjiPUqjOVuEXW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844412;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0wUuwC7Ucg7zgUYf6C5EUJjE7hPWQZEIBcp+BSz9NGg=;
	b=uqmtKCbktUmYt5kLI2ILSxDGWJMQ3KxPsgTa9VQgoun4ASnKuYdvB9vipfeLVi3Ft9UDmg
	/c3DQXNe8jcCRs/KvbGO+HXo5/c0BSTPLKh+67NhUMaUfTA4x2pA5FvOoP6wpoyNfKt46j
	+32Z9tm4F90jnjfOYYdIjUUg0x7EtUI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VO9QZKrI;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98F6F6142F;
	Wed,  9 Dec 2026 19:26:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BFE1F0092B;
	Wed,  9 Dec 2026 19:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844411;
	bh=0wUuwC7Ucg7zgUYf6C5EUJjE7hPWQZEIBcp+BSz9NGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VO9QZKrIrZRJOfn0z7JLEGjzlYmMxFwXG/CKEE/HrkHYxjdElbunrLG0MJ9p6AcAT
	 MNdlSLFSG/6iNpGhCTf06cQjEHdvtidx1ri/UuGww4K0nGBKSEQPFPxEFpm4X0pg1q
	 GzFgW2kufY99dpUn/R8Hqcmg7UH4auAcfK4Cgrx9TswZSnQTu/oo3O12Nl4g+5I/or
	 46y8pfQjc6Dic1D//CC3uS5W3F4Dq9ohyag7yyY4VSz0RIQMPIgOzgqF9g7vkbc7/k
	 BXdqxib0V9lAU7qyI/iP9bdPWLJo5gkLX1xkBtK50bMxucEGvpsFvb6c3a9jAqYzmc
	 lF53fL6qX0jHg==
Message-ID: <sashiko-outbox-259461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/9] lib/xarray: track per-slot objcg owners
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Chris Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209-b4-objcg-map-v1-3-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-3-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:49 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 266F74000B
X-Rspam-User:
X-Stat-Signature: 5b8ico6a6imx8j33xrox13f8bba8cf1j
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796844412-161006
X-HE-Meta: U2FsdGVkX1+FLB2G07oCdawsz6OpmpH5fxPYk8ItQ1lha/UtXUV2XTc6uh0PX6Z8Kq3tyswCO2C8UIgIC7dWnLQFUU7f15uEVmNKP7oncKirPII6RXjFhguFSbSyzlsY6sIU7rNb71hyEjlbdlt9pUjZFkDIAznl8HTckEt5+uKK2ZIxtOjujIBHSeqvyKUdch1DEiyvRLnA2s6MJvOo3JV10SyxLx/hThCEEv2EdShk88ErRoWRebsGKS4QuQ/yZP+ZvO2Hyr9L+9f3JRyyefa9wenNrvtF4dX1tXLXzyYCqo7vbIF2jnWQJTe3wPQAYC746tr39xmwyBxqMbyvN7i+teImFoObN69qk7oPufsYmSkYXpmZSs/P9J0RL9AwBXyiHjqxJk3iu8uXGg2mZRw4kfV5SslkqupLSoTPPgbzaMOUurxw1HoFX0pthDE5w8kCETGgKpp/QSU6SlpuFRZfIjyz3QxquM57xhUJddWLd9+OCDUTTNMgmc2MyblaLdGQIGibVblAbDrzkZueFyg2whLPOze6bHnREcMQjDIB6xMbKdeUd6dENSAMSStLf53HgVO49S943LMlaZrKQxQBHXK5p4mj76W7jg4ui6buK1w4El2toertfd5Y6/HY4n7faDA0dmj5aQx8W5OdtWj65hQ4sfamfWFbvdD7nWsMKTI9srNaf5a460WN0JBwmVZIJEsxZw+xEsTOCotHiK16nkPL6wOVgPRqY/zJovIYyuWyfgvMgfGQk2lSANQ1aBBKLhMlsAPlyVHoKqKkZAWM+LM79O7dm18DeZI6dpO/ElnobcziSddOmwkc9ureaSKI/0JC+1vk1+0mybi0kE/H1WgieEnp95CS+4NvkUVJO4ocxz4mqhN1r4ur8m7lTy6ZCFRcHHCOri/JujEcmNC/ZbJ7IpBmWkSKY+mUJKX57z0GwQQbinS5rEaM0Ap6q1sTT5KO16nqCcBYm9X
 1Kdxqlv4
 rxGIPgaTj6qWapRNduHDlJc1DQITobf3xpDHZi6p92a6jyHjYAxlnUeEvPdnv9ZGJzser42YK3JIyaGQf7KYmKT4XskhugUyycDMZF6NF6GfV2TVOGbFU4qfvrKcuJTww8AfS6pecoqG8NqfkN8NjhaKPfCyKGDFXUc/oILKZocQk0YtUWX/95jIGz6e8LOtyOHBlW4TvPLzZ8YVWIRba+mFnSGTkZI+ONNjJV1xynGC8D43oy2zCfV34cq03H0YKlIcdC6l31wvdjbhlhAcnLfTY9tlIa1JXyqVQa/g7Ts8x/Jqy7dK1d+HXDZz2YFtj+axSR62yIDUd8w6m02TWaMzEgvPLbb780fcs+/fhpli9F6XvTdqNaAfB9pr3kMZhO83HA3ezrzGl8IO/aXKd69oBz7y3p2uKX9IL2GxLRQvLsnEwRYLBEY10SUOLQYrVC7T6YF2Q0TrfjaI2tlPlSgmvWlyBcBzNsSQzUp5vL48oJrzd5Iy563v5eMGYEojUN4kG+Ar+9n47T7blyNXPQmjvDJQ+e0Ij3G5vRAdT/95DJcMnM+9Kj/FUsEWB90ug1bxK9Wn1Ihl261S0p+Ye77V1m30HFnNXR8w2oaOQClIvu8WmIReesj3QpbC4421F6zRoNjXwG2SM2FvCjTNM/AxOzpASCsOUbGGwbDLb5kyCe9f32ixXipuA2xaOPM7nRLUWHG8/cSyKFZj9FH4uDSyEBatp3G78Kj+Z9LHwxBuxrcaqpb34iwACMQa9MA560ckmfrrS1fXGevw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] lib/xarray: tail placement of objcg_map adds cold cacheline
  load in xa_node
- [Medium] lib/xarray: per-slot objcg_map_clear() loop amplification in
  xas_store()
- [Medium] lib/xarray: xa_node growth without freeptr_offset pushes SLUB
  size to 592B
--

commit 5ef12598fe3a01fd9fc584d00cc491af822a580d
Author: Kairui Song <kasong@tencent.com>

lib/xarray: track per-slot objcg owners

This commit embeds struct objcg_map in struct xa_node and adds
xas_set_objcg(), xas_get_objcg(), and xa_node_clear_objcg() to track
per-slot memcg owners.  It also hooks objcg_map maintenance into
xas_store(), xas_split(), xas_try_split(), xas_shrink(), and
xa_node_free().

> diff --git a/include/linux/xarray.h b/include/linux/xarray.h
> index be850174e802e..96800c128afa6 100644
> --- a/include/linux/xarray.h
> +++ b/include/linux/xarray.h

[ ... ]

> @@ -1181,6 +1182,7 @@ struct xa_node {
>  		unsigned long	tags[XA_MAX_MARKS][XA_MARK_LONGS];
>  		unsigned long	marks[XA_MAX_MARKS][XA_MARK_LONGS];
>  	};
> +	struct objcg_map	objcg_map;	/* Slot owners */
>  };

[Severity: Medium]
Does placing objcg_map at the tail of struct xa_node add an avoidable
cold cacheline load?

On 64-bit kernels, the node header fields occupy offsets 0..39 while
objcg_map lands at offset 576.  xas_store(), xas_shrink(), and
xa_node_free() unconditionally read node->objcg_map.head even when the map
is empty and marks are untouched, pulling in a cold tail cacheline on
every non-node overwrite, shrink, and teardown across all XArrays under
CONFIG_MEMCG.

Moving objcg_map right after private_list/rcu_head and before slots[]
would keep all node metadata within the first 48 bytes.

[Severity: Medium]
Can growing struct xa_node to 584 bytes without setting freeptr_offset
regress radix_tree_node_cachep slab packing and page order?

radix_tree_init() creates radix_tree_node_cachep with
radix_tree_node_ctor and no freeptr_offset, so the slab allocator appends
an 8-byte out-of-line freelist pointer and grows the object size from 584
to 592 bytes.

This drops packing from 7 to 6 nodes per 4KB order-0 page (544 bytes
wasted vs 8) and bumps 32-63 CPU systems from order-2 (16KB) to order-3
(32KB, PAGE_ALLOC_COSTLY_ORDER) slabs since 28 * 592 exceeds 16KB.

Creating radix_tree_node_cachep with struct kmem_cache_args setting
.use_freeptr_offset =3D true and
.freeptr_offset =3D offsetof(struct xa_node, array) would keep the object
size at 584 bytes.

[ ... ]

> diff --git a/lib/xarray.c b/lib/xarray.c
> index 8c09f6c6cd8f7..58a1a4d32b895 100644
> --- a/lib/xarray.c
> +++ b/lib/xarray.c

[ ... ]

> @@ -835,6 +849,9 @@ void *xas_store(struct xa_state *xas, void *entry)
>  			xas_free_nodes(xas, xa_to_node(next));
>  		if (!node)
>  			break;
> +		/* Clear ownership of replaced entry and its siblings. */
> +		if (first && !xa_is_node(first))
> +			objcg_map_clear(&node->objcg_map, offset, 1, XA_CHUNK_SIZE);
>  		count +=3D !next - !entry;
>  		values +=3D !xa_is_value(first) - !value;

[Severity: Medium]
Should xas_store() batch objcg_map_clear() across each contiguous
sibling run instead of calling it with nr =3D 1 per slot?

When replacing or erasing a multi-index entry (up to 64 slots) in a node
using bitmap-chain or flat-array mode, this makes up to 64 out-of-line
calls under xa_lock: up to 512 chain-node walks in chain mode, or 64
separate obj_cgroup_put_many() calls in array mode.

Because all siblings of first share the same owner, batching each run
into a single objcg_map_clear() call at entry boundaries and loop exit
reduces this to one call per replaced entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D3

