Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCC06606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRmKUZzs
Received: by kanga.kvack.org (Postfix)
	id 072586B066D; Wed, 16 Dec 2026 15:48:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0236B6B066F; Wed, 16 Dec 2026 15:48:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7C966B0670; Wed, 16 Dec 2026 15:48:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C66396B066D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:18 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B7B61C0B5E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:48:17 +0000 (UTC)
X-FDA: 85551033834.05.AAB58B7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1720420016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:48:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRmKUZzs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797454096;
	b=7VBlX2k2yyfiUHXbFr4oM9Pa/LB47cDQLilPPRkqrwiOsCgt1bQpb7QMT26TsxGHf189sm
	8+j+FXeb20WP+23qYSB02NmFUDtLykux9lRaRUFSCpdce5L0cbAYz1dYxyO9vCM1j0bnzh
	7Ch014bB6NVAS81oZontQ5WoF8MGjqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797454096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OKos0lgWzS6Gt3Ze8e8cHkoBxqakPuIBURO7emNSe8U=;
	b=n+8XrogI4+gaq+1iIltYqdV9e8igs0F0cZhh0e97/o4gT/Z/dW4DjsrXi5e5lq2kzkmV9D
	i9DzRsX+VGWRE5jDS3gXgtFirjk1KzUj/h2pgXLmke8FriQxQnDwbp/Lcljl5oIwZODXky
	wRypTkc21oG+tPbJ+YD01VQmaXRt3Co=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRmKUZzs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D50860612;
	Wed, 16 Dec 2026 20:48:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026341F00936;
	Wed, 16 Dec 2026 20:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454095;
	bh=OKos0lgWzS6Gt3Ze8e8cHkoBxqakPuIBURO7emNSe8U=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=IRmKUZzsBFtFPOMKzOGTi/eyE9qpc8m9sFNQanwT9SlMSPuhrTrZZuM0p2+VqAEJR
	 TIE5xTNj/9u0XZtUG0LCJxti3G2KmGoxSw2WH8NUrtAKTDmO38vHf2FvdVnzp0utu5
	 YhYHKWevTaBB8DcGbttxJlLP7Dq0VDEzZZk2hoZJcuO6BRHipF9aeM7JTps0T4KwI7
	 xiAPc5cCcH8Nm/K0ne3HkaQpW6oSYaJ4rzaFVseIiyiYWpJl9YN6/zMWyU/5urjq2R
	 De+Pir0QARDJw/eSLrFUmxxF7OyGJHTMHX4EM+V99ipaDjm1ijb6YF7Gal4wvlv1DP
	 4tKH+8aYr9tRw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 21:48:05 +0100
Message-Id: <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
Subject: Re: [PATCH v7 7/8] rust: pci: add StandardBarIndex and
 Device::from_raw()
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-8-xinmengs@nvidia.com>
In-Reply-To: <20261215012447.2730289-8-xinmengs@nvidia.com>
X-Stat-Signature: 5izap6yposn86bbhmfiiafdfw7nmxi81
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1720420016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797454095-944233
X-HE-Meta: U2FsdGVkX18yOVgblCZ8lvio6LJPL/LQ7qX8c7VBZIzQmcSpEnriHXSlsTTqXa6WAH8np8pcWA3mnYutq94M0NOTomRtL1xJ6vzai7mO7w3szlkCTErlP2SmafPRSE3gRSVZiIEaGCYwVpsqCA+Aaw2DUUbXTfCg5B1Ovp7YJzF0YElEXvrp/0FZQFL587fevRv284nbQaak7VAgqKA5PaH7GnJFSrxsxt2dtLIhCMgcxTJgQKhWtjdU7dz0W96oDucX1xOPDLzOUI038gO442UmerpYUgTLMuAUuN2mtesqljL6axd9DaLixQTOnEEEjiDl1acIQGH4+LPHBpQAwYPJdjWR/jt9PFrSVzwyMstuM8lTR3n0HuhtYFyx6wpJ5lMPpnA07OO/fXAPnAAsc9nw+plNZHcl7+ETdwwDGRT9Kp7Xa6is9ia7Tcw3D4DjrsMt5Li+y+U+/zBUHcbNoqoyG8W1BC5JLLMLsjE3RmXYOYWMLG7J0FfYh3Z2Zh7WXWP9ozfsvItIT0Pz0LuX6YJzdnSyY4/0eR1hUgx/tPh1buYPTuvab3gaQ/m+3Km0GCcJVe8zicx7IaKwb3GPnEJvwUt6jRMWUb8riFbeQWl8leKT7QkfEznN8ocemhaLltZw3w5U6r08E3+X0rjNFNxJ4ADVG0AtAACl7fIDIdcDNpV7YZVxHB9SA5CbaKV+qhHISrLOzo6Sc/a7ojhWPKMr/483psJ5TUhDVoJM2AH52S5fneGL0JmBk+5iSsztsmnW4DBBOSwZYmjePn5jmjIuNHoT9KU2ZFkVojqHSLjstL8MNuDg9o37CIpy41/FMJLPwTIIObAOE4V14tr5jqVwsP8o+UsY+EzMfNME6gJhjoNTguwQ+UtXXqs7NVLNsUQbyqvpBj4uR7C5yeJzyml6uhmjKblJ/1tlttn/sBiySPdmoOELUDhIvf9/yUVez8qOCAaP1OtIyBVuiPl
 8xCWklTe
 plFnEpuZdJXR/0vAN3xwP0XFpV6/zQ+GtyYUpWkFRCpa8XErvqQRVv6cwNj3r7bMXk9UX8mB6faAr1wm536MjRDG0/sdOcv1iju6fT3FMWpZCwcDqm9RGjEHScMYz5SA92Ix+03GRINzGkf3uWzd53HZmK9Q0IwOO/aTcrJI88+sp87VqF1p1wRDaCeCDlaFLFxf4qpW0IjYyK5iX6GCp8Is2NYBJRWX332qVojOsvlP704Q6CpesGks0zAg01c5YX25X9ZdYAS/eLpRLYqvlZai6F6M74WY1L2SDrkJ1vkC5HP8qDWTrQacwSKjR9Uh2xPicPVLPq3/OWZVYsOsldCaJ7CxDE6MTrIn+mTFmxi6UQcGkLt2xH04xU3lxSYvHT6vTnOWPV5NSb3wkXEHCZ6JRYaUN9O8YxxiWCkPinCWuGLRWhOvNvngI8liBD5wscDpfUFRLXdnQQejc3SKywqRwmHQWZGdlFTLvVFpPMRe192342Bh7wUYRAyymkSGl/jPgQEf60cvuYbgBICpShDQSrVs5tRPL3V06yaCRET4Zm+R72qIHaL23e8kLNrqn8zPT9xXlqorkuq77xd1dJuZWuSAONTeK5mQBLF4+DNhNexsKGCTqAr96mW3qH+bGB/YgbYY6oS1HzCZudWHcKj4v6Yw+9vmgXg7MCgqyQSw7FNU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:24 AM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction needs a checked type for standard BAR
> indices in its BAR length callback. It also needs to borrow a
> pci::Device from the struct pci_dev pointer that the VFIO PCI core
> keeps, to read the resource length.
>
> Add StandardBarIndex for indices below PCI_STD_NUM_BARS and
> Device::from_raw() to borrow a Device from a struct pci_dev pointer.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  rust/kernel/pci.rs    | 16 +++++++++++++++-
>  rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
>  2 files changed, 44 insertions(+), 1 deletion(-)
>
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 706e8d8907477..1cbd61353c7b5 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -59,7 +59,8 @@
>      ConfigSpaceSize,
>      DevresBar,
>      Extended,
> -    Normal, //
> +    Normal,
> +    StandardBarIndex, //
>  };
>  pub use self::iov::{
>      SriovDisable,
> @@ -690,6 +691,19 @@ pub struct Device<Ctx: device::DeviceContext =3D dev=
ice::Normal>(
>  );
> =20
>  impl<Ctx: device::DeviceContext> Device<Ctx> {
> +    /// Creates a reference to a [`Device`] from a pointer to a `struct =
pci_dev`.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must point to a valid `struct pci_dev` whose reference cou=
nt remains nonzero
> +    /// throughout `'a`. The caller must uphold the guarantees of `Ctx` =
throughout `'a`.
> +    #[inline]
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::pci_dev) -> &'a Self =
{
> +        // SAFETY: By the safety requirements, `ptr` is valid for `'a`, =
and `Self` is a
> +        // transparent wrapper of `struct pci_dev`.
> +        unsafe { &*ptr.cast() }
> +    }

This should be a separate patch.

I also think it would be nice to avoid having this function. I wonder if we=
 can
just do

      // SAFETY: The `IoContext` guarantees that the PCI device remains
      // registered and alive for the lifetime of this borrow.
      let dev =3D unsafe { device::Device::from_raw((*self.as_raw_vfio()).d=
ev) };

      // SAFETY: The VFIO device was allocated with the embedded struct
      // device of a PCI device.
      unsafe { device::AsBusDevice::from_device(dev) }

where usually AsBusDevice is used with a generic type, but vfio::pci::Devic=
e
obviously always has a parent pci::Device.

> +
>      #[inline]
>      fn as_raw(&self) -> *mut bindings::pci_dev {
>          self.0.get()
> diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
> index 953e16735c6ed..e4e6e36a99d24 100644
> --- a/rust/kernel/pci/io.rs
> +++ b/rust/kernel/pci/io.rs
> @@ -158,6 +158,35 @@ fn as_view(self) -> ConfigSpace<'a, T> {
>      }
>  }
> =20
> +/// The index of one of the standard BARs of a PCI device.
> +///
> +/// # Invariants
> +///
> +/// The index is less than `PCI_STD_NUM_BARS`.
> +#[derive(Clone, Copy, Debug, PartialEq, Eq)]
> +pub struct StandardBarIndex(u32);
> +
> +impl StandardBarIndex {
> +    /// Creates a standard BAR index.
> +    ///
> +    /// Returns [`EINVAL`] if `index` is at least `PCI_STD_NUM_BARS`.
> +    #[inline]
> +    pub const fn new(index: u32) -> Result<Self> {
> +        if index >=3D bindings::PCI_STD_NUM_BARS {
> +            return Err(EINVAL);
> +        }
> +
> +        // INVARIANT: `index` was checked above.
> +        Ok(Self(index))
> +    }
> +
> +    /// Returns the index as an integer.
> +    #[inline]
> +    pub const fn as_u32(self) -> u32 {

I'd rather name this into_raw(). Also, most PCI functions use int instead o=
f
unsigned int I think.

