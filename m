Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 959F3606A684
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mt6Z+rXp
Received: by kanga.kvack.org (Postfix)
	id 7A1A46B05B2; Tue, 22 Dec 2026 13:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 778F16B05B3; Tue, 22 Dec 2026 13:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 668196B05B4; Tue, 22 Dec 2026 13:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 45F6F6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:03:26 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC0BD40F41
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:03:25 +0000 (UTC)
X-FDA: 85572391170.03.91FC836
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf12.hostedemail.com (Postfix) with ESMTP id D340F4001F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:03:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Mt6Z+rXp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797962604;
	b=5dnnyBNP0qFufG0rTKjui9vdE5AxS6SXdiOepSaF9bLsfPJ8Atzkltjho7LsEgs717IdAs
	3FLrWN6mm5i9Q/O7tUtuEjaMXckI8AakplV0esjjvk+NVxYcG6y6ht/Gi8Vyzo89zB9cMO
	SKh0i0lGvUHzRUwTlgY2mDFVzC/1b8w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797962603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
	b=ZdrQmTBxh+B+/Fx0BkLMa3e6fLHlX3mjej/aV/vB24cNPTjVzeJfoV8J2PlIPb4vdSN92/
	sejqSfZpKNtxMAyyImE59FGwpU3b9471iNHDSIEAkXnBWovjBL3oU8I/0sqvz2UFAffmb+
	8XwyCwwnGGouOFRrCOw4cVNi1R2Gq2g=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Mt6Z+rXp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56076953dc9so439941cf.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962603; cv=none;
        d=google.com; s=arc-20260327;
        b=RT22UekunUS3uY9GsqXcEp4SyfmLI2ghhXZAzDrGWcwBEm2nbnm19SrFd2MdXA+c7p
         viZQI0709IJtiTI5ppWxf0dwFDWsNV0Ni71pA4w6s3lfBbXgRU/zcQ8QMOafsfKz2q53
         5dhEaIbKglEfFc0DIQlr9EdDXv5Q/r/XzMRnb3pWl4pOU7ZvbXNC93mkGNK2hak/W348
         ePB0WvbV71U3/HDu8GtMeyZpFOvxlBNsDnX00HLtOAkbFCcncEGVfxmLYAxl/MvgWvtw
         xVkrrtxUDudMeIRc0ic7Mk+yMDdaKbOYIo6CdYPbweMvkl9GeuMn0MaNtQMvBy2ERd9q
         5pBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        fh=vaqZPCBWOxoNGKS5NMBAznZazK9RsBK+M2nC6Ju743o=;
        b=N3Sll1teoJTAF75fWXPlzfysjWpS+uDkR3pBuUiI9XQonr0fpKwTQ+cTWsKfhl2YLn
         oUea5mwnN06TMAMJ6cxStFlga1KGclzBk6izGpnRJ1RNXQtu3x7lWMEDyCaW0W3Dynw3
         rdhj2Btk64i8nKowi3p4pVWZ4E7x0TX74/Fh4SZlM0QHd4WbR3oKgGN2EmfK6gxXp6I7
         ZVThW4lNsCpem05rMJc5dtbcSkLG6Pcvoc3p946oWYVKx7DUvSfAFWutNeCyvQeqJa3C
         8CspTlPHC8LZl9YvyHi8qv+UgMy/jWHPgTKsJaAbr4jtLi1bQKguxH3sJr3h7gMour5o
         /RSg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797962603; x=1798567403; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=Mt6Z+rXpbR2r+21U1kCUvRUrJRLcFJoY3ltfXvFQdEl1Vx7HiTWheKi+zm7sWxGv7/
         kR3g6YGd5jwweSz3Pbgy4JME61eNhr0pAS6eFX5U2hSHDKBMCpQaSnxXIbXQaWiIpS+y
         HSaIPEEgF1PUW4tOSi8mvLDDMckpH83tj3merb+W55ZXQGzX7hVtuGzCL+1gX+9m0/fl
         OdZK9LuMGne0whHxl9igG4tV+5U+6L1e9+oBzInHzvB3R0BNpoFFIoGN4yXU1yXeBaSd
         Krjn5DtvJJPIMNhWkdfAXhSx5Xmmi9BkvTE2zCIXBPrKbq4+HEnIh0N4NgmkpMjlrp2A
         hUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=dV+ryeufAj4T1dmQU4w9Q/7/cm2S30PFFWrO3xPCay81381Ou2AubjZNr1tmd6cbmk
         fhThoMXLmQbMMSO3zk1mUiCbVknM1AE6b8bLj8zbLSMv6mjwPlhd+gzhrwW7muIYOHBB
         h2vBc7YPLAq1I4t7SMLME4KcCK2Qdi2c3twieMizHd7drsHr6mG3V9/pSWB2R8d4ZFsO
         TSNa4dFGl7M0tliqVEZOT/17XbSsr5V5EzoqzJl4w03AjrKTNrxeBHyfzuwIF+ipoHxK
         QXHVa24MNCrbgsMrXS9gHVA9jpEjmmFWK7kKQgWXG9gvmRUb0oMlKU2yQXnwijOXAGvH
         Q0Pw==
X-Forwarded-Encrypted: i=1; AL+hErElsgJCnnj834khJjHqNs/760/TugkUy2FvZVN6qywK5ktkFIJSfZIvVnUdNJ6F09KLcVNqhYpENg==@kvack.org
X-Gm-Message-State: AB4q+uGSAOcHn1ixl6xNAq3c/G3yHotjKCwKFPQUJOb3M3dfPyvKM1FF
	G/f28JbQlvjHiEXgVliKdV9Sbv+1awIHl6snfe2cPhkI2TLK8Bb4Jl/naMUJ5252d0Mk6FyhIgr
	0rNGyMvh5nVg6tzVQuE77iNZEcWvi4ncVypflaUeT
X-Gm-Gg: AZFdTZeN7nEjtdo5r9neSnjhVA/Wu041uvrxQYQfN3+j4zq6PYM0PcPaLxPDoACp8mW
	OmLB7LG8NBFYJ1RpsQIu+HCp5RTAmxQS6Igdnu5f97YUKi/9gZAAIU3n1k/UNwpVLjcX7tQTJ1t
	PhSL2uiKhQXOfMN2upQDWtJi4B2bwSGwC7dyRMbd++XrXoN9DHK5UjsqTf3VmucEHZXtb8vg6NI
	DVAXKJ0s3dULe3Vt0gq+NcCy8xnZaPDswaylF+MJsiGz04nansjYD4nfhmR5L7D/eGbikd94U/Y
	AhhHdRNraqBCZu855+abC5SswVw1x/uwBVZj86CYRkIrQUbfTRx5kVaQJGotci54J0bnmoaWa5R
	4PORY8sjvgiTYgd/NVutoVGxWNcsbtWViiMC/v7Pm+4dx2Nx0VyaumjPUn+SYNhiBFZt8BLX8EF
	UjNPeQmXoL225MFHa4dqhI37TJGKSWQIq+n5wNp7fAo1gOM9exSLaXGVJipTNrsL+S88OW9A==
X-Received: by 2002:a05:622a:401a:b0:560:6ea9:5ea3 with SMTP id
 d75a77b69052e-5608e523a15mr9584631cf.23.1797962602334; Tue, 22 Dec 2026
 10:03:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 10:03:11 -0800
X-Gm-Features: Aa3M54qaCPlQUpVGMurPSBd2CrmGb7dE9PcpswVvEcve9mC2K_GGF7e0xED7B9Y
Message-ID: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Chuanhua Han <hanchuanhua802@gmail.com>, 
	Barry Song <baohua@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D340F4001F
X-Rspamd-Server: rspam03
X-Stat-Signature: hr9ztjt8utdz7ft1ad613iga1ro67knr
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797962603-176942
X-HE-Meta: U2FsdGVkX1/W3/eOTS/6+RRfOo6BCOkO91fRaZaSF3UKBs2CD+cbcIFIXnW9t6EpWZ3b8ZtiYw/xUudCMifWKc+3b6+EAQmQJajfWaeWwsFPc8I4negEY9GjmprINY5K7V9FDCfZJ7joDuZO2X3FGoRoWnkqIaR53jCmvhmqU5LWOKhE+lgwl7K+L/IbWSjMUsNPUppGEugb0b49/Vm5YZ6VDTfXSDshb7veQOOUv26ryKGbnOqjUKiT7ma9r18urKwGwg5WsUpRog3yyaEFszMkaPD0SsdwfBJrxLUsRYDcv+9o8PGDOotzdyIfKFfz7QHGhqbDaiL14GOM3fcbtHIDAeZLFeFIZ0UbW9m8s5+cU/Z+tNjWWv69JhBfN7xyrbn0r/TH6M7pNxBScdY2Er3se/Kdr3DyfmaSjEbySq3Ai0koiRnhS/SxMmraqLjhptxDVoH2cMoivytwgYe/Rq20OpJP19wuyTtabjVCfhgig0r7bcm449xvfvkJb3qNVfWRhlWDRMA4SlDeYqMfQhBOB9Kkfb02ly13YEQq/k/ZP+Nx9j7XttdPGbKmDMbsnIEf9Rj0wfCrNsbPFonunvdCLpCkCCM4nz0L9Ny8HRPHRXQBoGr0PloP56rHXvolIKQzPS0X8LMX+nwZc95Jzf1Ee35CqQRc0WP3Rs+9hxUOC43l9OiK7Y3Vc+SgeF69pwpH7Wa5OiSuI6QqnegVwoE6pjYcMASogViHFbsvZ+1o8KEsYy9q9l1kQRhz3Q1s/975Ilq8h1cw1iRhEuPWLNAjUxRZNnOqTtphBQ635QOa0yZbBxlXs3xSvr9PYjZSy6U5pynf5ZKpxXfbqLnwLWhGhjI3CaJobI8Qz0fmVPyKNpCOxWBINKz7bTtPNJK0gflkb9WkLtd3ZNkyrNgKHA7eX6XZmKoOUiOzt4emfRPwyFUIPCtdlPlWTGQkjZDCiis+RcH6HsfUTwPmY+M
 4ZZqxNqu
 gF6ip7a6heH74p7K+3FixBvjgOykxqx+ij591qyHNJf8u23kjZwFVgqPfPE4FROmWevKmZj3rgIwcGkWuRvZo+RzyijeazPsQTDnqX/nMilovSh4YQx4B9TwqRLjzyMF1MzUs0OKg2YIwFAjToG5fsy9LT9O86a58LxXRO+5TToTQv+1wyS/G/CwxZP1sx+Yh3Urz6E3eyaPIfdTUKPYESUekMTpTTLemNgqOB1X38hs5i6HoY3Z2crnqhcltcZ2icBJH3COG9xf60eIcUJvB0OEPh/k9jEwkAPHcHUN7wM3Pc+NbFvdUG4ZOz99KWQyic1ieEfD2MOCDlPuf/0HxasRHruv8OIvaSagiF0wiDTAsbSscO8SdIAe8BeK5wanZdEKis7cXl4A1LS2Aei4QcCCAlVt1GNI5d/VHqA3o7Ayrc0T/uX11IjUvhyjGJJCHYNUpO7Gz+/ZcdyR/pVFJuErep26PhwzVC/NS5U1sclBLtbNp5orBm7Glp4qz7zQA2T/f
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 8:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > Series layout> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > >       VMA and the walk, so that the new walk can call it directly.
> > >
> > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > >
> > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > >       dropping and retaking it for each VMA in the table.
> > >
> >
> > There is a lot of hand-crafted VMA lookup+walking code in there that ma=
kes me a
> > bit uneasy.
> >
> > Does it really make sense that vmscan.c implements all that itself?
> >
> > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> >
> > From a quick glimpse this is open-coding too much in vmscan.c
> >
> > VMA (lock) maintainers, please have a look if/how it should be done cle=
anly.
> >
> >
> > Last but not least, it was raised in the past that we don't want to mak=
e MGLRU
> > ever more special. What's the plan here?
>
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locall=
y
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.
>
> Once mentioned this somewhere but not every one reads every lore
> discussion...
>
> https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52Zbf=
Z-ffEQ@mail.gmail.com/
>
> But I think it better be done after the recent cross memcg promotion
> from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> with them, and the implementation may have to change a bit after that
> two series.
>
> Also add Barry, Baoquan here, how do you think?

Sorry for the delay. I went over the patchset and I'm also not happy
with the amount of custom code used to walk the VMAs under VMA locks.
We do such walks in other places with the difference that they fall
back to mmap_lock while in here we just trylock. Have you tried making
the fallback versus trylock behavior an attribute of the walk and
reusing the same mechanism?

Another detail that seems very fragile in this series is walking the
VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
this way anywhere else and I think that conceptually doing this is
wrong. You explain why it is safe today with regards to exit_mmap()
path but this sounds like a side-effect of the current implementation
and could easily break.

While looking at the series I also realized that trylock_next_vma()
should have an end parameter so that we don't lock a VMA past our
search range and then realize that we overshot only after the fact.
I'll incorporate that in the next version.
Thanks,
Suren.

