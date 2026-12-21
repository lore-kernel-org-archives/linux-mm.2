Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8229606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmSUyE3I
Received: by kanga.kvack.org (Postfix)
	id 093306B05B0; Mon, 21 Dec 2026 01:03:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06AF66B05B1; Mon, 21 Dec 2026 01:03:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE91F6B05B2; Mon, 21 Dec 2026 01:03:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CA80E6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:03:42 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4B0F6A1336
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:42 +0000 (UTC)
X-FDA: 85566948684.11.FF97A09
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9B837140010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:40 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YmSUyE3I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797833020;
	b=uhVeltyks05hpeDn46XM4BzyeOFW5gWIOibKAYMuviVyb5aN79HyGh72XJSCZp2qSOJyLw
	xwnvj8wCRP65ou6/xkuiphQqZ297JXFQUmCqZDvVhomipSOSwWwLR/Mwa+GUe4ncGdz4kD
	hz51iHzMCb/HugDYY/ym/yMroCXwYWM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797833020;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fi/HgHdbq3zNnBEtZYBxTruG+H7gKyFQXOEWGKxSGEU=;
	b=BQ632++R5Ib4jMwbEC2zFv9z+TvKJAVizX9lI7ns9w+TG3A/LDdju/p5GDtvntEK6720VR
	dxiBp8eNYpRkNqF6SPq8th9O0inZWD8N3GfOJzKNvv/uB1WJY89uwdWnjKvXQk2gw0VPm6
	vQ6JaOCHwgXK9S02/8x5xwvQqEwYGig=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YmSUyE3I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A50D6022C;
	Mon, 21 Dec 2026 06:03:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D121F000D9;
	Mon, 21 Dec 2026 06:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833019;
	bh=fi/HgHdbq3zNnBEtZYBxTruG+H7gKyFQXOEWGKxSGEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YmSUyE3IUWroYidVx/aV+6qdVVi8Elcs7q45OFx3cxTWjiG1/ZyGyIs4nvWe7g7gD
	 84gG9yCtmEEW+vsqv9VVwOSbJeGK6phTwMr986xVkGbciNpKYMC/jptbXqWYoa4w6v
	 B+yiMQg7M905+WNjuL83PTpSkxnCcjRH4c4pEIKpzjJ75Epzq6GrOyd6/Hw62tgWoG
	 H+K6cKw1PZBEsGwpz4rrhpnGEPomx1ld1kU3GpBPKKSPygH/Mf0MRgYz6/PC7v9rR+
	 7iNSRZCAwL8lHScRUOyVJMNBqsUc74+bhfopMFlQAftuL/fromnH9lA159PUzC/Fqj
	 wpPYVzDICGeTw==
Message-ID: <sashiko-outbox-280997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/6] mm/mglru: simplify folio updates in
 walk_pte_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, linux-mm@kvack.org
Cc: kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, hanchuanhua802@gmail.com
In-Reply-To: <20261220060245.11903-2-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-2-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:03:38 +0000
X-Stat-Signature: 5yunk59qakghdhbu7syi9c3y48g4337i
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9B837140010
X-HE-Tag: 1797833020-888133
X-HE-Meta: U2FsdGVkX185bhxUCB0jFwTC/PUoIdycmYWi/MiRzsgTfpJQ1l2pfRq6x24egFS2cMh0gFwUP2RJMykrqO6+5ilHKrlt+Cp+DOdY80zr6SWIfUW8IYb9Kn0TZsNOSuEm3Dwsy1hRXMDhEhO1N68V0+iYzaB4flN/VpgZvnDz/daZDD0UjHdizeszPQaGZyZjql6mmUCttdVGTaekmJSKXb6P4xQEjVhwEN/76ex0TCbgERUDsBcCYWQ88qmP4SNyy89K9Q06gblpo+uFAjfo7WTFynqxLSsscxPoj/g2Fmg0jsBJpnm5a3PZA9X1viqPZuyg3YryqPe23PRwrADKfhUw6mcNYJOcKX929QXJZvWDjd/WBQ459QOpox/fe7Wb5j2/brbMBJgSMGbI5JkOkbcKRoVQ2eENcxF0j/VtuAPSBwkHhGFK5OaJTcT7cI8Gc9fbYKcNUmJerzcJuxUjMIcdyMLe/o5sHeyExREr3/ZWgAD9U+lpH8dx3T9ab3+seAv+spHYZ06PsKT071y5XyKXdTk5DqEl497fVkPEl9bEGDWsR1FQkaOfNr9by5iqSmgF3U2IGwGGvcuk2B15QL99Dft+YYZh74SJaD0+OGefcY4vwxgqmvvsLWR+yC+oOyv/Jk2ix/XMD9vGHIzkuTJgRuNIz/fn2bve+cEpaK3PgbokfxjeboL/5NIrOMR0yxis9wTixh676HooISrjTdbklBrqO2AxxpwjEO/vKVg7+CbiVhg+5T+ZTr7iRbU5LsnrFUI7pS/3n5hOrodVe0QcTXsk9vhyjv5nmYfQfILU02VIjLr7px2rzsk7+vpcTfLzDZWsANxHQV6sPawqfN3NhrlB09ywh3wQa8ygUczAeEekTZThvYXdPopouJJJbXzr7ccw2OK60oXup7Ff7zECExvBFgBTggD6QaLPO5oif9Rge1B2id8QpnpXBTjBLESWlX/eKnnpNbi6W6J
 TIt70VAO
 CGfca6u704RMeT/cusjx+HjOaipvUxlzdax75+Sx34yZiXcJP9VnxB+DlLensVRkCYpcws7zDsKF9CgroI3hZB+f/QzAxckaLRX9uSgOKDUHkoWpBs5I55jqiJeUK5qj+PgRgprkWwna1LwUdsRJQMNrLExt7YZF9jiB2XtFYgwyfwHdJe0ezw7vgKAmrBMsW6j6IqyK+Y7tIfdYNcuKzbK4BKL+4w9eD39hG+efajAWiPoXnNNkKUFeaBt73ibo34g9ESp+44Df1c5qezVIUbF9rCXfRBD/dChbMyy6zp+AHCC6dyRJljK/JrOnIz4qGRd6pgasDNmA+D9O0tuE+IlrO05wTmFSfxQ5HSilCjPfAjna25o9i6GJ/PQ3OAQiZu0+UxMBEu5FeqxjQKDqvcTf9OjsHwn9mqMZJdJ+o94+mxwmhFmHG8NpsY0tw3AgW/ZBf8pucPURJEm7DNlml7yFVIFjtc5M31s/sQorNKDa7n6zdT3cxFywJ9wTIOZ83TDmaa4mZoVv4+0jCTH04AYbR8IheI60lU7EXNZzeKrr8pFCZWf6KQKGzDNkSJ2x/1ZX4hhWHbyZkKhcTfjw0KVmqgG+xT+An76dF67YhkVDPkSpDp/8zx7GCNdSEG2p4cd8svJ9eZPlXskKvTXY74cl2KSjklKbzQnLk06ZHEzfRlKs+oB5bRQXL7cluvmXIAIKQij8FVTJtFipHYpi9KRz1Mpk1GkmE2qX3R0mVTLZ9tuee9yL2aHNWjeDDgSmAiOIiE2+fa0UcQ917/EsAvpdTpAYVNe7y23k9Ffy6Sa/OYXlSTKN/pAvemn+3lv4VS5ycdHnX6b0xaNyGW2XlkIiIIdziKW8tDQiy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: premature promotion and activation of large folios in
  walk_pte_range()
--

commit b380a82cfaab23b9b098352e53b6b5d9d04193aa
Author: Barry Song (Xiaomi) <baohua@kernel.org>

mm/mglru: simplify folio updates in walk_pte_range()

This commit removes the last and dirty tracking variables in
walk_pte_range() and calls walk_update_folio() directly on each young
PTE batch.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f35..6ca4ce3d79805 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -3908,23 +3906,12 @@ static bool walk_pte_range(pmd_t *pmd, unsigned l=
ong start, unsigned long end,
>  		if (!test_and_clear_young_ptes_notify(args->vma, addr, cur_pte, nr))
>  			continue;
> =20
> -		if (last !=3D folio) {
> -			walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
> -
> -			last =3D folio;
> -			dirty =3D false;
> -		}
> -
> -		if (pte_dirty(ptent))
> -			dirty =3D true;
> +		walk_update_folio(walk, args->vma, walk->lruvec, folio, pte_dirty(pten=
t));
> =20
>  		young +=3D nr;
>  		walk->mm_stats[MM_LEAF_YOUNG] +=3D nr;
>  	}
> =20
> -	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
> -	last =3D NULL;

[Severity: Medium]
Can this prematurely promote and activate large folios during a single
walk_pte_range() scan?

folio_pte_batch_flags() can still split a fully contiguous large folio
into multiple batches.  __pte_batch_clear_ignored() only clears dirty,
soft-dirty, write, and young bits, so non-ignored bits such as arm64
PTE_CONT on unaligned >=3D128KB folios (contpte_set_ptes()) end the batch.

The same happens for >64KB file folios mapped in 64KB fault-around chunks
by filemap_map_pages() with pte_none gaps between them.  Previously, the
continue paths did not overwrite last, so last !=3D folio still coalesced
those chunks into a single update.

Because folio_inc_lru_refs_walk() increments refs on every call, a second
batch reaches LRU_REFS_WORKINGSET and promotes a single-use large folio
to max_gen, regressing a52dcec56c5b ("mm/mglru: fix PTE-mapped large
folios").  A third batch reaches LRU_REFS_ACTIVATED and activates it.

This overprotects single-use large folios at the expense of real
workingset pages, adds extra try_cmpxchg() updates on folio->flags, and
inflates walk->batched in update_batch_size().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220060245.1190=
3-1-baohua@kernel.org?part=3D1

