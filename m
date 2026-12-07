Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8710C606A68B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko7Xb3oC
Received: by kanga.kvack.org (Postfix)
	id 978996B05DD; Mon,  7 Dec 2026 10:33:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 950A06B05DF; Mon,  7 Dec 2026 10:33:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 868B26B05E2; Mon,  7 Dec 2026 10:33:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61F006B05DD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:33:30 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D52F7C0A06
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:33:29 +0000 (UTC)
X-FDA: 85517581338.17.AB05AC2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2160FC0022
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:33:28 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ko7Xb3oC;
	spf=pass (imf10.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657608;
	b=xjZXmXl+h5YYYAzqbH6Et9n6rxcq1lF0jaagBJWwZ/q7UgfJJZKz6XwUitL6R5oauXiLXw
	Fe7f09tnIaDi0hN61EVXjwzkALl3P5Cb1rIz/2U+oh/sZMJ1OJX/PLXbXxqQqD4IGbcs2O
	TswNQkn0SQwwZ5SIY9xfn69siuu4F8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rKI+dkfgEw89BGPxcsmkwI3t8yXrBPXrHZEqYkw+SEI=;
	b=6OuO2fwtsN9CcHb2Qg9rdp04defRIarPSBs/lU2fFLPs5/F7bAWLcS+G4hNAypa9Kn1u5M
	yCVIeFssf6gdmqDQ1HlN7GDCpwEd5pam3HjF7knZTi/nGWZZqRNlDrYQCzLevCQQ32aJG7
	6RzMvASgo0DM/LRJuxqfkMsQgv0xalc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ko7Xb3oC;
	spf=pass (imf10.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6294143B6C;
	Mon,  7 Dec 2026 15:33:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99CC11F00936;
	Mon,  7 Dec 2026 15:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657607;
	bh=rKI+dkfgEw89BGPxcsmkwI3t8yXrBPXrHZEqYkw+SEI=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ko7Xb3oCmcEBYqoqjCGf2D6SL9XZNKHA+geEWkc6Ucy9/RDnwipwZnD53ax91Giid
	 h7S+BTn4WM/YUICmEptiHCCYQwp1hDawF7ssPzHg32USMVDCQS8PqRtDuIrFZ5N27g
	 eSSNxFrH+BuVBa+eiydb7e0zXusQLXvXz0OLU3Aol8Ba48PXUbtfG0Phg6w+2p7byj
	 GEzLtGeJtdLc6Y25g2zihh2lL9NKYy19v97hbxXt2uJKy5EslRdrVQJZoiCBZ9hVD7
	 MX9wvBBtd4MaFGapRrdLTUH/1s4HpKuM6eHWJgKDbfvaxiHLg/S1NAVDWXGSnYRLJY
	 KMs+73+aPjVZQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:33:17 +0100
Message-Id: <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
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
In-Reply-To: <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2160FC0022
X-Stat-Signature: a5j9fdjppo3gx4h6ra9988njxu641q5r
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796657608-791373
X-HE-Meta: U2FsdGVkX19KTv6khzzX3wCR/pdS4ae8qmv0q2tx425BbBQLJHYATJrP8aMQyvLg3eBQTi6Y4DJzQmoUmB4R7iHkB+CLaka3R/FyD4qjgthWkMr5Bm8S1/RiCFr1npMxcWAVPmW+3YIozUKGYlhspDQpzRiW5Wxis7NYJuB0IduN55P71ZiYzch5YCysRLHMGlM8Htj7HVek6runYpiNmUasu/W3u+SeC4OI8jr36VWfgJ0hEqLIyJBGk7tbfyvMUnC8CVp6bTJyx3kPtyrwx/S5aLL5MfjhpgMW/NemQXKdom/h9jb6lwE50kuc0dUR3tGibX8LYy62a5Bz3y6DDCiN0htS5cqCiJOgQ2N8nqzeSH6eOsbpe9seY47no0V5APFBJjEa2ZaOUCzigNkx1VxntAekyA/ZqQA2w6EpYuCmb7Gz0B37+YaDO+z6BX/NFqBesPEMiLqhDrtTmwTpEApkywMKvaWpcVfM3yUWt85WAQ40Cw+pLc1n96UVldLphO/gkGrPPuW3bhjwB3l0js3yZgFguTqRK1H7KVQbz1DPb0eWUZSDi16KklQ3dCCX6A9LBdJ9w9GLVw3J27+yi8MDGy2un6Q/xtNfK239LP0cHGHbS4wrL8I1ICd5HdQjwSDZfAX0D6bRA17z0l1a2hHixOvDsFV+XMFU4agmSuvK4Ku77Eevfrf5eLmRRwuW+obOkbQqxGwl8zgJrunWDabOWr5e+NEggEPGHVJiGpnRqyK9p+c92ncliG2wMOVCIi8gfN2mlVDVdRsBB+nkEvGwvC3S7FodxSjRxSNnCD/kgVaykdqEVGzzTw2mUWxApmiU5yliew8RL+OGybnAeoTgCNkbhtCB4lkHgHybPLHq7J3c+5WUPPlkAZH5sDAvskNzOnxji9kIMvmeLECT1uoq1ESCPlFrafnLoVqQlt6C980m5CTG8qNcELQIEsdXyZXlRn/dVO5TzG2Cao8
 8mH8KNSe
 H/6CU8Rzbxo1goi6j7Lz65LvfdUFMZb+x556sbMVgOrAcG9E3SUifbaybEFEKTnMy91gUFRugTfgHMvP+uI/wLPN4TIq3KxQiHQ0fYakAVlF+tEOpupJUEu9qWHlzxizykZqK7sNaM1r5UL5mzf5pKu6NWBDMqWNuAc39QdqKyz9zBVAVfeX1op8pHPLQ6bliDYM9tcvXtWjNp19yCGF7sVLIJjl7p5lKMt8hD8DFSROTQ8nKr2YY8rV8voPiUBOaoS7GyDs3z3Opf3y94ivmFuD62i/UtR8TA6bqKU02fWFu6S0288v4E39Mf7WvMoHI/g4RvSXv2ynat1pqOIausKCm1WQcEMC/PdxJ7j6pML/2EKAqO0yqy1lRXxvYAKc6PMeZCqNUK+q7zHyUyebwNP49plYobJhvzgXprxYCC0bi9yUg8Cbudxtb7DsV5q1fuCHoRRuXQ/b+tOpdbTBOVS6/yYMRW6KC1WHg1kfGQ2EhApmDLI/gbutqNDSEJd7rml1NTwKpTQVoZzb7aU7J4xQo0/r8J8Wwa/PufL7hm8AFpctORcOL6llJI3GFaP1rTmakfIz6n0eZa1E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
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

This should just be T::RegistrationData<'a> and Registration should be
#[pin_data].

>> +impl<'a, T: Operations> Registration<'a, T> {
>> +    /// Allocate a VFIO PCI device for `pdev` and register it with its =
callback data.
>> +    ///
>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not m=
anage DMA ownership, or if
>> +    /// it provides an SR-IOV configuration callback, which this abstra=
ction does not support.
>> +    ///
>> +    /// # Safety
>> +    ///
>> +    /// The returned `Registration` must be stored in the bus device pr=
ivate data of the driver
>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped w=
hile that driver is being
>> +    /// unbound from `pdev`, or when its probe fails.
>> +    pub unsafe fn new(
>> +        pdev: &'a pci::Device<device::Core<'_>>,
>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,

This could also be a generic error E.

>> +    ) -> Result<Self> {

This should return impl PinInit<Self, Error> where Error: From<E>.

>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_conf=
igure() {
>> +            return Err(EINVAL);
>> +        }
>> +
>> +        let dev =3D Device::<T>::new(pdev)?;
>> +
>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pin_=
init(reg_data, GFP_KERNEL)?;
>
> Eh, why does this need to be boxed? Actually, why do we need to allocate
> separately at all? Couldn't `Device` just hold the registration data by i=
tself
> instead of having to hold a pointer?

Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do ac=
cess
T::RegistrationData via Registration (see below), plus the registration dat=
a's
lifetime is better represented by Registration having explicit ownership.

>> +    /// Prepare the variant driver's state for a PCI reset.
>> +    pub fn reset_prepare(&self) {
>> +        T::reset_prepare(&self.reg_data);
>> +    }
>> +
>> +    /// Complete the variant driver's state update after a PCI reset.
>> +    pub fn reset_done(&self) -> Result {
>> +        T::reset_done(&self.reg_data)
>> +    }
>> +
>> +    /// Signal the VFIO error interrupt and return the PCI recovery res=
ult.
>> +    pub fn error_detected(&self) -> pci::ErsResult {
>> +        // SAFETY: This owner keeps the initialized VFIO core device al=
ive.
>> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detecte=
d(self.dev.as_raw()) };
>> +        // The VFIO PCI core only returns results `pci::ErsResult` repr=
esents.
>> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::None=
)
>> +    }
>> +}

