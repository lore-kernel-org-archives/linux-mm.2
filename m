Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB4B7606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N95gm+5c
Received: by kanga.kvack.org (Postfix)
	id D53E86B09BB; Thu, 10 Dec 2026 18:45:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2C696B09BD; Thu, 10 Dec 2026 18:45:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C68716B09BE; Thu, 10 Dec 2026 18:45:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 589706B09BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:45:06 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D17681C4299
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:45:05 +0000 (UTC)
X-FDA: 85529706570.28.9FBB186
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 29903140008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N95gm+5c;
	spf=pass (imf09.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796946304;
	b=FRBhbb1METhUwPcts0UV3IrcdOVLjf1FRP8D4Euxo+puROb2pVvvHojL+3e7+WyPlYi6vb
	hpjxF23ZgUlRTJKtvTQ9rAtay8j3tppNetIRtvuYQMVzM79iBD1JI9X68zGsbWZwgXF/YA
	q395UNux0mX7xEnxRCT8b6v+hlhHVbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796946304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nRWTd2INAKZ5ZLTve5+ylXcCaThaaVMnkNlT8p0cyLE=;
	b=mPDhGEpxgqLgk3vjxKqMRbkJAeV36tnFBL85g1t3RfEnmEqVVTEcJa6dQr4N6GvWT7PS4X
	+LvuEAwk9uMTkGXpfSzV595n79ZrEwMQFEN9b8P6+aK1b7MmXdlzIpIEXOVcSYv1o+ivWE
	nhHvBq/S3KN3dxrGbqqLL9Ea80hdQTI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N95gm+5c;
	spf=pass (imf09.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 293A4626DE;
	Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8531F0092B;
	Thu, 10 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946302;
	bh=nRWTd2INAKZ5ZLTve5+ylXcCaThaaVMnkNlT8p0cyLE=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=N95gm+5c7er1HmCjbYVcJLFmVrxDV2FOroUPWkU23bnuoqxSMwPsTtJpTM+B32juY
	 M2fb+MN11Gq5r19I0jlY8QMe0dpy94ZZXh0WhgHBb+3bKB+55UB2TFSE0NctP60j0S
	 W0jLJ+VVaWB6tLg9yp2cy7uZn52YmNEKerCLTj21Mb7PMpczkWvtcD1Hxoo8/ik1ft
	 EZZco2kNTlEPWrz1+TCf4k/nQU6EDs1SrMa8UhHEt214uk/uDMINFGbrE95wbvcsHe
	 bEqgLrHW241RunoYHjGo3G1eF6flgsf2hjJy90guUsi9I9KbpKPn9Fg3kdIWAN0Hw9
	 eizMtvnQbFrzA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:44:53 +0100
Message-Id: <DNHGAQY4DNC5.3160IK87MIZDJ@kernel.org>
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
Subject: Re: [PATCH v6 7/7] rust: vfio: pci: add Operations::bar_len()
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-8-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-8-xinmengs@nvidia.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 29903140008
X-Rspamd-Server: rspam03
X-Stat-Signature: isueaermnqwyuyt6uc7ycj348bjr97co
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796946303-296255
X-HE-Meta: U2FsdGVkX188cvin4e+I+fAH0C49EVsqDuvUsp+erlLNtHHCQxjV5HKtV9owKNkCmfvm1TooZEC/HzlxpFLEHpX9bsjD96/XPXSKIQFrxEuW0Wrr3ZWGJ/hDAoPVf3gnMh/9LgHD2ng2tS2pALhJhYFKoYh0Ns+liXMpPbbUEDIYTkStXISOJvChh7JY5wAd9Ovphh4ogyKnWPL1huXmVxQvHE0+xCOmQCtpSzIHRfXro+UQu8zxagrR3C3MUll+vlX60u4CKj8PPtInoKrppwEHwZ39HvBxTB/921bHQoWpkiwk99MdNI3CydtYlxVf9gqcWHEuNEOgyMuuVvULWrTNxS2h/mXRBOpKwknyhZncnWCiM+QUkvBY3oZe05c87CsRUcL10xi4/j/6EVJGDFkc5GPw16BC3+Lybqz9aFKJuvYQ//NLEP3P7CW048J/rfRkjPECUFaiAzhO3VmBn182qh4dc9pzaqX1tPN9R8njYAE+jjLDEm6/a6qY60i7q/V0BpgTq/PDwbMu3Hw38VuaStmG4QF0NXUcEUgwAVERu4sb0pFBKT6SEAsyQtz7sblWMUq+upYanrGbAY417Eo8s5UXIomdMxIJgd5eLES6/zgLGH+rt6LRPl4QcC1eP2Uv1Ho8LpZmDbE7fzwyL70Q1miQMm10jMYbx4Nxh0LF/8K5mZL88cgD9U21+aV7pLS1eN1NdvG/oN3Nqeud6d61XAEM2A0RsDqOLjkyPfmnGKBaJLdQZry7O3o007ZnZJ/AqH9XGI2gGJdFFIIcZUMgUQ/42zg/Kwo3CZtSiekxjsib649oWJEnsRyy/4x06r/udt3q8asEoqgNjB36fsgXtf+Px+q6UzPp1gYg8JT4n95TCVvUMvAu4rRSLaDH26W9NYDAK9UK8Gu/40QppSVplgB7EKfTl8lUfg5qJd9R/fMJAh5V7dncn8S+WtfYsP61dkm1OwavB6JXXFp
 Ecydftl7
 PA8zYznZo+B7GEPY86kTq9EtiPXn3aCXrKore8dAfSUkMb1iP7+qTkQxcRApRXVhY67maUZI31P7xKISfhzc8hPvEo8J05zjI1IZNLiZuOCP6ODm/P3ccaqiNEIhGW2AByvCeCrgLSrGuRli5ZkiaulyiHkzNERoD4OWGU0LFd94B1ftWcg3ODRmqPcnVDzTwdnnRoYYlLcC+SDI5ETNuB+wH/+t+NMwoSlUJfdjIjBO+a2RKj5joPr6MPzkbhKD3sauzq8krPWOQFoX9tj8k1eYR2/ZrCVadajcugshgnUnMalfJXDxAdqzDcp4qMip/WTu/SYO1wSghkt1L/pP0HYh8Wd7xVvyANfekLqOG0y/QNDehVrMFMrDtzh1zQnQq99aVGLTMvaQFqXpjOU+dPMF8xAW3YpDxp/rz3D+5tV9MvOTNt1y+Srvx5IGk4WJVByZ2pJxLNPiaDwkT3VkQQVS5bIyXyGC4iAAQJIkk47Gg4O2IJk9ibKfNB9qG6QjlIYBTYmXlLLkvLTdBEpzEuTyrgb9EZsGCKZPVWkpH2wzZpZkxRVHasXWKm2FaH6U/vwTDxqk9HaxISRwPa261fi6wVqSu8oZQedd0O6FLUEYxCy8XCOuSCLh6Qpi3K+YlVLXP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +    #[optional]
> +    fn bar_len<'res>(
> +        _reg_data: &Self::RegistrationData<'res>,
> +        _open_data: Pin<&Self::OpenData<'_, 'res>>,
> +        _bar: u32,

IIUC, this is already guaranteed to be < PCI_STD_NUM_BARS, so it would be n=
ice
to capture this invariant with a new type, maybe pci::StandardBarIndex in
pci/io.rs with a re-export from pci.rs.  It can have both an unsafe constru=
ctor
and a fallible safe constructor that checks the range.

> +/// Returns the size of BAR `bar` as userspace sees it: the size from [`=
Operations::bar_len`],
> +/// capped at the size of the PCI resource, or else the size of the reso=
urce.
> +///
> +/// # Safety
> +///
> +/// `vdev` must belong to a registered `Device<T>` whose open data exist=
s and is not destroyed
> +/// before return, and `bar` must be the index of a standard BAR.
> +unsafe fn presented_bar_len<T: Operations>(
> +    vdev: *mut bindings::vfio_pci_core_device,
> +    bar: c_int,
> +) -> bindings::resource_size_t {

I think the function can be safe, consider this signature.

	impl<T: Operations> Device<T, DataQuery> {
	    fn presented_bar_len(&self, bar: pci::StandardBarIndex) -> ResourceSiz=
e {}
	}

> +    // SAFETY: `vdev` is a live `vfio_pci_core_device`, whose `pdev` is =
the device bound to
> +    // this driver, and `bar` is one of its standard BARs.
> +    let physical =3D unsafe { bindings::pci_resource_len((*vdev).pdev, b=
ar) };

If we add

	impl<T: Operations, Ctx: DeviceContext> Device<T, Ctx> {
	    fn pci_device(&self) -> &pci::Device {}
	}

this just becomes

	vdev.pci_device().resource_len()

Thanks,
Danilo

