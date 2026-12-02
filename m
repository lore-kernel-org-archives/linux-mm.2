Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 466CA606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvVor3AU
Received: by kanga.kvack.org (Postfix)
	id 600716B060D; Tue,  1 Dec 2026 23:33:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B19F6B0616; Tue,  1 Dec 2026 23:33:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C6A96B061A; Tue,  1 Dec 2026 23:33:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 258C16B060D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:33:41 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B84871401BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:33:40 +0000 (UTC)
X-FDA: 85497774600.06.049896D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id D18A88000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:33:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PvVor3AU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796186018;
	b=d56OGDRVntSZnCKvzo6t05LjGbEc+O30ZNRsBGdjTEBbqr3fqZGj/rol9J6NR82Vk+L9pv
	xX26Puh4HOf0eSKOvp99AOX0Wgbj3bt1kbuj08sINXNFjWtyera4kE8T4hNPBXMfdQBPIW
	opYzv/crkWOyacg4vbzX2g5MZXRE0/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YKPAe4F/n4a5XVBXJpQ91zErj++i5FG8vWZcsA9Pq5Y=;
	b=HLKvrbQ6Bbsgkn/DHJ93mp41Yx2K0G8isEYxkd5DsfuoPO6/rkoJzMXYoL5cJijC4T0U1u
	9A0FofzclSDPFYO3J0Y2N+1D5DNcZpF3tIDXXPi5Jb6lbLmSUdS0Z5ao/vjUCz2fLVyxUi
	0J0zuKDggRXHXKkXZbHLfNJF5p6MEJ0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PvVor3AU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5971360F13
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:33:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116DA1F0089B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186017;
	bh=YKPAe4F/n4a5XVBXJpQ91zErj++i5FG8vWZcsA9Pq5Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PvVor3AURsNOW7AMtOYBBwOyuFYADPWDj1bw2v/j1CNz2pAt9gbyBqWhaosrrhhbg
	 GAbrvejRfvZG1RO4S8wsqIg+KNK/qZdXFnOUYcEASllz8HIjD43hrXqKpteoXO5duZ
	 OB1y+GDpSTFBKUqS2ibf490NmhxdU3XNVw1y9JsN6M/RhHjfw3pjfzf0rb0t/yVD6q
	 eG6xss0V67WCUyUYGUih6usgtEeeEewcnY8/6VOmt/VWRfjDV57c/AvAnKJWet1b5g
	 1YFuUqXyU4ZD1r72ZIX6+skrJQnjouE053WIHZIjrKuMAzEKiM/znhg9bFVUff5m6T
	 ZckJMnHoc44SA==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2213950666b.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:33:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTrOFjrEUMKK8OYUsK0Q9Al6EDWNGGrKyOAc/cC7to1HBx4Jt3uMLWnTUpp+JJWNxh4xbwpIF6tA==@kvack.org
X-Gm-Message-State: APuU4Z9/gt1ueMGTSAUiNufXzpjsHgaMZ+aritTVnqAyYGam/H3zCLIl
	fC8qJRZCJGyil26hdfMUPfN+uWk/k6kwzSVlBZlTSbYN6cv9B11coBd9xB0O/T/dWAoLRc0pCaD
	O9eP7RK4OTwOlqBXZTq4panR64gIYDZA=
X-Received: by 2002:a17:907:9408:b0:c49:8f1e:af0a with SMTP id
 a640c23a62f3a-c513a52bef3mr3244240766b.7.1796186015979; Tue, 01 Dec 2026
 20:33:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
In-Reply-To: <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:33:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzn58Zb_JdSynvvFdK9K5Al88WLETYH2vsjSXj8k1CKM3xxnpltGM6tkA
Message-ID: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Nhat Pham <nphamcs@gmail.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: wt994qe5upx1fb5355t3umpc3gretwiy
X-Rspamd-Queue-Id: D18A88000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796186018-31591
X-HE-Meta: U2FsdGVkX18XtFH2JF8rNM5vK8DYk5sNaH2P37fF5smNuN1ImuxQKUfztRiPX6xqZfR7gpta+Lh3Fjy1lGE9CkLdP2QnavDUOx2G7Hq4anxB4pMsUgQsQ2IZR6kC0dBqE7JFeZPO5mODh/5gi/Ng6mIGcJv0A6u0/QIkKET2Q/jKTo+dluZlWnpq4Mq3cISGumzN+XgL+uAoHIC6/iygMAx9hwaoDS/LwFCBBDDp942Q4XCN0qIoo2Du4t70btvZujsrhJx/nZca88DzvdPYovoMwL7h8JWPahvbLQXCE75Og17ZqPGnajlRmCb5qO10pdV2dTIzVbyWqG7qxzY8wLrbP+LVicbFWCluwKZR5ADqeoY2LhG/FgCz9yxbmnTV8XP60d+OGc6uOIpp2ftKaebZwx/kBPPwkkjx+PDYdsUvV0mRYJPHlCXU/B7ShcyiSk+vjx+i26+fB9w0pH3wGsS7lcDPYVjPe1tA+qEsfrILKh3dSULwD/ArzqBnc64t7Tgc3YcN1/3pLpcF+YyZJ6CCocvXFHqI+eqc9UIwTXPvLGYSfBci/w1oS15XA/4nf6ZY8jbUwnNZ3GTiFG26wWyuU5+TQ9YB3o6IGxyyGSVWh2WaVLbcCFTjs+VxcI1rvVKYVGkZohZs6GdotgptHD17YBPNM1rfsXIk9G6BOW9/E5xkvfn6i09kEXuJ2ktfj1yT2rRSOf2F9H+ndtoC2SVNuSSokymVaycHHGzB7GI1ZwdrPUll0SI5gbAYHY41Jn02ChXbAWfZadw1nunl7x2qAtR885Sw0NLF80qLDkaijKjbqREHxddRlrpAo6wNVCO8xLvTauzZiIUmodRnehnbpz7dE2L84PNrI+zpRPcx64tGDNrQemzKEtXCKSJ5r6Q6b+jL2oCAiGFJaDmFxCg41PAsH4+58Hbwrfx296TwejZmN3QqDD8FZh3DBnAyXwN+8uLJBnqUR7xD3Ow
 m5vqhaLz
 8ADAJNuUdte8kTts+7nGcQ3Wx5ijNwTAFqFJbh+z+HP3W75VzvnERzXKNtbZyo6l4WrAm/J9Lg0otIwxXGk0YR0rOTZC84JHs3dihWjBwCfhN3KoIQ5pVZP+or0bIPOBEKxwwdX7nuxRq4bJngXDib8tPi/D2GwPig4F9umtvMCv+y1iEZANkLX+K29P2RxDwWFn9qA0F89GCOyxu0hdYJ+5qjYIAhj+/jXQ91p8pfPh4QSNho5RR3BVUK93Opy5Lv/6+AyHbPo+WOlCyvngGnAjw90fBvImErFQkFn93xai3O8Sf0WdO8XIui8hBdog8DnWa/tCKubdVT4Ec9Vp3byytqxtUzTULdlfkHLpYlqqQr6xO4xiaE3L3Dg/0YKYlLSWe+kNLE2Uoad5d89XMFWtgGGEi/AeRt5gYMypV2rQ+Y5c/pQSSMdGgtEGm5sgoMEf2zMZqWyuoOzfOUQXNLjhVuyQQKN2jlp1BawrewBXxQfy94xqQDcbdDn9V6S4D0m7nQ0ueRrEfg9eshxyQVTdkLWa83IPKfc+kWBXuNkSn9E8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
wrote:
> > >
> > > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > > "shadow" (the eviction cookie) in the swap slot so that a later swap-=
in
> > > can be recognised as a refault and, if the refault distance is short
> > > enough, the page can be re-activated. This is how anon workingset/ref=
ault
> > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > workingset detection for anonymous LRU").
> > >
> > > zswap writeback breaks this in two independent ways:
> > >
> > >   - Over-count at writeback: the shrinker allocates a buffer folio in=
 the
> > >     swap cache, and the allocation path counts that folio as a refaul=
t.
> > >
> > >   - Lost eviction cookie at reclaim: adding the buffer to the swap ca=
che
> > >     overwrites the slot's shadow, so the original cookie is lost; whe=
n the
> > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is m=
inted
> > >     in its place.
> > >
> > > This series preserves the shadow within zswap itself, without any new
> > > swap-table or swap-slot state. At writeback, instead of erasing the f=
reed
> > > zswap entry, the captured shadow is parked in the zswap tree in its p=
lace,
> > > so it outlives the writeback buffer folio.
> > >
> > > Finally, the refault evaluation is moved out of the swap-cache alloca=
tor
> > > into the swap-in callers, so allocating the writeback buffer is no lo=
nger
> > > miscounted as a refault.
> >
> > I admittedly did not look at the individual patches yet, but this
> > seems to be too invasive. I also wonder how this would interact with
> > incoming vswap and swap tiering work. Seems like it would become a
> > generic problem whenever we need to move a page between swap tiers, we
> > have to allocate a folio in the swap cache, but we want to keep the
> > shadow intact and avoid reactivation.
>
> Yep. We rely on swap cache as the synchronization point, so
> unfortunately it will be a problem for all form of backend transfer
> down the line.
>
> >
> > Seems like both problems can be fixed if we can teach the swap cache
> > about a folio being added for paths other than swapin? Patch 1 reads
> > like it does this, but seems like we still need patch 3 to keep the
> > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > refault out of the swap cache but kept allocating a new shadow?
> >
> > I wonder if both problems can be tackled at once if we handle this
> > within the swap cache, and if the implementation would be simpler.
>
> Porting this solution to vswap kind of gives you the generic solution
> that you're interested in.
>
> In vswap world, we add a per-swap-cluster array for the backend. So
> instead of moving the shadow to the zswap tree during writeback, we
> will move the shadow to that array instead (and everything else in
> this patch series stay the same). That is plenty generic - it will
> work for all form of backend transfer mechanisms that rely on swap
> cache as the synchronization point.
>
> (I'm not sure if we'll have enough tags in 32 bit systems though -
> might have to add a type field for that setup).
>
> So basically, this is another reason that you kind of need vswap for
> efficient and sound backend transfer :)

I agree that vswap provides a better place for this, but I honestly
don't like shoving the shadow into the zswap entry in the meantime.
Would this be cleaner / more generic if it's done within the
swapcache? We can always move it to vswap later as needed.

