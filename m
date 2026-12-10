Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2234B606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9aTlfYI
Received: by kanga.kvack.org (Postfix)
	id 52F816B088D; Thu, 10 Dec 2026 10:32:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DF9E6B088E; Thu, 10 Dec 2026 10:32:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CEF36B088F; Thu, 10 Dec 2026 10:32:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 10D666B088D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:32:26 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8DCB5120766
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:32:26 +0000 (UTC)
X-FDA: 85528465092.14.C65EA21
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id C11CFC0014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:32:24 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9aTlfYI;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916745;
	b=D4BVFLtcryTcjG8GOno/4CUa7djm5DeT9cbGNvXsrHHH6PiQKQKzL6c5i3qnRnEFTWFQ+X
	pxOqmEgrkHFedNpSYbGRKMNq0ZqRSJvgwJ/5hnQFRIzlXZ7Elm+B0SBH+bFxV9vF3UDLdL
	5QjOX4pc9m71nwcUNbnTnfoMulbqJcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916745;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=45Wn9agWvb8YKHDmCDqUFlJLHSDYmIHwQvQb4YJu+ss=;
	b=H0hiv1Joe1x2eWZIDxzd2YcTCy/nsuU+xwhLu5lSoiZssz0ZuzY10G1lVbbI4F//zo3Ive
	lTXaAomsqMd6saT1bU1IbNJP6eHr5ZykbC+WIqt1jbnBpuZckKA3Hu0omKz/z/Sy+glibW
	mpDYC2H75X8bYuneD4CtHEM0Z5H5u0o=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9aTlfYI;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D679840B09;
	Thu, 10 Dec 2026 15:32:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D29A1F00936;
	Thu, 10 Dec 2026 15:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916743;
	bh=45Wn9agWvb8YKHDmCDqUFlJLHSDYmIHwQvQb4YJu+ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D9aTlfYI8zYuxc2m/czH4kLvyp/L0p1u9I1L8gEaYZmTqn5aqH+kkr5iWAeLKUxxa
	 +eIYv+AuFa5Ph2ImsS1oF6Jxjm66SSw+RHwSE5KlRIHG2f+L6apOUIry7504YXB879
	 gVT0G3ZAHnaXwhJ1HMwjHrX/Xb68eumok6zij8Vs9fBjhYzE1eSC5UD0PV7BPDc2re
	 4ZFPUsb8FN8yXWa3QH1bH5KCJ/LD1g/+yIe5CF+5fKBMdMbT8l2NkQE9/kpHLxNdU5
	 i6j5NtxJAZNzi3lgDFO5jYC4ZyNihDHzP0dW+ASDE8YXagBue+M//1vybrY1UdTZe7
	 2GkyA/SDyCVnw==
Message-ID: <sashiko-outbox-261463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Lyude Paul" <lyude@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Christian Brauner" <brauner@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>, "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, "Michal Wilczynski" <m.wilczynski@samsung.com>, "Ira
 Weiny" <iweiny@kernel.org>, "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Johan
 Hovold" <johan@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Saeed
 Mahameed" <saeedm@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Jonathan
 Cameron" <jic23@kernel.org>, "Markus Probst" <markus.probst@posteo.de>
Cc: "Philipp Stanner" <phasta@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Oliver
 Mangold" <oliver.mangold@pm.me>, "Viresh Kumar" <viresh.kumar@linaro.org>,
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:32:19 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C11CFC0014
X-Rspam-User:
X-Stat-Signature: xahgzw65jjgjwryr3zke9a57f6343k6f
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796916744-821769
X-HE-Meta: U2FsdGVkX1/mE8xTcmQ632bxt0+62KghXZKWwQHxrKn2QlBr+pty20CRnY/zNo5jWdJuTY8h3W7stAFnm22itbOomes1nfFxoCfDXCHCEiEde/ToRCOJjFX+kBsFCsFb8I20RxBcCnCRJRWoQ2NhHv4vJgaOejcIJgcAKVtpYOWSjJkHR8yQ3c0td+Q27FpmzxqQE/SmE3sjdEEUe60IsMMRZZR3iLAqZ51EVa/D02Eb8M7mPcwgWnQYsG8pDddNaJZXt4xby0fwJnrSzTGAveaXLKml3MvGoemlkW/R1rUrjcs8QyHQ/Q3z1KZWZhQzBIEwxR+Jj0i+UKPJfr3FFZdpB0ejo+pqTSrwfVogy4sihKIwB5L7TiAma0056pzWkwOVePxGOd1QwZ8BebhI1sp7IF2zoI34/Jmdba43c8wTuYQH7/LzHiTRQzElBzrL9pPdCozpaphdE5Mema6YZ2brLlGTMtuzeVt0kfXPcO9KKVoTgvxIGOJxVhUy7uWvnQvfv7qC3xPYQfyIWrOSYaYOOR6BSk1AyWgtkxv/jyxnqMY1Hz12NxAYuvgYvAtsLHn0ZAIkJ6zUCUugCh/2xuFt5cqi5a/xG3ompXB+8F5jeV4IDedBk+yBO2qhq6aK5t7YBGtqftd19TUtCGaMZC5uKYjsgNL/ZMJjJiMbx05RU3kzvyHVxJmd0INK1o3YvrxpRtr1QV9BGzewuYk+1Xtf9V8VCxjdMeR68l+0F3zz0HwbJ868nQy+Np/oxgH4elTS8NZ9hYCl6yyL9Fp9zYo2iYLq1feuLf9s8erceE4Z/RRFEsWLEIY2Rwm7N7YTExh+Ciuz+TpdteFhTb8nSiit1t/lbZRFHO/6wqsEHyS63+PbwNDGpfiOIiiXehjnb2yHq8t8wbBZ+9qjNSaRx9GnY5saSKp8ME8Lc97c8EiN+JonIqhsr9J/HolX6OzVjd5EYK5eaKYD9AThMFt
 ln4hgKWn
 QYT3LfpWGBaJnu1RnO6SMzwG/t3xMw9gQGGFL2OGPZf1W8kSAvZ5DGehHcLLTKNu7fiCQ5pKD+RULZoYO9wwb85QWKrwOrjFqOrLODM7TaFpVAut4Nyk2WyMxOY9Xu/GVLSWiM/g7/JNRC0eR0Uta1LSgUo5TD6v3JuvNnggpwtiG4NDeaRCHnep2gIUtV2lQ+CrZsYC/56LFM0S2eBrjwRb94vAvI26Dw/cyKmIdSALhDXcbFIlcAv2vSRmUdAxofKCaK7TwdgM9oj9Q957fPaVZL9lIH1fl/p2mpIB0liAKARVVnhe3DpHV3TvBj/SLPJpLvr7Wbg983z71Gta/sZRYzbU5CsStHjnH2GmhP5o2272+yxERUStUKQsBDWcC+YxEp8RFonEqiPEjm3nt3JDDv7ziUz7M4dvdPMSvpcaZShs4QNL9+6JcoWclrGLRuFrp4CfKs+6f9KlzhcQuR/nD3ZwOnIe5woKGR2i4EAuwaw5qHEGLgdpJjdlSwI0zzt2ILT0z83mIyTMJeuolsDejrGhMR4zT3UiuPCXApYVRdB+HsfFU4V07Ypq7OGs++dBmXG0GZ/FBMNzsgyTD05HTFT7Oralb0gl3tlm1HqUW3ANOzjyHjHbuym5ewkDntaXdI52SjCqskLqrMSToKyBt7of5YygfgSuveMPoFLCIg2LFH0iKE+rSAOrbruYalPf8tu6Lq/V/o87sM8ghx8qDKJB96L7+fbt2z04517Qt9GlCgzXVohXeOLRphsGFNMeBY+y84f4v3yV+eQ39hog6hG/A0JB5vFsvY9BZrXD/Zo7rMuT7GvJ31g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: aref: safe RefCounted::inc_ref() breaks
  Ownable/RefCounted soundness
- [Low] rust: types: undisclosed AlwaysRefCounted and RefCounted
  re-export
- [Low] rust: docs: outdated AlwaysRefCounted references after
  RefCounted split
--

commit c1eb026fc5ea84565b165392c0d23813a058c56b
Author: Oliver Mangold <oliver.mangold@pm.me>

rust: rename `AlwaysRefCounted` to `RefCounted`

This commit splits AlwaysRefCounted into RefCounted (required by ARef<T>)
and a new AlwaysRefCounted: RefCounted marker trait (required by
From<&T> for ARef<T>), and updates existing implementers across the kernel
crate to implement both traits.

[ ... ]

> diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
> index 1876e40c76df4..6bc58aae38ed9 100644
> --- a/rust/kernel/sync/aref.rs
> +++ b/rust/kernel/sync/aref.rs

[ ... ]

> @@ -50,9 +48,8 @@
>  /// at least until matching decrements are performed.
>  ///
>  /// Implementers must also ensure that all instances are reference-count=
ed. (Otherwise they
> -/// won't be able to honour the requirement that [`AlwaysRefCounted::inc=
_ref`] keep the object
> -/// alive.)
> -pub unsafe trait AlwaysRefCounted {
> +/// won't be able to honour the requirement that [`RefCounted::inc_ref`]=
 keep the object alive.)
> +pub unsafe trait RefCounted {
>      /// Increments the reference count on the object.
>      fn inc_ref(&self);

[ ... ]

> +pub unsafe trait AlwaysRefCounted: RefCounted {}

[Severity: Medium]
Can safe code bypass AlwaysRefCounted by calling RefCounted::inc_ref() on a
&T dereferenced from Owned<T>?

Owned<T> implements Deref<Target =3D T>, so safe code can call
RefCounted::inc_ref(&*owned) even when T omits AlwaysRefCounted.  That can
trigger refcount_inc() on zero if owned instances are not refcounted, or
bump a refcount of 1 behind Owned<T>'s back, breaking uniqueness and leakin=
g.

RefCounted's safety comment also still requires all instances to be
reference-counted, preventing conditionally refcounted types from soundly
implementing it.  In addition, ARef::from_raw() is broadened to T: RefCount=
ed
without requiring that an ARef<T> may coexist with a live Owned<T>.

Generic code over T: RefCounted can therefore call b.inc_ref() and
ARef::from_raw(NonNull::from(b)) on &*owned while meeting every documented
precondition, creating an ARef<T> alongside an exclusive Owned<T> and
causing aliasing undefined behavior or a use-after-free.

Should RefCounted::inc_ref() be made unsafe (or gated on AlwaysRefCounted),
and should ARef::from_raw() document the Owned<T> coexistence precondition?

>  /// An owned reference to an always-reference-counted object.
>  ///
>  /// The object's reference count is automatically decremented when an in=
stance of [`ARef`] is
> @@ -80,7 +95,7 @@ pub unsafe trait AlwaysRefCounted {
>  ///
>  /// The pointer stored in `ptr` is non-null and valid for the lifetime o=
f the [`ARef`] instance. In
>  /// particular, the [`ARef`] instance owns an increment on the underlyin=
g object's reference count.
> -pub struct ARef<T: AlwaysRefCounted> {
> +pub struct ARef<T: RefCounted> {

[Severity: Low]
Should this doc comment and other stale AlwaysRefCounted references be
updated to match the new RefCounted bound?

ARef<T> now only requires T: RefCounted, not AlwaysRefCounted.  A few other
comments have the same mismatch:

- rust/kernel/device.rs (Device and Normal docs) and rust/kernel/drm/device=
.rs
  (Normal docs) still restrict only AlwaysRefCounted to Normal, whereas
  implementing RefCounted alone for a scoped DeviceContext would now allow
  an ARef<Device<Ctx>> to escape its scope.
- rust/kernel/drm/gem/mod.rs documents impl_aref_for_gem_obj! as implementi=
ng
  only RefCounted, omitting that it also implements AlwaysRefCounted.
- rust/kernel/pwm.rs (Chip::new()) still says ARef::from_raw() manages the
  pointer via AlwaysRefCounted.

[ ... ]

> diff --git a/rust/kernel/types.rs b/rust/kernel/types.rs
> index b23e1d60cdd65..f97b8ab6dad55 100644
> --- a/rust/kernel/types.rs
> +++ b/rust/kernel/types.rs
> @@ -18,9 +18,15 @@
>      ForLt, //
>  };
> =20
> -pub use crate::owned::{
> -    Ownable,
> -    Owned, //
> +pub use crate::{
> +    owned::{
> +        Ownable,
> +        Owned, //
> +    },
> +    sync::aref::{
> +        AlwaysRefCounted,
> +        RefCounted, //
> +    }, //
>  };

[Severity: Low]
Is this re-export of AlwaysRefCounted and RefCounted in kernel::types
intentional, or a leftover from a rebase?

Commit 79e25710e722 ("rust: types: remove temporary re-exports of ARef and
AlwaysRefCounted") removed these re-exports once in-tree users moved to
crate::sync::aref, and the commit message does not mention re-adding them
(nor is ARef re-exported).

Because of this re-export, eight modified files (including
rust/kernel/device.rs and rust/kernel/fs/file.rs) split their imports across
crate::sync::aref and crate::types, and rust/kernel/owned.rs links to
crate::types::RefCounted, while the remaining files use crate::sync::aref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-unique-ref=
-v23-0-e0aaf7edc1b5@kernel.org?part=3D4

