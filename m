Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC2E1606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 01:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4fWTiGy
Received: by kanga.kvack.org (Postfix)
	id 2B9486B00EF; Tue, 15 Dec 2026 20:26:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2631C6B05B1; Tue, 15 Dec 2026 20:26:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 152266B05B2; Tue, 15 Dec 2026 20:26:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E48436B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:26:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 51CD6803D9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:26:46 +0000 (UTC)
X-FDA: 85548106812.23.FC46BEE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8CDC0100010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:26:44 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4fWTiGy;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797384404;
	b=3FrpxT5fDdjiN1+DkY0KF7n2THIBfb1HQ10ggvOXbm6woQaSj55X3AcyyRBznqV6MeWB5D
	Ik/dVA/oUXmnkRslb4l+wlHk058iQIprS7ABkHoVWOiSMs5oSnnJhuJSkOszAvYyhMp8vj
	jnQC0MV3eleaPWeIrBuhcktBHe+wgJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797384404;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VTt6rV0ZBhLJHcmhgND7uXKpD1hvMSCp+DR8nIbwtbI=;
	b=DhRfaIaCfzihYxtvzTpRF4E00lXxAWQyc6B5Nparnhs7n+z8h2u7NHJWDLG8rA7B54J9PT
	h2NSp+5awczusXa0q5nNMMuqnDwfzwLq6DkdReDS3cU8JHytxj4AxWbA76g1bgT4ziJL/y
	tU++3Fxqcb5BLvJAHbJlYuTkjKHUDIs=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4fWTiGy;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A07F401C8;
	Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AB461F00936;
	Wed, 16 Dec 2026 01:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384403;
	bh=VTt6rV0ZBhLJHcmhgND7uXKpD1hvMSCp+DR8nIbwtbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4fWTiGy/auv+u7OvyGM83ssXNaA9b1paDJojXij/QcKZMRqmaxJfRtks7WbYBtzd
	 xNfLVkJQVRRsZjp1lyTf4BbReH+OqMd8KuB0AN+88zUiTgpff6l20zyvuXL4SKzq/t
	 35QJsPYglIJtbPMBxAI9BDmcY1XN7n4yFK6jkedlE5BMjxL4RLDn7Q6hLCOAzW+bET
	 jAsOo6AfLd84yGWzxfbuSPz/naNHNjQaIu5TSR1ozo20RB+Y2TOeqb1+yp3BifAlgM
	 loTMJhcZWIuAdWwgz5ABitgVB6PvAySAv1vezFU392w4UBMiF3tYodfV8zNL4SKYRc
	 7HskCFf6Qo/cg==
Message-ID: <sashiko-outbox-271778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/8] rust: vfio: add common VFIO device handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: "Zhi Wang" <zhiw@nvidia.com>, alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261215012447.2730289-3-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-3-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:26:40 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8CDC0100010
X-Rspam-User:
X-Stat-Signature: 3mgauzhz7ma5jsxiwjino8h79twwrzar
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797384404-636510
X-HE-Meta: U2FsdGVkX19XGeZy8ep34YiTqWsGmPbiziIYZ2X32TjUuRxIajJWjJ4vtdh7rMpH01HgAYIpABCmCRe8jDlQbaPrW87zjaDAaGVmteLT6zmnm8hfveUqQHF7Iwv5T838p+phf1MFcuhiXfJwSstT9FYA3e8uai3BdDgnE+PrHBNYyF1MNLiI+c9+P779Gmvx6zebj043cYRGuSPIYVRXDgA3o8rMaW3T21G9vJHLjU4e55IldMTkfro++9TMCrRe2nHFxAbTkldRcMpOrP+3c4urRvKQAvpf7Sb5msPkvMCtFGy79CKd3brQrBZ0OEyFSbRaVu0M0gKHPvZCyYXp4qk7CM3ifAvQm+XFkYwgFvnGfXXwHS+PQzUuQgnfILR0KYYcXsoM5AoUOZEfEDYtPmjxlkAm/MGUaZnglYx0vJcSpN5bC8cFUYFBMKRF5NGTWUDzP4KdCj0lGmAdS4ai4lpCuKjiYN+ZNliTrOQaYCyqVyG3qoEGNW6677kX+cNZiV+Zat8Q1fN2qMWawpti9hWFhywVp+m8DNMLdU9kFfm0RHtLf4tGNl6LNuvozh2PzpL5NkCfUBDadKE5ObTvJwKh5PbuAP0OUCYIgnPFySHHsJ7aXoiG2+162DvMpXe13/OtCAnr9r75KByPDitL7EQQbWBmyYOExZWZfrITVRWSM9f0MHs//x/rkvFMPtFyIPv8cbHMxPzsYcCf0tDK3mr01khAxG2jH6nZ3xFIeBWxCR329DWlrUlwI5IzJoA8Q2aDkIcuN/lf5RetY6ZrjZRa6SPwLizQOmxX/31q8ZNitZ+04i0DcOypThVHdnj66KSSmnWbhDTxsgda5dn22aWf3MCoF683enb+5Iu/EU+fhCkZDRFaZktCX5SS/lvW8LfABzkLI4RftyJnX8+fWM1AHGzSDwpimMGzNQ12wkImUaZWZAGfL3PdQEZLPbZYul8MTNCdwlLleHOe1sO
 HJtdRsuD
 bA7GGn6w9ZuyNgMn/8qEDGQyw8Fpq4zbr78G9Vv+jXEbein4W7+9VYZnOk4IhSQZJLCAgJwsdNuegMA+67ko/ko/Q0X7OfBkDUDMm0TrYk7scOUEkXQZDVWqafgza0c38GELNqaDT2TtpQ1SHAZSa/UN0D2J8dD0laqMmaRmOtsbm6MltmaxTAxfqddK266Vpm9nrup4dyss9d07hNvxeTZf4COAMzi1ItbP0q9wec8xAUe66GWB7R0hJ9YR0CJSRLKcG+Uh/4QjaqbN8vG+tVF4ZBzgxvayrdCP4I7EEUrIO9G1mjsz8zd+UFITO6FBY1CeELGnuGuwzpfbs/47gFdfFvXENM7V2vn3pqlhQVfNDqCDrozj2jTVcG6cQs6n0Eb+H0bm0W5fG3vHwRte6kwaMeBs1V8qxZcgiAeeEqz8EAZpr3quUaz9TVQI6nPS4dIu/fO8urJloWyuMmom2QYYAcuGAusxRCi3F8RNxV+sF5myIb8h01yOapwq5cFeW96m2NBE7VWiBUI6FuYErm86tEeheO1ZPif6exSr6TCeT4zgfYETZNINeC81Bc89hBQyCWHHhSFiuSrWCLLF0efvTEHb9XJXa85fxLYd2lRLw98K5YQTK+GICHNsbCek22N11t+8nYhnG/svKX/kud9MO7Ppz0craIQj5inxx24m0Zr48/19riq9IJGWsPtiqoD6df18H1zu9PG4vJOdJcLQQLIZiZyk+W5cdU/7B2JIPbaA6ydJ5LvjsynDCA/haEErhPmToBcg59fSHXvLekum7qy4xTaJJdhy/P9VTpDzKfhvtWgU8eS5RBd0CPtMFeV/dmNTlnAE6OBcuanMY6raG0qvqWCOUanRJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: vfio: inc_ref() accesses private vfio_device::device field
  directly
--

commit 114c3727cd739910b44cce49f4996b6a5e01171a
Author: Zhi Wang <zhiw@nvidia.com>

rust: vfio: add common VFIO device handling

This commit adds the core Rust VFIO abstractions, including DeviceBase,
callback-data lifetime handling, and reference counting for struct
vfio_device.

> diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
> new file mode 100644
> index 0000000000000..1744bca3f70c5
> --- /dev/null
> +++ b/rust/kernel/vfio.rs

[ ... ]

> +// SAFETY: VFIO uses the embedded class device's refcount to own the ful=
l allocation.
> +unsafe impl<Raw, T: Operations> AlwaysRefCounted for DeviceBase<Raw, T> {
> +    #[inline]
> +    fn inc_ref(&self) {
> +        // SAFETY: A shared reference keeps the initialized VFIO device =
alive.
> +        unsafe { bindings::get_device(&raw mut (*self.as_raw_vfio()).dev=
ice) };
> +    }
> +
> +    #[inline]
> +    unsafe fn dec_ref(obj: NonNull<Self>) {
> +        // By the type invariants, `Raw` begins with its `vfio_device`, =
and `raw` is the first
> +        // field of `Self`.
> +        let vdev =3D obj.as_ptr().cast::<bindings::vfio_device>();
> +        // SAFETY: The caller owns the VFIO reference being released.
> +        unsafe { bindings::vfio_put_device(vdev) };
> +    }
> +}

[Severity: Low]
Should inc_ref() avoid accessing the private vfio_device::device field
directly?

include/linux/vfio.h marks struct vfio_device::device (along with the
other fields below the private comment) as internal and not for driver
use, while dec_ref() goes through vfio_put_device(). Reaching into the
private member leaves inc_ref() and dec_ref() asymmetric and risks silent
divergence if VFIO changes its internal refcounting implementation.

Adding a paired vfio_get_device() inline helper in include/linux/vfio.h
and wrapping it in rust/helpers/vfio.c would keep both operations within
the public VFIO C API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com?part=3D2

