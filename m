Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6708606A68D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYXZ9SiL
Received: by kanga.kvack.org (Postfix)
	id 4AC566B05C5; Mon,  7 Dec 2026 10:25:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BDE36B05DA; Mon,  7 Dec 2026 10:25:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D3066B05E2; Mon,  7 Dec 2026 10:25:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 97BE66B05C5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:25:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0AE5280A1C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:25:17 +0000 (UTC)
X-FDA: 85517560674.17.721CBC2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4EB9FA0010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:25:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYXZ9SiL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657115;
	b=lXZXoUvcv68BzC0h6Ke05a82juBdxMDbBmfZ2G4S+nFqC3Gxx0UFbqAoViaUysyzFEqZjK
	dKuhEy9gXj32z3uXCdrKI9eGFb1RjHyzjCupz1cgmIH+lUaQEmirx4V9E+TsfO/Pfl5ihC
	U1mSlLV/iZUmESeRUAtsu31zrJ7nurE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bF23IFBUQFUe/nk7wX8WhFvN4gX49fVXrsgwcxwBhLw=;
	b=kIAp2oqLh3w9CY8shdyfqSGsSRgWRcR6WBuTnSvA08GkxyOxeDvZdgaYvphDAVu7d/+aiD
	pjFJ42vCl3a7XXWQ90pNMXFmXPldl7ik+5SqoKb22XqcvjZqyA9WoEV7oopMgJ49erJCs9
	BWs8zf8tj3I+K9K+yYQnEgdSAlFge5E=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYXZ9SiL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FC4A40822;
	Mon,  7 Dec 2026 15:25:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9637A1F00936;
	Mon,  7 Dec 2026 15:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657114;
	bh=bF23IFBUQFUe/nk7wX8WhFvN4gX49fVXrsgwcxwBhLw=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=IYXZ9SiLa8pFTWZLYs6VkcX7SctHLREU7gtr9gzBpZCG6VqmRH/4WqcbQY2BO1+Um
	 v47O3IatloOAtCFCG6a2eYX/KLB6DxpF3InNUS+N0tBAoC/ZqNN+4GA9q1wGVNEG3Z
	 IyLRtGMOP+GVxJidR+uztCOiBr/8SBvxS0qrtkYZEcd4haHCrRX8NC45a9ViTNozPt
	 xhQRktErED7cXuUZ48xzBik7C45Z48QTT1frqgW6mSGTBcWZIFGr3qy4hKCn/2QpZd
	 QO+ieoeA4Pskgl5lY5SxGf6zzW8xrTx7EImfHKgQT++YSBPGy3dGCPM6ZdTPJ4zoak
	 FM40exHirz1GA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:25:03 +0100
Message-Id: <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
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
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-5-xinmengs@nvidia.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iece8dztoa4cgjf9mnr7osu3ofkntcgm
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4EB9FA0010
X-HE-Tag: 1796657115-388158
X-HE-Meta: U2FsdGVkX1/KwD3AFalFgsdLarRQ5NoES+/83B4lvfvQf0G1kW6PlKKqPZ2SyDhOPbhZHkHfAC6D2kHpfMR0RJwmk60djUQWTc73ZwLOGeaEQMurS4NF5lQsFseDZ/fnCKhPO7IMwrMLNQx++k+XPCGy0ykTAkYEhpu+YIcknDIDr06NuV/9ZQNZNxchwz6h2uDp7aCxWxRgBgZ/YlvMX9izPAIEPO5T+ENELJG0OiwuK3zWalavQq//LOKju/L0/SDTUpxodVIaJNywdzaSpP8GQzEwSQtpsPgkHDmDWy+IMDK3ALz3t+Nn9Gj2BklYg5IoPwM2IaZcZHlX36EAib1KYifCHmMjyPKMAOocA27MbdooJAOKtUxvYRYf05EXrzaHyElNGDQdkW9QT2N5tjL6EgPMmZ1pss57JhyfYhZ8DFdThDhZ4SbYdKthgb4THCOPPCL9zQtQqWMr9U9eJKk3TGYn9uEHp1GMZwf3JKQiokWA4IuWW2QLAyKaqpZT642cj5wmIrAL+/9k4Ncem7jQV2LDt2WaRCRdJrioiaUrPR6hykKm2zSQ8yLDbzzMUnd/+EnsFZ2QquKid/7xy+HPzhws9iJBcwMAPZEu09iCuYb9lkVNz9D/pl+SJRo7+DKX1ChlAOUs9nGFj7j+e88JYZsK0JwYSb4OhqWKsPX6YisFeqgj2wuZs/vj+BaM/nEpoUh3KL9gESmuoP7NLpqx9Yh2rkUxfeUyFQFF+I17bSLzwPMBDveuRf4rJESv8CIlRmbf5KsJuFLjx1B6d/QgoV9ZMjUhJ8JT8dbtcNj4f7CguI237W0IAyjCzBY7roCkcwzN/+xpB1ZDhkZkb1MT0CffcoUtrDFHZbhusQcfs/znn6/MVJf3iRfyi6CnGU3jDRm9Oz7S8LUd48gnXiySNhrzDOXcgIKl8kvX0eRLTFhlLZ9BI+TuoTpsRaBqAJzicGRBDRwFisTTMoE
 ejAyrU4V
 jAYULPO2YlJYgXW+sn7Jm+f2fQzTXOciHFnLl0rEGLBCHyB1jzEvIq77M1hMueUQctwbkU1f5Ew7A6kfvkkE6cZ2IndYd/mz6dLI4jX2Jgai/tRPNdCPyZHqbgPyTRl8/kEjxEUkiJOn7Qh11buJN942TOkl1WvTFsFQ7DacqRVGdUheCwUjpL4HmWmWoud+F06ICrsdP84HXcViutHyUPyf0XcrW+do4tZAuPL7lnj8C6A1q5EDwWC7dxT38TEFXA6MxPGjDGJcKeehy6gDl/HOWkNGMDYsSYKh+WWJYcuqtQhQ+2PBbbXzK7RPLYIh8F50S1qQ+ITs6WSJPaEYSLYCocb/NXi/jJ1fhhpJkj2Kv3JMteEKzHclTYPhq27PSRAe8+r4xVsJzSaVZu4a4uhbzBVIzFH6MK8gHt+pxW7fVI+03c+bqk6p22azsmU9r5vXG+DsA2tS8yBYfIimBauii0SRjyr6vCWLOkEFWVFSGa+rro8Ygl9qDseClMXk5TELklH14Cw5dxa17kIz9ZN8ts2Fn9Qsrx2v9P+CPxbJTqgv0nTz/eYePT6A15M5WBCqMkWp7PUnhIoc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 078da469d98a..ae701027b101 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -459,6 +459,19 @@ pub enum ErsResult {
>  }
> =20
>  impl ErsResult {
> +    #[cfg_attr(not(CONFIG_VFIO_PCI_CORE =3D "y"), expect(dead_code))]
> +    #[inline]
> +    pub(crate) fn from_raw(result: bindings::pci_ers_result_t) -> Option=
<Self> {
> +        match result {
> +            bindings::pci_ers_result_PCI_ERS_RESULT_NONE =3D> Some(Self:=
:None),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER =3D> Som=
e(Self::CanRecover),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET =3D> Some=
(Self::NeedReset),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT =3D> Some=
(Self::Disconnect),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED =3D> Some(=
Self::Recovered),
> +            _ =3D> None,
> +        }
> +    }
> +

This should be a separate patch.

Also, please just make the function public and document that it should only=
 be
used from PCI and VFIO core code. Once we have the new build system pub(cra=
te)
won't work for this anymore.

>      fn as_raw(self) -> bindings::pci_ers_result_t {
>          match self {
>              Self::None =3D> bindings::pci_ers_result_PCI_ERS_RESULT_NONE=
,
> @@ -813,6 +826,32 @@ pub fn domain_nr(&self) -> u32 {
>          // handle.
>          domain_nr as u32
>      }
> +
> +    /// Returns whether the bound driver manages DMA ownership.
> +    #[inline]
> +    pub fn driver_has_managed_dma(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchan=
ged.
> +        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct p=
ci_driver`.
> +        let driver =3D unsafe { crate::container_of!(driver, bindings::p=
ci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `driver_managed_dma` is immutab=
le while registered.
> +        unsafe { (*driver).driver_managed_dma }
> +    }
> +
> +    /// Returns whether the bound driver provides an SR-IOV configuratio=
n callback.
> +    #[inline]
> +    pub fn driver_has_sriov_configure(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchan=
ged.
> +        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct p=
ci_driver`.
> +        let driver =3D unsafe { crate::container_of!(driver, bindings::p=
ci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `sriov_configure` is immutable =
while registered.
> +        unsafe { (*driver).sriov_configure }.is_some()
> +    }
>  }

This should also be a seaparet patch.

