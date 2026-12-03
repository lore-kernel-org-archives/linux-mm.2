Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AAA0606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLob41N0
Received: by kanga.kvack.org (Postfix)
	id 8F4DC6B05B2; Wed,  2 Dec 2026 20:14:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CC7D6B05B3; Wed,  2 Dec 2026 20:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E3136B05B8; Wed,  2 Dec 2026 20:14:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 567A56B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:14:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB9FD120553
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:10 +0000 (UTC)
X-FDA: 85500900660.13.9F0D8BC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id E1C4A180008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dLob41N0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260449;
	b=oAKZwQozAi8Zu6pSIt+fhfzlyb1c2+T+5zA4uVXLsDIl7/WDih9I8dr9/v0mhJozr/eAkG
	F0Lsp4gXNYQq02oCWhVRAgW/KM/AU4Yd8hr5DHSTknDGHZtKczYggQ34o0uxyjYwFMFR32
	3dO2qj/UQ0kaNDjwvBE12SeRRYht+v8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bztQMUOjoBw6ebZ0DpwhZ7ue5gmBfVEXIlZOQ4ZawqI=;
	b=mO4Q5uD4S9vuW2RNjwfJfPlhNa+6Y4cHxe0gIOqTz2MSOdy8/VYDRD8AP+RElm8jdl78Xv
	rvpQWXqA5eqKNHZqt1EFUFDXH9gdkb3Z+FnkvysDx8o37HpjViCN/pvA+JVHCpzLHmkY2o
	mRv5Dji6/zVPSXVg/iFZVB0cLVcwWA0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dLob41N0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E5BB457B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001051F00937
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260448;
	bh=bztQMUOjoBw6ebZ0DpwhZ7ue5gmBfVEXIlZOQ4ZawqI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dLob41N0ejjX4+z9q/5Edaj4LSdx0NiLSQ4YVpncexxeO9u6py3LHXe6PGBBMKu/q
	 yogguI/3hNUINeu/UHYJjFNTzKGLkaU+5R8ZoOsYBAJrmeJxBXX4zPPe8PqScjZDpm
	 IXuRmgD7Uyyo2ZhN4F171SBnyZZ8UeIlcUDha979Q/8eBn0f4nTqDtenuN9yo4ZAs/
	 14Or44bwtDR9xGeL/Po0CJBNrxPx2v4JQkUsy8s+AIA59cZxzmH0iaYYbXTQzV23hs
	 qDYwi8gDmcOfQ+49JihjdsBSrNVA7FD/cR/dTdkmfbPrsGDVYDDHqJ1wnZ9u4k8GAT
	 IaEnHjW4pvzhQ==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a192844so1685416366b.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:14:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZTqqoSsAAQZdG4mrH2t6YpcEEQy27e6i2seVj4oC7tBIM4EfFA7RX/1ly2p/y7eaa10QEusIAdg==@kvack.org
X-Gm-Message-State: APuU4Z/ULUmVBInWagc5zPfifovx5LHokPR+iCS3jQ11tHxHDjZw+zUW
	cq+l7LkdRLTkilH6VhfmxHgJpwryoWUGejxhjfntwM0uhlIc5FSTWdX7qSkDHHm9TOKe/UOZ3yH
	pO/pF6E/75MUc1CyHYBQ2U+60U9MgeQg=
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr3278644866b.27.1796260446832; Wed, 02 Dec 2026
 17:14:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com> <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
In-Reply-To: <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 17:13:54 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
X-Gm-Features: Aa3M54ojf_QoD0CwH5JJKX9HenJnO_-UstgE-wCxzQ4k2AwcXlEVlhFToxErE6I
Message-ID: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: f7z7m6a7bnfowcr99hubjo7mt5xnqo5r
X-Rspamd-Queue-Id: E1C4A180008
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796260448-553581
X-HE-Meta: U2FsdGVkX18/+d9OtOHdERYEt6U7DbhA2Kc0Pm7B4vC40fnpiDwjAcuWcxVIT1/jtT1BNPf3jvpg9uvU/0MBhA964afpkZ6vNM/ne53sT3oJktmzFUhDNZuxxY9CSgMCXVgR/O1VaC1IVQSEAtg5KTc0gYxgCCSVGQMM6OwzxyXyOeXhVjeZ3JZs5LRMiEKd1o5lFYSW7rqHN/IjdWPFJV04AL41gSlL93vIcq/UVRR62gx5UUa7FDdCKXe6qrztEt0AFq7hBstWO7dV3m+JK4nMtIO4e05luVD9ehSk18Hd8aARRAxaRC812c7j3Rz6NzEM/9gkspsug2B16ubXvQidJ+ZqOsE6/rDZjQocm9jnkR5P46QWDMeLxcuVuszxzCooS36tM/EiVxL45i/IcbxVYe8szFnY/FlyQgLiOExfdYik2EUCWMsXNHfxHjo3LwMJmYr5n2JpPhGa5pffXXox5VK47wqj/qjOLvOkF3Bhz1h6i8bXNq0sTtqwZ9yqLsgWukG6XY5N8sYb1DorWvRFFg0J/8PB3VIq0/4kDvhCyY8EVbH1RSBumAk4jfbXlksERTVBSToPX4YmFfjSaX/3zVoeictbfvb+IxvuJrstlfYQOWHOwZ2zEWVPx6ypnVlp31loiMpZWPx7frjSfjvQCsv5YoP/0AXwFsoCIqYDgRu8T+3mMmCM90QMSPDZI3Uuyj9TLs747lmG9HCl6+hsLspzqSp87KNH/Y9Hi1ONWH3lWXAwG8u6f5wZsAhPv4kxiyH07xXtpXNS6eQDbZ+QVHc4v2B6eVrB2lxXjoRnj5A1YeV5hK6VwOqXGbhF9tq4I44WFTbOu55JOL6L+yah1Dq1+INOr4epgbv4mG9GTv42v9NfXVw+mY3tPAjb5E4wwRkL2oUZmSlfyxjQKFSkCdQIm0Z3g9TfQgPcUBubNl2iHMBbS/epH4V73lrkA2m38AU4Ye493llVL8e
 ZWHT3cKR
 a+LZuSKk6DI0zPIU/XRNhmg28lDYINVitv16hs0J2ESxZRjYTmiw14jaAS/mjlHmn45shtHWUNb1RyHRRHQeMtQB+jxNDwUHBTXmUuGDNF1BmHbC4o/B7IOUz3cCRRmG5tNQHxeAKjGTtg4t2XgDhRhbuXAKEsiY3lUl9g+nSMFeVCWa+KgTqZnbtPYnwTgAfLu07hE5jDQypUppxxP2yncpFOTUZCwAVb5x+4TPUhneTdhyPikMYUkXNNCkuYxivLH6m2HrQLOGG/FnmNbsF+ZpTwoInz7e8kQRDUVtKVJn2QDAIPZ4MeRBwu5rJPIfrdfWNebg106BEYes7YptvwCVNOduy6YrGEh10wqNKEuv3dish+cyVydDPHfjLcsGTLa6bprWJMTJl3bSteFNTe1A1k9CDu95sUdHL4/U8UqVryJAluELatbZ43o8A9fESKXqjskOwFTE1rGzmkSjwVGSJXz51YuYhTm2bVdfRxCqdkfzorKQjcee8jNYKskOWrHvc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > > > > Yep. We rely on swap cache as the synchronization point, so
> > > > > unfortunately it will be a problem for all form of backend transfer
> > > > > down the line.
> > > > >
> > > > > >
> > > > > > Seems like both problems can be fixed if we can teach the swap cache
> > > > > > about a folio being added for paths other than swapin? Patch 1 reads
> > > > > > like it does this, but seems like we still need patch 3 to keep the
> > > > > > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > > > > > refault out of the swap cache but kept allocating a new shadow?
>
> If you prefer, I can come up with a new variant of patch 1 that
> teaches swapcache about swapin and other paths so it does not wrongly
> count the refault during writeback.
>
> But patch 3 is still needed because otherwise a new shadow would be
> minted when the buffer is freed.

My beef is actually with patch 3, because I don't think carrying over
the shadow belongs in zswap. How much improvement does patch 3 give us
on top of 1+2?

> > > > > >
> > > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > > within the swap cache, and if the implementation would be simpler.
> > > > >
> > > > > Porting this solution to vswap kind of gives you the generic solution
> > > > > that you're interested in.
> > > > >
> > > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > > will move the shadow to that array instead (and everything else in
> > > > > this patch series stay the same). That is plenty generic - it will
> > > > > work for all form of backend transfer mechanisms that rely on swap
> > > > > cache as the synchronization point.
> > > > >
> > > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > > might have to add a type field for that setup).
> > > > >
> > > > > So basically, this is another reason that you kind of need vswap for
> > > > > efficient and sound backend transfer :)
> > > >
> > > > I agree that vswap provides a better place for this, but I honestly
> > > > don't like shoving the shadow into the zswap entry in the meantime.
> > > > Would this be cleaner / more generic if it's done within the
> > > > swapcache? We can always move it to vswap later as needed.
> > >
> > > What do you mean by "within the swap cache"? The swap table slot that
> > > used to hold the shadow now carries the swap cache folio, so we can't
> > > really store it there. I guess we can tinker with the folio's fields?
> > > Not sure if that's cleaner though...
> >
> > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > specifically) until vswap lands. More motivation for landing vswap :P
> >
>
> Yes the virtual_table of vswap would be "prettier" (even though my llm
> and I did not find an easy way to use it during writeback @Nhat).
>
> But as Nhat said (and unless someone has a better idea), this is the
> only thing that would change with vswap, so it won't make it easier to
> review.
>
> In addition, this fix then becomes totally un-backportable to stable
> releases (this bug has been present since 5.9).

I am not sure if this is stable-worthy to be honest. It's a
performance thing and it has been a while, so I don't think that's an
issue. Perhaps it doesn't look much better on top of vswap, but I
think maintaining the shadow when moving a page between swap backends
at least fits better there conceptually.

