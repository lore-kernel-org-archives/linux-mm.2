Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C399606A686
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=gUo1VID3
Received: by kanga.kvack.org (Postfix)
	id 049D46B05B0; Wed,  9 Dec 2026 08:30:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3CFF6B05B5; Wed,  9 Dec 2026 08:30:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2BF06B05B6; Wed,  9 Dec 2026 08:30:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 72B746B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:30:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 10983A03CA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:30:06 +0000 (UTC)
X-FDA: 85524528012.18.580DFB3
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	by imf18.hostedemail.com (Postfix) with ESMTP id 60F3D1C0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=posteo.de header.s=1984.8680eb header.b=gUo1VID3;
	dmarc=pass (policy=none) header.from=posteo.de;
	spf=pass (imf18.hostedemail.com: domain of markus.probst@posteo.de designates 185.67.36.66 as permitted sender) smtp.mailfrom=markus.probst@posteo.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796823004;
	b=QVgoq2ZttRHWjhLUY/kNJSY9kSBYBmT26JiUCMqLkoW4T8TRNuYAZWO4bN5McWplfv9hzd
	lzp5BBCR8K1eTzQNjQ1Ux3vry2Wms3LwK42rItyyVuotUTEIxqV9JL7t7s+CLhhjsI0aEQ
	MJTNgNXgZ69aI2ZIHslfyOKwr//QAyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796823004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MSzixra/LDS56c7Dj8ljrLBUkMOy2Jrmn4H+UmJGZYs=;
	b=3AZorhtI10savR4CExHzlfdNsI9ncsJir2RSjz+1WpcoBEA+5ImiePr0f2go9SI3UujlN5
	qPMjROzKI899A3GP/00uCYnuLO396XXKc3DiDYAev4WTj+XaF+mKIh1cePtDjJtnANSgf0
	64GpwOzS0hwlEg69WGVc2CjYlEKbMtY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=posteo.de header.s=1984.8680eb header.b=gUo1VID3;
	dmarc=pass (policy=none) header.from=posteo.de;
	spf=pass (imf18.hostedemail.com: domain of markus.probst@posteo.de designates 185.67.36.66 as permitted sender) smtp.mailfrom=markus.probst@posteo.de
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 9EEF3240101
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:30:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796823000;
	bh=MSzixra/LDS56c7Dj8ljrLBUkMOy2Jrmn4H+UmJGZYs=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=gUo1VID3casBF2c46jYTA/zG0WFDZJwYfMdNTFOhp0NbsadXN1GTpJPSzl/lW+hvB
	 g9DMInyewBj5nU+G3OPVcoG3pQFTzgj33lU228q9RnZrce40iroAFIFWAnrnAV0upC
	 xHDpib0Cnn09rbkBCaW+lNqOTNWEONwshnDwHDu3aFV+Y9LJXJ7WCS8FRrHpk0RKwl
	 p/ZhhFEHMHORihkDP36fjtMHWqFJ9b8FSWqd1uPpO8gkavoGJ7FgNxFRawxYEj6pJc
	 it0wQnjmSJhHsT7JDDgNrrOXCjFWxLMNiNl+WTVlcaln68UFwAAPwI5YJ5gwq4BcPM
	 qY9R2zN624Kow==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jkxXC1qGrz9rxP;
	Wed,  9 Dec 2026 14:29:47 +0100 (CET)
Message-ID: <f5adae1d6a9bf6339264f95754fe6430b281dbfc.camel@posteo.de>
Subject: Re: [PATCH v22 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
From: Markus Probst <markus.probst@posteo.de>
To: Andreas Hindborg <a.hindborg@kernel.org>, Danilo Krummrich
 <dakr@kernel.org>,  Lorenzo Stoakes	 <ljs@kernel.org>, Vlastimil Babka
 <vbabka@kernel.org>, "Liam R. Howlett"	 <liam@infradead.org>, Uladzislau
 Rezki <urezki@gmail.com>, Miguel Ojeda	 <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,  =?ISO-8859-1?Q?Bj=F6rn?=
 Roy Baron	 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Alice Ryhl	 <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida	 <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>,  Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>, Lyude Paul	
 <lyude@redhat.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner	 <brauner@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Dave Ertman	 <david.m.ertman@intel.com>, Leon
 Romanovsky <leon@kernel.org>, Paul Moore	 <paul@paul-moore.com>, Serge
 Hallyn <sergeh@kernel.org>, David Airlie	 <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Alexander Viro	 <viro@zeniv.linux.org.uk>, Jan
 Kara <jack@suse.cz>, Igor Korotin	 <igor.korotin@linux.dev>, Viresh Kumar
 <vireshk@kernel.org>, Nishanth Menon	 <nm@ti.com>, Stephen Boyd
 <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,  Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Pavel Tikhomirov
 <ptikhomirov@virtuozzo.com>,  Michal Wilczynski <m.wilczynski@samsung.com>,
 Ira Weiny <iweiny@kernel.org>, Matthew Brost <matthew.brost@intel.com>, 
 Thomas =?ISO-8859-1?Q?Hellstr=F6m?=	 <thomas.hellstrom@linux.intel.com>,
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,  Dave Jiang
 <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed
 <saeedm@nvidia.com>,  Zhi Wang <zhiw@nvidia.com>, Jonathan Cameron
 <jic23@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 driver-core@lists.linux.dev, 	linux-block@vger.kernel.org,
 linux-security-module@vger.kernel.org, 	dri-devel@lists.freedesktop.org,
 linux-fsdevel@vger.kernel.org, 	linux-pm@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, Oliver
 Mangold	 <oliver.mangold@pm.me>, Viresh Kumar <viresh.kumar@linaro.org>,
 Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?=	 <ukleinek@kernel.org>
Date: Wed, 09 Dec 2026 13:29:57 +0000
In-Reply-To: <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
References: <20261116-unique-ref-v22-0-12029383206d@kernel.org>
	 <20261116-unique-ref-v22-4-12029383206d@kernel.org>
	 <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
	 <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-i6Ykhd2acSCzNkhN2qnd"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt
X-Stat-Signature: esc453byiyj47ecwzydkqkpg8b7horta
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 60F3D1C0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796823003-68290
X-HE-Meta: U2FsdGVkX19td5A8EVYvpFr3IufacoYE8DpqjNi7LlpJeW2eU8td5Lwo/Vl08ewUY5a3/6bgVW83i5tZsfd4r4BgshRLKUZY5UKC0tA8kTQ+lngkv3dv3WSb5mQMljuArl9ihdIQGcxsWuuxSD6pr2AqtugrTH9rbl506kINDtxEDHJTyhdOxS3z5nSRMHji9AP0Q70vWd1ZPzvHlrzSR1U1HPfUjI06ypx5mKbxCy9Kw74YH5kgN9op/0Sb7GBdQbzAoOhnidpw+4nog9mo3xGBRuCUApoiRiCJsOqk0y9NEpnCy9jhVS2I/yd5KxDuK9IgJxskv3x9SYtnXmzz4Kt7QcaQNdANSR3U/rgDOjsQKNfLqLs22dn0mwRIfHGsB5nl+cYCcXgkYuJ7YTJ7i/QGRxxfRbbWnkP4smEAdR7ZHDhgVAwXqXx9uvLoRrJM/g9CvaIRkrhWevnsNtbsJyYTwS9oZSbVYEmuNf9EtNdfKJ/YQG9b6QQtHXe4FX1Tq3yDFeGx/pZr2vqgHJiQw7ZcIb6zEAig8/tJrq69GGFIdqTlsGJji/fMuK1fqJhK9/epmPyTcITKfxWb1eidgxN46+CgMC0SJdGIRNpN8KTJ7sCbZkAVIZZspPVA1ou/meuVYiWQLf+xKL7Pwm5A+TMEs+iudkPkE0IhA6mKeCyCNC9wawnMGM22uPuFdxhstLRx5C1EMYQupd9XIbRzIF2Jc/aAJBml649jeDbTuNeEvmYeN3CDXKAz16NKD5etY3uIpP4CUtirOx7abmSEjud2z/HSalzcFjqMDE0yIu7u2yLjfHZBlcUph68Ct23Qux3Y6RoOEZEoTXJYZAGf1mw7OiTvZFZ4RiDaEoiJ8tqqcjKR8XjdU0BDUlErviVEOKvmZTpvG9sgPfBejpjNc/zJC+QTb1aq7P7HoFswHvxKXUeWKIzwhPZ7me/qulmC0SjuiKZ2VHcl02gIr73
 RTG1QDAG
 6GjqPOvO/hJTIJUkklNdMr6AMfJEr5YO+TYSKgH58mYqljR7ZguddJt6I7wZJOCQOQ6Gg0TulKJRBhRjkVa8FIis1AmB+A9HhkcPnFYmQTQtyn9iZRK9Xz8JGiD4w3pITv84Qrj5vB7yK4e9bAc8RFT99nSOxn0FwGNVO4xzzYcYbbC/nsW8kDs8veeAP6rQchUVAuIMsadYaxUEQLJq2OiEh4sW5pr6Ld5TwsdPblxJSBcF2dK9X82vQyeIyTPcxyy1Z1zXj4UjEZn6bJgUxk7IsCWfiUxXb807Ujju0M+2UwRB95LDr09VxfRmYKvjEhoXtUkoUIJR9cCDjmHU8SWBFU1d+LpxGsV9LQc54DmFbHzVegYRl6n+uzzyLiVh6fUYOw2JBRY/uyl9aJHvPufuewEY1Vzt7/n4wOCurZmXV/1JDGaVaUYamiOAhB++xbuKSs4khEUweLbyQY3Z8iI/qHa6k7KSqnlDJMGtCZzkxmKAXtsJH+v77cVc6i247/JMqC0Bi8GXytG+FXbG+xQsqnDjR0h0CW/qPgK26ZE6AUDiLXgYzDPTlClxKJB7rfNjqA0jWEL0lwXr9cK9AG5ZcFIoJ2ZxqqbuVBOIQ5yn0DJB2eI1vdmgJKMWUAW94jF7ocfR6PMovyYZAqcpn1WhXheiDqe+bTl/7Lsp1ugKShiL+UV4v2ns1nMKiex5KfGuHmohXUUc/M3sH498utcxHAEIjNRpag+c0CT5a/3d3CoSpUUtSa8jnYIEtey6/bKBBtDjG/Cvri0Z9cMxPdP5Fy55mxosGiAJ9dwmu/XcZZi0exeIqN2/nG55MjdxfjTMw4/sBJyVNeHMJtDNmYBbkQl6MjgntMY51
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--=-i6Ykhd2acSCzNkhN2qnd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-09 at 14:21 +0100, Andreas Hindborg wrote:
> Markus Probst <markus.probst@posteo.de> writes:
>=20
> > On Mon, 2026-11-16 at 15:21 +0100, Andreas Hindborg wrote:
> > > From: Oliver Mangold <oliver.mangold@pm.me>
> > >=20
> > > There are types where it may both be reference counted in some cases =
and
> > > owned in others. For such types, obtaining an `ARef<T>` from a `&T` m=
ay be
> > > unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
> > >=20
> > > Therefore, we split `AlwaysRefCounted` into `RefCounted` (which `ARef=
<T>`
> > > would require) and a marker trait to indicate that the `&T` -> `ARef<=
T>`
> > > conversion is sound for the type. A type that implements `Ownable` ma=
y
> > > only implement the marker trait if it allows an `ARef<T>` to exist
> > > together with an `Owned<T>`.
> > >=20
> > > - Rename `AlwaysRefCounted` to `RefCounted`.
> > > - Add a new unsafe trait `AlwaysRefCounted`.
> > > - Implement the new trait `AlwaysRefCounted` for the newly renamed
> > >   `RefCounted` implementations. This leaves functionality of existing
> > >   implementers of `AlwaysRefCounted` intact.
> > >=20
> > > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > > Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
> > > [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
> > >   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, upd=
ated
> > >   safety comments. ]
> > > Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
> > > Acked-by: Danilo Krummrich <dakr@kernel.org>
> > > Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> > > Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
> > > Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> > > Acked-by: Uwe Kleine-K=C3=B6nig <ukleinek@kernel.org> # for pwm.rs
> >=20
> > I haven't unterstood yet what use case this has, so I am trusting the
> > other ACKs here. Maybe a precise example would help?
>=20
> There are types that may be both reference counted in some cases and
> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
> be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
>=20
> For instance, in block we want to have both `Owned<Request<_>>` and
> `ARef<Request<_>>`. The `Owned<_>` variant represents unique ownership
> in this case, so it should not co-exist with the `ARef<_>` kind.
>=20
> Before applying this patch, it is always possible to obtain an `ARef<T>`
> when holding `&T`. As `Owned<T>` derefs to `&T`, without this change it
> would be possible to obtain an `ARef<Request<_>>` while holding an
> `Owned<Request<_>>` via the deref on the latter.
>=20
> So we split up the trait to allow types that opt in on the `&Foo` ->
> `ARef<Foo>` conversion, and types that do not. To do this, we rename
> `AlwaysRefCounted` to `RefCounted` and add a new trait
> `AlwaysRefCounted`. We then keep `impl<T: AlwaysRefCounted> From<&T> for
> ARef<T>` for the new trait so that only types that implement both the
> traits get the conversion.
>=20
> Does that make sense?
It does. Thanks!

If I understood it correctly now, `Owned<T>` is an `ARef<T>` with the
invariant that the reference count is 1, which allows it to be safely
mutated.

- Markus Probst

>=20
> Best regards,
> Andreas Hindborg
>=20

--=-i6Ykhd2acSCzNkhN2qnd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsZV8obFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSxCsP/iLECvUfXH2KJVI+e6AJ
ClmvYhaTyjO6az3cN9gfOQBn6gFFobrrvWLZmXkd89/f69ORRvp1IWE3McKGWrzc
bILclsjLd1uhCM0cG6KbclEY4YKpKrxam0LVbaslQA+N1xBh8zWX9kR7TCLAWzGD
IM0T9lmQu1Ej8/7Dj5pEtPRAi8Nqa3aeBwLYcqc8Fuc8U1YT3UxAW8Y6uRfZvwks
ds05hVoULtzuuIOdRe+QyC5tQqy+kM1goXZr2GEO6PMXFiPuXOetw6pzWKNgdOIr
wuv9DbUusRtOoX6xcEucdatipL3qx9+OIeNTh9NZH8Hi45aQLJSiJZS9P6eqwbSd
GFNXqtc3mGjmw37DmdxO+2Pq8QQhrcqukrLsSgYVaZQvj3yzUqIlzCB93IZNBBNv
0engMFZ2RxjOPntgCkNuU9hhYr/8xzpzjQ/ATrrbSPcC5klNMD0xN+lWxaIN67dR
iLKsxfTcT5Ouq9g7ZjrNzuvdyhKGLt+IDihLjFKKgrjkD39jETCU8ZEY4ijMZ8Ph
X7WEm6ULji1PsNptAPmFnYNFy9UiQe5nIQX4anbNURPX53Ilv/LnCWD3qu+9Pe6b
L+8LgAVO+pu146mANL13g3ZaH++lJ/ZShT5bhV2Mg+jaISoj9+ZvCJtHXVg2LgyG
ONYQGHbdv8Z/RmlzsP9HSrKK
=fDhm
-----END PGP SIGNATURE-----

--=-i6Ykhd2acSCzNkhN2qnd--

