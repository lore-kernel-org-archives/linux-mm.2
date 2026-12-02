Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCD1C606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghGWh67E
Received: by kanga.kvack.org (Postfix)
	id 11D3A6B05BC; Wed,  2 Dec 2026 16:35:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CE2B6B05BD; Wed,  2 Dec 2026 16:35:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFE126B05BE; Wed,  2 Dec 2026 16:35:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C54FB6B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:35:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4AB881204DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:35:48 +0000 (UTC)
X-FDA: 85500350376.18.E469FDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9C9D3180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:35:46 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ghGWh67E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247346;
	b=3JrQUAfKyxVjziZhNwpIh3KhAEu6jAjFucnUK/isPKiu0GUprrST2kW9LjNPx6vENRh2Mo
	qYvzTPE5SElCsohItDyws+q/hjtmFZ+XMk6VRQ9ik1eZhP5XgZW9CiLr0JzBgKUnrrNvy7
	a2p30IAg5RBKeWL7oiv8UKr4pFcxfK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DlEvsgcKqnHykQ1twZEs94JHYHv88w0guh1kIYGwWsM=;
	b=rCU2wy6zqFtvTyxulVhjw56LtS7tSFSNhZIwIyDrEneqvYRdWBidfEQsY6VDnhu0Y6pavg
	a/CpRc0u/r+nnDehqJN9AgiZU6A7i+zXtpEwP33EbbkVceBnQ8TTTA8jLkD2sPT2b37gw5
	s90KUB9sXAsRPxB7TBETPSvbc7PBLKk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ghGWh67E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D878E6012A;
	Wed,  2 Dec 2026 21:35:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937031F000C1;
	Wed,  2 Dec 2026 21:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247345;
	bh=DlEvsgcKqnHykQ1twZEs94JHYHv88w0guh1kIYGwWsM=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ghGWh67Eopp7Exehz8UEog6Uia06/YMc/gFHJV0ahq0tdAK0YoK1HndWYwQj8ftx8
	 V3Z4XF2dt90h7P0mOuwMdNrrE1jcU0t2R/cqmwOV5FRgqhKnRjrRm61rWZ8kMFHYK7
	 skXcAH48naoSwwhiWiNr+KWhPOsKW8/73bVnQ4NGyBfYNNHBKMaOFvV+6D5C8QCACH
	 tr2MdYRXo5KR4H9wBl/zvmOCAHyQShAXEjjBs63RzcLvOIUVK4nlpJiXcNqL4GfyyW
	 hE8bwyj69c4xO7Rn0lp+U8HhKNrnSAkYZHCUk/o3JSBqN7lH/aiwpVFj+prT0L1XET
	 bpeIZR+9ogYTA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 22:35:35 +0100
Message-Id: <DNAKJDWJ4JHK.JRY1IDO00NSZ@kernel.org>
Subject: Re: [PATCH v4 3/5] rust: vfio: add PCI variant driver abstractions
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <cjia@nvidia.com>,
 <smitra@nvidia.com>, <kjaju@nvidia.com>, <alkumar@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-4-xinmengs@nvidia.com>
 <DNADTLFKJ1RK.3926JZRGLFCG3@garyguo.net>
In-Reply-To: <DNADTLFKJ1RK.3926JZRGLFCG3@garyguo.net>
X-Rspam-User:
X-Rspamd-Queue-Id: 9C9D3180003
X-Rspamd-Server: rspam12
X-Stat-Signature: x59gbdxgwfbpeoqfq5dcj91hdzdrb1xb
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796247346-297322
X-HE-Meta: U2FsdGVkX1+WIzVLP6pNA9fwXDvIcXmUCJt/uubtm86+iDZcCWrxKL5H3GfuZunFjS/OQWzG9nj6BAAVfGlKVnq7V+G4/jbbIaxdRAKTZT3+ijZLia3ibGgXQFngrELcNhp5M4Uc9V2c83EUmNhChyLNI1lMXny3Swl1n7WpINV/vYCLQkYcoGjmyQQQmJbtQRVh9RfslhmvEBVLvH1hUS4sFwWbs0L192pxT4lf5bymFY/VHLPZqWx8dfSb2RoWMJglXMxHMKN1IgBYBXo+kcF5nEKe1uWzmjXkJgeOYauLZQbJVANe/yRCoLdqML753ziFSdCm0oAOTMnhNJ3ZHOcftTuhqANOd/QrMhGMbyFtSkKWXytaNNOlvXX+gIFXcwdIzkZ2hN7F7qSm9ZMkBvQIQhwTJEUDz+VJ3Gcq8npDL/xI5ia+nDkXk3SmVtU0b2ILeY6lkBHsOXClzbutFVFpOWllbAkDgv9bj143/cdl6NDJRTYLEbXjg7xhDzg+iMuCWxRHrQ9YeBBl+a8klczhN4xJAlkxy9bu6FxeUudzcKn7mCgFzLnOJSvdJwt1kr8gv51/n1whAv0NQ1jyiCM5q2vGaKmjpEyZWgVqHdL0EUxGwLeDMf++IkGnDQ+nEPHn+E582DTi+FuPpYK3YFYREkvOjy3LqzYY7HyW0kwUWr/czhUA4Y8gV04pJYwp7MftFjowp3nBJp68VC83SecJ1P0njrss2IrMAU0+qfn4eyKSQ5s9Duush5j1Ck312e7vf8taZTx6qBi3jsJhdVrhx5a+j1CHJTN40VRiooWgzfJk7zTO9J4ssFS29fg9Cr27AD+8AA0L5UbxDu8tD0rJRHTqlc7Ze6P8Tv44VUUNt/HC0dH8jDdiUO3/QgzY4UvPWOrEs06eR+Ll+E/+hoUNhbvghNFu9yApvNin7tfwRo3Nwpnkze8w6FjyddrXd3DX1xFEW03dF87FCkR
 ZM3/VA3B
 hjsU8F9tVZ7TYjsN8BZGfJTVULukODxe4Pe4IbpMtPQU0Ya8jhh5iSoRzu4hrR6EumuxJ5jhEyeh/sZKxPVgzpuxEWdgyd1beBQGn+/xJ4Nuy26j9bB8l5Bcj8qTqA8IxLfT+l7UzssldSJnUxvBm/FknmWOqmlu842im8CBoI4WoQJpY3cQ7lQ1K59hOdwgL1ANWZxp6TCE5U/nKA5E5YQDH01hU383kHCLi/lxjdM0RnHsvWri6B0TGoGxq8i7IyUIhFq7ATtwC4KsF3YWoofmmX4n5ore/Ad+CFQZFRkC2hUXwzW/0vppJXZcPLKUl+3vRIG6nw9trPC9nTyCiFopG0GM+koRwbtqm2mmZW0AlGarehQr8wMTYUOHPkb5nF/g/PqAqUru2yRCEPJVg9HXd/wFZjxEYh3aoOiakwTgkC+KK6ikdIsVenIz3p+vV/45KKL6tw1lICjbdvJ+EDR6GODQR++TpE6t7fPZczTzK3+S+EZtQMvE8vaBPfxwEkzkfVxtQGwys9xAWUkdecT3NP/jALHSCP8q9mMYfeM1qZzugQnKHESmWjhHX30EXa9QvmFTLGhvbg+0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 5:19 PM CET, Gary Guo wrote:
> On Fri Nov 27, 2026 at 10:49 PM GMT, Simon Song wrote:
>> +    /// Handle a VFIO ioctl.
>> +    ///
>> +    /// The default `vfio_pci_core_ioctl()` is available via
>> +    /// [`Device::core_ioctl()`] for delegation.
>> +    ///
>> +    /// [`Device::core_ioctl()`]: Device#method.core_ioctl
>> +    #[optional]
>> +    fn ioctl<'reg>(
>> +        _dev: &Device<Self, Ioctl>,
>> +        _reg_data: &Self::RegistrationData<'reg>,
>> +        _open_data: Pin<&Self::OpenData<'_, 'reg>>,
>
> If the API is from-scratch Rust design I'd actually make this two traits,=
 with
> these ioctls implemented on `OpenData` as a trait, and the `open_device` =
and
> other non-open-data methods only on `RegistrationData`.

I think we'd still need an Operations trait carrying the type families,
otherwise we'd probably have to fall back to ForLt if I understand correctl=
y.

Either way, I feel like that'd be an additional complication with not much
benefit.

> That said, this isn't too bad either so I guess it's okay.

Yeah, I think it's pretty straightforward as is.

>> +/// A VFIO PCI variant device, wrapping `struct vfio_pci_core_device`.
>> +///
>> +/// Callback contexts expose only their matching core helper and cannot=
 be
>> +/// refcounted or shared across threads.
>> +///
>> +/// # Invariants
>> +///
>> +/// In addition to the invariants of `DeviceBase`:
>> +///
>> +/// - The wrapped `vfio_pci_core_device` was initialized by `vfio_pci_c=
ore_init_dev()`.
>> +/// - The callback data follows the VFIO registration and first-open/la=
st-close lifetimes.
>> +///   Open data is destroyed before PCI core close, and registration da=
ta is
>> +///   released after PCI core unregistration has drained callbacks.
>> +pub type Device<T, Ctx =3D Normal> =3D DeviceBase<bindings::vfio_pci_co=
re_device, T, Ctx>;
>> +
>> +static_assert!(core::mem::offset_of!(bindings::vfio_pci_core_device, vd=
ev) =3D=3D 0);
>> +
>> +impl<T: Operations> Device<T> {
>> +    /// Allocate a VFIO PCI device for subsequent registration.
>> +    pub fn new(pdev: &pci::Device<device::Core<'_>>) -> Result<ARef<Sel=
f>> {
>> +        let size =3D Kmalloc::aligned_layout(Layout::new::<Self>()).siz=
e();
>> +
>> +        // SAFETY: The bound PCI device and static ops are valid. The a=
llocation
>> +        // includes the full Rust wrapper with kmalloc-compatible size =
and alignment.
>> +        let raw =3D from_err_ptr(unsafe {
>> +            bindings::_vfio_alloc_device(size, pdev.as_ref().as_raw(), =
&Self::OPS)
>> +        })?;
>
> This doesn't make sure alignment is correct.

It looks correct to me, what do you think is incorrect?

(I think the justification could deal with the fact that _vfio_alloc_device=
()
uses kvzalloc(), but the code should be correct.)

>> +        let this =3D NonNull::new(raw.cast::<Self>()).ok_or(ENOMEM)?;
>> +
>> +        // SAFETY: `vfio_pci_core_init_dev()` initialized the C device =
in this new allocation,
>> +        // which nothing else can access yet. `vfio_pci_core_device` be=
gins with its
>> +        // `vfio_device`, as asserted above.
>> +        // INVARIANT: The layout and the initialized `raw` are as just =
described.
>> +        unsafe { Self::init(this.as_ptr()) };
>> +
>> +        // SAFETY: No registration or callbacks can observe this alloca=
tion yet.
>> +        unsafe { (*this.as_ref().as_raw()).pci_ops =3D &Self::PCI_OPS }=
;
>> +
>> +        // SAFETY: `this` owns the initial VFIO device reference.
>> +        Ok(unsafe { ARef::from_raw(this) })
>> +    }
>> +}
>>
>> [snip]
>>
>> +
>> +/// Build the `vfio_device_ops` vtable for a variant driver `T`.
>> +///
>> +/// The open callback and the implemented I/O callbacks dispatch to `T`=
; unimplemented I/O
>> +/// callbacks are not installed. Other installed callbacks use VFIO cor=
e functions or wrappers.
>> +macro_rules! build_ops {
>> +    ($T:ty) =3D> {
>> +        bindings::vfio_device_ops {
>> +            #[allow(clippy::disallowed_methods)]
>> +            name: <$T>::NAME.as_ptr().cast_mut().cast(),
>> +            init: Some(bindings::vfio_pci_core_init_dev),
>> +            release: Some(bindings::vfio_pci_core_release_dev),
>> +            open_device: Some(open_device_cb::<$T>),
>> +            close_device: Some(close_device_cb::<$T>),
>> +            ioctl: if <$T>::HAS_IOCTL {
>> +                Some(ioctl_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>
> None here (and below) means returning EINVAL instead of forwarding to cor=
e
> callbacks. Is this what's whated? Most existing vfio pci variant drivers =
forward
> un-implemented callbacks.

I suggested this in the last version, as it is consistent with the C API. I=
f a
driver wants to forward a callback to the core callback it does that explic=
itly.

> Perhaps it's worth changing the C side to switch the meaning, but regardl=
ess we
> should consider what's actually the desired behaviour when people use Rus=
t
> abstraction's trait "provided methods".

I think returning EINVAL for these missing callbacks is intentional, i.e. t=
he
core returning EINVAL is valid behavior.

>
>> +            read: if <$T>::HAS_READ {
>> +                Some(read_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            write: if <$T>::HAS_WRITE {
>> +                Some(write_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            mmap: if <$T>::HAS_MMAP {
>> +                Some(mmap_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            request: Some(bindings::vfio_pci_core_request),
>> +            get_region_info_caps: if <$T>::HAS_GET_REGION_INFO {
>> +                Some(get_region_info_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            match_: Some(bindings::vfio_pci_core_match),
>> +            match_token_uuid: Some(bindings::vfio_pci_core_match_token_=
uuid),
>> +            device_feature: Some(bindings::vfio_pci_core_ioctl_feature)=
,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            bind_iommufd: Some(bindings::vfio_iommufd_physical_bind),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            bind_iommufd: None,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            unbind_iommufd: Some(bindings::vfio_iommufd_physical_unbind=
),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            unbind_iommufd: None,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            attach_ioas: Some(bindings::vfio_iommufd_physical_attach_io=
as),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            attach_ioas: None,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            detach_ioas: Some(bindings::vfio_iommufd_physical_detach_io=
as),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            detach_ioas: None,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            pasid_attach_ioas: Some(bindings::vfio_iommufd_physical_pas=
id_attach_ioas),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            pasid_attach_ioas: None,
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            pasid_detach_ioas: Some(bindings::vfio_iommufd_physical_pas=
id_detach_ioas),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            pasid_detach_ioas: None,
>> +            dma_unmap: None,
>> +        }
>> +    };
>> +}
>> +
>> +/// The registration of a VFIO PCI variant device.
>> +///
>> +/// Owns both the VFIO device reference and the registration data, tyin=
g
>> +/// resource lifetimes to the PCI binding scope `'a`. The device is reg=
istered
>> +/// on construction and unregistered when the `Registration` is dropped=
.
>> +pub struct Registration<'a, T: Operations> {
>> +    dev: ARef<Device<T>>,
>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
>> +}
>> +
>> +impl<T: Operations> Device<T> {
>> +    const OPS: bindings::vfio_device_ops =3D build_ops!(T);
>> +
>> +    const PCI_OPS: bindings::vfio_pci_device_ops =3D bindings::vfio_pci=
_device_ops {
>> +        #[cfg(CONFIG_VFIO_PCI_DMABUF)]
>> +        get_dmabuf_phys: if T::HAS_DMABUF_LEN {
>> +            Some(get_dmabuf_phys_cb::<T>)
>> +        } else {
>> +            None
>> +        },
>> +        #[cfg(not(CONFIG_VFIO_PCI_DMABUF))]
>> +        get_dmabuf_phys: None,
>> +    };
>> +}
>> +
>> +impl<'a, T: Operations> Registration<'a, T> {
>> +    /// Register a previously allocated VFIO PCI device with its callba=
ck data.
>> +    ///
>> +    /// `dev` must have been allocated for `pdev`, and can be registere=
d only once. `D` is the
>> +    /// PCI driver bound to `pdev`.
>> +    ///
>> +    /// # Safety
>> +    ///
>> +    /// The returned `Registration` must be stored in the bus device pr=
ivate data of `D`, the
>> +    /// driver bound to `pdev`, and must not be leaked: it has to be dr=
opped while that driver
>> +    /// is being unbound from `pdev`, or when its probe fails.
>> +    pub unsafe fn new<D: pci::Driver>(
>> +        pdev: &'a pci::Device<device::Core<'_>>,
>> +        dev: &Device<T>,
>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
>> +    ) -> Result<Self> {
>> +        const_assert!(
>> +            D::DRIVER_MANAGED_DMA.is_some(),
>> +            "VFIO drivers must manage DMA ownership"
>> +        );
>> +        const_assert!(
>> +            !D::HAS_SRIOV_ENABLE && !D::HAS_SRIOV_DISABLE,
>> +            "VFIO PCI variant drivers do not support SR-IOV configurati=
on"
>> +        );
>
> D has no association with `pci::Device` at all so it can be completely ar=
bitrary
> and the checks here don't really serve any soundness purpose.

The unsafe contract currently requires D to be the bound driver, but we can
avoid relying on that by checking the actual driver. I suggest adding the
following methods to pci::Device<Bound> instead.

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 03b210a21cef..444a791ee534 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -795,6 +795,34 @@ pub fn pci_class(&self) -> Class {
     }
 }
=20
+impl Device<device::Bound> {
+    /// Returns whether the bound driver manages DMA ownership.
+    #[inline]
+    pub fn driver_has_managed_dma(&self) -> bool {
+        // SAFETY: The bound context keeps `dev.driver` valid and unchange=
d.
+        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
+
+        // SAFETY: The driver of a PCI device is embedded in a `struct pci=
_driver`.
+        let driver =3D unsafe { container_of!(driver, bindings::pci_driver=
, driver) };
+
+        // SAFETY: `driver` is valid and `driver_managed_dma` is immutable=
 while registered.
+        unsafe { (*driver).driver_managed_dma }
+    }
+
+    /// Returns whether the bound driver provides an SR-IOV configuration =
callback.
+    #[inline]
+    pub fn driver_has_sriov_configure(&self) -> bool {
+        // SAFETY: The bound context keeps `dev.driver` valid and unchange=
d.
+        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
+
+        // SAFETY: The driver of a PCI device is embedded in a `struct pci=
_driver`.
+        let driver =3D unsafe { container_of!(driver, bindings::pci_driver=
, driver) };
+
+        // SAFETY: `driver` is valid and `sriov_configure` is immutable wh=
ile registered.
+        unsafe { (*driver).sriov_configure }.is_some()
+    }
+}
+
 impl<'a> Device<device::Core<'a>> {
     /// Returns the total number of VFs, or [`None`] if SR-IOV is not avai=
lable.
     #[inline]

We could also have a new type pci::BoundDriver with Opaque<bindings::pci_dr=
iver>
having the corresponding methods, but that seems overkill for now.

