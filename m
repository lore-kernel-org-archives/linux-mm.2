Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB77C606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjlI0314
Received: by kanga.kvack.org (Postfix)
	id BABA26B05EC; Mon,  7 Dec 2026 10:58:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B83136B05F0; Mon,  7 Dec 2026 10:58:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC0856B05F8; Mon,  7 Dec 2026 10:58:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7B1AF6B05EC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:58:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 064ACA0523
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:17 +0000 (UTC)
X-FDA: 85517643834.25.5F09C0D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4D1711C0011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:15 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjlI0314;
	spf=pass (imf18.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796659095;
	b=i2t4R8+8LVdq/di41Z1hHZ/jvSBgCCRV3ooFYY7D528/p7KERNJxy+Ib5EPYiQrdkGRDjz
	va4SNY4FLz4ZNECu738+7buzumk2Tx4OzIOYc4smHvEE+mHyT3aq3G2rTbmHMyBFDBeiox
	DPpFiFYBV0IqCTSiNO+O4w/ynjlVo6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gn919W6KL1goFRDIb/e1hAS03pivfcI5TgvvgZdXWgA=;
	b=aT99PJyOby3PObFGHi3K62fLz+2/Wy2XRcam+GwQAcKb3udJV/Yk0Ntmq6oOsDUTjr7lo9
	QgrhQZBLzpaR2naiGagPVCHmLfE/VGLMFu580BaGtKfo7xcrsNqJdbSqpgGWe6nCZO7ABR
	qa1Yn9UTQE7l2BtWAipWtMNZtPL85kg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjlI0314;
	spf=pass (imf18.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AF1741462;
	Mon,  7 Dec 2026 15:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44A01F00936;
	Mon,  7 Dec 2026 15:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659094;
	bh=Gn919W6KL1goFRDIb/e1hAS03pivfcI5TgvvgZdXWgA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ZjlI0314iW1lMXemdZIKiYpkLezSgOIenZfQO67JdAHrB+zJuChBXLSDKwWhyzBDi
	 UlitgtBxr71p03BHOmuzB3tiO5y9DtGUI3uEb7+4UXNJOeoiCIqvgc0KOp0x9qHMF3
	 HZWTXBCinvjK97971IYkn0yd1RK7DeCwYPf0MhLjunseDvJZPMAI1LHdC7nEYsbrg3
	 6R0E39ccClNFMWQ3RmZ6HmpzEh7gnxAD4Aef4gUdXdY/j5mfU1+v87sRAw5XYxpatP
	 cAyrGWgixp0B4Jqa4/zHRmK3EitNOrqcTjsyGwNCSX/6T93gRgrD5Kgd9EKgCnm0ml
	 5bp8SKUeyBuwg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:58:04 +0100
Message-Id: <DNEMHOUF4F6Z.3EZ8AAA26YW9@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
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
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
 <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
 <DNEM4DWRHNGF.3GR53MYIVPCR4@garyguo.net>
In-Reply-To: <DNEM4DWRHNGF.3GR53MYIVPCR4@garyguo.net>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4D1711C0011
X-Stat-Signature: 1az5yd5tqwwajb1j45cqjn1rrowjey6f
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796659095-189194
X-HE-Meta: U2FsdGVkX1+EY7ps531IbrklZzo+hnl++aCSHxyVi8xVKSjdXpTAslI9drFDawJHJKbz+XO0DL8AqT3pgaAryufBbILm+jUcwX3SS6M9D6Crz29ActkJjXxNoW5+zWpn82DjIzjpXAtp8OA0qWCh2x8e+Ma9OOrVdEIGbezznz5Ya82Dz2F30MN0nbMzS+ZSObD9vbNB9biP0RkAbjBHAqwFT13JAsathKNgfkKMHO5EDRC72YXn8UjoaTAJyjoQAVqBMngYStBi0IOJIbB2hcqefUMiKOLmfHMPxQ8Y2sp6Z2NLf8/1rk5eFzMgxIkXPGtMJxhYuY2kJd9btSLIpykAq+lY5P7kdw2HxJ/UuCt6iYCR6CJjAg8N0D2gPdrWgA/Lhz/fGZHF3Kl4Bn1emikFEyFPncqXPocYnEkGTJL+H3QPPHaAjKBzOYnFnpVd6+jmfoyTykxDdgDonQ29UINrZf5tVrVs2MZ/4m8WhbU5fepekaoeDLvqHOanDV6aKLiWj/TAapwO0Qa2qwialPm29g6a7/jDBBy+cuHHVDjLKvwh7FQwh1zq5vLfmY9ng+UaQziAr8KY7ik6rbJhjYfmnaPi/7SWwXQEoQNhoq1YU2qWod8mMQIQS/R+EAnE15wQ5Th4RzPhhT5J+xsXXY917+uSXRltn91tVB8GTAd9a+ewb6xpFN3gqWeleICir+64jaZu25ACA0r1DATWzzarUqc+e1eY9cT+gRTiOgFVhdzXgqUKpq6mbD6ef/UDRd2BRBLjS91vTAG7kAlSvTaL0mIFxQQ3A+CFJgBeMHLwY9J3Cdpl+3QmvHDMJRSQ+dSDWAuxFEhRF0z9B6OlrPUwqjV040UiWwL2AJKXP/A6pwRon1hoDVjcpFyJrxO1hwkcASkXmbz9Z7R2aNefwjC42DZemhkkirUHjjaUlaw8lGhNKJOc3UH1OruTRul/OzA8eQgZRP5IWotBnv2
 S8UqZWur
 H3FvhtLbJvfWEU+RRFGFTWiIGSvHw3vQa5RxySUyPhV4BDgAKeYgPjXz/L/8JEYAvLXfHMGiYprUefuWYFv7gjhjVCOVc3Ts6OndZCmR0Yqhn+ss2rNgeNRe2F3vC/f42Jhy9Ypt3984Wa39rOHipf07kc1dJNRVdcu11OJnbeo9tXd6fo7/pPk3PNl10I/awkVjHMxe4zCSGiUKg5+GZh2GLGZYBuDqGIZt89P24VrcrMsTHSHQTLe20rW1GomJZYGDjDfDTp/XkMZJoCJsrDLV3leHOLmC2m7YvkUakRNmRcfTfoLLMKkATT4oFreYwdZP77f6aEu7iHA0hBSf0pckkqRjLrSi0nctawtrQwt4upPLj6htD0xWXiHX0nmadhVzO6paE3/Mpu7Hm0tHmfM/3fHGBdI4bb1TCUKjtEZB3Gny7Lp6ziTI5nTnjCZ1W4ZztAOElZTfA88bsb0suMo7QO3LrAlA+mzkgfr4dG5ld45jwsV7frrI3YbuYWkSAk+NiXemvU9LPiPE/iB0RCzx4evuvEFnx5gDK4ofvQWCiJOHUJfJPTBMTO0JghUQCEyx05oGPYbVoQWg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 4:40 PM CET, Gary Guo wrote:
> On Mon Dec 7, 2026 at 3:33 PM GMT, Danilo Krummrich wrote:
>> On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
>>> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>>>> +/// The registration of a VFIO PCI variant device.
>>>> +///
>>>> +/// Owns both the VFIO device reference and the registration data, ty=
ing
>>>> +/// resource lifetimes to the PCI binding scope `'a`. The device is r=
egistered
>>>> +/// on construction and unregistered when the `Registration` is dropp=
ed.
>>>> +pub struct Registration<'a, T: Operations> {
>>>> +    dev: ARef<Device<T>>,
>>>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
>>
>> This should just be T::RegistrationData<'a> and Registration should be
>> #[pin_data].
>>
>>>> +impl<'a, T: Operations> Registration<'a, T> {
>>>> +    /// Allocate a VFIO PCI device for `pdev` and register it with it=
s callback data.
>>>> +    ///
>>>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not=
 manage DMA ownership, or if
>>>> +    /// it provides an SR-IOV configuration callback, which this abst=
raction does not support.
>>>> +    ///
>>>> +    /// # Safety
>>>> +    ///
>>>> +    /// The returned `Registration` must be stored in the bus device =
private data of the driver
>>>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped=
 while that driver is being
>>>> +    /// unbound from `pdev`, or when its probe fails.
>>>> +    pub unsafe fn new(
>>>> +        pdev: &'a pci::Device<device::Core<'_>>,
>>>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
>>
>> This could also be a generic error E.
>>
>>>> +    ) -> Result<Self> {
>>
>> This should return impl PinInit<Self, Error> where Error: From<E>.
>>
>>>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_co=
nfigure() {
>>>> +            return Err(EINVAL);
>>>> +        }
>>>> +
>>>> +        let dev =3D Device::<T>::new(pdev)?;
>>>> +
>>>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pi=
n_init(reg_data, GFP_KERNEL)?;
>>>
>>> Eh, why does this need to be boxed? Actually, why do we need to allocat=
e
>>> separately at all? Couldn't `Device` just hold the registration data by=
 itself
>>> instead of having to hold a pointer?
>>
>> Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do=
 access
>> T::RegistrationData via Registration (see below),
>
> If it's part of the device we could also access it via the device.

It would involve unsafe code though.

>> plus the registration data's
>> lifetime is better represented by Registration having explicit ownership=
.
>
> True, but we also don't have unpublishing methods so the `Device` will al=
ways
> have a reference to the registration data, so whether having a dangling
> reference in the `Device` or having already-dropped-data in `Device` does=
n't
> look like a big difference to me.

In this aspect it is not a big difference indeed, but since you agree that =
it
better represents the lifetime, is consistent with other implementations (e=
.g.
DRM), and saves an allocation, let's keep it in Registration.

> The only mechanism that prevents `DeviceBase::open` from touching
> `RegistrationData` is the assumption(?) that it won't be called after
> unregistration?

This is guaranteed by the subsystem, we could theoretically represent this
invariant with a trait, e.g.

	trait RegisteredContext: DeviceContext {}

but that seems overkill as other than in DRM it would mostly serve a
documentation purpose.

>>>> +    /// Prepare the variant driver's state for a PCI reset.
>>>> +    pub fn reset_prepare(&self) {
>>>> +        T::reset_prepare(&self.reg_data);
>>>> +    }
>>>> +
>>>> +    /// Complete the variant driver's state update after a PCI reset.
>>>> +    pub fn reset_done(&self) -> Result {
>>>> +        T::reset_done(&self.reg_data)
>>>> +    }
>>>> +
>>>> +    /// Signal the VFIO error interrupt and return the PCI recovery r=
esult.
>>>> +    pub fn error_detected(&self) -> pci::ErsResult {
>>>> +        // SAFETY: This owner keeps the initialized VFIO core device =
alive.
>>>> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detec=
ted(self.dev.as_raw()) };
>>>> +        // The VFIO PCI core only returns results `pci::ErsResult` re=
presents.
>>>> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::No=
ne)
>>>> +    }
>>>> +}


