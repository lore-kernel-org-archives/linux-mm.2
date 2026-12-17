Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C193D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0pBM+4z
Received: by kanga.kvack.org (Postfix)
	id 613036B05C4; Thu, 17 Dec 2026 05:20:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A6436B05C5; Thu, 17 Dec 2026 05:20:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C7E26B05C6; Thu, 17 Dec 2026 05:20:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0E53E6B05C4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:09 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0D885A027A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:07 +0000 (UTC)
X-FDA: 85553079696.25.26FF409
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 37A251C0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:06 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0pBM+4z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502806;
	b=fCrgNKhk5WnX4MANn94LefNT2Qig1HoMSSokCyR2SRk+AIoD8ZPwsfJ43sxkqCCCbaoJW9
	r9SAk6avFY39uNH9hfigTFu2BS3BJfjSEfgUJN2blxnTQSncNSu9R5UqL316G9UhK8IRdO
	IcaUG8dBPLBSG6P/BTEXZKTo0E3JDis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502806;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lcHKlQvPPyncYw48qG8280YH6rQiU6pOl2rr5S18EPU=;
	b=n8CFQn7FknamDXNPur2mHGjKxtaQpmzLmwfkt6bSW5vQgEYDfRkc9sjazkk8qEHqP+jGgG
	I0NQ182hlHVVIpl1W632Vmjv/S8J7/PjAhpMDSSEnX94U4lDN1Thdh/V8bdId8YOKGIV07
	eYf3enfCawjPFZPe8qhGtztDPsDKc0k=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0pBM+4z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81D8D41F17;
	Thu, 17 Dec 2026 10:20:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DA01F01566;
	Thu, 17 Dec 2026 10:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502805;
	bh=lcHKlQvPPyncYw48qG8280YH6rQiU6pOl2rr5S18EPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0pBM+4z1CWUC0Y2oqq8MjykdHrar+yRIYLBnXbu9DxPnencatiNf2VdQJ5aOxe1e
	 3RpH2ZS+mXwXOV/m8zb+PA+nOjEtddzzQkOT3d0//kDJY5dsSYHsj7xkH9QleGBdet
	 IbBFxvNKGNaRphtmUfpNwXmw3Wd9U/nwoyyoJOU6k68CYx4vg+qI09eOg9EJ5do1mR
	 YXfocFKDqPMJpdtZBs62V7K0ae5LeJihEuQ+LJ3fS2aWZyOaJ2vUNdMz5EJuQO9AbB
	 +4J7zBHuK9MKu7bBdxcEI9n0k8Ufre9n4oa2Lq9e44Jx7ZDG2Uhk6gctQKJ1t42cEp
	 BJodlVG4HglwQ==
Message-ID: <sashiko-outbox-274999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 27/40] nitro_enclaves: Dispatch multiplexed
 interrupts to per-queue bindings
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
In-Reply-To: <8c83227f3d195f9126924fd91a1f808eba5c5982.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <8c83227f3d195f9126924fd91a1f808eba5c5982.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:04 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 37A251C0012
X-Rspam-User:
X-Stat-Signature: 7njuoojnas7z1e7j9qrs9bxripgm4bqb
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502806-613018
X-HE-Meta: U2FsdGVkX19S09Pp+CE6INQyap3TS585ZqFrt70Q6/GcAWYHtneOAvTcqPAp/y/ym9K/GnbMzjk2sb+gIU2GlbxAl+DBblyuvlWtC/MhJnpGu8tyywuEYwegHzSrCpJDz8SOERs2uqVWdMTFckd3R8VWB6fy57pB5PwlmjBjsSamDc5aM8K8ARrBMoRGSVuc19Un7dg6KAkFfJ5qKLaHrdep/wWUOZapHYDHVRiWzWqBTrfWhiiGxLi0kNCWwVTTkHksET00c5y1Bmko9ZYNtBFP1zcYY6FKifspg9V22EekORVzJhY1l1EsiazwK/rOTvfXE4C15REeLqu5lSijopCRudvmBAb+REFxZAVAdfcCKfFwnTWH3ZzaZe71QAF3w6YXjygZTSsvB0pOGfVYOC7DlBs++rhXChYJl3A8JjXTkoooBhlOgseIc2kkMpwlfIAHwSYXtGXZli+trqa4XdOuSRWXvSi7P94r8Zk2fLWZX150nBmu0euRltEk8FKsH5B5jZfH+X3lS5vbHyuCXEowZgvN9VHPvh80UEykEzjQ0RQRJWcbs5E9JpmJMyR+COtzDkjOhB6xc27nqEKDrjCfKoNiAd0vbKUAHK1nUJdkJ5tosvHNHwNRsRHZwfcfuJD9zVQb9aRe6wurBhiVzdNxrbH0GqwbfS3LYE5V56hcAhmZDd7JJUA4kd7PedtQMvvsWrnhjrMPUoTBgh+sTa39BSbFwsZFYFlqUDCHCRYHMOwhouRRtvh1GDL/ox2pYB/Dg2XBl1zvTCJi0MujLjkU3GiAc+c6t+SO8ShnQirmvu530BlqFKpKL7Ga9ilarlxOJWnkUJIOOkwgYCFP8nalbKV8gQ8c3e25AoZYpIDUc71uIonJkDsKe5rFufaXFNbNrn97qi3+efaKH2iulgP6zAeOfG4ETA/4McP0Pm4RRlhg8HgzvvQ/M1Ctm1DcykoWRVtH1Kv4jcuOK5M
 e5XTgVi1
 gvYFO5zDIfT9Rs9MOk1kkOHk79THfEo07ToizZkA+m8FFmuoKnNzcMDcX12WEZjN+yPP4lsscfqFqPm7LpeHeXZZbFvOdyvkCkoUYsjEs8QSbuwlue8aqPYtCWESw7tKhjGHxSeGiB5TJbgBNI+PQD+vjfpvpIvKWobfZ2SecNR569e9pbeWwldxuHG4vgZaLonxP7P0uEWdJt4pO2jIxZwhWn9iVnvI/jBpgscRUFn8yMQTaYysIMuV6LEmonqVVw2Pr7ynDgTy1keg65n5O5yEjY5bzMzeid72zyiIyxovywWNt/ix5K0Lai9kXs/5gfN4Iv/4FK5clm7Q2f9B/6t76CPWwLbtjpvWcBLYwNjKCrc/g1ADiOxLC07VSgSwa0enQ/qZ4NGygEo+fehGJmrLVhUQ24KsApTYa4Ar3pF9ygxq0cHNiFotXsDLzSXC2pm/fEAlop1KhT7TzL2R89ElgglY/bsAtOmseGhi7y6oOly8GDr4cLZScMfao10kIsCSgIjNSB2jvt+tzgVwTDCx7XS6Hsh1Ty7JsNzdE4fdDKRne5uJtQSMGZTPa94GFS4VFC4CRKLYtFt/h+G4pXi5g3BLuf0OlbdDwheZ5KMOYfqZx11ut8Q4QoM+r025x0ceRnBTO/jzkBhetYC+pPRnjKzhAr+icdzhaL+mcfxovZN2UbsFbad8niJDeHq/Vh1BRLimmtsCLuJHtEgx8Q5rbH5JuaMWbGEQ+Wn/T7K9qHc9voFh/BQ0dYvbGBEtHpLLPMhy1+O38EXEzEh0BZZJCP3kGIU51qGIxsQ4o5oW1HqAhbslTAoBLwyy8X67dhjEq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nitro_enclaves: repeated xa_load() in ne_mux_scan() for
  unbound set bits
- [Medium] nitro_enclaves: unflushed NE_MUX_SHUTDOWN write in
  ne_mux_teardown()
- [Medium] nitro_enclaves: global strided notify_xa hurts ne_mux_scan()
  hardirq locality
- [Low] nitro_enclaves: host-endian bitmap access in ne_mux_scan() on
  big-endian ARM64
--

commit 685cab7bf898ef406e0afeb616d87869e6cbd050
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings

This commit adds the interrupt handler, binding xarray, and teardown
logic to dispatch multiplexed MSI-X interrupts from pooled vector
bitmaps to per-queue eventfds.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index fbee1bca520cc..1b0b866f9f6d7 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> +static bool ne_mux_scan(struct ne_mux_vec *mux_vec)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D mux_vec->ne_pci_dev;
> +	u32 bits_per_word =3D BITS_PER_TYPE(*mux_vec->bitmap);
> +	u32 nr_words =3D READ_ONCE(mux_vec->max_bit) / bits_per_word + 1;
> +	bool empty =3D true;
> +	u32 i =3D 0;
> +
> +	for (i =3D 0; i < nr_words; i++) {
> +		u64 word =3D READ_ONCE(mux_vec->bitmap[i]);
> +
> +		while (word) {
> +			u32 bit =3D i * bits_per_word + __ffs64(word);
> +			unsigned long notify_index =3D bit * ne_pci_dev->mux_nr_vecs +
> +						     mux_vec->vec_rel;
> +			struct ne_mux_binding *binding =3D NULL;
> +
> +			word &=3D word - 1;
> +
> +			binding =3D xa_load(&ne_pci_dev->notify_xa, notify_index);
> +			if (!binding)
> +				continue;

[Severity: Medium]
Can unbound set bits in mux_vec->bitmap cause repeated xa_load() lookups on
every later interrupt for this vector?

When a sandbox kicks a queue that user space never bound, or kicks after an
unbind, that bit stays set in mux_vec->bitmap.  Every subsequent hardirq on
the shared pooled vector then walks ne_pci_dev->notify_xa for each stale bit
on every scan pass (up to NE_MUX_MAX_PASSES), adding hardirq latency to
unrelated sandboxes sharing the vector.

Maintaining a per-vector mask of bound bits and masking word with it before
scanning would avoid walking notify_xa for unbound bits in hardirq context.

> +
> +			empty =3D false;
> +
> +			if (test_and_clear_bit(bit, (unsigned long *)mux_vec->bitmap))
> +				eventfd_signal(binding->ctx);
> +		}
> +	}
> +
> +	return empty;
> +}

[Severity: Low]
Does ne_mux_scan() decode and clear mux_vec->bitmap with host-endian
operations instead of little-endian ones?

drivers/virt/nitro_enclaves/Kconfig allows building on ARM64 without
excluding CPU_BIG_ENDIAN.  On big-endian ARM64, reading the little-endian
device bitmap without le64_to_cpu() and clearing with test_and_clear_bit()
instead of test_and_clear_bit_le() swizzles the bit index by 56 (bit ^ 56),
producing the wrong notify_index and either dropping virtqueue interrupts or
signalling the wrong eventfd.

[ ... ]

> @@ -577,13 +704,40 @@ static void ne_mux_teardown(struct pci_dev *pdev)
> =20
>  	iowrite32(NE_MUX_SHUTDOWN_ON, ne_pci_dev->iomem_base + NE_MUX_SHUTDOWN);
> =20
> -	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++)
> +	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++) {
> +		if (!ne_pci_dev->mux[i].bitmap)
> +			continue;
> +
> +		if (ne_pci_dev->mux[i].irq_requested)
> +			free_irq(pci_irq_vector(pdev,
> +						ne_pci_dev->mux_vec_base + i),
> +				 &ne_pci_dev->mux[i]);
> +
>  		free_page((unsigned long)ne_pci_dev->mux[i].bitmap);
> +	}

[Severity: Medium]
Is the posted MMIO write to NE_MUX_SHUTDOWN flushed before free_irq() and
free_page() release the donated bitmap pages?

ne_mux_teardown() runs while the PCI device is still enabled, before
ne_pci_dev_disable() waits for device disablement.  Without a non-posted
MMIO readback to flush the posted write and confirm shutdown completion, the
device can still DMA into a bitmap page after it is returned to the page
allocator or raise spurious MSI-X interrupts after free_irq().

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.h
> index 35388fa1aed6d..eeea9573926b0 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h

[ ... ]

> @@ -708,6 +745,7 @@ struct ne_pci_dev {
>  	struct workqueue_struct	*event_wq;
>  	bool			has_vendor_cap;
>  	void __iomem		*iomem_base;
> +	struct xarray		notify_xa;
>  	struct ne_mux_vec	*mux;
>  	u32			mux_nr_vecs;
>  	u32			mux_vec_base;

[Severity: Medium]
Does storing all bindings in a single device-wide notify_xa keyed by
bit * mux_nr_vecs + vec_rel hurt hardirq lookup locality and cacheline
sharing in ne_mux_scan()?

When mux_nr_vecs is 64 or more (up to NE_MUX_MAX_VECTORS =3D 256), consecut=
ive
bits in one vector's bitmap stride across distinct 64-slot xa_nodes and
inflate radix-tree height to 3 levels by bit 16, whereas a per-vector xarray
in struct ne_mux_vec keyed by bit fits all 64 bits of bitmap[0] in a single
leaf node.

In addition, notify_xa.xa_lock shares a cacheline with xa_head and the
adjacent read-mostly iomem_base, mux, and mux_nr_vecs fields, so concurrent
bind/unbind churn dirties cachelines read by every pooled MSI-X hardirq
handler.

Separately, ne_mux_scan() calls xa_load(), which redundantly enters and
exits rcu_read_lock() on every set bit even though ne_mux_handler() already
holds the RCU read lock across all scan passes; using XA_STATE with
xas_load() avoids that per-bit overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D27

