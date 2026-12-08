Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D35B606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgCdAf1i
Received: by kanga.kvack.org (Postfix)
	id 77EF56B05B2; Tue,  8 Dec 2026 09:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72F656B05B3; Tue,  8 Dec 2026 09:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 645C36B05B4; Tue,  8 Dec 2026 09:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DDC06B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BB966A8B4A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:26 +0000 (UTC)
X-FDA: 85521084012.18.62142ED
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2424720006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:25 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgCdAf1i;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741005;
	b=g9yWL7a2tj6frxivnZPqpjU39Jys7Z6sElGFdnQuBZduqgpfCb3xLnJnMA8tg7vExBQXz1
	bIvvESOenl5g21SvsmcrpQ6BT1Ya5NBVbsHqMe+ksd9LMDKcTlkNLnQ7Wo/L8mhu9nyMPs
	SRVHTxFZ4y2CFGaf9kbf2kiEXiJAgrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741005;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GMWgCtTWbt60JPrvTz3WzwvSyYIjpAIthDTUXRlI+A8=;
	b=Nsu3LxoujbWFFJHWqi3kzacEDrnn9zqE1r5kbWLfErTpjRyClL5pbn4zPto9ai6DCynZkg
	zVHi9u+41cJOciw40Q2/FMkuza6eK3jPh/JJw/KYDlhnUvA9tFedghuPz0cXh90WwmrcE/
	xqa0z8dgdtdesspSUv17Z78R1yMyHHw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgCdAf1i;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 92FCB61154;
	Tue,  8 Dec 2026 14:43:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DB4A1F00936;
	Tue,  8 Dec 2026 14:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741004;
	bh=GMWgCtTWbt60JPrvTz3WzwvSyYIjpAIthDTUXRlI+A8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgCdAf1izPv3pwcucTORzqDF1bLwYoNqdzK4h0RTa4G3QlYhpk7v5r0DLNOOv6fE8
	 I5VSK32/zNEWj6KP6ayU7o+KOoEJd6Ba2CBUgDgRLhvFi4et+TUtBOVCX1qSREI3gM
	 NKdIrNRxb02jLBgY0dtgd175FJy27oJSMTOHR+56thWV2eF3PDbpE6TTFKx/+DEloi
	 T+6Ho9QgyTnfzBXuylNRweoYdfhGCBIbQwIxAA3G6GZM5oe0P5lpNVAp9vqY0kySba
	 3WDsknO91i7F2U/uFGfpmBVKTaOoZetyIkCPDPG3WC84AG6b8Ztm/4N78PoCBQ5L/H
	 wWJS1rLR81lBw==
Message-ID: <sashiko-outbox-256780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] rust: xarray: add `find_next` and
 `find_next_mut`
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-xarray-entry-send-v7-4-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-4-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:22 +0000
X-Stat-Signature: opnxxcu1hbpx8wmkmfeai87hu4we6p4o
X-Rspam-User:
X-Rspamd-Queue-Id: 2424720006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741005-346418
X-HE-Meta: U2FsdGVkX1+JtPIjgaDcK4WYohLFHN6iIAp6SnU6oZwvQycEohKqGXAYi4wFxIRBw5rU2kUL8sRboG8vGda4orXgyn3yh86JjI4nH80LmHWHHts1g7XbG3T9mJE41RHiF9IfvK5ouSKQ0T27XhpctNC5VZ+8sVTBAHQBD2kSCHzgl9e/32+/bzeZ9OvdlOl3YfdBnCIWH02PKbFNetxZA2ppGviMG3fodXG4zrQ+28W8puLaFIti5b5J+EK1Wr879JYxmOGCL+S1vXaiQJHHItHr/U/0KGjYGojkxIhOPtPUy77jfkqdgG5nFfn5LEj1IH4EFvXZ0PcVhYfudAomdyXi0d/D4Zj02BIJ6IPo2AOZuIr654A8YJDC2r6jLtfcDgqMylrSgoy3XYqyzhDex5FJgzBwAyzCDJtlV8yJsAKo4Bf6kMv8R8NGBH9tnltVOIWEw/0rX3tFWtI6itgIdYyWRLQJRI20tt/iPfkmqkV0SieAy4mi+cNlbrsw3UHdG+bWQ32iRj3iYZ2YC3q04O0sfh6n0O3+QauyKXfsejJRmBI7bW0XozIzZI0ayMTi+6Xn7NRMjpwLiU8M/BGAW6XGGfrQvmoUFhqaDuZgNriFSWbtGnD1EgwxafmtIQIHGYTDIQlb96Aozl0SnQCL5L2q6p5kM7pR0/hR9ErgKM50yVLee2eidfRzaQTxnuqIfaAZ4177j0K1QzWPbNbjrKrxeaSeCpWCDw751v+zynjXhOa7QcKCmbUEh93AHOGYEnU0KILLB/P9LtMQ0dk3tIEwfC3zoryBrygdSsvjv5+NCIMBen/zZTauEB85GiFWNhkLggNN4KKVf2Lok7r2lGOsI9cd6o+BW7IbL7lg8T1Hd3fdto+gq6mwUXx5CQtTZOn9Sld35tQVCaZC7QOdRaGXZLGlPcFqCOsx0VDKm/QObowJF2RFOJpqLe2d+th8UA6qJf9Zgg9Tes6tdCy
 PVCWF+Bp
 a7MxxZGDKt+rjH7829q48c3N9mqLCp3yiq4lnGeZzdJ0BOJzDtOjW/t7hvgoL++B+TwnqnNcbWkM99GBPCI0l/6Ur2bHTMM64Bkli6Uk3gsljddY293DHjw6KFnsGR2XtEpXYkbuaOiL+cfH1QNTtl/5gxo9NZ/lJoaLmYKoGHvXOPnuSZH9vwwWkeYdbWfiWTC360QKPWfn4dQHbmfTggjwNWwH3tkTjC6eoerE1T6VLK3XOyzZ6aZqvDLwdSR9vzO3H9MLSCIfzHIHldOt/C1WR7Y/dxUYTasyJQntkrpQXpfrEKhZRCkI+LfcGn089o4y+XZy9c9SnmIJ1lUa7QdCaUFeH4iHGsxAjeCHaR96beQvC0Oc13QOPVQzWIccan8IqEaNy16VlVw3eKnjgAYPznIrxEZbj0Ra92zkIk/XdwJSreAlHJXZ9954wcNwDsSDXUfGv+h7mxNWVDcF57bTVCyQc36ih6BS2WiRJkJDRGrj1N6HjmLn0nos93SfjnbGEjQKsepMGkMrxQyXEsCMmreX5etfVRJtIf68xmHK5TsY5BHJYjuGBDED4akmTkQdSnimJty3Ojj9uk8aj6VEubgGwcJSGrX9usamGettLjjEBaFAOdmnPKZlMGEEeEbfU5Mv+4oLkFSalmkag1vwbxPB2riaCdS7Ir02SyJibTZyRlvnpl4D8YaWLZFdtxMEPiT9im0K33i2Cgbm4zAzesd1xaTNvYz65rg6VhzlAD7zNQepnRkc8Nez14mNiGKzNHrQocF8hsdqezOWRk97hpEUQGGo3fP8pk1IfgzKf4ZqrsY9excx94f9hXGLjCc7s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: xarray: Guard::find_next() doctest skips None and docs
  omit inclusivity
--

commit 4570666aeb9fb3edc1d96f7f621473f0a0dea88d
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add `find_next` and `find_next_mut`

This commit adds Guard::find_next() and Guard::find_next_mut() to the Rust
XArray abstraction using the XArray state API via xas_find().

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index d205fad67694e..414be00e0914b 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -257,6 +273,70 @@ pub fn get_mut(&mut self, index: usize) -> Option<T:=
:BorrowedMut<'_>> {

[ ... ]

> +    /// Finds the next element starting from the given index.
> +    ///
> +    /// # Examples
> +    ///
> +    /// ```
> +    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArra=
y}};
> +    /// let mut xa =3D KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP=
_KERNEL)?;
> +    /// let mut guard =3D xa.lock();
> +    ///
> +    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
> +    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
> +    ///
> +    /// if let Some((found_index, value)) =3D guard.find_next(11) {
> +    ///     assert_eq!(found_index, 20);
> +    ///     assert_eq!(*value, 20);
> +    /// }
> +    ///
> +    /// if let Some((found_index, value)) =3D guard.find_next(5) {
> +    ///     assert_eq!(found_index, 10);
> +    ///     assert_eq!(*value, 10);
> +    /// }
> +    ///
> +    /// # Ok::<(), kernel::error::Error>(())
> +    /// ```
> +    #[inline]
> +    pub fn find_next(&self, index: usize) -> Option<(usize, T::Borrowed<=
'_>)> {
> +        self.load_next(index)
> +            // SAFETY: `ptr` came from `T::into_foreign`.
> +            .map(|(index, ptr)| (index, unsafe { T::borrow(ptr.as_ptr())=
 }))
> +    }
> +
> +    /// Finds the next element starting from the given index, returning =
a mutable reference.

[Severity: Low]
Will the Guard::find_next() doctest silently pass if find_next() returns
None?  Both checks use if let Some(...) with no failure path, so a
regression returning None would skip the assertions.  Asserting on the
Option directly, as in Guard::get()'s example, would avoid that.

Also, both Guard::find_next() and Guard::find_next_mut() wrap xas_find(),
which searches inclusively from index (>=3D index), but the doc comments do
not state that and the examples only query vacant indices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D4

