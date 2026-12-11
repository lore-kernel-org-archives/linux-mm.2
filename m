Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46811606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpPhf61g
Received: by kanga.kvack.org (Postfix)
	id 105DE6B06D0; Fri, 11 Dec 2026 06:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B73D6B06D1; Fri, 11 Dec 2026 06:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC0416B06D2; Fri, 11 Dec 2026 06:25:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 87C626B06D0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:25:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2852D1C440A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:25:38 +0000 (UTC)
X-FDA: 85531471956.07.BD8E47F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 83E7610000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:25:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FpPhf61g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796988336;
	b=hj9N4C5HOQmZ3Nutk50F1V//ps35UDzJruPJ28I1RRgZST3DljWaHYER2ZBvOYkNnJDKDw
	llRbpRo6gFk/Wj32GvxbNYZxhlzF/uEEzmgaIcaVLcpBgDBYLIG+zAmf+LH//l4pXKOxtp
	KkUUJjyEHr0uJuC7S553LSox8D3tZvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796988336;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0wcZj8KT+nyDJ9Zb6QULzUzOeUORe8Nj5hYcit1iz9k=;
	b=Xl61blfMKGfc3AC7c4Gdyn8kRePWQCwfeAL8elW2OERVHrx/uYTjNu3ArK5DrtGXK/9MYK
	hCN35q5MM41MPx5uT/iuX9WH89POYt7xL8huG23aXyyaYs+Gfghk74lrrTIqGPiwvjMpor
	ebrSQBMFXGy3Uh8MMIuIr0R3sjD1Rho=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FpPhf61g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 078AA60CA0;
	Fri, 11 Dec 2026 11:25:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6669C1F0092B;
	Fri, 11 Dec 2026 11:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988335;
	bh=0wcZj8KT+nyDJ9Zb6QULzUzOeUORe8Nj5hYcit1iz9k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FpPhf61gIBjahk+xqpi6vMJbi+wPJa+aYd3BZxLSKr4KPvotbniTf/rOOELNF3jMU
	 oAYrU/gcJwhVz7pCKUnWoVmxcHIVRYThMsh7ew1spmkD/a+fqsP3GG7wnXAXt2Cice
	 5FJnUVg5wXdC2/Keg5b6aDPakDR0WYVeTFu/+SMyrEvMZ46K9MQMGoU2VsGkL1JQlw
	 iYFEW2YFAltLEtal+ZIz2ADJRek1tTopiI2mmRz//LI8YPfA77+hc2ZxPTbrNjgddP
	 mjvErRIsYTL5P3U8GXbtfzAG79G5zfqDIZMDtfMjRKlRN7b/3XT9hJJCKRG+o+M7mM
	 UWc1aaKA5WeeA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, Daniel Gomez
 <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy
 Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice  Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo  Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>, Andrew Morton <akpm@linux-foundation.org>, Julia
  Lawall <Julia.Lawall@inria.fr>, Corinn Tiffany <corinn.tiffany@inria.fr>,
 "Liam R. Howlett" <liam@infradead.org>, Philipp  Stanner
 <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, Samsung GOST
 <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] Rust XArray for v7.5
In-Reply-To: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca>
Date: Fri, 11 Dec 2026 12:25:00 +0100
Message-ID: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: nmf8qd58xbpsnjchmd6ji77mne45x7jm
X-Rspamd-Queue-Id: 83E7610000C
X-HE-Tag: 1796988336-578523
X-HE-Meta: U2FsdGVkX1/XK5cuSzJUiqZoPvt34IGn/tCzVKFehBHoutYlRQMEO/JsnB4w02VIXXepNrwBxPCRZs41CXRRy7P8G6ZgtVkoZxYqU663KbL6dkaNJo+cxFiukGIIbP102+iQt2IzGMzgIAo6sV6mudU9oS9NVrDy9K2xmOw7fO7+dhb5P9kLOFO7U3wVted0r/uDDgTwlGVx66aSg+x3Vt8g7FepCCy2U6xnQUd/tHmRNO/LgT5ZIw3LsOj5psiGa0uSyFeDZ0r/xJgMX0zVJ7fBQ513BzCe9nd61VMxLJGZRQTioWTDt3fQtpysjA5Bjb+xt1eZ7A0UV+fl2sA4lnCnv//p2JhW8Fr6KaAd0lU/alNcjMS+ksFCku1vcu7xajK5VDwBj/b3OUoBGeaRe5o9r5AJj05GALfnTcO+vKOyDQz1FsG+xjuFwFTpb/gvc16lSmOJ3Jrv+k9N0ITe+ZpW0vkgG8IbelP0m6SJXlu/8a2qWZj9uDpiWTrW1+a+DCgdcsnh0QPOutaIV+Zx7d1oJm/AHxncsbc+Dr3D+hO+XcI4qDN6sOmp7sTRjJWOpMG3AFF0UKCTu+wrkljktn+wNUVHst1hK7PVYfFelTXNOo+QnsqfALWVZE8/1L1AMnK4p17S2dlkhGhg+n7cdGw3yozGXbbeRM0dxsLBeo8kRMR03AxEM8vKPF0fAlrCLpO15ndrbUrhnOJyolKqZqo1WaH8lmYXyl9gu1Tw+a+lB8ufVIoKIZ4uuH2dNAWzDpgPUJabNtkiRkVb3g6tU8AWLeSPwdUZUBlok/9wJCnpxqolSMw1A1tzAEO+xWltcsFHXxCxAQf6l8iq9boh7mrRcaQXRGMim3NuIeuelWY5kMAJ8fEN6i9oGQLs2+um4wT3e2pOOWWVEfWuporJ+TtfwbiLDPdBb+QoOh87Riogw4MZ+6XVi+d97x2dTyby1VrR4H7mnjZ97bubGMX
 Yp9byfl/
 7/P9I/XFJcG5AHn41zeW1unmZ3p/YOgzjfnAPqt1zRkrOcut4YUAjId+ud6zuiECcBYiHFnhsEAjI1tOugM1mti/ZDKTZA7oo7qISiJSMQhxKrVK5L5MFvY9a54yXt3p25GhnuZVJt2OyycdJBDAf3ESws7/X0SlMURSrGlKPIenQofuaRCse6gwh06Kivv/vqq93Ktq/7nAmH5ZzzdAJ4RjfkMdH9SRy0mOWvVXIBL3hl0VtXVcoWXhjPX3pDi8aZs2cdC5XG06ehHxPPmO4aHCnmAWPRZ3U8Torrj1PWa57dFyQIiLrxs+dix4kjxQ4eru6VRS0BdcnOxTdhyqOyI0XtcS3eFH0Bmkoad+pSDhyo+aiyLRYDbVW3FfIVR9IXU6K15q5GSn+y41hk/eLls4pnzfOn5v7CJbg0OeigojmwlxGwov0XL1Z46HVPcd4XPqDdqaF1VADW43dv2sb50BCWpIRYjrCv8+bX1Ormy2p4gcZoFc0f4TIzs4bScJ7uJHSCpEKsE9VmL9d2BKuXRrhgJ5lY3ggvI1AYN2W7fUuQpfwczzYJTQSRzQfb8q3M/ci2fyrGMbbi+12m14QBUBtP3KBb+vpqBOF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I missed the Cc list when originally sending this email to Jason, so this
is a resend.

"Jason Gunthorpe" <jgg@ziepe.ca> writes:

> On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
>> On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.or=
g> wrote:
>> >
>> > Would you mind picking this up for the next merge window? It has been =
in
>> > next for over a month with just minor conflicts with other trees.
>>
>> Perhaps Matthew does (which I think would be ideal), since there is
>> still more than a week until the merge window.
>>
>> So I will wait and put it on top of everything else I will send if
>> Matthew hasn't picked it up.
>
> I looked at this and it just isn't xarray. It is a perfectly fine
> textbook implemetnation of a fully locked radix tree, nothing wrong
> wiht that. But it doesn't provide any of the special properties or
> unique design that motiviated specifically what xarray is. Nor is it
> clear it can even go in that direction since it has already made API
> choices about how locking works that are perhaps inherently
> incompatible with xarray?

It is not full xarray - yet. We do plan on providing an API that covers
all the semantics the C xarray has today. We need to start somewhere
though, and this that place.

The main thing we need to tackle is how to properly handle RCU in Rust
in this data structure. We have some ideas, but we are not done yet.
Still, the current implementation can cover use cases for some Rust
callers that only rely on basic operation of the data structure.

I want to emphasize that the API is not set in stone for this work, but
I am curious of what API decisions you think are incompatible with the
operations provided by C xarray?

> I don't think rust should code entirely different implementations of
> kernel datastructures and then call them the same name.

I agree with the naming. We probably should rename the types in this PR
from XArray to RXArray to avoid confusion.

> It's confusing
> and stands in the way if someone actually needs real xarray down the
> road. eg because they need to interwork with the real actual C xarray
> struct as part of a binding.

This will not interwork with the C xarray. That is not the intention. We
have the XArray abstractions for that. But those also only support
simple operations.

Best regards,
Andreas Hindborg


