Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE11A606A33D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msQFaeB4
Received: by kanga.kvack.org (Postfix)
	id AF9356B05B1; Fri,  4 Dec 2026 08:24:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD0226B05B9; Fri,  4 Dec 2026 08:24:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E6256B05BF; Fri,  4 Dec 2026 08:24:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 70F636B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:24:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 01A5340400
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:24:37 +0000 (UTC)
X-FDA: 85506370236.30.5052327
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 618E280009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:24:36 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=msQFaeB4;
	spf=pass (imf02.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390676;
	b=HDiVYIbF36HiSxE4EYHXJCmMT078z/NrMx5gPNAJT1GVo8JA09Lx61Fca1OZBrhv0No7xi
	TRWSAFHfN1xq8uef6ANNENag8ildR1S1Gy5NDjI7LjJVzrvqGh8FWMkflOi3fQDE5+GBeI
	Qvyk69QcXCkALE8c+zBptAXbfoxVDtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zv1d+NpfSeGY+sdbMoHTG6tj455G+tu+MiMSzCwtok0=;
	b=QWvfn1uvpeIw2EUIjPKpx0bHepqHPlmzm6wCzTjbzwh1H/R8aMtAsNHNJ0+3S2grOdtNwy
	6abubEkVPWetTtL/1YKw4p63P3IGPYqgxKrjByz3FaUmUNLPvwWY7YkGCkYYmsMEC25rzs
	Tm5nz8uWA7OsH2K9pIs/Rjuy5zqhaC8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=msQFaeB4;
	spf=pass (imf02.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF449633CB;
	Fri,  4 Dec 2026 13:24:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4081F00931;
	Fri,  4 Dec 2026 13:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390675;
	bh=Zv1d+NpfSeGY+sdbMoHTG6tj455G+tu+MiMSzCwtok0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=msQFaeB42fHudOw16Uj/2Wjb6AvJI/jhSeVZ+bRpBmQ00kdRXqhss/fPodsADDbyp
	 j73gOo28uyRaN/m9cjdj7MCkv0AFue+T2sAB7L2bNRz/Vtz+rOgYf6CV3spCfjC1OT
	 SLvgSdl/22Y01/kYi4NVxQJfmuH2EF71GBB1KzO4oMn4IErwEIPdThrgq8jc17iIEg
	 qLoiHlADe9qc9AhlDxKbE/499vPMwgSJkzT3PHf68BkG8bTOxhZuLVwB7oiWdkgwjC
	 QHbDyMlMR57vH1vgnl2lPGrCeeEO8kQ7sAQtxSrSH4We5r4XcK89oiGMudv+xgv6SW
	 WPUhtEH//Bj/Q==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>, David
 Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
 <vbabka@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Suren
 Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Mike Rapoport <rppt@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Gregory Price <gourry@gourry.net>, Ying
 Huang <ying.huang@linux.alibaba.com>, Danilo Krummrich <dakr@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Arve =?utf-8?B?SGrDuG5uZXbDpWc=?=
 <arve@android.com>, Todd Kjos
 <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Carlos Llamas
 <cmllamas@google.com>, Igor B <igor.b@beldev.am>, Vitaly Wool
 <vitaly.wool@konsulko.se>, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
In-Reply-To: <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
References: <20261118-page-ownable-v22-0-d63ff73f4075@kernel.org>
 <37B6D4A8-288E-40E8-9214-EDABBFE49C39@nvidia.com>
 <871p8iue5y.fsf@t14s.mail-host-address-is-not-set>
 <3C3421E5-5B7D-42B8-ABD2-185375693D7A@nvidia.com>
 <87se0vu2ul.fsf@t14s.mail-host-address-is-not-set>
 <C1137621-6CF4-4C52-A40A-C2875D37EC6F@nvidia.com>
 <874id3vqd4.fsf@t14s.mail-host-address-is-not-set>
 <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
 <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
 <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
Date: Fri, 04 Dec 2026 14:24:21 +0100
Message-ID: <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 618E280009
X-Rspamd-Server: rspam03
X-Stat-Signature: hbqg6k9srt17cstfdxyca9s4ytthwxf8
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796390676-312566
X-HE-Meta: U2FsdGVkX1/i7nNxtsywB9CC5a9tOWn3zwlIgNe+3WhZ6Vhi3ySh5iAhDczgTdGxldarJvt9swSsIbDDWISiDOpRLvC5mXEk8Ev18pSz6Xp+T/fkTVcAiHWYO/yngHPMjesX9bpc9AVHutlVU4qUMkkYwhE9ENLh7PXGXyVg/myicw4oEuiyi25SILXrcC8ApdLwYV7HKZTdCCmf6pAZcZgxEweNYro5g9aSLZGuLrtXpnzECNWc301nCAjJZJ4aIRwpMoTwQYiLDOe8tj6e6DEJVG+A1AL8fRVtKSRU53sq9l7s47zE4n62uZ329ebEs1bsmrlovKGy7Ffaeqx3lf8Xiyv50tpDogAAolkNmVWtqUKH2vQQ3H9rUEGctBjK1Qm8bQf/assY8LtSD/2SPnoih9OmA+1yVnQjag6LpsO8rmAj8Z974ajJ4+Ok8SK5m/uuOZ9GOpZAKtq4cjSy9xex2hHwgXyg8Rh9v4H5FNfzsX0FYdUA8YeXm4yu6zgcfuilH204SG4PmXawZILINdDpU6/+Y1w2cDhIUNS23tFj4ITVc5h67jMJw4ze3w0/r04Wlx4x1mkNtgrupOrMn9uN7vxuXXApnkTioPX5wVTmcIufVRBpWGCm4BFqNlCMUc7ThPBWjZ59H0SKGZ1wOerQG45eTZQyjV5DIbpsQ8Q3qHbdDFF8bZcGeTGjXZoo676Y0VnUQVnu+0cIo8LybpDykxlYnzSnUKUeJf+JYh3oHOvdD9AH3rsNhHDE0md0FOk9SIX2zetJRX2rergpK0kGLOIE/PWgo/BySSz3GIW/Exi6B/eN3xDA6h4U8+dHqXisDsv7aPo8FMwwsgYe0JGqX+xxpBGn2agglDjY0tpFpQCBD2mn4LbA/sny5MMqx8PV9V7cMPqW2WVFTEqfduRUdDDt9DC68oGR+bhB6IuUjvVW4Rx011NFFcUjQytnz7B5G/MXJbEk3q4tpa/
 qMNw+0J1
 qcWktFJZ4ApiMM0l+/BdLIRI746Y/M44nDeS3337J4YJWUjwjgnO9twAFJu22XlJTnA89kWhbpySK8uKrnORvp/44HzHuRl+bFH4TYCfQaLyGlpKyoWA6XenkPxiiyPYP8P52N9HuGKYdU6bqALsq7JkO1Q3MoAEfNF9sE7jjwXfjrXi5+ii2QrMcxrK4r9ZODToPV59i94VP/3QYTy2R4vsYEufvHZxfiCZt+dRcbwRHmsOfIiTafyRJMazSXSc9/Xz135z6F/Ecgi2B3JABRFMlmsNHX7nOhnZS/a1UQGGrcOCASvyWNtkf3rg1ZAOOEa8p1FeEwDab8if4hRRly27acxQc/Ejw7TCBDmEu6uDsU7OZWjyE6R3Qs97Dy3DVVLd12koTo8GEblSUMMUu5BheCFXvzlPDp3p92Ep3IJZN3MUzxkn4a6IJttt6UMGXHl3WXGYAc14hKpHRnRKP7dpK9vnZRIvZix/cW+SLtDvUReEDBuoidxenyFCXtckLcYl5b94FGTnU6nMS6JQDWSlUOokA1XdXefWR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zi Yan <ziy@nvidia.com> writes:

<cut>

>>>>>> - Pages used for backing storage like in the null block driver. These
>>>>>>   are modeled as `Page<Exclusive>`.
>>>>>
>>>>> null_alloc_page() uses alloc_pages() and gets refcount =3D=3D 1 pages.
>>>>> unless you mean struct nullb_page.
>>>>
>>>> Yes, the C null block driver uses reference counted pages. The Rust nu=
ll
>>>> block driver implementation will use frozen pages. Matthew suggested
>>>> this approach.
>>>
>>> This worries me, because
>>> 1. willy, David, and I have been talking about a new page type for
>>> device allocated memory to separate it from rmappable folio (anon
>>> or pagecache folios) and this using frozen pages is different;
>>>
>>> 2. it introduces a new long-live frozen page (exclude zone device memor=
y), whereas existing frozen pages without a page type are either transient =
or
>>> marked by PG_hwpoison. The transient ones are
>>> a) PCP pages,
>>> b) compaction=E2=80=99s cc->freepages[],
>>> c) temporarily isolated free pages.
>>>
>>> I am not sure core-mm has code properly handles this new long-live
>>> frozen page. At least, page_is_unmovable() used by memory offline
>>> needs to handle this kind of frozen page, since it assumes
>>> frozen and untyped pages are free or about to be freed and can lead
>>> offline_pages() looping on them. See commit 213268869301f ("mm:
>>> page_isolation: do not take slab pages for free") for more context.
>>>
>>> David and willy, what is your take on this? Either we assign a
>>> page type to Page<Exclusive> or still uses refcounted pages.
>>
>> If this is the wrong approach, I can just as well use the refcounted
>> page underneath. I picked the frozen one because of Willy's suggestion
>> on an earlier version of this series.
>>
>
> I talked to willy and David in today=E2=80=99s THP cabal meeting about th=
is.
> The consensus is that in the memdesc world, refcount should be only
> used by userspace memory like anon folio and pagecache folio and
> other kernel and driver allocations do not need it, unless there
> is something special. But we are not there yet.
>
> To get to the memdesc world, we need to understand why drivers want
> to use alloc_pages() instead of kmalloc(). kmalloc() can return
> up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
> Rust chooses Page as a data access abstraction? Maybe we should
> discuss this in LSFMM.

The concrete reason for rnull to use page allocation rather than kmalloc
and friends, is that this is what C null_blk does. rnull is a reference
Rust implementation of null_blk, meant to facilitate an apples to apples
comparison between the same functionality implemented in two different
languages. If we use backing memory allocated via a different allocator,
the comparison becomes less useful.

Best regards,
Andreas Hindborg



