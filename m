Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0C1E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzMn4VUm
Received: by kanga.kvack.org (Postfix)
	id 00C1C6B05E2; Wed,  9 Dec 2026 20:14:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFFA16B05E4; Wed,  9 Dec 2026 20:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E15BA6B05E5; Wed,  9 Dec 2026 20:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AFE406B05E2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:14:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7E7781605F0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:14:35 +0000 (UTC)
X-FDA: 85526303310.01.FDEF549
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 93B1AC000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:14:33 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TzMn4VUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865273;
	b=zbdp6clIUhy+2olSEQwIP/YBEMVnSCvVhquEqxo9yvZBGyUkgmNw2EigrSrsCjK8xZro9R
	90giy4O83zB7Fi1rfE0PPUMKDVpvpZ7YH2vSIZOV2nxjUGMJP5IGhuMKXViJJPeiYCCE/J
	5ECVcDnJfTCcC4UcpQofjiuQ0X29KLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=siAY2J+lpMWuW7UVIsAWZzWauwItuOEbsqwLB8k21sw=;
	b=n0SkwJmHMJWCGeicWabX1RQfJrF5vmH6+co/KRRxc+2hBQt3V2E/sJhY8yZfN40ArJBCrn
	hEAlnWTD2lwakL0a5x3cYlOXOM7QnX0XM4snthO0fi1o/DIqNleK7Puf952kulEKsggwMj
	Pf3rpMqLYP01MTW8UZx2ECYOjBQeV1A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TzMn4VUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10E8061147
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:14:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7461F00936
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865272;
	bh=siAY2J+lpMWuW7UVIsAWZzWauwItuOEbsqwLB8k21sw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TzMn4VUmARU/YF5vc9ViMv3PH5PAdmxGK/kkbr4BXGH2b+PhNq7s8LUf/t/U/3/sL
	 rEYTxPNI5Glxciaajgj6fMQyjNmVbHLvA990IKUD6KnjPZYwOQAm0MxbLQfipUCjlN
	 l7OR3XzSAnFV79qcUhEjSg8Dt60dcouloOezcPj74v6Jg52M/+78xhYK1Ewm431z8O
	 GRDF8MPlHho4PWoRNuu+IS2C6XcqYnTgcs7/NojsyJmjNzhiz/CUH24aa9I7Tao4M2
	 mdKaXxzHhzS/65s0hnzXRMWUjo4OdJVjniCxiN3r5nnll8mhgDovn8ZTqTOGcZqYiu
	 KwBJICUu9HWeQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55b2b09e44so56004066b.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:14:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHr/3OTQqjdseEAnv3xjcTaE5St6i2Ofz23FmlS+b3zkk9KO0HHfaUPmbNcsdqhm43TKbS90sUnmQ==@kvack.org
X-Gm-Message-State: AB4q+uHBhdGs7oSYNYVj0hTyB+lJ0OuBGd5IRW/XHurokVL7PllmbHcf
	k8mv4XQiHc72NLPpUGM1F2sgVzFTd9VRNiVmre5b2jJP8LX3I18xKl7Pu3STRUOoaLYwMQO4T/z
	e8y6VvuS8/S34ZgMoexKAUyWDhQxjSOs=
X-Received: by 2002:a17:907:809:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5595f7ab13mr353687766b.13.1796865271724; Wed, 09 Dec 2026
 17:14:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
 <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
In-Reply-To: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 17:14:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNAbRFTsjX1gtBmD6CAnM1a1i2V8jSSF=E-unbhOt3=MQ@mail.gmail.com>
X-Gm-Features: Aa3M54pNm-fN9VQbIa7TMb-JPujRcIlygrFapww-KD0EsbsChY3-E3TPDsXVGN4
Message-ID: <CAO9r8zNAbRFTsjX1gtBmD6CAnM1a1i2V8jSSF=E-unbhOt3=MQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 93B1AC000C
X-Stat-Signature: d5ug5qdmk5tm8retpdbfo5diiod7fxw5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796865273-102524
X-HE-Meta: U2FsdGVkX1/5AdidAOTIEHq7BKAenqAvWZjKNVzLF2mhrSG+B7qAnQ0pqILBjnpUWzTQ+vNNkSiFcFgRl0pwobiv+sk9EveYN8Tj5+eI8D99CbZegO9YTYPvgztM5F11Gqs3Z2dS8kxu0YPBjUUd6bw/4WZuIqpuKaNee7eV96SpUj9TiGa5UzW9UOuchzuxGQZ8sZjw2DE5lOm8hpQtxCO1H4P5MH/Oz2vpRspqrdWpqtxw42LRW4jP9BQ/oQ0/tjDgi9jTXLzPCezAnzhc5QEfG7NdDIys4sxn9iqR5FzJN8id7rl21KzEI6h74wys3nFZheyy9ToU9gIxmctPiSdFWKrHT14MZOOBZt9nrQYT1xCwahetpkbL623H+5xOEhB/yHfgsIW3S+2m8T30qVbuwgrYF73Te+gljJqk8owh4fBlFGZlZhC9cYrPehWgozqsnQzJg9iTjh85I+UmcI3nFkfiupqUxvuFpDvIfndKF/lr7Ok7LAnUUecliCj15iS7khe66aK3zz1GKvdGCmVKRuJExdQJrJqNMg7iUgwooLi2ckcL5rwVMVLRY2cvCZ1HVEsh8MjXcCj97iOxDmQziPt+qQTW/jaUCLpfz850i+rLLug7+a2F+5jqRK4D3JaTBol3qtXOC08Opit4TBINIfoaWqClWbBRBGAc9y6y4URI8I8NDF2mEfrIA6K6mHIrKpVzSucHN0u5nE46BMooe9S/o5z2GoveJRMBpdZ+EMvQv3XobtB7O3kn7+0lIFTVRo7SbzcaOZUxrsucBJ0Ybst601R2VG0wUimBt60cLVUQ+bNyey80YevfAHoBJPTfcmscAcJGkvK7bOzHvl98Z4TtlR5edDs7wb9erNpH6CpBkohOSqHOQZoj1vIsvYARROMw6K7RivK6ToI6fXbs3IZWPZ5BWCrPOm1TDXKqHRflSKbMQFCcaGQoJNZhUAkgNbo6ZfBnj8m8KLz
 0cC4N6Ht
 GINwEosiJfBAvAOIhe03RJ76mxnJO31m9dXT5tc/ICumFZg9q0ZkTjghCYxooiMJYLAFqIfc0ks8/yDrff3ogKykPkJc2BpyUrrSYc7OQ/vNrSRQz2ot81SB+e1UssVKXvVGliEO8qAJ9incwKqjjK2gi+vvuVQHq6fT56MdML92lGJnqStw5A6TpJHqfNeIXw9wG7AWf0SgW5UFu2u7Gf/+Y7zH76QVzPcSIJFpZ22gjb0j5RM0YSjCvLIaAvOnTLOh/x0fAAbg4wxO77sQeRfGGa4YfnruEMVqoXah+P3VWNRHlzzxvbxJD4V6Kqx1fAUVtM87FrsTra/b6uhB/LWkyKJMDt7U3XK7YYCHd3jPBx+8hbYx0QuH5+bDU15l+Z0hVt8AMMyQMRmGBbqWrSGm1ml+WX8DIqtJ3TLLwQuzMVW3MY+FeXH7U4udmERH2hWVGlhAwmOIuMOZHJVK6h2XcFOHgPNp3OkxSmbWvoUVvXK97gu2adUUlg8VhX+UVYyPTzL73ZXebcukHD8P0MyjLabK/gdZoEw5RhH2kJtHtoMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> >
> > (+Alex, who did a lot of solid work on zswap shrinker these days).
> >
> > >
> > > Zswap writeback allocates a folio in the swap cache, decompresses the
> > > previously stored page into it, and then writes it out to the backing
> > > swap device. The allocated folio is charged to the memory cgroup that
> > > the page was originally swapped out from.
> > >
> > > As the folio allocation uses GFP_KERNEL, the allocation can trigger t=
he
> > > OOM killer if reclaim fails. This could lead to an idle cgroup gettin=
g
> > > an OOM kill somewhat randomly due to a task in a different cgroup
> > > invoking zswap writeback. This is possible in the limit-based writeba=
ck
> > > worker as well as non-reclaim shrinker paths like drop_caches, which
> > > unlike normal reclaim do not run with PF_MEMALLOC and therefore do no=
t
> > > force the cgroup charge.
> > >
> > > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > > writeback path, similar to readahead_gfp_mask(), to avoid invoking th=
e
> > > OOM killer. To avoid the LRU walk hammering on memory cgroups that hi=
t
> > > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk=
 on
> > > -ENOMEM.
> > >
> > > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zsw=
ap
> > > entry was already invalidated, which would unnecessarily halt the LRU
> > > walk. Return -ENOENT instead.
> > >
> > > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instanti=
ation")
> > > Cc: stable@vger.kernel.org
> > > Reported-by: Chris Mason <mason@kernel.org>
> > > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> >
> > Mostly LGTM. I wonder though, if we should only change this kernel
> > flag for the background shrinker. The other zswap writeback mechanisms
> > already happen in PF_MEMALLOC context and would not get OOMs here?
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.

Actually, can_direct_reclaim should be true here, so even that won't happen=
.

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> >
> > (+Alex, who did a lot of solid work on zswap shrinker these days).
> >
> > >
> > > Zswap writeback allocates a folio in the swap cache, decompresses the
> > > previously stored page into it, and then writes it out to the backing
> > > swap device. The allocated folio is charged to the memory cgroup that
> > > the page was originally swapped out from.
> > >
> > > As the folio allocation uses GFP_KERNEL, the allocation can trigger t=
he
> > > OOM killer if reclaim fails. This could lead to an idle cgroup gettin=
g
> > > an OOM kill somewhat randomly due to a task in a different cgroup
> > > invoking zswap writeback. This is possible in the limit-based writeba=
ck
> > > worker as well as non-reclaim shrinker paths like drop_caches, which
> > > unlike normal reclaim do not run with PF_MEMALLOC and therefore do no=
t
> > > force the cgroup charge.
> > >
> > > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > > writeback path, similar to readahead_gfp_mask(), to avoid invoking th=
e
> > > OOM killer. To avoid the LRU walk hammering on memory cgroups that hi=
t
> > > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk=
 on
> > > -ENOMEM.
> > >
> > > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zsw=
ap
> > > entry was already invalidated, which would unnecessarily halt the LRU
> > > walk. Return -ENOENT instead.
> > >
> > > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instanti=
ation")
> > > Cc: stable@vger.kernel.org
> > > Reported-by: Chris Mason <mason@kernel.org>
> > > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> >
> > Mostly LGTM. I wonder though, if we should only change this kernel
> > flag for the background shrinker. The other zswap writeback mechanisms
> > already happen in PF_MEMALLOC context and would not get OOMs here?
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.
>
> >
> > (Might actually ended up being positive for performance, who knows -
> > just trying to reduce blast radius for safety's sake).

