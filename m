Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33D15606A681
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz1Elku8
Received: by kanga.kvack.org (Postfix)
	id CF1486B05C0; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C79ED6B05C1; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B683C6B05C2; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D30C6B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2371580269
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:02 +0000 (UTC)
X-FDA: 85553079444.06.DAA41A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6C1C340014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dz1Elku8;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502800;
	b=FkDPEzAGS/CPbBrZXHqVR4wVZj4OKUsVJqwGUOyM+9eJPEwIzue+xkiiz2xmfwu69uIHQ0
	ey+7NZOn1Q7a7AKPmoul6hJaRdm1Cr2Ay8pyNhJKaoqv1m5Hv75ddkkOjTZ3nTJwKp75Vp
	VIsTUfGDA7A4A5d1C5AA7kFbQ2uzKW0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502800;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/PlVZ8Dok1wBZm1r5CC0xgHaw8mtGzVAXFhz31ev11E=;
	b=uR6mNfTtIcr05i9MBkkK5VHWrrvNplB4Mchu9EdwOT6C2WHsjTgqjFjJ9Va9ibEXrIUfe8
	qDzzDxEMDP32RVc1nlCNEV6TJliogeK/J5Kqjuvrgne2WnIQiaBWxlpL1SlVaDFL5XxbpO
	THNKQbd1BuIps+HAI6jlBM8wY/pLvfM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dz1Elku8;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C098F410A1;
	Thu, 17 Dec 2026 10:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8411F01565;
	Thu, 17 Dec 2026 10:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502799;
	bh=/PlVZ8Dok1wBZm1r5CC0xgHaw8mtGzVAXFhz31ev11E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dz1Elku8pWYT1OSNGxIgSnwFDgOseSP9aJMn9zN4gBxdKW5hIJbC2WXAECmyhZpIs
	 rInrGW/lpjKL4LIHa2UF2LasgsfjB5b425SfYzx0NHtplZGB2tDj93vo5OIl40BifX
	 B8JA2UJYdgaHQg1yqE9ItO6CY4QlvvSDj/lqUhGTVA/VCb9gNXTN9Xsi+1OIgBsNeF
	 h0Aic6tr323TW5JBJghDKzVsUO5noNEy1vIcPvmkVnbwGyaTBTNISkFeStXPAAOlvZ
	 vzJgBoTe1kwWiqjiWafvGTaMShp5Oe3pXE9NaiJE4x6fiDJh/2cmzJRZ6RvvC0IicB
	 awdFXG4897MfQ==
Message-ID: <sashiko-outbox-274994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/40] nitro_enclaves: Expose slot pool state under
 sysfs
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
In-Reply-To: <051de8133bf8a687c842d6d5a6d9246cca073fc1.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <051de8133bf8a687c842d6d5a6d9246cca073fc1.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:58 +0000
X-Stat-Signature: ryg9gut9qwmugjifd5z3wkh5zepped6u
X-Rspam-User:
X-Rspamd-Queue-Id: 6C1C340014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502800-527526
X-HE-Meta: U2FsdGVkX18CfNSMrDf19Ply1gIQP0inGu8Z4FNOsvnVONpG2uoZ95BWUySkMMQGHqRCp5Dk4yyJPw9abPqtm8kJpoFHQpLDa7tccF8mhoY1yRNqjrBGkeDZOmN72nXJSVN4ebVmxEiIwv7uFnGrQiimlfmA4Fvq34CgiynLqpW6fU25mrCjdUKdeUdRE3+vkV6EIe1TkeiB9ldn4jOewxpkdM583kPQQSP/K12yMcKhrmogmSb8VM/qjAaCfwgRvYOBePEhlVTb+cNXzdkYjmCqcsxJMRgoPDnUGJqEauBifFN7hmb9yJ6o6cFm9TTpanNCblfW7aSEJsOAgdiNrasjWvLOhqqmJPM4LJPeM/pZQf9mW2m56N9ogxbn+ahJOGphTA1jlzAGFAHfo7o+QwxRGVlIYWjA6YvXvFZAHPZQWJ8Nbg9E3bCuGupeuraWM9dP/+STihSeoPapu1N6qBfyZ72reAXs5Wvi2oolRIdvaao78GLEZaOHBNnlJUjr6zHJDZN8H9UXBl0onR6uAnN72HMfjsQtAZE9x3b721cvkC0VXfuhRYcMVPJTmfR9VbgXrQv1g6CCpjMOcr16+vMxggo9hUBlFspmP+0aMzKC9Fdt4zh9wh/GJ75Eb8zYjLBLrc4RTXS6KOeTNoAyAaKUMDdRcI689JOlQTWYZhV0veatF5yveNjJZBEViYYCCPXjYnXXE7zw+J93tTLO1bnQSZqA2zFsUqJlXZ2jfAszRrIYft8mQItxmK9v9s3mfwQ0zVWiFN0pyyVxfSdLCH+BlKprmb97Nidanmg/k9ipWtnZiMD4YNzQzezQreWLjwBXvS+GX5JhTxmKK7SAN8yNkvqEV/GFcy6UhRCNgdgMquigBiIshNHA2BydjRT8RyUaelYKFBPNzm3uq8pfIDi4XuyQZrkwbCdh6IcyH+QNahGp0r4cIMB/taXEpUwqCIkqZ9rWbfE8lFPq1B+
 cbHsu6dl
 cazBk/LRpR8E+SnW7rs0rKOuGo52/ZmZWWUoG39V3KJOkfrwxBxfavZXr6+iKbEF+T4ZFi5r+oyuJES2M0FvL8Fm1RTCejlvvdvhHHCDyr+gzLYPgOQtL578GxBm8myvTxU2lSoPCIEEm8nlnQs7Xtz0R5M1nXDLt5OcJU0ZepIm50z9nHqZUjX27RhlJ2iNQDN2fSuZZvFI2+PkoHNMI/HxATi/7zQqtJGlyVduOwLl0MSFOynYSM9jGyaIblUs2AlzDuifr1aerwZJLSA8IH9v0pCDqzy/ie8NgyWipeEt38xJvJuLQbD0Ca/PRoQqVTwUrqpUywJSTYCMge6pQ6Qr6N7/u1aPmJ5aomPKVQlkTGlb044eV16Tlhj7og8Q9MX8qWQSd5NY2K6m6de9Fg+h6LsA01CdP/4Xf2iwo9yydUJB9G8jCzUtZb6l5ZnlYf+cC8yIG1QtLyG/zthoUBcz03TBC/BaIsw5NT0IvYZj39TsW2jjqgOntoXsYYhMS7JAcACqXF6lbT2a0NRi1jabdc5Ynj2vSmFTFBdzfoglMaiaZ9vimNSyHUT76oBj+cHABGRfw4CoQ4SsERKDiGo/fds0njGc5UNa7Dr4DdYDI2WRR63ZQ1lclEMwztbognW0YLQXEDP9cnGXrGnyGQ53PgSvE6D60BlyMOxMu1WaxesoUMKkYWPYuUhA4yOc6EhR6+j5eI/S4+bnLM358zffpPmvRGVyneR/0jPn0QEDqsoEzivIR1T4rKUbqGZd2l1IcqadsZ9w6FZSziRjgpdl2tKAMO3G9//BWNg5bcOyW8KdpLR1iK7VdjgzzOWZ6BOqQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nitro_enclaves: 0444 slot_pool sysfs files starve
  ne_mutex_lock_idle()
- [Medium] nitro_enclaves: limit_store() violates no-op ABI and command
  ordering
- [Medium] nitro_enclaves: cross-section page arithmetic in
  ne_slot_pool_mem_donate()
- [Medium] nitro_enclaves: limit_store() holds enclaves_list_mutex
  across pool growth
- [Low] nitro_enclaves: slot_pool ABI docs and comment contradict v2
  sysfs visibility
- [Low] nitro_enclaves: NE_SLOT_POOL_ATTR locks enclaves_list_mutex for
  static fields
--

commit e68ceda87bc3bdc41b79f08fd832309309001165
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Expose slot pool state under sysfs

This commit exposes the Nitro Enclaves slot pool configuration, donation
state, and in-use count under a new slot_pool/ sysfs group on the misc
device, and allows root to grow the pool by writing to slot_pool/limit.

> diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_e=
nclaves b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclav=
es
> index c549364353186..7e70ec25151aa 100644
> --- a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
> +++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
> @@ -74,3 +74,162 @@ Description:

[ ... ]

> +		granularity
> +			size in bytes of one donation to the record pool, or 0
> +			where the driver turned the geometry the device reported
> +			down

[ ... ]

> +		-EOPNOTSUPP
> +			the number is smaller than the number read, or the
> +			device takes no donation. The device is never told to
> +			give a slot's worth of memory back, so the pools do not
> +			shrink

[Severity: Low]
Do these ABI descriptions still match the v2 visibility rules?

When ne_slot_pool_read_geometry() rejects the device geometry it clears
slot_pool_max to 0, and ne_slot_pool_group_visible() hides the entire
slot_pool/ directory whenever slot_pool_max is 0.  As a result, granularity
never exists to read 0, and writing limit cannot return -EOPNOTSUPP for a
device that takes no donation.

Meanwhile, ne_slot_pool_donate_base() can return -EOPNOTSUPP when
NE_SLOT_POOL_BASE_SIZE is zero or not page-aligned, which is not documented
here.  Separately, the block comment above NE_SLOT_POOL_ATTR in
drivers/virt/nitro_enclaves/ne_pci_dev.c states that the sysfs files report
"which allocator served them", though none of the attributes report an
allocator.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 3c16c0b7811f7..d2dbad05a6ee8 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -1360,6 +1362,204 @@ static void ne_slot_pool_release(struct pci_dev *=
pdev)

[ ... ]

> +#define NE_SLOT_POOL_ATTR(_name, _fmt, _expr)					\
> +static ssize_t _name##_show(struct device *dev,					\
> +			    struct device_attribute *attr, char *buf)		\
> +{										\
> +	struct ne_pci_dev *ne_pci_dev =3D ne_devs.ne_pci_dev;			\
> +	ssize_t n;								\
> +										\
> +	if (!ne_pci_dev)							\
> +		return -ENODEV;							\
> +										\
> +	n =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);			\
> +	if (n)									\
> +		return n;							\
> +										\
> +	n =3D sysfs_emit(buf, _fmt "\n", _expr);					\
> +	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);				\
> +										\
> +	return n;								\
> +}										\
> +static DEVICE_ATTR_RO(_name)
> +
> +NE_SLOT_POOL_ATTR(max, "%u", ne_pci_dev->slot_pool_max);
> +NE_SLOT_POOL_ATTR(granularity, "%u", ne_pci_dev->slot_pool_gran);
> +NE_SLOT_POOL_ATTR(base_size, "%u",
> +		  ioread32(ne_pci_dev->iomem_base + NE_SLOT_POOL_BASE_SIZE));
> +NE_SLOT_POOL_ATTR(base_donated, "%d", !!ne_pci_dev->slot_pool_base_page);
> +NE_SLOT_POOL_ATTR(gran_donated, "%u", ne_pci_dev->slot_pool_meta_nr);
> +NE_SLOT_POOL_ATTR(in_use, "%u", ne_slot_pool_in_use(ne_pci_dev));

[Severity: High]
Can unprivileged readers of these 0444 attributes starve ne_mutex_lock_idle=
()
and hang enclave teardown or driver unbind?

ne_enclave_release() and ne_pci_dev_detach_enclaves() (called from
ne_pci_remove() and ne_pci_shutdown() before misc_deregister() removes the
sysfs files) acquire enclaves_list_mutex via ne_mutex_lock_idle(), which
polls mutex_trylock() every 10 ms without joining the wait queue or setting
MUTEX_FLAG_HANDOFF.

Concurrent unprivileged threads looping on reads of these 0444 files call
mutex_lock_killable() and can pass enclaves_list_mutex ownership between
themselves via optimistic spinning and handoff, starving
ne_mutex_lock_idle().  In addition, base_size_show() issues a live ioread32=
()
MMIO read while holding the mutex, letting any local user widen the mutex
hold window and trigger unbounded hypervisor MMIO VMEXITs.

[Severity: Low]
Is enclaves_list_mutex needed for max, granularity, and base_size?

slot_pool_max and slot_pool_gran are set once during ne_pci_probe() before
misc_register(), and base_size reads a hardware register that
enclaves_list_mutex does not synchronize.  Taking enclaves_list_mutex here
causes reads of these attributes to stall for up to 10 minutes
(NE_FREE_TIMEOUT_MSECS) while ne_enclave_release() waits on
ENCLAVE_STOP/SLOT_FREE, or while limit_store() grows the pool.

[ ... ]

> +static ssize_t limit_store(struct device *dev, struct device_attribute *=
attr,
> +			   const char *buf, size_t count)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D ne_devs.ne_pci_dev;
> +	struct ne_pci_dev_cmd_reply cmd_reply =3D {};
> +	u16 target;
> +	ssize_t rc;
> +
> +	if (!ne_pci_dev)
> +		return -ENODEV;
> +
> +	rc =3D kstrtou16(buf, 0, &target);
> +	if (rc < 0)
> +		return rc;
> +
> +	rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D ne_slot_pool_limits(ne_pci_dev->pdev, &cmd_reply);
> +	if (rc < 0)
> +		goto unlock;
> +
> +	if (target < ne_slot_pool_effective_limit(&cmd_reply)) {
> +		rc =3D -EOPNOTSUPP;
> +		goto unlock;
> +	}
> +
> +	rc =3D ne_slot_pool_grow(ne_pci_dev->pdev, target);
> +	if (rc < 0)
> +		goto unlock;
> +
> +	rc =3D count;
> +unlock:
> +	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
> +
> +	return rc;
> +}

[Severity: Medium]
Can writing the current limit value still trigger a base donation instead of
being a no-op?

When probe-time base donation fails, ne_pci_probe() still registers the misc
device with slot_pool_base_page left NULL.  If an admin writes 0 when the
effective limit is 0, limit_store() falls through to ne_slot_pool_grow(),
which calls ne_slot_pool_donate_base() unconditionally before checking
effective < target.  That either donates the base run or fails with an erro=
r,
violating the ABI guarantee that writing the number already read donates
nothing and succeeds.

Conversely, if the device rejects SLOT_POOL_GET_LIMITS until the base run is
donated, calling ne_slot_pool_limits() before ne_slot_pool_grow() prevents
recovering from a failed probe-time base donation.  Checking
target > slot_pool_max and short-circuiting target =3D=3D effective would a=
lso
avoid redundant SLOT_POOL_GET_LIMITS commands.

[Severity: Medium]
Now that limit_store() makes ne_slot_pool_grow() reachable, does the direct
struct page pointer arithmetic in ne_slot_pool_mem_donate() break on
CONFIG_SPARSEMEM without CONFIG_SPARSEMEM_VMEMMAP?

drivers/virt/nitro_enclaves/ne_pci_dev.c:ne_slot_pool_mem_donate() {
    ...
		run->page =3D page + head_pages;
		run->nr_pages =3D run_pages;

		if (head_pages)
			ne_contig_free_run(cma, page, head_pages);

		if (tail_pages)
			ne_contig_free_run(cma, run->page + run_pages,
					   tail_pages);
    ...
}

NITRO_ENCLAVES can be built on X86_32 with CONFIG_SPARSEMEM, where
CONFIG_SPARSEMEM_VMEMMAP is disabled and struct page arrays are only
contiguous within a single section (64 MiB non-PAE or 512 MiB PAE).  Since
ne_slot_pool_mem_donate() allocates a 256 MiB CMA span, adding head_pages or
run_pages directly to struct page * can cross a section boundary and pass an
invalid struct page pointer to cma_release() -> __page_to_pfn(), causing an
out-of-bounds read or silently leaking the tail pages and donated run.  Usi=
ng
nth_page() avoids this.

[Severity: Medium]
Should enclaves_list_mutex be held across the entire ne_slot_pool_grow()
loop?

Each iteration in ne_slot_pool_grow() can allocate and zero a 256 MiB CMA
span and issue synchronous PCI commands.  Because enclaves_list_mutex is
shared with enclaves_list, holding it for the full growth stalls
ne_event_work_handler() (delaying MSI-X out-of-band events for all running
enclaves), NE_CREATE_VM/NE_CREATE_VM2, and ne_enclave_release() for seconds
to minutes.  Separating slot-pool locking from enclaves_list_mutex and
allocating/zeroing runs outside the lock would avoid stalling active
enclaves during runtime pool growth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D22

