Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D286606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVJgmE86
Received: by kanga.kvack.org (Postfix)
	id 932BE6B05B2; Fri,  4 Dec 2026 23:19:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E0306B05B5; Fri,  4 Dec 2026 23:19:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F9206B05B9; Fri,  4 Dec 2026 23:19:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 353E56B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:11 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 62B33160240
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:11 +0000 (UTC)
X-FDA: 85508624502.05.1C2E60D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id C660C1C0008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:09 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVJgmE86;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444349;
	b=hbiZ9sFML1CMkTQ/MW/4iyMYOUO5R4aQhKsga2xpXi/Bpk3wFSWs1jrIF+OKTphh2MYLjV
	Y04XLx0CgympT9HcswmoLxWDhMTvHnCPRgJ3SJKz0x9ytAQ8ckfgqzGe+06bD9qj1Q7j2s
	hXZZsxRk5oBZmohmrWcFgYBV2eK9Na4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444349;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ubHTIA9N/LVhQPbOV6G5tFcQIXFefjc4FKNbPaVmoP0=;
	b=N7ZMkDl4RKwz7OLRlDt3V98xz1ecC7dwr7/0rUJUP5CxovsONM14NeP+5dM4wgQK0b64WM
	TdR78yJB1el1nAwf969e6FhHsv6u3IdwfvvN1FbmAOXjdyB1gIx8jLKgMhI0bDOzNChHc2
	TTwPd9Ru1RWFcyiT+c9TEfyUo2WRI40=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVJgmE86;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B67861B3B;
	Sat,  5 Dec 2026 04:19:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D9E1F00936;
	Sat,  5 Dec 2026 04:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444349;
	bh=ubHTIA9N/LVhQPbOV6G5tFcQIXFefjc4FKNbPaVmoP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AVJgmE86hXL3r5cXw8qX2p9Ly5ly73La5Zr7qhMKtygnNOdtqWoQLSNFgNKdEAywx
	 WJkdQqXIvWlueDIfKBCijd5RYvuvLRYG5XVIilNN6eDXzJ38WD69W8vOrOOjn82TaC
	 421+sunUd7mALzdFfsXT4epYUuZ7yJ1iFJXVmMYZokeCqmAAGls4P4X6YvGi23TQbg
	 ruWVXMpTi9v7B4YJJ1mqhg2B/LbDeVKsy4jVi8kK60ctCAcBbnJ0oSPGT5NcRqBDgW
	 y89rLEu5zWovhZK8WBwUQTo0cJ5s5VtXDEsCR3qJ+XvUCn43ieovIKblOLCKfaCu3b
	 KruDuE/6dieeg==
Message-ID: <sashiko-outbox-251066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261204041727.4021092-5-xinmengs@nvidia.com>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:07 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: t7ezkegb1he8qteejqmhzr1fhe6fofa9
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C660C1C0008
X-HE-Tag: 1796444349-648028
X-HE-Meta: U2FsdGVkX1/LyPQWJO0r5OH8xIwpjLx5Oq8/JfKn46PgQ0sxKsCREF1Xa6UWp5VQAiMD+UU54ZYDFpiUDr4VEpJuR4Og6XquBf+jFIXm7dvlLT7V+H0PiKUgawA7OorSZHPejBwZpXI5/15K9Fkx2VTMS4P4GecNYr1dSfVgmfvy8fWZoHKcXXxZhiKCPuuJVrgFrU+r+pyk/VVNblZwoQEbopFU5akA1vQGwfKDkkmglrxhFI61zhGHPv+u0rij5ZW4mPBjn4qUWPFuljWVqJDbHojrpFgFQGGrt0z+RMjZCg2LZn4x6LGt7wSaVSEjfClGbE1ND27DgujYlqwdrcBY/yCdliIp86l9E/pclJOXdVwHVmaAnzJgnpV4Sor7CBR8Q3g6bOu/ksrm98SScJvSNDmeYqZYFkozN77+d+x8tpU+JuMx6721anJiBXcMjNK5xZXZoo8FhL+huThf6k+wC6i9lergG4sMcix8+xcXgLC2WYvuKQ6LJ+XYnf3bxxNlRrou/oRC2bSP4ZTAawmiHpJIbOfqNJ/G9rDXrg/ikMwIZoV10Vrg2Gcnv4H/q+Le0c2fRFlBnjdmRGUQUYCJL3zRTLqgZy3WVHfpb1J76HJckl9N1ShqaHGvc2jPEaBKNHIIfr8u8mdiwmJnCLMVq/FO5UCOINgdU0gf/u3XsFRUCX5Grsl6bQl0GHV/3cPrzzNuQFmdBRxRwraxAbk1q/xjTyTqCw0K/rEcQTPW4q68wTBLXReS+q/k+1w1wrr88vhSwpJ37HMLS2Vx8ews7OLS90Jui7KHyPRqjc5RctFOOn4TXSTMvIruVNtN+bAcYAPry62p5bS6EtMmYI/INkjzcO2AiyLLAcIzYgWI+rnL/IxS2Vk/Xl6elPy23yDhvfuxOW3pR6eUQ9AW0qoFhTGD73NSj93BnjRchndZ3KVpEpYDOFZOFa2JnmAXRBhtQpjlBV5SKw/EXsq
 Xk5Zk66K
 NkyGVz+a3Yo6oEDvA0MVZ9K5BvRgOSa9sHDapIZ7GMuf6ShvpqH2Gn0uJPS0pib0+DeOflYgnBfM+8I0Wn33WDyHR4iA2mjPXDf7DeprAsXjhnkCzl46vsc4Qx++pTS2ESyo5eiou7lnbUlm5r+j+NL0QE26fYGSBBd4Gh5TtCwxF4FwKX2mIZThqUmY8iJ2/t8Q++hWKlmxHZOxtbtbvsl7K26eheM/P4js0FpcLXvodZ7pyqZa9SvZ1P7aIYcvq8Y/L5b6x6OFvhVoa/GH+eVZHqCFsFDIvV3kG9Mt0GD5TIVpp8dTzNAkFGOo2nujijaBVKnezqeEc9b5cmvbTfhI2dDK43p8byEKm8ZZJqmbgogfr1jt/pbuBshwgYYGDw2HIemxD6W+ds+ZFb+Jw8hVGxVqQeVusev3aN8atHiYUp2IaIz49oXT3ae6TCK9QSxRu185xZLUqkjL5uNc0yzIAb3GeWA9SFQlqGjF6d7uUgUjJEius8ulu1CprGQwTTa/SfO6jSdNtgmQeS+jAGD+fEupKxf887B/j7zbKNjzrZFur8JoJCwbglfcgFVA6ByV4aoXlQdR/VYoYG42rbs0zrqY9ghib3jpn+irtaT+9T91uQIu5xMeHDpeXdb83/VIY2+zgm7IfXyx9s4ym0lxcRUF8TCOUCE2tA/gZz3X6QzoXOyQVEJMu9GUu1ygiSLCXZ+4TrID8K9lPLBExAl5qWLkf/hpTnpGCWW8d1DPZ92MG4+zGtXEb4FAUMi16soiBIzteiXryUTRtPN78LPsdzRsCb2eeoNOqXk65/cOTtLOgPqvM4rS2o061sJdT+DNA7XHxvSsw3z4JT9v4Tl5be5ysG6X1pvj1+vLntvMOfjD/zQEuuf8tvsI333EhwtNH3Xw5m3R38zJL9ISMGxtEltLGlIpUVtdL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rust: vfio: missing #[inline] on small and forwarding methods in
  vfio::pci
- [Low] rust: vfio: build_ops!() duplicates
  as_char_ptr_in_const_context()
--

commit fc553fbc4c9de5d8211c3a1d37c9e87f322da8bb
Author: Danilo Krummrich <dakr@kernel.org>

rust: vfio: add PCI variant driver abstractions

This commit adds Rust abstractions for VFIO PCI variant drivers in
rust/kernel/vfio/pci.rs, along with PCI device and error-result helpers in
rust/kernel/pci.rs.

> diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
> new file mode 100644
> index 0000000000000..728baf0c1ce93
> --- /dev/null
> +++ b/rust/kernel/vfio/pci.rs
> @@ -0,0 +1,880 @@

[ ... ]

> +    pub fn with_temporary<R>(
> +        &mut self,
> +        operation: impl FnOnce(&mut Position<'_>) -> Result<R>,
> +    ) -> Result<R> {
> +        let mut next =3D *self.raw;
> +        let result =3D operation(&mut Position { raw: &mut next })?;
> +        *self.raw =3D next;
> +        Ok(result)
> +    }

[Severity: Low]
Should Position::with_temporary() and the other small or forwarding
methods in vfio::pci be marked #[inline]?

In the kernel crate, small helpers and thin wrappers around C bindings
normally carry #[inline] (as Position::region_index() and
Device::core_mmap() already do) so they can be inlined across crates into
variant drivers.

This also applies to Device::set_device_id(), Device::core_ioctl(),
Device::core_read(), Device::core_write(), Device::core_get_region_info(),
Registration::reset_prepare(), Registration::reset_done(), and
Registration::error_detected().

[ ... ]

> +macro_rules! build_ops {
> +    ($T:ty) =3D> {
> +        bindings::vfio_device_ops {
> +            #[allow(clippy::disallowed_methods)]
> +            name: <$T>::NAME.as_ptr().cast_mut().cast(),

[Severity: Low]
Can this use crate::str::as_char_ptr_in_const_context(<$T>::NAME).cast_mut()
instead of duplicating the cast with #[allow(clippy::disallowed_methods)]?

rust/kernel/str.rs already provides as_char_ptr_in_const_context() for
const-context vtable initializers, as used by other subsystems in the
kernel crate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204041727.4021=
092-1-xinmengs@nvidia.com?part=3D4

