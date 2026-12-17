Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F4A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK4XT9gs
Received: by kanga.kvack.org (Postfix)
	id C07116B05C3; Thu, 17 Dec 2026 05:20:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8FCA6B05C4; Thu, 17 Dec 2026 05:20:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7E866B05C5; Thu, 17 Dec 2026 05:20:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A94D6B05C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7B631A7A04
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:06 +0000 (UTC)
X-FDA: 85553079612.13.486BF66
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id BF6E440010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oK4XT9gs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502804;
	b=HidTQJ/837SIpAPlBrPBqrf4CphmCJ7T5wDyGyC84OS1iYFNkNmSWVzsIDuLANrS5yHOVi
	tEcPEWWS1WjCEtwc3bTHea/Bv+Sprd/XB7x22hc5PG/1o3kGtq0w4fAX6uNf38W4KkkeOy
	ks1OWV0KEjXL1UPB6ruigsWdnRCVrgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502804;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VAdIJwFzQAmAyZgVRyTMGoPMFYMAIAtzWBtS93+wOHA=;
	b=ghsTXMHPASi/BARdZ9HjK+XqQxORLke31qDst8qqt5IwtAxeSU/rcnv9VJg9Ate4mdDqbr
	lijqXdisrhVvC+fLq5nFRRE5AoTEGg6nZEd5UYAFwSdwLFuF/ttJoHj5UXpU1gjiejBU3/
	uAf8X1VC2o9Y/xYEEWyG49lVArxa5lI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oK4XT9gs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 204F84556E;
	Thu, 17 Dec 2026 10:20:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43461F00936;
	Thu, 17 Dec 2026 10:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502804;
	bh=VAdIJwFzQAmAyZgVRyTMGoPMFYMAIAtzWBtS93+wOHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oK4XT9gstbBGZtLB0OR74lG0t/orga6yXRqo7IGF9+C8Z6aX7aJjTq82PlZGNp79v
	 AQyj1E/JdrZKYwvOPOTKSJc2mLnFIinYuJXlcayNYjWt1ay8hIRLZ4+I1LAZ5gGTto
	 nD26msHIEqW3i7fu5BrP7r0Er9NHvUYUWyKW/hDnRfqqOEcExs38mcVjIIzZTK3cMC
	 DZ6n+D54yTxdlNTMbGxNygg+MsY+TN0oyH+KQF7kz91ms2k//lKLzogi3bY8rBb16U
	 /V7RuJWK2w8cKukA1/N379dddB7yvqB+ucEYzLIg44nMhWfcziibeqjGGuAgyJZZLq
	 WVldUj6i1MXFg==
Message-ID: <sashiko-outbox-274998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/40] nitro_enclaves: Donate a bitmap page per
 multiplexed vector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <250a9f32dd8df1d90f779d01dc544d8d0c9f1041.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <250a9f32dd8df1d90f779d01dc544d8d0c9f1041.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:01 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: kqqq4x5kzk6ipikizuio91174e4bzcrn
X-Rspamd-Queue-Id: BF6E440010
X-HE-Tag: 1797502804-746504
X-HE-Meta: U2FsdGVkX1/ZztV6GiF3zT7QljpojiOjQVTtQKjlTsaF4qMwhAvCV4FMjg+7N3sHSFGqq7B9vqUOAGolCKyseBTg6Pq/jzBeILdhYFZiYFCNSTCdOdjMb25IJ6tzRXfUQQ37EDd/6INg2BL2gkatLggmjYaKPPbA4Qp9DSfpbTUlIFY4A49tU1LzQjCLqz17Rpy/NsG4YgdXq6UENKg18iHt7nbOo4PWcX1BfKPwDwQOLIQrm/IChYWqySY0Ko7mGwxV+CPDlzOC6Kro7AjBG3xZF84xtAy814fUyt4XvpxRChRH2lx8JrAKVjjC1yebEt1AEnDzsvQOa9eJMPN3cbFRnkW1/wU2pZtUJa4laTzrnpikLTaMdU6QSmntgMl5+jsVKxhc4SVUgE2yUcNsxQ0CWkvhxt8Ldh+Lz12LH/cmqQpxNmFzAJ88aYPdwDmTo2y2Ktzv/shZnnn1VWjbCcE/PayHEerr9Qw2Yvgg9HIhNVtuE/YGtAbxUKCz8vOjQ8vprTFEC2hed/EP3/+cQyB6ywsj2ffV2tqUeVX0qCHyY3L9khjo4IfqupPHugoDJtIFpI7oiLE0+x9HbMmVAVIfSEWAqoTK/H0hAL7Vo/BtKbhX++Zaf0i5yHRy6Ku2mX7lVT8IITDI1q+/DksmlEGMBTwWYOayV0GFC4eLcpbuZQrf1BtAAiCfdhF6kPkg5Q1SOXn7zqETaDVGXO5V0puZIJBlBAysYvCuclNcBe6JqcmKRRvahQWgtZCbCcTLO4/LjyWY8SO1t0tIyVxXqvBg5zn8tPMM9IcWsQxKuZrG1q+X5inkpG6dvXy/uzI+49LXwksD+0ViW8G0rVGbJv22SWYyNiohgnOjrBYQGSRyDCPH3+NMAzuXSLcCsp9DMvUr1mKZU+3CcrzcriRqFX4wVggWawTp8T1a6onzbaS5AQuEXg4urASx0IE71yLfc7UnMWz5bkN3Pr2vY42
 LFatPEfI
 RXFm9gkwjmxtsxZ8Uk1xBs1Td2uNKqyxj984VafbXuEsrjbwVgbKhv+M/hZJ485HKpw2KaQVf822HIeTT60LkEFTL3GgRqNE6yVQzI1q8O8tzJUsjrzojHMgoTMTWOakYloUOzikYmUWZWybr4lPyY9lCF+fXQebu1G4iHDrqlZwUSD0OnabW8ihpiAkUYjg/v4LdA2fcoTldjPbaApPBAoOP3Ji1zY25ankhLg+EBOAlZCOa7c49yfkappx5dkr/zWqxhW2TYw77OQIkTz5tFy47rePO6dlA3g/Jk/xyc2Qw1K7asDHs5hZkcRZpl0rjC5CqrnucEG71VfFH0iObXDpRcf2gUk59VesSs1teMNJxXmD2keFlV7GNm6yze4UU0lmqlEW5em9zyXt5h5g4zQYeGBUQZybnvwoKqUslf7MWxuZwj0NmsJ5sJeJ4/QYlkugtgYA47mpJNRCXmY/+7d+4TgOQjPYMXaD/xmzuoT6TJzr+O2kdYixkelr7Hxv6TVZCJvEiLBSzI/Xj/oD5fCGM2SlG8hY88McwJCsezpO9wwL/gaWjslKjgK9UAGdBaGNxMl/kSCxR55t+WnhZjiJsF0/B41tdlwvTiq2JJfkxllLXSTNi/BuG9RPUfISqg94LYZJ059AXs3yVwcZnPZnprZgtPIzGkmGsee3L1bw0a9ZZFDdvk5DYOvxcrZ42D7qV/PCce2kJt6qWYmfg4TfSSGMl6VV06qbJiKDZb3T9qAIwHfehloqL0I1P+vOdhVHS3B2cHMA8JwU7k6nsnRA0nW5QIyKHe+NZHTXLmUTZX8tjEpFiiQzYK1OvfgMrgR/l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nitro_enclaves: DMA UAF freeing mux bitmaps in
  ne_mux_teardown()
- [Low] nitro_enclaves: missing PCI_BAR_NE length check in
  ne_mux_setup()
- [Low] nitro_enclaves: raw writeq() on pci_iomap() cookie in
  ne_mux_setup()
--

commit 8711aa1dc37e9620d0f316b4447ff4fd347d9cd0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Donate a bitmap page per multiplexed vector

This commit allocates and donates one zeroed bitmap page per pooled MSI-X
vector to the Nitro Enclaves PCI device during probe, and writes
NE_MUX_SHUTDOWN before freeing those pages on teardown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index eb4abc995a465..fbee1bca520cc 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -559,6 +560,32 @@ static void ne_teardown_msix(struct pci_dev *pdev)
>  	pci_free_irq_vectors(pdev);
>  }
> =20
> +/**
> + * ne_mux_teardown() - Take the interrupt multiplexer bitmaps back from =
the
> + *		       device.
> + * @pdev:	PCI device to take the multiplexer bitmaps back from.
> + *
> + * Context: Process context.
> + */
> +static void ne_mux_teardown(struct pci_dev *pdev)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D pci_get_drvdata(pdev);
> +	u32 i =3D 0;
> +
> +	if (!ne_pci_dev->mux)
> +		return;
> +
> +	iowrite32(NE_MUX_SHUTDOWN_ON, ne_pci_dev->iomem_base + NE_MUX_SHUTDOWN);
> +
> +	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++)
> +		free_page((unsigned long)ne_pci_dev->mux[i].bitmap);

[Severity: High]
Can ne_mux_teardown() free the donated bitmap pages while the device can st=
ill
write to them?

When a command times out or ENCLAVE_STOP / SLOT_FREE fails in ne_do_request=
(),
ne_pci_dev->failed is set while enclaves may still run.  Unlike
ne_slot_pool_release(), ne_mux_teardown() ignores ne_pci_dev->failed and ca=
lls
free_page() during remove or shutdown, risking DMA use-after-free.

Even on normal teardown, iowrite32(NE_MUX_SHUTDOWN_ON, ...) is an unflushed
posted write to a write-only register, and ne_mux_teardown() runs before
ne_pci_dev_disable().  Freeing the pages before shutdown is confirmed and t=
he
device is disabled exposes reallocated pages to in-flight device writes.

Skipping free_page() when ne_pci_dev->failed is set and running teardown af=
ter
ne_pci_dev_disable() (with an MMIO readback flush) would avoid returning
active pages to the allocator.

[ ... ]

> @@ -602,10 +632,54 @@ static int ne_mux_setup(struct pci_dev *pdev)

[ ... ]

> +	for (i =3D 0; i < nr_vecs; i++) {
> +		u16 donate_err =3D 0;
> +
> +		ne_pci_dev->mux[i].bitmap =3D (u64 *)get_zeroed_page(GFP_KERNEL);
> +		if (!ne_pci_dev->mux[i].bitmap) {
> +			rc =3D -ENOMEM;
> +
> +			goto teardown_mux;
> +		}
> +
> +		/*
> +		 * On a kernel without a 64-bit MMIO accessor this write is two
> +		 * 32-bit writes, low half first, so the device sees a complete
> +		 * address only once the high half has arrived. The device is
> +		 * expected to take the donation from the high half and not from
> +		 * the low one, which is also what lets the outcome be read back
> +		 * right after.
> +		 */
> +		writeq(virt_to_phys(ne_pci_dev->mux[i].bitmap),
> +		       ne_pci_dev->iomem_base + NE_MUX_DONATE_BASE +
> +		       i * sizeof(u64));

[Severity: Low]
Can this write past the end of the PCI_BAR_NE mapping if a device reports a
smaller BAR?

ne_pci_probe() maps PCI_BAR_NE via pci_iomap(pdev, PCI_BAR_NE, 0) without a
minimum size check, and ne_mux_setup() does not verify that
pci_resource_len(pdev, PCI_BAR_NE) covers NE_MUX_DONATE_BASE + nr_vecs *
sizeof(u64).

Checking the BAR length before the donation loop would prevent out-of-bounds
MMIO writes on a misconfigured or non-conforming device.

[Severity: Low]
Should this use iowrite64() instead of writeq() on ne_pci_dev->iomem_base?

ne_pci_dev->iomem_base comes from pci_iomap() without an IORESOURCE_MEM
check, and every other register access in ne_pci_dev.c uses ioread*() and
iowrite*().  Raw writeq() violates the pci_iomap() contract, faulting if
BAR 3 were ever IORESOURCE_IO and bypassing kmsan_check_memory() on x86_64.

Since <linux/io-64-nonatomic-lo-hi.h> is already included, iowrite64()
preserves the same 64-bit and 32-bit lo-hi write behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D26

