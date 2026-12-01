Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87AD6606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nek220Wa
Received: by kanga.kvack.org (Postfix)
	id 6C73A6B05B5; Tue,  1 Dec 2026 05:36:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69E3C6B05B6; Tue,  1 Dec 2026 05:36:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58CDE6B05B7; Tue,  1 Dec 2026 05:36:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 231D86B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:36:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5FB15C0E0B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:36:17 +0000 (UTC)
X-FDA: 85495059594.16.B6725D2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9F93C120006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:36:15 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nek220Wa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796121375;
	b=SqThiYB/Ja4e5E+H9c6G4+dD388b9rv7R2ZDp1HJORQHCoxKggP19glFOQQPTsUAu69/WQ
	l74rnLwmA6VoxzIKGO1bRU6dLCbSZ1BfYU/AxtyJLpHrNdgV5YbJtfRjVXcq9SQlHJ7JIh
	Ew9ldpoGPJ6sTDwMbNVS+HVK2mpY51M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796121375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hYpzudRFk1kAW8PCoPcDfxuz7FOaIGbtqj+hgLRcjjs=;
	b=ru3ZEmjYO5Taj1aeO4Tg9iwIRueBq3VJh2ur06BX5YspSF1s5tVvYc2+ZHzEh5rGrlM3Iz
	UnDwIrUNyGzcIF2UQJCwt/75GvHjjFcHg40r/Fgb890RpTgR0ZwCs7rjTdpvc8dH2lKJOr
	HFjL1XTzHS02v6Z6rnC8puk2bkOyxaI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nek220Wa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBB6B4118B;
	Tue,  1 Dec 2026 10:36:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8CC1F000C1;
	Tue,  1 Dec 2026 10:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121374;
	bh=hYpzudRFk1kAW8PCoPcDfxuz7FOaIGbtqj+hgLRcjjs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Nek220Wa51hNPVp/aNlw0fH+8pZLjp76mVDvlW9F9BZBoKrxK/Zay0QN4xZbKAgI/
	 0khs5Plp4mSEy4FVDkbG67h/90WpBiTX0Lm2VVLMzDar4XesEt6crJU0eVUksNJXZj
	 w4pTAzwE4iEHsACV7w0fzpE+X18FQvUAvjwTXL3RYNCYbK0m5HFjIeTH+IbxO0eDiG
	 YX0sWkFxrFdTB/fbiZJwYYIHgGdi39Y89B6WMulf4IMMUVjXLpkG/lPj8E6gOaXNFC
	 1Q0K5eF2KTE4JGjAbCvxv48hKRNiG5kryEQyoIpK6KrPvHsmjQQU9jOnUrH5syeyfq
	 LcD+pvWMNJBXw==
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
In-Reply-To: <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
References: <20261118-page-ownable-v22-0-d63ff73f4075@kernel.org>
 <37B6D4A8-288E-40E8-9214-EDABBFE49C39@nvidia.com>
 <871p8iue5y.fsf@t14s.mail-host-address-is-not-set>
 <3C3421E5-5B7D-42B8-ABD2-185375693D7A@nvidia.com>
 <87se0vu2ul.fsf@t14s.mail-host-address-is-not-set>
 <C1137621-6CF4-4C52-A40A-C2875D37EC6F@nvidia.com>
 <874id3vqd4.fsf@t14s.mail-host-address-is-not-set>
 <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
Date: Tue, 01 Dec 2026 11:35:50 +0100
Message-ID: <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: imjff4o4d6oy3w1qggrxmpdg7mzwh3ux
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9F93C120006
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796121375-326676
X-HE-Meta: U2FsdGVkX18vzyLFCNZM2TeGGf1jEndqWACw+sSmLAP4c74ftTngJwtvcgIPLVb7iGeEhyZvc+lB2hW6tiJI5w/1Jk2LUp/PFhbFhuV0G9so9+W1dnk5/83wTcKzL5HDzxPb0+FTmjY34AZO5FNzZpn63pZXCPuc0nCCcyp/tT6aaxIwLPGV7QIH4ekJa28mowCfLslPIdDXbC+GhzdQ6spOQZg3+lMXi8L3mA44eKrdod8T3EOzH8z0Rb+ylL5HZNuBAdiX1obGMiXfHmUIuh1fdRQW2NpaatVj6Fz9Z3Tic2qtcRDaF19lfI6NaiKMcekFxKJZbB1DonHCEf44dAPQ/gHmnrD38fx37F/f9NhhTSWh2vCsew2ViQPRpDhNIej6UJAYNujFFFaRvl6b1lIDFb0S2vLvy7F8VE0+YZaA2B17ZD5zJ546K6vjTOr/OzAOYxxJeDekWKhXV/OXQKyRJoUJ+2seRiJs0MGme697RNXI0WmyKQpYCn3NBEbWPJNqjgqIKJy3VdtrZqwz2jEpcepq+hZmTRgcTXpocz0Aop8ed14Kvdl4WwlR+BOOlpg6UonZTHpOVqTmW+jEiA95VvkEOaIM6pZv0lOjc/9TQyHkp43mFB1uDyvxr5FM4LWtG9rTvvGuwmkYhAZipmq2XE/nGVT3mIB0FRe97CNxWeiyChNiThVqJNvIn3QXmIav+L7umVefTkIYiO0Unz6EtDYYZhvK840MPKPvQOatKSJewKoQqAUooEk3AzZnX7dUim/E21tFHJcd2ymnu3T+iRwS77k7Az5yfB6slsN/rOS7Dab8NjH6COeJjQQ3WvdjsVfuvLZP5cpcsL2+bvxpym/qkfuwYE12pvHQKvuvYa15Jo/SSnAVuPz7WXyZoIzSpOFQY/c5zFSwP8x1gIHh93AHDhltsHHLQx9lt9eZmZUMPVut1x1vKUzBta4mvSwEgcP6Pl/X/U3U0SH
 oDXHEcQM
 48kOn4Kf4eU6aN2RykgzVM3HKg041AqeXwNqoSelZs2vtCnggSiWi4+aB+/wRShMdhbwSRX4AYku/cxGrK/glnYW3/CR4RfrgBYihQSFh9BNp/HLoy2EJIEjYGirK0dNlXsSTu54zgmLMIOHjEIqmgOu5yzQUtX8BnU9DI9QcE2aZarnfTvuNYDgDDRp03ODzpKPzkF4qLKOBbx+Z9cu2C1hYXteo1EOqRMZA1v8gmdPuo/tmSZLlViwy9fIzWXCq9Wld+lIyCQ3FqcV6qkEmz07UIfYhfr8hZqufkFiASW+r846k/mrocYhTZcRzShZ0XikLmXXdR2ow0ZAAgqs/U1vfEVzLBf1iwTQBgfQ4hwaZlu3g+daowpEyxwFeZpWdTndnXVeWlNuaRoDZJCWsLBJBAIi0SDzFFksbs7X8mwz/WvFd5RFKyb/rtALLnzjNnHtRlEfDXplli2p5ju3M/Jpt+g/TNnOy1yhD+raIBHIKT3m+3l7bz4Hi2daP1Gxy9f0Yz+MLZIZHRSzYAYPRvEvqnJkMeO8Ommv9oEVN0m/CLdW1QXtxkUnM5pu2aJE5LtcgODHdNImfs9mVAmotFjCNeWY+3gtIsaBB+XvkHbJHL93NNbebguKDKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zi Yan <ziy@nvidia.com> writes:

> On 26 Nov 2026, at 5:28, Andreas Hindborg wrote:
>
>> Zi Yan <ziy@nvidia.com> writes:
>>
>>> On 20 Nov 2026, at 7:03, Andreas Hindborg wrote:
>>>
>>>> Zi Yan <ziy@nvidia.com> writes:
>>>>
>>>>> On 18 Nov 2026, at 14:34, Andreas Hindborg wrote:
>>>>>
>>>>>> Zi Yan <ziy@nvidia.com> writes:
>>>>>>
>>>>>>> On 18 Nov 2026, at 11:18, Andreas Hindborg wrote:
>>>>>>>
>>>>>>>> Note: The page patches were part of the `Ownable` series [1] until=
 v21.
>>>>>>>> This series continues the version numbering of that series, and it=
 depends
>>>>>>>> on v22 of that series for `Ownable`, `Owned` and the split of `Ref=
Counted`
>>>>>>>> and `AlwaysRefCounted`.
>>>>>>>>
>>>>>>>> Not all pages can be treated the same way. A page allocated with
>>>>>>>> `alloc_pages()` is managed by the page reference count, and kernel=
 C code
>>>>>>>> routinely takes its own references to such a page. A page owned by=
 the
>>>>>>>> slab allocator must not have references taken to it, but it can st=
ill
>>>>>>>> show up in places such as a bio vector. A frozen page has a refere=
nce
>>>>>>>> count of zero and is exclusively owned by the party that allocated=
 it.
>>>>>>>>
>>>>>>>> A single `Page` type cannot describe all of these. This series mak=
es
>>>>>>>> `Page` generic over a sealed `PageKind` that describes what is kno=
wn about
>>>>>>>> the page:
>>>>>>>>
>>>>>>>>  - `Page<Base>` is the base kind. Nothing is known about the page
>>>>>>>>    beyond the validity of the `struct page`.
>>>>>>>>  - `Page<RefCounted>` is the default kind. The page is managed by =
the
>>>>>>>>    page reference count, and `Page<RefCounted>` implements
>>>>>>>>    `AlwaysRefCounted`.
>>>>>>>>  - `Page<Exclusive>` is a uniquely owned frozen page whose data ar=
ea
>>>>>>>>    follows standard Rust aliasing rules, so the data is available =
as
>>>>>>>>    `&[u8]` and `&mut [u8]`. It is handled through
>>>>>>>>    `Owned<Page<Exclusive>>` and is the first in-tree user of `Owne=
d`.
>>>>>>>>  - `Page<Frozen>` is a frozen page whose allocation is uniquely ow=
ned.
>>>>>>>>    Unlike for `Page<Exclusive>`, nothing is known about who access=
es the
>>>>>>>>    data of the page, so the data is only available through the uns=
afe
>>>>>>>>    raw accessors.
>>>>>>>
>>>>>>> Why do we need to allocate Page<Frozen> when we can allocate Page<E=
xclusive>?
>>>>>>> To me, Page<Frozen> is an observed page state from a non-owner point
>>>>>>> of view.
>>>>>>
>>>>>> I'm not sure we need it, which is why I added this note:
>>>>>>
>>>>>>  This currently has no users, but I add it here for completeness. Le=
t's
>>>>>>  discuss if we should keep it or not.
>>>>>>
>>>>>> The difference between the `Page<Frozen>` and `Page<Exclusive>` is t=
hat
>>>>>> `Page<Exclusive>` has stronger invariants. Namely that the (physical)
>>>>>> memory region of the page does not incur data races, and that the pa=
ge
>>>>>> not in highmem. From a Rust point of view, this allows us to obtain a
>>>>>> reference to the page contents without jumping through any hoops.
>>>>>
>>>>> But access to memory region of the page is associated with page table
>>>>> mapping or IOMMU mapping (for device, and I assume devices are access=
ing
>>>>> data via virtual addresses instead of physical addresses to avoid fur=
ther
>>>>> complication). It seems that you are trying to use page refcount =3D=
=3D 0
>>>>> to infer that no page table mapping exists for the page. But how about
>>>>> kernel direct map?
>>>>
>>>> `Page<Exclusive>` has the invariant that it must not be in highmem, and
>>>> as such is always accessible in the kernel virtual address space. As f=
ar
>>>> as I understand, this means we do not need `kmap_local` before accessi=
ng
>>>> the contents.
>>>>
>>>>> Anyone with struct page can use kmap_local*()
>>>>> to get kernel direct map and access the page content. kmap_local*()
>>>>> does not reject frozen pages.
>>>>
>>>> `Page<Exclusive>` is a unique handle. Nobody can get a hold of the
>>>> underlying `struct page` to perform mapping operations on the page.
>>>>
>>>
>>> Right, but if kernel direct map exists, how can you claim
>>> =E2=80=9Cthe (physical) memory region of the page does not incur data r=
aces=E2=80=9D?
>>> At least, =E2=80=9Cassuming no one is accessing the region via kernel d=
irect
>>> map=E2=80=9D could be added.
>>
>> I think I see the disconnect. Let me see if I can explain.
>>
>> In Rust, when you allocate memory that is not reference counted, you get
>> a handle to it. In safe Rust, you are the only one with that handle. The
>> type system makes sure that you can only write through this handle if
>> you did not share it with anyone. All this is ensured statically, and
>> the handle compiles down to a pointer at runtime. `Page<Exclusive>` is
>> such a handle. Assuming absence of unsafe Rust and C code, the allocated
>> memory is race free.
>>
>> In the kernel of course we have C code and any thread in the kernel can
>> access any piece of memory mapped into the address space, including all
>> physical memory via the direct map (assuming no highmem). But that is
>> not how we generally write software. If we want to access the contents
>> of a frozen `struct page`, we will get the pointer to it from somewhere,
>> probably an allocator. Probably we will call `alloc_frozen_pages()`. And
>> assuming the allocator is correct, it will not hand out the same page
>> twice, at least not until it is freed first.
>>
>> So the page backing `Page<Exclusive>` comes from `alloc_frozen_pages`,
>> and since this function will not hand out pages that are already in use,
>> we can claim that the page contents is free of data races. If this is
>> not the case, there is a bug in the kernel. Pages handed out by
>> `alloc_frozen_pages` should not be in use.
>>
>> And because of the type system, users of `Page<Exclusive>` can only
>> write the page contents if the compiler can assert that the handle is
>> unique. This is called an exclusive reference, or a mutable reference,
>> in Rust.
>>
>> They `Page<Exclusive>` type makes sure that the page cannot be used in a
>> way that would cause the page contents to incur data races. It cannot be
>> inserted into a vma, for instance.
>>
>> So the guarantee comes from ownership of the allocation, not from mm
>> preventing direct map access.
>
> Thank you for the explanation. It matches my understanding. These Page
> types would only concerns about Rust side, assuming C code respects
> the exclusive ownership.

Yes.

> My point is that this assumption should be
> written in the comment for clarification, so in the future when a bug
> appears, one will check C code directly. Or this assumption is implicit
> since Rust type system guarantees the correctness of Rust code?

Yes, the assumption that C code does not break Rust type invariants is
implicit. Calling C code is unsafe and requires explicit markers (the
`unsafe` keyword). The kernel Rust style guide requires safety comments
at such call sites, explaining why a call to C code does not break
invariants.

>
>>
>>>
>>>>>
>>>>>>
>>>>>> I do not have a user for a frozen page without these invariants, but=
 I
>>>>>> would assume there are use cases?
>>>>>
>>>>> For the above reason, everything is Page<Frozen>?
>>>>
>>>> Pages that are part of user space process vmas are not frozen? We see
>>>> these in system calls for IO.
>>>
>>> Sorry I was too vague. I mean Page<Exclusive> and Page<Frozen> should
>>> be Page<Frozen> given that kernel direct map exists. Strictly speaking,
>>> Page<Exclusive> should be pages allocated without kernel direct mapping.
>>
>> It is OK for the pages to be direct mapped. In fact I think they _have_
>> to be, otherwise we would not be able to access their content.
>
> OK. Should this be documented clearly in the comment?

For `Page<Exclusive>` we have in the invariants section:

  - The page is not a highmem page, so its data is permanently mapped in th=
e kernel address
    space.

We can make that more explicit, maybe:

  - The page is always mapped in the kernel address space as part of the
    direct map.

>
>>
>>>
>>>>
>>>>>
>>>>>>
>>>>>>> In core-mm, a page is frozen, when its refcount =3D=3D 0. The code =
looking
>>>>>>> at the page knows the page is exclusively owned by others. If the c=
ode
>>>>>>> allocates a frozen page, it will not check its refcount, because
>>>>>>> the code knows it has the exclusive ownership of the page. To refle=
ct
>>>>>>> this, the code calling alloc_frozen_pages() should just get
>>>>>>> Page<Exclusive>
>>>>>>
>>>>>> Is it always the case that users of frozen pages will use them in su=
ch a
>>>>>> way that they can guarantee no races to the page contents (physical
>>>>>> memory)? They cannot be mapped for DMA access or anything like that -
>>>>>> that always requires a refcount?
>>>>>
>>>>> See kmap_local*() case above.
>>>>
>>>> Right. Both `Page<Frozen>` and `Page<Exclusive>` are guaranteed to be
>>>> the only reference the underlying `struct page`, and so nobody can do
>>>> mapping operations from under us. The difference of the two is that
>>>> `Page<Exclusive>` provides guarantees about placement out of highmem a=
nd
>>>> no races on the page contents.
>>>>
>>>
>>> Sorry for being pedantic, but IMHO =E2=80=9Cno races on the page conten=
t=E2=80=9D is
>>> too strong. LLM tells me, let me know if it is wrong, that DMA map
>>> code does not check page refcount and currently gives a dma_addr_t
>>> for slab and kmalloc pages, which are frozen. This means a Page<Exclusi=
ve>
>>> can be mapped via dma map C code. What is the plan to prevent that?
>>
>> `Page<Exclusive>` cannot be mapped for dma with safe Rust code. We use
>> the Rust type system to ensure this. We use different types to express
>> different capabilities.
>>
>> (Future) Rust DMA mapping APIs may not take `Page<Exclusive>` or
>> `Page<Base>` as arguments.
>
> Does this imply that Rust code does not and will not hand this page to
> C code?

Yes and no. Rust code can hand out a pointer to the `struct page`, or to
the page contents, if it can guarantee the invariants are upheld. In
practice, doing so would require an `unsafe` block to call a C function,
and this would require a safety comment stating why and how we guarantee
that the invariants are upheld.

> The claim should be restricted to Safe Rust.

The claim should always hold. But the compiler will only assert it
within safe Rust.

> Especially for
> =E2=80=9CA Page<Exclusive> ... Thus, the exclusive ownership of the page =
is
> upheld by the kernel, and not only by the Rust type system.=E2=80=9D,
> core-mm does not uphold the exclusive ownership of the page, since
> a frozen page just means no one else can take a reference on the page.

I understand. I agree this statement is wrong. I will make sure to
correct it.

>
>
>>
>>>
>>>>>
>>>>>>
>>>>>>> and if the code encounters a Page<Base> and finds it has no refcoun=
t,
>>>>>>> it should convert it to Page<Frozen> or there should be a method
>>>>>>> that accepts PFN and return Page<Frozen> if the page of the PFN has=
 no
>>>>>>> refcount, for PFN walkers.
>>>>>>
>>>>>> We can add conversion functions, that makes sense.
>>>>>>
>>>>>>>
>>>>>>> =E2=80=9Cthe data=E2=80=9D mentioned in Page<Exclusive> and Page<Fr=
ozen> is struct page
>>>>>>> data or the data in the physical frame pointed by Page<...>? If it
>>>>>>> is the former, is it better to use metadata?
>>>>>>
>>>>>> I'm referring to the actual physical memory region that the struct p=
age
>>>>>> describes.
>>>>>>
>>>>>>>
>>>>>>> I am new to Rust, so feel free to correct me. Thanks. :)
>>>>>>>
>>>>>>
>>>>>> I'm new to mm, I really appreciate your eyes on this.
>>>>>
>>>>> Do you mind describing the high level workflow around Page in Rust?
>>>>> From my point of view, exclusive page content access is more related
>>>>> to page table (including IOMMU page table) than struct page itself.
>>>>> struct page ownership is more about the metadata stored in struct
>>>>> page for physical memory maintenance.
>>>>
>>>> Just as in C code, there are many workflows around `Page`. Three main
>>>> ones I have seen in Rust code are:
>>>>
>>>> - Pages that are part of io buffers during a syscall. The pages are
>>>>   mapped in at least one user space process and the kernel may want to
>>>>   read or write from/to them. These would be `Page<RefCounted>`.
>>>
>>> Is RefCounted too broad for this? A refcounted page might or might not
>>> be mapped and a mapped page might not might not be mapped into userspac=
e.
>>> Is UserMapped more descriptive?
>>
>> I think for the invariants we put on `Page<RefCounted>` it does not
>> matter whether the page is mapped or not. The fact that it _may_ be
>> mapped is enough. If we need to figure out whether a page is mapped or
>> not in order to give access to particular functionality, we can add
>> another type for that. This pattern is some times referred to as
>> typestates.
>
> Got it.
>
>>
>>>
>>> FYI, I am working on adding PG_folio to distinguish user rmappable
>>> folios from general mapped pages. In terms of pages mapped into
>>> userspace process, they can be either rmappable or vm_insert*()
>>> into userspace.
>>
>> For now we do not have any infrastructure for handling folios in Rust.
>> We only handle order 0 regular pages. But I imagine we will need it
>> eventually.
>>
>>>
>>>>
>>>> - Pages that hit the block device driver API via the block layer. These
>>>>   can be anything, so we model them as `Page<Base>`.
>>>
>>> Even they can be frozen without a refcount?
>>
>> Yes. Quick robot overview on v7.4-rc2 (I did not verify all of it):
>>
>>   Kernel buffers from kmalloc() live on frozen pages (refcount 0). The
>>   block layer turns such a buffer into a bio_vec with plain
>>   virt_to_page() and never takes a page reference, so the frozen page
>>   ends up in bi_io_vec unchanged.
>>
>>   1. Where frozen pages come from
>>
>>   SLUB allocates the backing pages for all slabs as frozen pages:
>>
>>   - Normal slabs: mm/slub.c:3379-3384, allocate_slab() =E2=86=92
>>     alloc_frozen_pages() / __alloc_frozen_pages().
>>   - Large kmalloc (bigger than KMALLOC_MAX_CACHE_SIZE):
>>     mm/slub.c:5474-5477 calls alloc_frozen_pages_noprof() and then
>>     __SetPageLargeKmalloc(page).
>>
>>   So every kmalloc()'d buffer sits on a page whose _refcount is 0,
>>   whether it comes from a slab or the large-kmalloc path. The pages are
>>   freed again with free_frozen_pages().
>
> There is a caveat here, __SetPageLargeKmalloc(page). It sets a
> page type to the frozen page. It helps one check page ownership.

Ok.

>
>
>>
>>>
>>>>
>>>> - Pages used for backing storage like in the null block driver. These
>>>>   are modeled as `Page<Exclusive>`.
>>>
>>> null_alloc_page() uses alloc_pages() and gets refcount =3D=3D 1 pages.
>>> unless you mean struct nullb_page.
>>
>> Yes, the C null block driver uses reference counted pages. The Rust null
>> block driver implementation will use frozen pages. Matthew suggested
>> this approach.
>
> This worries me, because
> 1. willy, David, and I have been talking about a new page type for
> device allocated memory to separate it from rmappable folio (anon
> or pagecache folios) and this using frozen pages is different;
>
> 2. it introduces a new long-live frozen page (exclude zone device memory)=
, whereas existing frozen pages without a page type are either transient or
> marked by PG_hwpoison. The transient ones are
> a) PCP pages,
> b) compaction=E2=80=99s cc->freepages[],
> c) temporarily isolated free pages.
>
> I am not sure core-mm has code properly handles this new long-live
> frozen page. At least, page_is_unmovable() used by memory offline
> needs to handle this kind of frozen page, since it assumes
> frozen and untyped pages are free or about to be freed and can lead
> offline_pages() looping on them. See commit 213268869301f ("mm:
> page_isolation: do not take slab pages for free") for more context.
>
> David and willy, what is your take on this? Either we assign a
> page type to Page<Exclusive> or still uses refcounted pages.

If this is the wrong approach, I can just as well use the refcounted
page underneath. I picked the frozen one because of Willy's suggestion
on an earlier version of this series.

I appreciate all the input!

Best regards,
Andreas Hindborg



