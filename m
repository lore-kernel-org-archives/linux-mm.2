Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17498606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJ8Ym/5c
Received: by kanga.kvack.org (Postfix)
	id 872126B00EF; Tue, 15 Dec 2026 17:29:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8229E6B05B1; Tue, 15 Dec 2026 17:29:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 738C76B05B2; Tue, 15 Dec 2026 17:29:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 59C0A6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:29:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 507F01A07E9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:29:19 +0000 (UTC)
X-FDA: 85547659638.09.E1F246B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9E9E8140006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:29:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DJ8Ym/5c";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797373757;
	b=thAbpILmW+vqbI2t9EgHyCJzVND4WeJW49UZ1tWUqkMwyhzCuP9rjlhoreenaLXb/x4Kyt
	C5aL/SzplvI8TMF4fexjGlJWhAI7XUhe6H1TR1HscjNmrii7/cZd0Z7+k0Bdvu4igb8jio
	pB1oPxUBtEAfgLY94v0X2QOFYQ8ehj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797373757;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YOO8wiOq3a7tvO/uOLZGOlQVz15FqN1q0nTmoAHzWr0=;
	b=5gT3iYybUvYf8GEqhGcipM/yiZZz+XEASEk9UdQElnqOdKlSz2x6TaovjtjiKWRp2ZVNy/
	LCvHhVzvvJCjlTX7U89+G6nft2v3V6xprf/lAub7yo0wDTlLGIvqoRXz+1qlb2As4LEKHr
	sYQhAmloICv2C0y3w57DRyAGtPrkW3U=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DJ8Ym/5c";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E81761230;
	Tue, 15 Dec 2026 22:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6745A1F00936;
	Tue, 15 Dec 2026 22:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373756;
	bh=YOO8wiOq3a7tvO/uOLZGOlQVz15FqN1q0nTmoAHzWr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJ8Ym/5c8N0lUpFuqFQaHnEvI9n1fregFT+rtp4ogoXJhtWTQ7GvXURiYj2qV0e7+
	 9gHASFZL5o3fePe3tJEcGp8+qcGhnYUlXQ6jbmpHRPA6eELHI7wxwZiSWFJKpvNPeF
	 ko9EMUHfJrSg0EQwyeo43wBAUcLiYY7Q8r5kuc70yVG4FAr3IlfWntt7vfwqTcbAif
	 KAOXlBdPSqncz0DaReAh/O20yFW4iT+WIP2npZKyxP2jqiS+JgBfy7C6RmySMPOU46
	 guWSeY5XYeHGRkBLmFeA9IvyGV97E38kX0tWVV8urCBb8la9wbskn2fn1uN1Mb2CUX
	 +LwXnBYTmrevw==
Message-ID: <sashiko-outbox-271520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Jason Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Peter
 Xu" <peterx@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Dave Airlie" <airlied@redhat.com>, linux-mm@kvack.org
In-Reply-To: <20261214222854.2845225-1-skhawaja@google.com>
References: <20261214222854.2845225-1-skhawaja@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:29:16 +0000
X-Stat-Signature: xaymnenqcok3t4ythq74ewhdoowryo61
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9E9E8140006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797373757-919909
X-HE-Meta: U2FsdGVkX188X/2vkA73oosrCjA2pkiY4eLHx+kx+yj4HDD62YbpFheZk7DVaro0lg9BQPU3RAO+BJgvZ2oL5nhSHF2HrQ89vHN5xKSCtVQaLCvbmMZDoAGNlS9D5EIAMQ/YyjRCRH5A5xXAdmBpOslITbWy0mmo4HdK8L9tx/C+RiSAlnFXEdQ9deD34owSuJJ1fQ83aO9spwltxnJvYFcd+Xz/3gpe9xJoMSg2eFLhDzza/L6Q7TwI4TKP+VMfhWDpt3IrimPdYrH6rOm/pasw9i+GfhdhC1Vucsb7Xarb3tZW/c4DVYULrKeE4zg1y9TeucS1xnErncNmDVkzqv0mlgG4AFaWCZcYCvgHsuTq8XlvuVHvL7h2g1d9V1XKn5TVn5IeX0vZRDNhV0DIwD4Hu2ln3WENL6+P4FH2TBdhRFI4NQxy6Fqe/toTuydGwgImkNvOXOgyd4PvmACxfWUlzfyM7rnqZ/yBm8GOIIoJNTpH0IJvddgR6jJWNvoLO9v1zXEDc1v3eOcjOZWjRv60vM8BGV0btfW8C8IuKrLROKzehunTtVpAUwRUaZHr3GFdakI0j58DG6GPo4Yi1wfjfQDuq6E5jpU65XbU4W6p6RLTuUKJG1HPnz6KLi271qtxiJfjiKmy+a8U93h7OMXdoAYTYbIcxTEfXs/691N6wO6xi+o1Ra6JltuZh86dY8JYrhUT401yTEQEEUE8/WtO7g/x3BfE6XBK3kMmJkSnRwg5+fd7Xah2EWJJKLI1rs5PX0EHAoBUmoyn9DbuHFn1lr0ir2Cy7qbYmLArMPpk8v793+xHWNUj+LcK/bNv4KOm6VECeymSVoyVfZdZ/p8L4sA+6O9oBtOMXcP0QiR/CwEBwGGT/PDES+ExliRFvhjdfsi5sOc8ayfz47cUuNfCIfGDxIDKT428qiLf6ipfkBdOK1qRhlC7emFb6u2jRhbVJaGeog5tLWmr7XC
 D7p/DPFG
 t477CyzefQ/U9ZNb92vXMB4ZOVCKAvZliSwyMB2G4+2Tg555wFsNPD0Mal5N0l0VUg9joqfMFlrGpNXeoMyn2IQSclhpJgBseFwPA2khBwoEc8DOgYq7vUWS5YqPAThcX83SawlNMsjKfm7coKNua0zbx4UCy6RL7ap0lpfI0o01igdXj1WkTOGAP0scbYV5UhX6gN07TLgRIqPH6cO+jRTNPNRWV43FAZUU7/yUVEUrLeWEqBzMvSRDDm+tf0N8xrUqGH2Mrp4rHURKqn98wZGMLFKSYNEgR3welQ1kCf8r1QLE7sdyJ9T0uCPZhEE+I3aihxNqpZzutf7BwseO8vPXEq6nT4LwzUaQHd18XLN+qB52S92BLoXNWInDTBFeZsMH6kSTmJ8IUKLrJ/bYfFcQoSk7Hw/Nrdk/2Ol4vvfQAh3mNuHZicaZvOIgaWHIzIwV6V6wv4m63yZFo0EE3tAd1CYuscA+/ZCYXwRdz1e9H8nTBrkEif+CX8tAzaeEDnMQhjti0amZb3fXc11fkepWIzRTZ6hwcWjpaeHt52o1mbK9hEfBv0ARXzkJ7IVPLOEyFCkpSTzL+DBhTp4Z7IvU7EeqtnHRV68sNoxtGajtOB4HtYPld7lPmmOtazlc0URrB/kDdfpBnvjPApGZ/TjCWntBpNDy4LwdrWmzHJIWDaUvtklRYxOmjwniVdxRkII30G4RWdTAVgGSxgY+fmgmCzcpo0rrTdLFIj5ZvW7E5uW3XzziHPdz/15+XNNc5QMEFEj4pxpD8YQpYuTuVWQ60wzj7PVO7VhyaZwVtGr6Zt33WWY/K5RdocHOjV653HXos
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: memfd_pin_folios() folio_pos() check misses folios
  straddling i_size
--

commit 5de73c0d3b8d217d089d002f977ee428f030220f
Author: Samiullah Khawaja <skhawaja@google.com>

mm/gup: recheck i_size under the folio lock in memfd_pin_folios()

This commit adds an i_size check under the folio lock in
memfd_pin_folios() to fail pinning with -EINVAL if the memfd was
truncated after the initial i_size check.

> diff --git a/mm/gup.c b/mm/gup.c
> index da04bebfff437..23e6c4e75c335 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3548,6 +3548,18 @@ long memfd_pin_folios(struct file *memfd, loff_t s=
tart, loff_t end,
>  					break;
>  				}
> =20
> +				/*
> +				 * The memfd might have been truncated after the
> +				 * i_size check above.
> +				 */
> +				if (unlikely(folio_pos(folio) >=3D
> +					     i_size_read(file_inode(memfd)))) {
> +					folio_unlock(folio);
> +					folio_batch_release(&fbatch);
> +					ret =3D -EINVAL;
> +					goto err;
> +				}

[Severity: Medium]
Does checking only folio_pos(folio) miss folios that start below i_size
while the requested range extends at or past i_size?

At entry, memfd_pin_folios() requires end < i_size_read(file_inode(memfd)).
Under folio_lock(folio), testing only folio_pos(folio) lets a large shmem
or hugetlbfs folio pass whenever folio_pos(folio) < i_size <=3D end.

CPU0                                 CPU1
memfd_pin_folios(memfd, 1M, 2M-1)
  end < i_size (2M-1 < 2M)
  filemap_get_folios_contig()
    fbatch grabs ref on 2M folio@0
                                     ftruncate(fd, 4096)
                                       i_size_write(inode, 4096)
                                       shmem_undo_range()
                                         truncate_inode_partial_folio()
                                           split fails (fbatch ref)
                                           dirty folio stays in mapping
  folio_lock(folio)
  folio_pos(folio) >=3D i_size (0 >=3D 4096)
  try_grab_folio()  <-- pins pages past i_size

Callers such as pin_memfd_pages() in drivers/iommu/iommufd/pages.c then
pin and map the subpages in [1 MiB, 2 MiB) past i_size into an IOMMU
domain.

Comparing min_t(loff_t, folio_next_pos(folio) - 1, end) >=3D
i_size_read(file_inode(memfd)) (or end >=3D i_size_read(file_inode(memfd)),
matching the entry check) under folio_lock() would catch straddling folios
as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222854.2845=
225-1-skhawaja@google.com?part=3D1

