Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B5B6606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTtvLnXH
Received: by kanga.kvack.org (Postfix)
	id 7EB276B09B0; Thu, 10 Dec 2026 18:01:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79BF06B09B1; Thu, 10 Dec 2026 18:01:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663DA6B09B2; Thu, 10 Dec 2026 18:01:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E02006B09B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:01:36 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 762D3808C6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:01:36 +0000 (UTC)
X-FDA: 85529596992.05.366B34E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 222CA1C0022
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:01:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTtvLnXH;
	spf=pass (imf21.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796943693;
	b=4uBupaNvTULXTV7Ct/krHLnQRmkG0pVqLC0uV5iFJ1XHTbeqno4NgViIa1Z6IkU3QdxrGC
	bRE19/2Fv3CGet8VN49OB8yQWAm2eHLR4F55/GfwxSsr/YCEyso9C5iGQWcWXo0AkSJF0f
	2Spvidn0ZzoqcQWnoQrj+bTQCvLmfI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796943693;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=egDrYaT9eKOwFAYV6hrYohc8Edsq9qir9RlAH6bHE3Q=;
	b=E+SpQnNM9ZvokY3QGcaRMFk4Fgid4izoYFtnTlvXTTDZ8kv1fH96cXbgW2nTnpGVrw+vG/
	4A87qPsh7D1CACwUr11zOtGhX+HNYcOM3mCMfKMi+u2deD1cvJFlZA0VTYHHS7/KlXoJIM
	/UggpRA1kWF+XRjwdpXd6YGSrcriFQg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTtvLnXH;
	spf=pass (imf21.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46EFC45514;
	Thu, 10 Dec 2026 23:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841F41F0092B;
	Thu, 10 Dec 2026 23:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943692;
	bh=egDrYaT9eKOwFAYV6hrYohc8Edsq9qir9RlAH6bHE3Q=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=TTtvLnXHPT/L6hLVMTaAuSCMcxw9BBs2piNSpTKD9RR8peSsaCbMpIG9ok0N9wdBM
	 SwxOE2l4gIiQOxQX6R/vDSMqTdqWlt5J9RzZWwpAevD26RwctIdV8EpK55p6RD3UDC
	 nNTrhXNNICuM27OTfjL3LtnZoO8gF8KoGp/UDxe0RAM+YyBpNcqAKxxJfXayFoiMmA
	 p0kZVXKl74UCFtWBXw22XZ3Oz6aTY0FGWmoHXiPDD8L9NHooLBYqVXr9clGPuarUFU
	 uAB24VgQyD3UpXSonf3Bggj1+P0OLzmiDaCSP4AIUHWx9bX25gEeqHj9aGF0Y+wPUe
	 QPpN+xiyN2lsQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:01:22 +0100
Message-Id: <DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
Subject: Re: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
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
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-7-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-7-xinmengs@nvidia.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 222CA1C0022
X-Stat-Signature: imhc8gkw5fhkchjcapw1rexgehymeows
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796943692-468096
X-HE-Meta: U2FsdGVkX1/GvGS3I7dSk2TbZ1Tljv6CVMbczsFX/WDInfhxHhCY+v0AArbyNqgkRw8oLfQ3nktULL2X/Dzw0KN42BWkBQ/R0VxZOfZQCIbmV3/4po6xfz6FRL/qJcs5rcdxFRrvKgNW8N1hVbXmCdOOqj6WAVjHQ7HcCGWsWg8+Wgbth96aES/v48Ji0aF6rSoeQDudcp6ZQGZ+oUTLh+q1rJqZ8sABl1Q1k4OVKOcYAeZHi6p0s9BKhDdDYUMxb/TlUpdFlIb/WOoapmm4GcbUCR+y51jZ2t4G8nubm3lcqZ8Xk7L32BePsdaduHyhdz9KB9KgT2+gtPFi6MXFaEa4lEI//Yj2WN/JGRpjpiOscG4usUivfDtrtE3Zpp/IwsoQRWGnPKft7gynSxpRBnwELJa2IRLUt0D4kP4xdSxbtyYFn3QW/fOPAG1IUSmXTfci96T8TWaynoRMgeeiDYG9gdaFue3mm10NtzolOynWTYm5PtjybonA+qEpEjs24K770FZzx6x0/uxCULQAOnH7TqebetCXHdSNbd/AGRCUcDfNBQAQ2rs7OUD0wgjJB/szKktIbDusSv+9CfFJlDmHBmsdasOB/pUcIYZYj67vTc55msqNAy+26w0W8/hdAqQgEtgEVXniowdlg+bI1MrbmyrSLY6XmdhOLklPy3YHmVg9V4HMIArrpNLZc7Iom89tmvSccBHJb1W9vySMnUwccLSEM4egfrAO27PhY+rKrmyVuqz66MLwVvAdJb7d64bu32f/Jd4NvMgWE1xiC2i96rwYyP4VDroG1/JJIldBZxu/e7F5CaVUwBfQOwkoQn8HEzRW7qbFl3gZFoc1GDzAyugL9Cv/4bZ9RZf1O2AxJ3Yt1xYUt0RSDW9E17Eh34arXQUO90L38KY+W2E9rA3T91sKgP1GgeqEXU32UTHSv2UvlywNhYVEXhXMwPVemdtqnkvrpDYLogvsNrp
 SzRfUPnU
 l98pOrE+3CUucCl+Wa0e7CYc9NLKCLVL3IOu8EtuqqqoY5dkRfO1VCRdrS/hF0ZiZX7D4sYuAnR+xcWJ16kgp2dHwiqGIOPphAGlUFoCp8TBZtRfyNl0Wpa/QSyXmpLhhNDwoi7dregxvu5gPpflJdDhKQmYNuyAc89rlK2p1IJKY94xdG6kMNYHh1pXC+D3YqyGSCEqKcKrj+o1PYddGzY3CuKuNRKysEzjYaiD7jERVfWdWeP5PghgCu5UhzaoaUQv/qAAW/T7XteylOrqCo25n4SeSE+0NBhj7Kg0SQq/Kih6EFxkknRo3cj+MUHqYmV8pn7f1cn/ycbZr92bMwmhseCxJy3ruHV+QUw19p8yUJe/gaKdv2TF19xr30H0LrlTbb3E0NnVeY0kwsxCDNzanwJwBPrmx2LWmeS7IJwxH0MG9BIsgJ9OAJjutShGONRhDB/UiueLaXdtGqqTGrK5bnbaQ8JMACuu/rFty5qZ8rjRvgjX2rubQpLHMB+YMIGJE/2vniy3nm4/nMBdbf51OJmd1EvWHmgAqtbmwqFXG2PICGonv1OXUsipchy0di7khIbva+kGHZlg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +impl<'a, T: Operations> Registration<'a, T> {
> +    /// Allocate a VFIO PCI device for `pdev` and register it with its c=
allback data.
> +    ///
> +    /// Initialization fails with [`EINVAL`] if the PCI driver bound to =
`pdev` does not manage
> +    /// DMA ownership, or if it provides an SR-IOV configuration callbac=
k, which this abstraction
> +    /// does not support.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The returned initializer must be run with `pdev`'s device lock h=
eld on the current

We can avoid this safety requirement, see below.

> +    /// thread. If initialization succeeds, the `Registration` must rema=
in in the bus device
> +    /// private data of the driver bound to `pdev` and be dropped with t=
hat lock held, during
> +    /// unbind or probe failure. It must not be leaked. Discarding the i=
nitializer without
> +    /// running it is permitted.

Please drop " Discarding the initializer without running it is permitted.",=
 it
is not a safety requirement.

> +    pub unsafe fn new<E>(
> +        pdev: &'a pci::Device<device::Core<'_>>,

If we name this lifetime we can use it to constrain the initializer.

> +        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> +    ) -> impl PinInit<Self, Error>
> +    where
> +        Error: From<E>,
> +    {
> +        // Capture the bound reference without retaining `Core`'s callba=
ck brand. Running the
> +        // initializer still requires the lock stated in the safety cont=
ract.
> +        let pdev: &'a pci::Device<device::Bound> =3D pdev;

This is not needed, as we can capture the pci::Device<Core<'_>> in the
initializer.

With the diff below applied, this looks good to me!

diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index 9da50b191a83..1915a482a3d2 100644
--- a/rust/kernel/vfio/pci.rs
+++ b/rust/kernel/vfio/pci.rs
@@ -853,22 +853,17 @@ impl<'a, T: Operations> Registration<'a, T> {
     ///
     /// # Safety
     ///
-    /// The returned initializer must be run with `pdev`'s device lock hel=
d on the current
-    /// thread. If initialization succeeds, the `Registration` must remain=
 in the bus device
-    /// private data of the driver bound to `pdev` and be dropped with tha=
t lock held, during
-    /// unbind or probe failure. It must not be leaked. Discarding the ini=
tializer without
-    /// running it is permitted.
-    pub unsafe fn new<E>(
-        pdev: &'a pci::Device<device::Core<'_>>,
-        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
-    ) -> impl PinInit<Self, Error>
+    /// If initialization succeeds, the `Registration` must remain in the =
bus device private data of
+    /// the driver bound to `pdev` and be dropped with that lock held, dur=
ing unbind or probe
+    /// failure. It must not be leaked.
+    pub unsafe fn new<'core, E, I>(
+        pdev: &'a pci::Device<device::Core<'core>>,
+        reg_data: I,
+    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
     where
+        I: PinInit<T::RegistrationData<'a>, E>,
         Error: From<E>,
     {
-        // Capture the bound reference without retaining `Core`'s callback=
 brand. Running the
-        // initializer still requires the lock stated in the safety contra=
ct.
-        let pdev: &'a pci::Device<device::Bound> =3D pdev;
-
         try_pin_init!(Self {
             dev: {
                 if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov=
_configure() {

