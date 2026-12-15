Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BFEF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orWQT8H9
Received: by kanga.kvack.org (Postfix)
	id 707716B05B6; Mon, 14 Dec 2026 21:58:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B9456B05B7; Mon, 14 Dec 2026 21:58:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F5766B05B8; Mon, 14 Dec 2026 21:58:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 991B46B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:49 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CE9C81C22CD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:48 +0000 (UTC)
X-FDA: 85544709936.16.D3A3138
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 28889100012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:47 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=orWQT8H9;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303527;
	b=bKJ5I/AsvwUA9VuU0bmUxWr3UHOrqy+HbzdEAEddUngSnQjEnJpMn5LgukUUjG7lIAh1CG
	I38RjwfXYUa6NC9zJtnvqYiPI4yVtEzC0aJAGVMOLurOG66KkWqZPHq9/2/kRl5MDjWpQP
	JErcf1Fn3KQntZcB+BpXIeOU99+N064=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303527;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/WsX8+MnCoYwzyGaJFmFHlVLI5PCX+PFFvN6Q7LUKak=;
	b=ZBddmpr8GHn8XurGS3B7nWL8tdtyFdru6Sz5/qlOBW6C6uhe498Wx5F7pvSH69gP6JajV8
	nSgsEDN7E14xkp09Rf2Wtbb+zIM3NPlILGOj7QOrxX9VT2e4T5bZwPwM/V2VZrotUem4BL
	NewNuzzh1K5vxXqKpj9FJfRX9T+Pz3A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=orWQT8H9;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F2E145499;
	Tue, 15 Dec 2026 02:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C941F00936;
	Tue, 15 Dec 2026 02:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303526;
	bh=/WsX8+MnCoYwzyGaJFmFHlVLI5PCX+PFFvN6Q7LUKak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orWQT8H9TMBltthz8DrI6pxWxPQYm760Kgwu/OxN49SU1MwuGlIgO4OMrd2BpfePa
	 1fWkWyunSu+6JQ3zpFiMXTgP2BYOZ+WrW1A4wZsSWaj1bLu2WldWJt/NIHwptL/2Dh
	 0P6N8DpfnqWRE9/EnC3kNWZO+svBMQXwgmqbsVdzkcFiyujCNkMwRZoroj5tU2pAB1
	 Xqd7RsyUDYEOQWL6UNsmCMvN6AwxF+az2TGevwizJ/5oHgGQoeYkA8R9FIWWsrfhdk
	 muITiVejlDhbPU75KU1BL+S5ESCwoKBrhgykpBgwnIvWzU11i486/lHC5JMai6SlaK
	 Di+Y1Al4nGiOw==
Message-ID: <sashiko-outbox-269856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 06/21] selftests/mm: add basic reserved allocation
 and free HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-6-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-6-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:43 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 28889100012
X-Rspam-User:
X-Stat-Signature: 4fftdfrirspn6dza4zyoagbaqd1qzsy4
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303527-601981
X-HE-Meta: U2FsdGVkX1/sanVbjJX1Pm1c4hL4GjQpYryn3AiTDMZ8szS1FZunNC5EAu8b18NF1BYLyQdvRewtFthC98TXkonHsicXtQ46yIktKYdE4HZhscNxo4yPrqGhbo+2qmAJF8E9mNxXjCIzkkQClQ8LwSENXkDRg/hJsApJrmqrEeh1wvqb17vNU3dTVg0mgBJKEIlB3LGud0UWU4bx44zxGJPehtjwEWs4q4H/RYnnqKXZ7lG2Ph8MNjfPRt+L1e28PxcAztAwI4ZkQqqCrIWqHlwCfCoykmzQXqgAeZ85ybWMTiisUo5+Raa96vIIECtHCnT3wgQV3DwnAPz/80VlyoU0ViNI8+TaL6G55Qvp5cNbLHWOSW/7KRWetHp/ijXgiooBpn4glTO0D6+cJIpbVbMatZKOA7UZGet4DlX0uCijQLYeyvJPEthteCfE7XaoihXqY79Krtpi4ZJNV2eFmn5bZp82mdk6gb8nNimak4QfplpfgrF5xNg+HtMB9Jy3pEQ5U7hTpC6yjFgI9iWZEnIQC3/LpyjfuwaahlNlLhITJBu8llUvQTQO0Lxv18i+yEsElwqaX7jBZhPfddSW1/DcBp/uj3dSHdB7jE4vQ7yAqpi2d+XcyWT+LLo+c2/nXgWf5or1b/beUMS3Xoa6p4aZYJawmTA2tpqqFmoyRGIIJb6Fub+L4ltVumFGyUX6upvlYgsKqp1fOMznpw+qpOMavaiOx/fWGgpfY6UvpCl3pphz4i5Y2BewSQM8HqeX98nIvo+/X+LdhOK3Dpjx5+iNbOWmqSGJImc0r3dvbBmJQHrrZKgeYoVmZrJDGYeqiBKFYWphyks0OnNsU/2vdUJZvHQ09pIb0CTGFS+neL1kKd05CbSzU5yd5Gfs6mna1dGNDmxKQ4BF4d0PlprXm7Z3qm3U8d62ybqupL147GlebMSXUUt0rMphIwVpRWqE0QBaNTVeX2pYbuNBQT3
 ppFDaGcZ
 Kx/m0oM8AE+uxt8SSSnJRXpYcDgSQ8i3cBWmlkt9q97gaBwazqgUt/94XBLGx6Ry0/pJG6TTRUxmtWkHTLlUALVn1FuNVLawx2BzueysPAnHsP7wbokFiHXUGH7IkzJVHrmWWHYoJArIBrpckRPr4XpgMXJWQfeoJfAGghKD2/fIYI0l4UbsqDmTStHSpmKSuflRK3vTNhrCsNgECNZ4VJ//m05ky5oB8REHozx+IKRYgm3lcrxTqw/ozG9OQJosK/HBlgyrbVeb3P48yM0yfjNFGvDl+g0ghbfVU7yj4kTEjgsat2bRSeERLr6+ErhT1vNjBFfc4NEelbk6R6qLBhpq0rLPbXRvPF5H+JmZWMyhP1aw3xkZ93fi/J1F0x//IkoQucYqgH5rdvSiZzlTkAMHdu8J/VrQiD4AK2P0Uq2U9C9g3N89k15Uq2n8703CX0ztXnUjeCdHEe0QSiuDc1M+aNUIBW1LaSUtUAKE5BO65gy/7DgjShGkuNHMudRE3ValN8v3phq1gZD3KEJn5q3ZhA0Bxnm7+RR+LFdShDRLKjHOKbXSu36S4Asv7Eujd29JbuW7s0iS3L8cW5gzoIksvLDM6NgfSp2SLoi/BwObPRLz8c09znFKW1Q6XdikE0CqgBbAFqAilgFZhVar+2mebi37Bo81riEeREmGRokqQbUwZdXyQy9VodVkkW2vWCaY0ory1LPLGO9/TF+oeLU1hQXDQIqpOFUdbccAex8oLm2pKtqmsQEMCev7UHf8ssZHRXbUS4/L1wIlaOzVYUH/4fYUwSUOb+Km7yS+GXFbfZCaEgmZb3LXvU9xZQMCsG6DaRPKVxoPAsQxdiC/8cFSYfNGVc1sGtqv0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: kernel_free_pages() hole-punch branch breaks file
  layout model
--

commit 559f3421c7df13bd2682e9214d047536fd960d60
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add basic reserved allocation and free HugeTLB test

This commit extends the HugeTLB accounting reference model and kernel
helpers to track allocated folios alongside free availability buckets,
and adds a basic reserved allocation and free lifecycle test across the
subpool variants.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/too=
ls/testing/selftests/mm/hugetlb_accounting_kernel.c
> index 1367b6d2ee3cd..16b53c6150369 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c

[ ... ]

> @@ -253,5 +255,75 @@ int kernel_unreserve_pages(struct kernel_system_stat=
e *ksys, long nr_pages)

[ ... ]

> +int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages)
> +{
> +	struct kernel_resv_map *rm =3D ksys->rm;
> +	unsigned long hpage_size;
> +	size_t alloc_size;
> +	size_t new_size;
> +
> +	if (!ksys->h || !rm || rm->fd < 0 || nr_pages < 0 ||
> +	    nr_pages > rm->allocated_pages)
> +		return -EINVAL;
> +	if (nr_pages =3D=3D 0)
> +		return 0;
> +
> +	hpage_size =3D ksys->h->hpage_size;
> +	alloc_size =3D (size_t)rm->allocated_pages * hpage_size;
> +	new_size =3D alloc_size - (size_t)nr_pages * hpage_size;
> +	if (alloc_size =3D=3D rm->file_size) {
> +		if (ftruncate(rm->fd, (off_t)new_size) < 0)
> +			return -errno;
> +		if (rm->mapped_addr !=3D MAP_FAILED &&
> +		    rm->mapped_size > new_size) {
> +			if (munmap((char *)rm->mapped_addr + new_size,
> +				   rm->mapped_size - new_size) < 0)
> +				return -errno;
> +			rm->mapped_size =3D new_size;
> +			if (!new_size)
> +				rm->mapped_addr =3D MAP_FAILED;
> +		}
> +		rm->file_size =3D new_size;
> +	} else {
> +		if (fallocate(rm->fd,
> +			      FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE,
> +			      (off_t)new_size,
> +			      (off_t)((size_t)nr_pages * hpage_size)) < 0)
> +			return -errno;
> +	}
> +
> +	rm->allocated_pages -=3D nr_pages;
>  	return 0;
>  }

[Severity: Low]
Does the FALLOC_FL_PUNCH_HOLE branch in kernel_free_pages() break the
contiguous-prefix file layout assumed by the harness?

When kernel_free_pages() is called while unallocated reservations remain
(alloc_size < rm->file_size), punching a hole with FALLOC_FL_KEEP_SIZE
drops the folios and their resv_map entries in [new_size, alloc_size)
while leaving i_size, rm->file_size, and rm->mapped_size unchanged.

assert_kernel_matches_model() will then fail immediately because
st.st_size stays at rm->file_size while
(sys->rm->allocated + sys->rm->available) * hpage_size shrinks.

Subsequent kernel_allocate_reserved_pages() calls will also fault into
the unreserved hole at rm->allocated_pages * hpage_size instead of the
reserved tail, and kernel_reserve_pages() remapping from offset 0 will
re-reserve the punched hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D6

