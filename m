Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C3E6606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KT7u5wgZ
Received: by kanga.kvack.org (Postfix)
	id 445816B05B4; Mon,  7 Dec 2026 08:47:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41C966B05B5; Mon,  7 Dec 2026 08:47:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 332006B05BE; Mon,  7 Dec 2026 08:47:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 166AC6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:47:49 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9BCDB1408DA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:47:48 +0000 (UTC)
X-FDA: 85517315016.03.2F16EB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0800410000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:47:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KT7u5wgZ;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651267;
	b=FO3t8vw7B+z9JTCKUQrz82Hr6+qCvytt3DpW0anoAORaNNh0huoSEkcFNIRzY2WHRE2jTw
	gDT1hZyACU81jhupbaY6rQIN8f4CkO5vjhlk0HG3sMgcTzZK/fsqGVv64BEbVc5TmB7Gcu
	MH4/OHWRJPR8q8BztlyeosKhXv1Pcao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651267;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y4nAB9uZ8Iec/W4yFOP5Go1AGeoktrQQ/PIHNTmHPK0=;
	b=DJU4aE7DoJXigT6AuI6en2aXOAjgtaxeqYit15op27vBMUdkk7CgAvmyNLDTQCOAAnGs05
	k1p8N2w79uDzvdF7Gd9IysVdy8tZgWe6i4KRyLzy7RPzTIG1WAJ1lAS6P7/0MgjmmnhH2o
	blbjs46fb5BBNCNdHbaho/EO6/+timY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KT7u5wgZ;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45C07408C8;
	Mon,  7 Dec 2026 13:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B182E1F00A07;
	Mon,  7 Dec 2026 13:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651266;
	bh=y4nAB9uZ8Iec/W4yFOP5Go1AGeoktrQQ/PIHNTmHPK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KT7u5wgZBReQXggS4rmwke5TWt3njP8UL/doBEWrb3k9A3vXwwpWPXytvT6Obwt36
	 DaP06KwDQZwzqOMhdAFElLUMVWpDtEMhJFRjuwaUaspit0gayUM7gaW93AX4J+Ffrk
	 c2+ldXhsUDq5UxZGSDeQBLamsMj3rKtMhVKiInKO1BAChMDWsdfLh2XXBXOt8k6gob
	 pXtJnQRI1Dp3+tfEizvq93UEud086T7jbj2VtVtrvwZ5JQNoTohVhsxMvyqGq+KmmT
	 wmOdEL9wlQLzIjN8UyqTe3wOwgF6OdVZEgaaUr5v7tWFXEXycax6UxbSqZaiCt7lk9
	 xxvTXu3k4JCPQ==
Date: Mon, 7 Dec 2026 13:47:44 +0000
From: Harry Yoo <harry@kernel.org>
To: Qi Zheng <qi.zheng@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa4dcVBWx0jZZoK@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>
X-Stat-Signature: fko7bi38hbfscqium8g4u9dirf1n4uw8
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0800410000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796651266-861518
X-HE-Meta: U2FsdGVkX19xqWUWpRcbIJK1TbjGMoaqHaTO4r5IfhAlIYBzPbtG+7TTR3TkbcEgx/Bd0zlbevx35+aN4m1HA6b5Aza/IaXMWQbCGXRHMQ/1q68UtphtPtcGu30OmKtfpvRB4VzHLbE8MNV4I8QbAWjDDSWOsq+IVUKQKEuES2Nhnhv7aZrMsR4RV9ev8eqDDXrdxoS5fOgomjVpPGWP1QVyaeCFKAxCwVYb5j2HHWT+fFBlswyCGlG/Wdcy7EqEfuiZumgOC607YiJExqmMxS6jXwd13w5gJYrwLjfApqX2lQTuzdv/bf+xw73nni96aTdXQfj8QK7n5ojsdqDU0ngccS8IkIk51yRVtcYmhgsYRu7s4BhWMNcZMWHD7bpzuS4MOz53i5Id4qURi03qgTnEZCXkCayDjmCm+7YbpAmdGSbUIWbSeqG72XhLJNtEOx4C01oH++VvQ+9gY6Q0cvVJaTDwXYu6sWQQ/UELrfAza0rCfkslb/d8LjyuTh09rOug1lmUZkOpCNXihc2e2ojY06ZHqCWkDva313OdMKEU+pHE7PDyj/JwrM1TsvEFtwqBdPPYLU8ijykpnJzsc4EgNrV1fTlX9yKP0c7okFwRz+9wEdYien1BxIInPw0pH1ppsC/Jx0DlMcPcHG8BXWI4kZzBB6Uf7zbRDeVjApKCX5fTgWdx8wi6QGiasrFnlcIs3nPSb4NedKKT4dASjLotqB52adWOfd57wRI5snIrX3IvjfpNFqZzNu4HnQyEIQ1ifzy/RfGY8uBExyJkyFbaLtBzUh4MM+KVQvtKgtZHQzEWn/L2cc0ipM3YbZoh2JLHCnV7HhIT/o5EKGbRnfRQMlNY0ayREIGEo/X4x/1Y1P/yp1XkhRLuIFfHaIzEaJ7sJWcblvR/d/Gpv3TfufWpzuzrzvGLUDzxZUc4HwIfRpUlSPk25djlgCCVlXov0FrjigbM0Q64wLWTskO
 aDQgZTqS
 riPEO4SvFTydEqmAA7K1q6j73wT59HZBZWZAv523Ai3asNS3f3EbdiEQGbkgs+LtYFqkjs3yF6pxzPbYQfDVvse9X1VHxyO1tO0AB7s2S1pVQiYGqO8hgPrXQR+iV5FE8oOhzr3rTdywBwihZREWriF0dwz4t1lSZpvBrCJZpU/9iaJEV/Ej8edYOEssnVCos6y+SjDJDRvyL0twZrJx7eh/dYX1eSNXlXJo6faOqvd5bJBL4B1R7I22KbNtazJFi5ckgym99s5aABlCfrLarZn0a3tonMxGcAgm7WnyaIJNLL+rjeI1vf3Zsnb0bhF9WP0dKYOYVchQkaEhskXs7s8tyPPouoYu9WtBX0DU9dwuymz/qIJ3nd868FAa0Js3gJ0Tq1a1UIklPsGQ/mEAxan1Iuz/bgmFgYZQ76Pj3nc9ocEgXQFiTGbv9aZOzJl8nEFYddMsJ/tug4z2doGl9+HrKLMsn+PImp0fw75u8ZaBk8EcGE5GKzgCKZqt8mCm1/GsMXUpB0byJ0hHxe4ADz6/cWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:53:05AM +0800, Qi Zheng wrote:
> Hi Harry,
> 
> Thanks for fixing this!

Hi Qi, thanks for reviewing!

> On 12/7/26 10:15 AM, Harry Yoo (Meta) wrote:
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index a44cdbb30569..63bdf6900aff 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
> >   	}
> >   }
> > +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> > +				    int zone, int type)
> > +{
> > +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> > +	enum lru_list lru = type * LRU_INACTIVE_FILE;
> > +	int gen;
> > +
> > +	child_lrugen = &child_lruvec->lrugen;
> > +	parent_lrugen = &parent_lruvec->lrugen;
> > +
> > +	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> > +		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> 
> Do we need:
> 
>                 if (!nr_pages)
>                         continue;
> 
> With that, the common "this memcg never had MGLRU pages" case is a pure
> read, and the redundant lru_gen_is_active() evaluations in the loop go
> away as well.

I wonder how much we care about performance here, but this seems trival
enough. Will adjust in v2.

Thanks again for reviewing, Qi!

-- 
Cheers,
Harry / Hyeonggon

