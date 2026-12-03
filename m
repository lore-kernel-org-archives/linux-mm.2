Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC262606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faPMnIPJ
Received: by kanga.kvack.org (Postfix)
	id BA1B96B05B5; Thu,  3 Dec 2026 11:18:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B78D56B05B6; Thu,  3 Dec 2026 11:18:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB6596B05B7; Thu,  3 Dec 2026 11:18:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7ADE56B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:18:35 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 084DCA8422
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:18:35 +0000 (UTC)
X-FDA: 85503179790.01.8FE6F97
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1353E80011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=faPMnIPJ;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796314713;
	b=uPUrhfPuwSY1MeaPOxIpDjUc8n8wN5WGF/huhSzUmw299cSlmabTomRZ6ns5vLS6FqVg7K
	aykeO/3IOl/0zq/yyCSYWHW0vI7gdodoPqP/rVK8jt/JeXL9N/YM7g79RW3GWZcIkmgyDb
	CazQRfji7tLWJzq7PZbOwV0xWSCf1Kk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796314713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y5cD5c49JXNOdmQrZWL83i/yofHGunHHqZ8uR0jd4mw=;
	b=QB0CaAcb8bGy6Cn57ae2mgu239hOzKjF4eRJyI7lV5uaGZkWZ3pAggV9hS1nYaQTaUEjdr
	MJSzGJBn2WdNnS0+y/smF4R7QVbE60TNufM8DJCnJDqvv4r9MRfyZrUFzZhWNQP6+hNPUj
	QJrcI5aX7bWsNh+VtWuoCZGzQ1BDbk0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=faPMnIPJ;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3899744FC2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149151F00923
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314712;
	bh=Y5cD5c49JXNOdmQrZWL83i/yofHGunHHqZ8uR0jd4mw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=faPMnIPJ8LhQaQeFyJgCwcFq+Z4PyFV3w1r1PNoFK2vEG5xLs5MU6AMDviXtUageA
	 L8Wpi6cQ2A9RHDCj18nUVOcKz3cEfRPZ6WqmIOyDGAbdlySaxztpKrDyM/XodXAjsb
	 L1FVppi79uY8pJkJKSNBsBtkbIsc62hD2zR2Tg5XjB/bKr7yqKzUf83/Q2M8bnKY87
	 gi6dgcxVU5C3bLOytkbwhVlpQO/vF3Ck6lS1JECr3NAp/XL09/eLSwLjFbF9Cn6TW3
	 ZLoXPcaWaqzbvxbJzPoLhnpH/rOsV4H8rbHlfqQryWtbeTqFRyymz1bkUvnpg1zxd0
	 uCYdvvHIfO6EA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5118deebcfso5377766b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:18:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWId3jxbnth+XeNdAXHchhDhwB7a6pUxoI+xQbKKv6jjfPLBHwlCDhZrjM4eRYaItDTaEDeNraXw==@kvack.org
X-Gm-Message-State: APuU4Z/pTS5HMEwkoi3Dr9Fw91e3ydJ5oQ00Y3Un6NICKQNIRWmuhsAm
	YnQzU52kVw4FJ64C1v50m6LtXCBhx3oPleCXJii8IHvJIDBzWRh3HY89h+lBZnx48OyhzybaVGB
	QTfERFGlvof/WIts+TTtUW8eysljEilM=
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c516adc890cmr3023850466b.0.1796314710933; Thu, 03 Dec 2026
 08:18:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
 <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com> <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
In-Reply-To: <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:18:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
X-Gm-Features: Aa3M54oqML4gjHWL3RY51Kq4cYAZ7GCM3-7aJveiSdd_E4wtOymp4Z3PWNBVW2Q
Message-ID: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: uxprdzpk4rqmru3u7q6y646tud8fxmog
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 1353E80011
X-Rspam-User:
X-HE-Tag: 1796314712-899090
X-HE-Meta: U2FsdGVkX1+niXUhL5KiV7S0X3uOTp8l+DaK4ckNqUvvhgRisN1RX6a5UQOXuebY5iNmh7gT5yedLRE6TBKPQs8ppL1dh9qnWKtI1qWG++EZB/h7Jhwd8+KTKbyNc1XIwn4z8Me68wFCitKQqVtEar2Qd9LO/O6sIJYNecPJpRKJjuVIisFNVXWlt20Qba/LctQsHXzHeIpM9o6Nk6TLfidqZmuHJpYAIgW468OgqYp2W9GsZ4onAoJ+w4rQg5nkzsjODzfriQ0IPjzSC3iwTZd6Ytt672z+Xt9jcEYjHQ8UwOojqqcrbh3YoJcGMiOkEW8HC0KJdye2uB7flsMruMD6EvmFnqMHjrWmeQ44SIu8x82UvK70e22fqFurjUKGXMjSd/rToU2moaN6qSymtTnbXymrbSu6z+wXjx8cg44QRasxu+/8OntvXifjdQdhTzmhXNUt6kWl6jsUlzdOxRFZrRh8u5CYK0aUGyu3dS5ST9x3Dc8Xq0YTEDD2p5GfQYp2vncbDvvsIr9JdcnSQq5qt0xYDwYDBLIsrNnNlJrmwvmzBkdOekR4VWIQd6yGmhV49K3epQKSO57lmUKX2qUnd+gb+0rVFHELohwWHYgcomC2Se5yKyZL4I9edB6LxxiaaxJa50BIo3YBZsjms6nPQItR0sqN0EOWvmKf9R6T1159ZYWa8I1JBAxc7NSpq/OX5yUwSq9HGPBtqTiME3FZre6YSWd2HMNYQqNcHDptOAw3q6Ae5/oycyu7SkTu541yyDUqJ1Hqg77bcN+aKlwV/d30mVwjEkWbREBXiUweLh0KWc2AbfwFzGJ8rsGrSW+hQIjyZPDv1oK3O3CurOViUhiexOEyiY5gMJkxsmVFx3PI3iwYRBm0B3UQI35GTfd/JlNMSSiypudh2j2KbQogWzoXKJCPpU5f74Q35BlIzWqqD6qb/BEDvqdMqBzkhL2hDrvEr4D1+9fw+WQ
 4Z1JrYyG
 7e/6fiM3SgUFrGuC6c6QNSV6YozjwyhaR2u4It+B3vbHTS5RQu0nY2C0tYiL+FDSCbFItws5AHWV+UAiunMIGUPjz061pVlckhSrffrFCpuzMilOWKfKa/Iy+ZIMgnP9XvPFRRm4XdTNko5z8uxCkckDwhAtTdmB7OS1ZeZA6uu4NqFfpvNgmVXxRiRoG/NrhNlrhY2abg66ENxKHQgps6akm9F/njdMsRoDofh6fHPyUXoekc+T0if0HfgAUJmOHoxcIX60eafBf8JHv/q6HmFdmQa7zifR2XPpo6R9Drfl7kPf1s6xQt7i/uL+/XiC0kl8l/yCgS0npgXX6CR0Xm2Uv6+PHNY10+UM+R3TewjAvwTvci4R35EM4zhaAD0Yz1/TgMG8pEad3PEiJJgebxWNP3bkcokQbJTLEtuzYetxRR96Wscj2gXkZMNGyk6+0ePaWIAzHBw+VClZ+OsIGD4RCC8Yl75MuCo4YoAJsTSCVNsSqgzOQFnIe3aZaCKiFl+Ad
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > > > > > > >
> > > > > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > > > > within the swap cache, and if the implementation would be simpler.
> > > > > > >
> > > > > > > Porting this solution to vswap kind of gives you the generic solution
> > > > > > > that you're interested in.
> > > > > > >
> > > > > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > > > > will move the shadow to that array instead (and everything else in
> > > > > > > this patch series stay the same). That is plenty generic - it will
> > > > > > > work for all form of backend transfer mechanisms that rely on swap
> > > > > > > cache as the synchronization point.
> > > > > > >
> > > > > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > > > > might have to add a type field for that setup).
> > > > > > >
> > > > > > > So basically, this is another reason that you kind of need vswap for
> > > > > > > efficient and sound backend transfer :)
> > > > > >
> > > > > > I agree that vswap provides a better place for this, but I honestly
> > > > > > don't like shoving the shadow into the zswap entry in the meantime.
> > > > > > Would this be cleaner / more generic if it's done within the
> > > > > > swapcache? We can always move it to vswap later as needed.
> > > > >
> > > > > What do you mean by "within the swap cache"? The swap table slot that
> > > > > used to hold the shadow now carries the swap cache folio, so we can't
> > > > > really store it there. I guess we can tinker with the folio's fields?
> > > > > Not sure if that's cleaner though...
> > > >
> > > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > > specifically) until vswap lands. More motivation for landing vswap :P
> > > >
> > >
> > > Yes the virtual_table of vswap would be "prettier" (even though my llm
> > > and I did not find an easy way to use it during writeback @Nhat).
> > >
> > > But as Nhat said (and unless someone has a better idea), this is the
> > > only thing that would change with vswap, so it won't make it easier to
> > > review.
> > >
> > > In addition, this fix then becomes totally un-backportable to stable
> > > releases (this bug has been present since 5.9).
> >
> > I am not sure if this is stable-worthy to be honest. It's a
> > performance thing and it has been a while, so I don't think that's an
> > issue. Perhaps it doesn't look much better on top of vswap, but I
> > think maintaining the shadow when moving a page between swap backends
> > at least fits better there conceptually.
>
> Ok, I still need to go through Chris's answers, but the plan so far is
> to send patch 1 (I'll try to teach swapcache about writeback as you
> mentioned earlier)

Not sure if that would be strictly better, it was just an idea, and
the hope was mainly to get rid of patch 3 -- which I now realize is
unrelated.

> on its own and rebase patches 2 and 3 on top of
> vswap for later.

Thank you, and sorry if my response was disappointing.

