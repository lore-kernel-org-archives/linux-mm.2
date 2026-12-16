Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29FF1606A339
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+QybRa
Received: by kanga.kvack.org (Postfix)
	id 411B56B05B5; Wed, 16 Dec 2026 06:49:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39C4D6B05B7; Wed, 16 Dec 2026 06:49:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 264356B05B8; Wed, 16 Dec 2026 06:49:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD2986B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:49:56 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6C4378057D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:49:56 +0000 (UTC)
X-FDA: 85549677192.11.F001B54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C6196C000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:49:54 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UB+QybRa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797421794;
	b=C/ErDjIM4lj3QDvFaNKOtTDQ+R27j2wPTj7P0W+/7OcefwArDupbWxFpuuw5eYe/jYRGVu
	Hj5gOY5hvTZRNpNYHKDBI/Gds3mfgNG0V5HiT30p5uAmeexA51KLHq61u0A0Lo5bjyXtuj
	9NnkGhyj+wlwTQ0YSC4GLsOcwqIgYQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797421794;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GtviEPrPZ3h4S7vDumjovLbbCSfpp5HdhU3gRB8jjEY=;
	b=b8bZFBrv9XiMGqWGHlSKWVQ/8WTZNUt47VEyKNfZjop6xS4fm9nwCt1gWA2gbREDS+DPUG
	axi7r3ttzJfhm9RF5kYU0keeWHfRWM66eqJMwbKEjtmEwTHktolUWz9cRUvQPBNBQzF+fA
	n0T2wA/namvOLBq7LusauXZcEf7qhfI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UB+QybRa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BD7A618E3;
	Wed, 16 Dec 2026 11:49:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C78E1F00936;
	Wed, 16 Dec 2026 11:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421793;
	bh=GtviEPrPZ3h4S7vDumjovLbbCSfpp5HdhU3gRB8jjEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UB+QybRa7XD1wXYqGUbFATqLR5CXGyRWgtKuuPqvpz49LPJLtxsus9rbQmcgCao/3
	 pz51QATQVkLY9/u7Pd9+4GMY1uYV4+CpB3i3w1WBEWGZbegJizIMNaiGRXbDkYz/1s
	 2n/Dh02YdwIiVVTkoFPs4rp54UdX9epYf6oHMWRRVygkRndAyeeu7GWjIWfFySwsox
	 Cm9CFlKTVlyKR92uk+BSlPOZfebzf/BC1mt00N1A6SMUezyzmqBYmLzEFGMdZAaIGD
	 cf8qWhggoMUKI1ItjkyIckPoU5ysvB4iGtqdGSNO88FEFdJiMdI1TXlgATbWX87vWl
	 mySwnVbksZ3Fg==
Message-ID: <sashiko-outbox-272934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 1/5] rust: alloc: add `KBox::into_non_null`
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
Cc: "Philipp Stanner" <phasta@kernel.org>, "Oliver Mangold" <oliver.mangold@pm.me>,
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
 =?utf-8?b?QmVub8OudCBkdSBHYXJyZWF1?= <benoit@dugarreau.fr>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-unique-ref-v24-1-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
 <20261215-unique-ref-v24-1-ceae387e3f20@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:49:50 +0000
X-Stat-Signature: ps3yuwhteuk8pn3qhbxqk3ier3utit7r
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C6196C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797421794-695233
X-HE-Meta: U2FsdGVkX19FQfRv/WIIG8ItRgKwzUF5TIpX4IRzvrBNolOAbQIv/56KSTabAJg1YZBNONmdudkIoZECKANPazN1wg1+9rhmwRKEqKPiN+3tl0gw0QcH5Ho0ZCmYu9hPkGtGnwEn9dEhWZP0v8+F53lk+xp9KU9OQ/iUdWHTnzdUZlOTDPDaVffBD11LjturhWeHyAyKeXTgeessF3CTFDjBBV3BD0lYjL1gaHjQ9opxowPE/7x1ko5NdTc6wK/w6NMc+SSkqrd28OsYQvccUz7qT0y3MDmbmJ5uFjFyKEeeM4cxQrO/PiH92I7tUv05mUrXyzuyeQsrVxfJ3ClsFtOUNJ1wzipdWZ9q45QqFdXahL0BOItbg92kfDt3A26QPP/Gnb+861fgbj4LfLhUGJhLHQbMp2UJx6iEG35zvrel7zvAiLVWBUnacw14XSF+nSkHDL61u3HN6N86meMgAihmn6DgmYhGKBs4NuNxoUWFoGBMLTnmRtJx+I9btEiAuyZeIbd8WyUhkQRFzdBzFTAKiFfWUJJNs3BmBZfjtuAHAkIAdUH/rPac9NNemUDc+07derUD4c1UJO5YhRNFYqStTpjodl9ASdH+SCtW5s/0zmVeL26+zrOO0leU+jiPU4Swwhja3aOn3tlfeuFL2l7MfUkUTbOxjw/YkxSnUmYXuQXIQmPlIeZNmH342LplVCCUL4PrIzX/93/YypN7oKxBnLTHEZBJbGnY2ugxMPkqIT6UlI86c4XS5AvbAMG4vQRNnmDCdLSK+aWJKsH0wCxSONwbbdUdE43WF1ZNgXu5kAhJUC5wWAhDQVAy2YIEfz65GUUUXJptIGyctq9RqLaRmn5HRcvxfjQ4pg03te3OWIejAmTADHG2K4DKEdzmFBO1vMO+Up4jU0eEerTjyqf1UqhoPFAIYwRc5CaWnvSiemYBwT2cK+bs9Ek1I3kpSnJBJlC7m4gc3qsMW1Q
 mru0ijm0
 v5IDPDeDjgk/YpHjFGMjjzTlgX3hm/9q+9a0kukGbEbZNPpIEzvN5wgKfhHMakO2px2F+uPJWdpi7mLU6OYbhUSOkpSYAq8p1AvZ60D7wgtYByIlB10PMxUgx2RCdbUF4cXLVKBKo7OZoA1SgTrDVoj9XbcISokqHVG3x5KuUgIm9YjhE4/lcWInlxBqQtd1HTK3Fts7lFB8ylmOwWhHEXnxa0KOMZGF5Eay86IkJdH15mD209+QNffhfrrqYaVelNN1+FPikef9BkVbluX+taCHrDfHxqhKuX2VdTmHg9ZPL3/LVi7g46T2D2sht+4QNievNz6c9WRuPxwR9y00J360AAHt+fha6ihB/evRvh+qCxqrfOSJt7CIE4e1hJK0DSiJJb4+Yq0e10yhlyGy51ni2/poG0xBe1J7yd3Y6iODa849oGI75zsUO1Vxt6Dkqt+ypvm/QZsfu9gh9Vn8MlhsQ3iaqKf1u+SAzHQk2t08reihkk8G5P80sK9gUrj9V1MTJ6DPJ484ebEUyx4WdQLSq94Atvt6SFvRBLcmgxK0Mi3+hoObOiy7B8+yWKfzVtN43l7Tnd0C5FHSbo2LgGLuZyZnrXMbaR5xrhjeG8w994mjjfM7PFTzQtnQeagsUZWRIimLZpPhirYgTliBLZzrQScFa52lqS4HlXoGilVXGnzGQc3gJgE7HI0gkWPEHxEmFR0D4w0wKEb+vJLz7bnKEnNAnx3QZKRTRX7yI55OVYZXXNPWCKpICiw+sLCpvwjwVzihn+cyhOK0/gm5hH1qjvznzaDlGniTIQK2g1KEcwl4v/4jkskmpT0oau6rpbXlMWGaE/gBQiHG1j/50pFpjZ3qw5Az3PSnK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: alloc: unnecessary unsafe block in Box::into_non_null()
--

commit ceb269cb7d7c098e974bfbe3aea34d762150fc54
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: add KBox::into_non_null

This commit adds Box::into_non_null() to consume a Box<T, A> and return its
inner pointer as a NonNull<T>.

> diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
> index 2c929eb1c3d65..7e8ce3b366739 100644
> --- a/rust/kernel/alloc/kbox.rs
> +++ b/rust/kernel/alloc/kbox.rs
> @@ -211,6 +211,15 @@ pub fn leak<'a>(b: Self) -> &'a mut T {
>          // which points to an initialized instance of `T`.
>          unsafe { &mut *Box::into_raw(b) }
>      }
> +
> +    /// Consumes the `Box<T, A>` and returns a `NonNull<T>`.
> +    ///
> +    /// Like [`Self::into_raw`], but returns a `NonNull`.
> +    #[inline]
> +    pub fn into_non_null(b: Self) -> NonNull<T> {
> +        // SAFETY: `Box::into_raw` returns a valid pointer.
> +        unsafe { NonNull::new_unchecked(Self::into_raw(b)) }
> +    }

[Severity: Low]
Does Box::into_non_null() need an unsafe block here?

Box<T, A> already stores its pointer as a NonNull<T> in field 0, which
Box::into_raw() extracts in safe code via ManuallyDrop::new(b).0.as_ptr().
Returning ManuallyDrop::new(b).0 directly avoids the round-trip through a
raw pointer and drops the unsafe block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-unique-ref=
-v24-0-ceae387e3f20@kernel.org?part=3D1

