Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50C63606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 06:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a/wnIMqg
Received: by kanga.kvack.org (Postfix)
	id 453796B00EF; Sat, 12 Dec 2026 01:10:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 404046B05B1; Sat, 12 Dec 2026 01:10:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F3CA6B05B2; Sat, 12 Dec 2026 01:10:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F41ED6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:10:46 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 582361A0B7A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:10:46 +0000 (UTC)
X-FDA: 85534307292.12.1BB7988
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2786A40009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:10:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="a/wnIMqg";
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797055844;
	b=H7RKjZMaCdnvWzst2DlgiJa/4bE2r8H2byM0zd/8plJCbqf9s8jdxUk47Yw6JYVee4tI4b
	EOCWykFTviOOaj4VE3ZxXKbK73ZG8I3Fu8Y31tRmqWlJvV2aa6owioS9SxegR4QVgElAka
	1DpsXxJFEUcK7Zoj+JokNTXBMQIzXgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797055844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WSbKwPWm2JigJERgEhDnf9dYpxh5SwixMTmo7UYVrtA=;
	b=ZnYke4dAti49sHTfQmdi0st3Sv4SL0xAmGxYZkDPWPf66ZsS13a49TqXYMGcVBkkZJF8ib
	qkaMWKYnkRzE3sGWRtQKOEIg8AwCkvHdzry7rNp+xabIKd2+IqVEWzW3neE2owx1zlOzUX
	CuYE/GhWLMvFGiVU1MKpP4L1agjh27M=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="a/wnIMqg";
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9fvqR3xqC1aZHtQIyuKE8luNCAQPWPO2RdLzTY407pw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797055841; v=1; x=1797660641;
 b=a/wnIMqgqJpNoFZ1engHLQHPIVzo8Ja4AQvZZgTSl+tM6MRRBedVV620bhX1NNVzD8AtqBrg
 eaBT+BicnFkKJ1zM0oxO3mWtuoCGo3CtKUYDquXDcaqT//KYC8NwpdfP2BI3uJzfTA60e9clyPF
 ELn++2glN/Wz1hUUvxcrjHl8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9607f9e3479d37ca;
	Sat, 12 Dec 2026 06:10:40 +0000
X-Mizu-Trace-ID: 9607f9e3479d37ca
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:10:15 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1B4AA1B9-058F-4BA2-AF81-4616F36673BA@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-8-songmuchun@bytedance.com>
 <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2786A40009
X-Rspam-User:
X-Stat-Signature: nxc6zw69purrewkd8k3w3pourg7kcw8w
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797055843-726867
X-HE-Meta: U2FsdGVkX1+SvhiTK0OJbUDFi9n3N7QlV2c2IQtsR4qRH1wAVpeJxxZ2WHHVJDC3xZJQyk0zq0v6aagVj2V6VRIHTF0zZCf441+RT1yidsbOPp0gae3iZqdMPkyjsdkmXnEJIniKhjE1YOABcUE8PjdFKR153kZDngMaDn0DE+2dbouAMJKEfkIDv8XnpdBsE4YU6Y3d13C21rLbyp+fzpUQBekYM2j++bFDBgz9mE0pNAhNXF5lBhya7lKhPc2flzdS54Fu+6F9w2SL4Y727962EM7L8a7fyxXyulieW/oWtsILHOD8ldCHo8iEbakwLuAPVYiiq1B50SbfTRMX9kHOsYHre6KMJOFWhWSPibzvr82daLjHX+VQ+BPNjkXK+AIxG/6Sv7PWbUKGExcsuFwiaCoMO4A0Qv6rcGaen6AjO7uVmwoH35gXG7S+E6B9Ii316ZHFe3z8VYDq0MUzhRZTm/20tka606OfbQXVKhEAq3Xw8KQLbl6oP1pzja44BOAy6kWAL34oSKRpJdol5y329+5viBmAYgKHiWCTkgZCbX+XEjNkqRTIWUybFieCCxJL/tX4X1lMNj6Rt/V42fKep2G9uCKDi4nK67DpqOv/AtdXYrf5AR8v1COfIk1TDK3xZw01MSYLVwiRPhFyXF+TTgXE9v2AlUJtb+o+gEmD1AOHtZeiZIntw5krJ02jKXil1PUlfKPciL2BBe2K3NVm7VNyrEFI2xWzBBg4nej4C2dalNLlwNEOPx35ZTGMW06XNpBxyg8AuPRt8HdDn4wQ5sY7rGbJDEB+C/8FzKjGNA1NNaXs6VGc9fnEYNc7Vcq9qq/VWZnKU0slXwGOdBIrTH4gyAgVyu0XxQhEX3OujEGcoH+gN1fFRvFdajrv0oU6ziq5nWiJw5hmNWIfCDspmWZMaPSQAlM8SKRgG3Ic1kFBjQuysvXhK1Ax6pex3DPDzrnm/YNclxMo5uU
 YA85BqwP
 97io4pQ+5DsTOylc59ki0aHE2qq/9Yky9xrp/+zp7KshZcqg3rmIIDPdhK1I4XdBjCRmTdE4fcwCTbasOPH6DVoROsdHlNhPmMYUeL+JbPFhhEvEA1frM6mmBoJgYRTOvtsz+kG8BLxCtc3Z8r8LAnIZwVF2SvsKYjN/wKpOebhDN9BWy+M2h95/Vq4QwBjOTkUCA118trLps67KDVWD70rMeK6AePaZjy8uw95/jN8GYRmj16jOgnYlJXLWGtM27Gan4T6g6eQRrR49fZ898woTLPMUmy5aEzczYv8U0u7MznLUSp0yeFbuagyIjUD1DD36Y/3ha5f5cvipUbe0c+kLfQe11YRA1zlEFRhqsUaP3wZF9ZIO4TtGl4sHVDD05m7QZ1kt7jeSQgV7QAJMJAYahRQLhfVrekC0yI8908aDWVT1QsjJSAlvvtjaDc+MftB7fRY2XaaIKfZxtP2ur0aPJ+34cMlAUG5sjcYFllKIzEFzp6INbRuGcbWOHgUwLWOsco2QdOrN2s6/bOah+371Akg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 23:07, Alexander Potapenko <glider@google.com> =
wrote:
>=20
> On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>> KMSAN stores each page's shadow and origin pointers in struct page.
>> Boot-time gigantic HugeTLB pages are reinitialized after
>> kmsan_init_shadow() installs these pointers, dropping the mappings =
and
>> leaving the allocated metadata pages unreachable.
>>=20
>> Move the pointers to page_ext, whose boot-time storage is available
>> before kmsan_init_shadow() and survives struct page reinitialization.
>> Use the inline unchecked lookup under notrace preemption so metadata
>> lookup cannot recurse through instrumented hooks.
>>=20
>> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
>> making its size a power of two and allowing HugeTLB Vmemmap =
Optimization
>> with KMSAN.
>=20
> I haven't managed to reproduce it yet, but enabling HVO might break =
KMSAN.
> KMSAN assumes that every block returned by alloc_pages(order) has
> contiguous shadow and origin: kmsan_alloc_page() only looks up
> metadata for the first page and memsets PAGE_SIZE << order bytes from
> there.
>=20
> HVO frees memblock-allocated boot vmemmap pages into the buddy
> allocator via free_reserved_page(). Their metadata comes from
> kmsan_init_alloc_meta_for_range() and is separate from the metadata of
> neighboring free memory, so if those pages merge across a
> memblock-reserved/free boundary into a higher-order block, a
> subsequent high-order allocation can overwrite unrelated memory past
> the end of shadow/origin.
>=20
> Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
> !IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
> !KMSAN" in Kconfig), and drop the HVO sentence from the changelog and

I'll go with the latter to fix this issue. Thanks for the review.

> cover letter? Making KMSAN and HVO play together can be done as a
> separate series.
>=20
>>=20
>> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic =
tail struct pages if freed by HVO")
>=20
> Will this work if other patches in the series do not have the Fixes: =
tag?

I just want to point out that this patch does fix the issue, but it does =
depend
on a few earlier patches. I don't think this is a serious issue. Since =
KMSAN is a
debug tool, I didn't add CC stable, and it probably won't be backported =
on the MM
side.

>=20
>=20
>> diff --git a/Documentation/dev-tools/kmsan.rst =
b/Documentation/dev-tools/kmsan.rst
>> index 0dc668b183f6..5330d21d141d 100644
>> --- a/Documentation/dev-tools/kmsan.rst
>> +++ b/Documentation/dev-tools/kmsan.rst
>> @@ -376,13 +376,11 @@ Metadata allocation
>>=20
>> There are several places in the kernel for which the metadata is =
stored.
>>=20
>> -1. Each ``struct page`` instance contains two pointers to its shadow =
and
>> -origin pages::
>> +1. Each page frame has a corresponding ``struct page_metadata`` =
entry containing
>> +two pointers to its shadow and origin pages::
>=20
> Please mention somewhere that page_metadata is stored in page_ext.

OK.

>=20
>=20
>>        unsigned long *_pp =3D (void *)page;
>>=20
>> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 =
bytes */
>> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */
>=20
> Nit: Should this go to the patch description?

Although I'd love to, Andrew just told me that this series has already =
entered the
stable branch. Therefore, I won't respin this series; I'll send out a =
separate cleanup
series instead. If we do that, we won't be able to update the commit =
message anymore.

>=20
>=20
>> +struct page_ext_operations kmsan_ops =3D {
>> +       .size   =3D sizeof(struct page_metadata),
>> +       .need   =3D need_page_metadata,
>> +};
>=20
> Nit: perhaps name it page_kmsan_ops to match other page_ext clients?

Make sense.

Thanks,
Muchun



