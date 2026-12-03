Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FA9B606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCOahrB9
Received: by kanga.kvack.org (Postfix)
	id EEE606B05B1; Thu,  3 Dec 2026 11:47:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9ED16B05BA; Thu,  3 Dec 2026 11:47:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB4A46B05CF; Thu,  3 Dec 2026 11:47:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B74D46B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:47:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9B2A21C3F16
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:47:37 +0000 (UTC)
X-FDA: 85503252954.18.8436A0C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 981BF4000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:47:35 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCOahrB9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316455;
	b=3UjciJzWXCvURkyFE3Wo4glFJBaY0IWmhJylx3xqOb0aNuFpoBDP5Tcv2aQdkul/+ogLQ9
	ZDSHGJAQXp6e2UjAs/zsZCLT2OnURnzOjIg8rx2+2PUvUPc9s798peFmA/KdI6hpsWRjWa
	9tvJXyp0rc81BO8YSDdJSmhb8+kl4ME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z3q5QRrudd0/pVvzLPOPCEQU8hfYGtB9NXLH2E29PF4=;
	b=MfsNm0Ww9I97a2XNESJZnRM91P2AhX81Ku3DFWgyXPr4Q9tztMcmavmEVzPgjD4DCu0tjY
	kx0xkEgnT+3g5HcwL5GX1ekLCt1F4Z3WD2xWE3QNOLSQo/v4grJCSzRxFnGRsgWIPsvbdv
	m3/7cPfT8jatE2LODtBNP6UlMD7miJc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCOahrB9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E9E745B31
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1261F00932
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316454;
	bh=z3q5QRrudd0/pVvzLPOPCEQU8hfYGtB9NXLH2E29PF4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NCOahrB9LMI2knhHIZp6eyzN4o0dJXEcSwroeLEIUJpgTgavLn25sZMFxnq0QZB8t
	 8TGEgBBsS5tOnkU847WAaCBZJKdO0C0AaSv6R0qrvvzLCwAFXTBnrg5lXkOihevN8I
	 4nU6xJ70hTE6nQmv5aAC4H7/n3IjNDYiKOg8MG6T+9LeefhADaPc/8Qo6izURxYDJc
	 foYQ+FCAw/TmJFyBoFpAoOHd+BgvT7dY+/f5tu3OznvRPvVup75n10rrXSNH/mu6dW
	 QIR9z/UivaWMpza+K6IHgLDEs7GFazfXVfcE57Gr4+imvYhoMmSu/a1EwXI5lfpyGI
	 makNeYfR3oUiA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so13137566b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6bj5ZvV+/XMF3NmULrtkDdE6M/muC/1jWui1VITqqkBwaCuwc0O843dPesy3tuRYyjT2Hb6HOGQ==@kvack.org
X-Gm-Message-State: APuU4Z9Cwq9XKmCf7bPJwBF4zf2KHEHCEJBmgXzIH+8nUbct7YOCPgyk
	auZvqy/20BpRGQJsuxj8avEVW/o76IsJBM+8AEdann3HNQVxBUZGnZE2l6sNWGe+zEx0wZQRR/F
	ERbEUmtWWBxgV+gD8+nsJSuYhBGmNjQkX+KXBgIG5Pg==
X-Received: by 2002:a17:906:383:b0:c46:8b51:c17c with SMTP id
 a640c23a62f3a-c513a5ea73dmr2514429566b.17.1796316453288; Thu, 03 Dec 2026
 08:47:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
In-Reply-To: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:47:22 -0800
X-Gmail-Original-Message-ID: <CACePvbUBv=Np5tJOYE4NSzSNc6AjsgdHqgPf7sGutBe0_mVyBA@mail.gmail.com>
X-Gm-Features: Aa3M54pum_xMV66eW3J073_8kSpnpEuSvCkxXEFXnei0NF-_7O5C3N7O_u6f-io
Message-ID: <CACePvbUBv=Np5tJOYE4NSzSNc6AjsgdHqgPf7sGutBe0_mVyBA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: m34zijhyzk63gtku436wqiqc3gcxrejw
X-Rspam-User:
X-Rspamd-Queue-Id: 981BF4000D
X-HE-Tag: 1796316455-686904
X-HE-Meta: U2FsdGVkX181x4gTJ2lo0bco29QRTmmjbqdXzPycxXNPZYnpzbP/NarxbJl11cxNA0NL6gNxKduaiHWe++fhSedSJHT5qkYGOTl8bsJYyJpT/qZTrBwrh9uGgT2WBLsRkp9r5SJ9gKT/gZ9hjutZV0saO9e9RoV6Q3LNNpatOTeq8Fu1BzSDaWaZlx7/1L9g8HFEj/RonL5w5YFGCw75AKJ7BHDtvEt+QyWTdTXCMrs896hWlIU8j0gtecXqCSAJAhspeXPOhNJltuQ5voE/pU44qLCLuaEqNeTIhDUTNUQucSBrkdPoHrIvZ9aMA1paGC9RFvFQAXZNnrtYicmJNXJqfbCmbbtDWwr+h6O+osfBMecKDcU8YA/YCEovQB3UfrolCwOS9o1tlMNZoLlo1+whtxhluz+bKF4emFqmMCFTPGwPUftbenrBESVyRjtds+Zmf3BmCol2h9vjJ9dktzVmjxABQfbOZL6sasfH8Dd9cKeMA8WcOwmFpe22lAKI/smYncSHr0QZwYQx1as+104gN1T7S5Ssc5ap3yb0t0Us7mDd0U/X2gburI3QQXL1N2lM/1i7yyvFFRBnZGw8Jiuu1oyxWtIw+Li3eJz8C0RyBHgSfeoPMps/yQttDBuVI1P4nTDJpHZiF8rdiKOhBW36/kNYN+0TfL7+hGDg/VZ+TfFQ8YQC2ZOSrKBtXzVU+dl2ePI0bSvWahuQrn4k3eC2KZkJoD2k4JmFxuiNvjzEmpVKE0uTB7thS5AEzmmTO0xX8oBb+IlidrB/2jCDtzYry0JzHjvayn99eiP9Lr2UO5416FH67yHnLxoav7hWdLdLiydh4piFOA7sqyU03G+iszb2BsZefGYKZOEPxK3kwFST/vlDL73wtfS2BqHA3h79DJgM2oAZE8rc8vKVxJ3EwaKTvOjcfwTKdvvG5tbaegX5s/56iLuGbBeK4xiMeyY3lsR97VPeDBSet0B
 QxloT7iF
 nCe9D9kgfzkgU3pDNM+FZOEHWF0zdtaAPL0fEyM8sG64owNjlwczxp4KaLPx7hkxu3g8vinThjxrfPeyp8KqRCOfXdWEI+0iN2ZMKejZfiVVwPQWv65ZaNHS/guBNHjQHZxBYNEGEbQ4INnGkPPNLuTeUy2mqYmQOohvv7/RpVt/vMeICWxUnLBWTkfBBKCOgIN540y9Emeh/R53W7n5kSunnMDlco6x6uHBtS2svZlBOxfpA9jKQ0ZX/G5ynWCuX+b2dnuY+isl5J3XahW6mrbInm7sjlBhNMu7Lop4RpSv50XczkWwC6JsUCa0++1z9lV0RgDFO6s4LPCVGvLvPGScd5L5oQPWTTpPcEMLJui+Bd7MTW3ENlOSVQog18cH5Og473AEJqyelu6fX1ZjHw6Mo+N2fGZkdTpUUTaKmhwo5n3SWkKE7/VQE4iSpJxQ67hQCff7hVpO8vU+4D3F13MvPstouNlUv1eg8fiCSpvFD2U5BMjczMGY+Q04aRZr7Ffthbxvr4qa3wV7flH+16LzaYZE+MXsjF0MvFC2QTSVy7+by9csankg6cnaOl1iUHAa37ePlJx/SKdWgQA9KlgbT6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:25=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Chris,
>
> On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote=
:
> >
> > >
> > On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.=
com> wrote:
> > >
> > > Hi Chris,
> > >
> > > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> w=
rote:
> > > > > I admittedly did not look at the individual patches yet, but this
> > > > > seems to be too invasive. I also wonder how this would interact w=
ith
> > > > > incoming vswap and swap tiering work. Seems like it would become =
a
> > > > > generic problem whenever we need to move a page between swap tier=
s, we
> > > > > have to allocate a folio in the swap cache, but we want to keep t=
he
> > > > > shadow intact and avoid reactivation.
> > > >
> > > > I feel it is too invasive as well.
> > > >
> > > > >
> > > > > Seems like both problems can be fixed if we can teach the swap ca=
che
> > > > > about a folio being added for paths other than swapin? Patch 1 re=
ads
> > > >
> > > > I am actually thinking the opposite. How about we avoid loading int=
o
> > > > the swap cache if it is not a page fault? The swap cache's folio
> > > > loading assumes it is for a page fault; there are other counter sid=
e
> > > > effects as well as shadows. If we keep it that way. During writebac=
k,
> > > > let zswap load into a folio, mark the zswap entry as writing back, =
and
> > > > submit it to the block layer. Then when the io completes. There are
> > > > two case. If there is no page fault for this entry, free the zswap
> > > > entry and you are done. If a page fault occurs, the page fault hand=
ler
> > > > can notice this zswap entry is writing back. Serve the swap cache
> > > > normally by installing a new folio into the swap cache, but don't
> > > > delete the zswap entry until the writeback completion callback. The
> > > > data on the block device is outdated (useless).
> > > > Do I miss any race condition with this approach?
> > > >
> > > > This fits into my original design where the swap cache is the top
> > > > half, tightly coupled to the user page fault. Moving data between
> > > > backends is at the bottom half of the swap entry.
> > >
> > > Nothing seems to prevent your approach: the races we (my llm and I,
> > > mostly my llm tbh) found (the slot freed and reused while the write i=
s
> > > still in flight, a second write to the same slot after a fault,
> > > load/invalidate freeing an entry under writeback,  swapoff waiting fo=
r
> > > in-flight writes) can all be fixed.
> >
> > Thanks for checking and raising the swapoff case, that is a good
> > point. I am thinking zswap writeback can just add a reference count to
> > the swap entry for the writeback and release it when done. That
> > ensures the swap entry will not be freed during writeback. Then most
> > of the races you mention for swap entry shouldn't need special
> > handling.  Swap off is different, draining the page table is not going
> > to free those swap count own by the write back. Because swapoff is
> > very slow and writeback is very fast in comparison. Mark the swap
> > device as not in use then wait for outstanding writes to complete
> > before trying to unmap the swap entry, we should be good? Can you
> > check on that?
>
> I prototyped your approach with my favourite llm to see what it takes,
> and three things stand out:

Thank you so much for trying it out. I really appriciat that. It is
just some idea or intuition I have. Thanks for validating it and
catching the fallouts.
>
> - the zswap entry has to stay until the write completes, so every
> writeback now holds both the compressed and the decompressed data at
> the same time. Since writeback is called under memory pressure, this
> is to me the major negative point.

That is a valid point; thanks for raising it.  It is addressable by
setting aside some writeback buffer space up front. BTW, this benefits
the previous approach as well (see below).

It is less of an issue than it appears because:

First of all, with the previous approach, even when you free the
zsmalloc entry. The memory is likely not immediately returned to the
system during the writeback window. Zsmalloc manages compressed data
in size classes; it will likely share the size class buffer with other
data still occupying the page, meaning the memory isn't immediately
returned to the system (fragmentation in the zsmalloc pool)

Secondly, the write windows is pretty small; after it, the compressed
memory in zswap is freed with the zswap entry.

Third, one more reason to write compressed data instead :-)

> - struct zswap_entry needs a refcount (a racing swapin must not
> decompress from an entry the completion frees) which makes the struct
> grows from 48 to 56 bytes

The write back refcount can have a max value of one or two, right? Can
we use some atomic bits that fit into the padding area of the existing
zswap entry without increasing the zswap entry size? Current zswap
struct has:
        unsigned int length;
        bool referenced;
        u8 pool_idx;
There should be room to fit a u8 for bit addressing.

> - the swap count taken by the writeback conflicts with exclusive swap PTE=
s.

That is a real issue. Again, thanks for catching it. If we use the
zswap refcount, can we count that instead of bumping up the swap
count? As long as the zswap entry isn't freed, it can still hold the
swap entry count from dropping to zero, right? I can use some help
validating that.

>
> Regarding swapoff, your idea works: stop new writebacks to the device
> and wait for the in-flight ones before try_to_unuse(), otherwise
> try_to_unuse() finds nothing in the swap cache to wait on and keeps
> retrying.

Thanks for confirming.

>
> Is this something we want to pursue? I can spend some time cleaning up
> the prototype (my LLM wrote most of it) and post it as an RFC.

Yes please. Let's address other concerns at a high level first before
diving into the patches. I think over all this is simpler and more
future-proof when we move to writing compressed data.

Chris

>
> Thanks,
>
> Alex
>
> >
> > >
> > > But wouldn't that defeat the purpose of the swap cache as the
> > > synchronization layer? We would have to reimplement that
> > > synchronization inside zswap.
> >
> > Swap cache as a synchronization layer is designed for page fault
> > synchronization, which is the tricky case to get right. That is why I
> > don't want unnecessary complexity in the swap cache. It still
> > synchronizes page faults for the write back case, independently of the
> > writeback itself. Zswap, or the swap tier layer needs to manage the
> > writeback lifecycle anyway. In your original approach, when writeback
> > finishes, it needs to install the previous shadow back.
> >
> > Another point is to consider more advanced writeback, such as writing
> > back compressed data. In that case it shouldn't need to touch the swap
> > cache at all. That is a very useful feature because it reduces SSD
> > wear.
> > I argue that keeping the swap cache off the writeback path might be
> > simpler and more optimal overall.
> >
> > Chris

