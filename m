Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE8FB606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAoBpGb
Received: by kanga.kvack.org (Postfix)
	id 0DEC16B05B7; Wed, 16 Dec 2026 06:50:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 040C96B05B8; Wed, 16 Dec 2026 06:50:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E24096B05B9; Wed, 16 Dec 2026 06:50:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 265AF6B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:50:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A4FBB1C3FFE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:49:59 +0000 (UTC)
X-FDA: 85549677318.04.F716CCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id EA80220011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:49:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMAoBpGb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797421798;
	b=CDW+Nitj1aRmNPepWoO8aqywQ2SZxeeIvW3TL7FnUZFuFkdxTyiglQy15rAJmkQE0qwOXB
	N1xs6bcKM1dP44hSYkk/KjoRwRgeAmxtZBdUD07GQNxej06aqF4Y3sIimhzdtYRTEBuhch
	IkhdVhiqNZal0Dfs1acSujpXPWMproU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797421798;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WJRt8Bny91zVlRCuuN2bbH2NsEynv1rhAtK341Uyz2U=;
	b=qQocqQwr9j+wbCFXhOgliNInGshvJlHRCBA1p5IQFpGTMjrJgGE9AGrSgg5+zL04JZyhR6
	XL78JSq52FNXCk4iaq/LYfuE/pTIyuI+U+VFVZUoOq+OpKrEzWl7GbsNrp54bIeMu76DTz
	exojZPVtba4LdOIcPw3EkMQebCxE9S4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMAoBpGb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 837C16261E;
	Wed, 16 Dec 2026 11:49:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C24D1F00936;
	Wed, 16 Dec 2026 11:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421797;
	bh=WJRt8Bny91zVlRCuuN2bbH2NsEynv1rhAtK341Uyz2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMAoBpGbO/+LAxdppk/OuHSmFigD8FLJmmpI49E9IaGTt6ZxAdCxyK7ExsDF/pcOS
	 7SfXswdlA8645Xar2eEXxjiga6VOu4RTTExbzhtCZnHbgPEul9GNdmsQ0ySQZbQlck
	 IG3dcxvhqT0K+yjOsI2pDF5QTwtRag2JZWZ2EMSUVnL1hZCedKXZf+645vJHAfT9VS
	 TpjCzgpRH+4DsqDMwvALCPzCHtueEihlJMf4ifk4V38LJha0CdLKyrImH/v4CXzUFu
	 9Mn+P+sD5iA8kpOiOAlWIOElpiSd90+1p/RTjXqukv1tTX4kEu/gh9LmWjA2udL7Jm
	 DVWPLUifdR7yA==
Message-ID: <sashiko-outbox-272935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 2/5] rust: types: add Ownable/Owned types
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
 =?utf-8?b?QmVub8OudCBkdSBHYXJyZWF1?= <benoit@dugarreau.fr>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Asahi
 Lina" <lina+kernel@asahilina.net>, media-ci@linuxtv.org
In-Reply-To: <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
 <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:49:54 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 49c1ci51quowoie9wqyea7w4qjkoe4k9
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA80220011
X-HE-Tag: 1797421797-46931
X-HE-Meta: U2FsdGVkX1/TFl0DY2JgrHE1Sq09GVnY0LvYurkui3dySI61qeJ2F7He7Fjzm1DkmO0lC1lemVzhRTp+JzSLAjxy1jkiVfHmV2XjCXkP72tYiaB0vRFrxPMLzdKzsYLjblvabSzqnQNIg/4jWuIjCSejb0gw72ZNqa+QtbL66nkco+kzBipxmvCHsWgauSYM0JwtlrRvs7dYw41XpSlC1BEEp6qfhgVQIWz+D0tblDvQwSvn+49u3fY1BkjRjKJJEzXJMZyxoK1wwt0/dtAHjoE0dYF/B5T7sUsOcwE/XlAbG1XJG1yap+enl8qxrcPk5ZwC2qjY4GZpa7D1RR5oBzzLWNrIg6rSO94rWvhsresentkmvqAQH4nhaTbjhBDBjg8OQM1KIeh5+k/dUe169aSUlKy9dhZyz/WNdMsFrxcalUsEMdnBcfE4fabYnFkLb7JAk1wOjkpPR727Lg6ONalpTUroDzzQRpfbc3RRldH1IGW3vB7ZXJWCt+UmAoBA6vD9n6YV7osnIF0A65mBDpqA7Orpy/ppUj+b/I3ndnCPbGc9TviseDOTcTchoPVEo9vPOkHrLcXpQWp98WxhdTxe21qPEKJaw9Muxzz2X2xvbe2FVlA2+REhP03aejPAPgz2Z2L/BP19eTehdDSILzf1G2Ah7wdg+sBtiwoDF5zEu7M2tSbAmu5VigG9qN0rYUAn13ykLad/U0g5QFR14Ie0K/qpuQHR8d/QESjBQw6JFTz40CMDowQcuxpdguxrlIJcOmeowvFSLX5CRSd1BjJIoAjs9yy2GqIEYamEfAEHFOIyt79vq7Q9soPDGiz5m+8I8dUsS06I0EXwilWMTulzjsXuCd8pWdXAMisoUSKLCZ6jNTCwTOc+N2eIgLdqxFgB954hYiXNkGtHifRRDuY9rNcfcSHUfQ/3B6Pwyk7yRadJRDfJiiiwigS+4SKb7nKziBaGvNIkl7zqQo6
 0RU/7PIj
 v13O2/GLZZcdUD5vYyis7V36xGiAULvhzxtcBgiarzxVySwvtEDhG1hY4ap9u2C3wvc2yGmUmjFcVJTfnEFlnFIIpWifgHPqrS5LNShxAFYPhn9277NgMHWM2Z2QwNWaKFTPTdASm3KsP/pFDaqJs0/d30GkFJyLwPx1Eotin20xkzXVOywsDQmzIddeGoYpWf2z1VlTohU+jkSqkPwfckneLmsQfFBgTmMMWEZquV0b8Qsa1lmYZOaGuRp76+rer0+hwdUCU6hKhAAr5EioGgwQ/7o7DewYfMgEhy1faM6hVC9uKsxAUAGGRYYXBsQ1UqZMpVhNVgKo5c4mC46gD/DFjK5A7920RpIaHIoQfgtBGmPGixGPbizWsDxw5iDmefH+0JpvaJGkR2/COKQxMMMIhyII4DZ+m+wn9XXFRUve+6iDTKedLl0M3tqByOK7kBNG35GCJJDZk949X1YN1glHq5YjOFCkEhJiTadMktzyfWgyi+i6SKEq3wmQtlR4rE88LM/UimgRPh9xnW8lHXvRNS3Zec6vugEs+96GoaqaXmf3upWPDnhgUpJ4Y95fyV0p0Abvytpy8fGuh5P8v7I4480xHIKvaK38z/Wld+YL05GhBzd87N7QZFNUMr5tjgER5csH3hSpKussAeDkReBCHT2jWfxHU35UtPIergv/0jxq1d0H7YZBB1DjTzxEIkS8S63NBZtlOAps0IHHgM2yqv2ucYxWfSYrRZsTZp5gEaLmsN0/bP/VN+L680JN06IODvBbCafTnCV15zK1r/FzfubHB5jzjX0hu8Q0GWQf6QlHWbvWWSif6HXDP0xbOiDLzkrMa/TQepK7e5dZyng/rgquHwUXNHkAoZnx3PJLlfPyzYyz7xI+rRXEKGxDGoCrKwq5lRbYGunyYmv+FW+fFcYdNtDAlJ3aLsbAO99lyPKUmZ1gqKM9uDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rust: owned: Owned<T> covariance allows UAF with coexisting
  references
--

commit f57cebe8df25d3673e8abff950d8f2557598e49b
Author: Asahi Lina <lina+kernel@asahilina.net>

rust: types: add Ownable/Owned types

This commit introduces the Ownable trait and Owned<T> unique owning pointer
type in rust/kernel/owned.rs and re-exports them from kernel::types.

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asah=
ilina.net/

> diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
> new file mode 100644
> index 0000000000000..ce36322ee5d25
> --- /dev/null
> +++ b/rust/kernel/owned.rs
> @@ -0,0 +1,268 @@

[ ... ]

> +pub struct Owned<T: Ownable> {
> +    ptr: NonNull<T>,
> +}

[Severity: Medium]
Can Owned<T> being covariant in T allow a use-after-free in safe Rust when
coexisting references such as ARef<T> are permitted?

Because Owned<T> holds only NonNull<T>, it is covariant in T.  Ownable
allows a !Unpin type T to coexist with other handles like ARef<T> without
requiring T to be invariant, while Owned::as_pin_mut() hands out
Pin<&mut T> to safe code.

Consider a covariant !Unpin type Foo<'a> that allows ARef<Foo<'a>> to
coexist with Owned<Foo<'a>>, stores a &'a u8 via Pin<&mut Self>, and reads
Option<&'a u8> via &Self.

From a valid pair of Owned<Foo<'static>> and ARef<Foo<'static>>, safe code
can coerce the Owned handle to Owned<Foo<'local>>, store a reference to a
stack local through as_pin_mut(), and read it back via the ARef as
&'static u8 after the local leaves scope.

Making Owned<T> invariant in T (for example with PhantomData<*mut T>,
matching UnsafePinned<T>) or requiring T to be invariant whenever
coexisting references are allowed would close this soundness hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-unique-ref=
-v24-0-ceae387e3f20@kernel.org?part=3D2

