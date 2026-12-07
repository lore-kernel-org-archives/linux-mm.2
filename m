Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BBA3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTmDulwX
Received: by kanga.kvack.org (Postfix)
	id 114326B05B0; Mon,  7 Dec 2026 05:55:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C4566B05B2; Mon,  7 Dec 2026 05:55:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF4806B05B3; Mon,  7 Dec 2026 05:55:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C5C7E6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:55:53 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CB265140874
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:55:51 +0000 (UTC)
X-FDA: 85516881702.21.69430A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 314DFC0015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:55:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LTmDulwX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796640950;
	b=q13KsKHlnOKY6t+9lF3DXAHlSeDpQlh7tt+M2Tc47pqWvlPkMtSBrbvjDTFGnqaVmT7RMD
	Xc3PMvxfBp033hZwvn0iI4tjjEf5kxoE5O3eLnegR0Snb1fasCYQct6BjYAi2OR1PGUxMf
	9Sf7TG/WIR3taUf3gSCMlxlEtC6nlNY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796640950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TbDMllwuwhvLcARsTo5uZZH0Gr5tNOS9LNzJ4PjNpUQ=;
	b=6p+C38w2OAfveXZfJ+d2eNJN8qAertRwIe3/xJbwzMUBVRykSo/+H7+hriLlcXlwdOvm04
	sQK3opTaZAEog5gWaqXSEJQl+t/2LFJ43+yb3C+2zWF+b0a+9OnepauOa8ZXQBnv4xATnZ
	9x/kdjTdNPQK1e3Hj3DCyGodIqTHPtA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LTmDulwX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1807A615E2;
	Mon,  7 Dec 2026 10:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8381F0093B;
	Mon,  7 Dec 2026 10:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640948;
	bh=TbDMllwuwhvLcARsTo5uZZH0Gr5tNOS9LNzJ4PjNpUQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LTmDulwXzMSEC4ZPBUPK8aioFmIaqRSYYXt4B8mYNxdnst5FBL2zJcG9p/7ly+vOU
	 daWW6SXaBbAETlzEJ2GaD5ReW3GN0LCa4n9oJ1JusTvLUtSdDUhjOFULkFXuRnqXic
	 3WSksTbR8eJXAzcvrEdOAbcO2zTw41lnf2hjVZRoTyWhnmX/axiloLQUwcbs0G7KWU
	 t6uhJlMoIUwoKIivBprOjdcNkuq8N+CuYA9QdSJtNYT/5OFxHsMe3eqSQWySzDjYiY
	 1VsiL+pR6XUPfMs0JMHvn6Fk6dbGhaaor/p5jE9ir3Yw4DLYt9oo9Gjhl/4Bj9NyS8
	 b6bLMHbIJbEKA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Wilcox <willy@infradead.org>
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
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, Jens Axboe
 <axboe@kernel.dk>
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
In-Reply-To: <410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org>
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
 <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
 <410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org>
Date: Mon, 07 Dec 2026 11:55:31 +0100
Message-ID: <87cxrd5pi4.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6qt1rh6fgyedyu57azexchdqwzswb6fy
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 314DFC0015
X-HE-Tag: 1796640950-82923
X-HE-Meta: U2FsdGVkX18NEjVU+E+N3+aZiJLZNivuaiWaEeKoaD77T05NuPwgc5uZIYxVCtBS0Y/3T/8DtuTNfVvKkQhErRB9nfg9NUr/wzVtg1lwAM5nSk1y8dVIvevsSieRv1xh6DStmzDnR8Vob6toqEFMSwvlAVhzldjuu4zJ74uORm4JSkeGY1LFjz5LuVEr9H2ZuPXpPVz8NOHyUuLD5kz0mGiRnZDwQ2uVRQzApe98TkQGTVwkPXF3eZEwXg71F6AXwzIcwZJlC2W2aO/z9gJ+VJJJqznzB7GBnWELT23VHL2WPE10jrL0eb1ZLeSPEoS/OJru7pI163aIVOBsqojq57WVkRP/z4FxaURUiIujeFMY4H114uBQvinz0+otJonPmILRqTjJPJC77xzhqSD9CIu8h+rzm/y8VuXQyVOy8Xt+GFe1pvLBMfqjYN19KJubp+JwgnxX9Rd6H5F4M5sGbVaYNkgkTDUbLbuv+7ZgnMrRmlAhWFVOX02g903MLG31EB3J6GISsMfsSbck2TMbjaMGzSLkgWxeDXfIMtLMBMW60s66xFX6P1YSt2OSraylFKeYh+NFef0a10mdtgisWrxqAbw3mROX3fzmXMFcz1Iy16wXbA8VxaOrUG5OpizU4CghzJmj1SPMiegkw5qNfxxY2TNPDkUcv+FpbfoU9isqrVe9GZwY9EpHobENPf53C3YKOEg88DZKrk2NqxgXPKXPkBLoRtOToeVQ+AUJ2OoMyc09+34iSKY9UNpwizRKJvvMfXRfIbk/ZYjMWBT2IgnhLFJIy7mRCAWP91w9uR7O1/WegxcvLVEPqlnr7WMYJK3+Xsod2+xYd+4O5ymFQtx+78VlkAXK2acUP8ox60zUX35dii98MVxLmqQHfPv4RG5NDJyzN87AkJvKYNPHSR24zdo9aQVX1QgDl9tLxHcUuwF4uA6nJQS+OEsOxpF2xDJpuwWiMW+LYD447TF
 pkh8NK64
 0QP8LU9elhOagXdNm7awk/EwFIK+gy32TobggM7/oo+m76xoH5mcL737qoNn/U0RVO8ocOlcef7zKt/8aKpwp0pynFMqwy3vBsQ5VFUGNW3fsVgodI8Y1421i2AV89GBIVWbLCUXvYGg09K/eiTzXsVkhduPWyHdjeY0+DlLwjSsxUiqZPezMYsriQ84JtWr3pMw/oGrhgck9bj+B+ia8mZPf6PsA+mcm+UZWQswGD3hRvmXo8djWK8svIKTaYZxLK1bCD94u1GldjLCxJPZDI4ZWWTKOXm+3fsrKD+/5powDGuVuPG4mnnZ8eSGu5KC9R4yJV9QAkddZaV1rkWmRi8aCt9PXn0UGcirULDhhj9HAd/pUApDNsbNhvKsRIaG4TcDTagXg9jp5BlL2W6w+xlvuO0QvCQwvnu/V31KgSqRh/sOhLrNUvlBowQ5jThAeLzLDN3GwYmunVLqyiVWdVKptP70T2k5L7IsN+UAvSrpqUylrw2fSg9oGU2Byj/27Zy7K6p+6ZSjVu3pvnCvBMPDwkMN5fZf6BlH8lpFwbgvo3S5LK5K69t7q8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/4/26 14:24, Andreas Hindborg wrote:
>> Zi Yan <ziy@nvidia.com> writes:
>>=20
>> <cut>
>>=20
>>>>
>>>> If this is the wrong approach, I can just as well use the refcounted
>>>> page underneath. I picked the frozen one because of Willy's suggestion
>>>> on an earlier version of this series.
>>>>
>>>
>>> I talked to willy and David in today=E2=80=99s THP cabal meeting about =
this.
>>> The consensus is that in the memdesc world, refcount should be only
>>> used by userspace memory like anon folio and pagecache folio and
>>> other kernel and driver allocations do not need it, unless there
>>> is something special. But we are not there yet.
>>>
>>> To get to the memdesc world, we need to understand why drivers want
>>> to use alloc_pages() instead of kmalloc(). kmalloc() can return
>>> up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
>>> Rust chooses Page as a data access abstraction? Maybe we should
>>> discuss this in LSFMM.
>>=20
>> The concrete reason for rnull to use page allocation rather than kmalloc
>> and friends, is that this is what C null_blk does. rnull is a reference
>> Rust implementation of null_blk, meant to facilitate an apples to apples
>> comparison between the same functionality implemented in two different
>> languages. If we use backing memory allocated via a different allocator,
>> the comparison becomes less useful.
>
> We don't want people to work on raw pages, especially not in new driver c=
ode.
>
> At some point pages will stop having a refcount and other fields. Anybody=
 that
> needs metadata assigned to a page frame then needs to use a proper memdesc
> (folio, ptdesc etc).
>
> We'll have plenty of stuff to do to clean up all the C side of things alr=
eady,
> we certainly don't want to clean up the rust side as well "just because C=
 also
> did it".

I understand. It's not "just because" though. It is there to facilitate
a comparison. If I deviate from the C driver and the rust driver ends up
being slower (or faster), I'm never going to hear the end of it. Thus, I
want to keep the two implementations as close to each other as possible.

But looking at this from a different angle, given what you wrote, would
you say that changing the C null_blk from using direct page allocation
to using kmalloc or vmalloc is due?

Best regards,
Andreas Hindborg



