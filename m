Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5987606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6C9Mvbt
Received: by kanga.kvack.org (Postfix)
	id 6630E6B05BF; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6382F6B05C0; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48C4D6B05C1; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B6E5B6B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 68B32A027B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:00 +0000 (UTC)
X-FDA: 85553079360.14.91CC9E2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 95858A0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X6C9Mvbt;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502797;
	b=LndD7yGAgziStBJKfNaIXLaNQer3hwZRgqHPOgrq47n/Fleyr0xqGXfF/W6K6BXIKbvRLV
	B38f4tu+D+lnPxok/U7yrlJoYLgXrSkeFH82fR1jz+hMGcdyn1nTGowp3ZAzClb6a6Bw/G
	N7u8tleFKNQ8/qCcw30nB0QdBPXSrrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502797;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dgjdMncvf5ENwUe7RWK3Jwga/qh5KK5ER2RPD7ickh0=;
	b=c0DHqP8yF9rMeSMiG2cuX6K3mH+3SkkrqjksyjOxb5VPDm3QyHqC8Iw7LxWOz8v6TTqF2K
	/5jeNMM3+Zm0PpzcDUaLoC1v6TwIcUnsc9rpJfNsbbZML4iIQBiD3lQUgj1K1dbKYRCdZz
	mQdoYRAaNtjKECSFdQDOCzaFQM62FNY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X6C9Mvbt;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6DC5416F8;
	Thu, 17 Dec 2026 10:19:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBB61F01564;
	Thu, 17 Dec 2026 10:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502796;
	bh=dgjdMncvf5ENwUe7RWK3Jwga/qh5KK5ER2RPD7ickh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X6C9MvbtsUTZCNhMHWEeY5tcAXuaJr7nHAxd8mjhBU9IJYq0AOAhfc/kGdbXJgOaR
	 Djq01fFRJWpS4/XpQfDx2hsHR5AsWeGaP71Ltt6er/F4XZZhphVFNEAw6aLEiB8Qz4
	 AW/IYTzcs/YXMNecaV9keYV8zIHANl6wbtc7e9kW0AZ+vcM29YJC3WkJj1Long2F4+
	 S6Sanbe6Vd5usppXeC54WlInOiSG4tlABQC6lfNeTOXoKmMjDe592x+7p8DPt+mmNd
	 YOrZCoPr8n4vpQePZftw/+bh0RAS+8y6p5xBCFsPUCWTTCnghKzTgJzX69LaCUlX8S
	 /B7NoquqOJWyw==
Message-ID: <sashiko-outbox-274992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/40] nitro_enclaves: Add a helper to grow the slot
 pool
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
In-Reply-To: <a5cd53e023a239ac1715c177a526dc639f096229.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <a5cd53e023a239ac1715c177a526dc639f096229.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:55 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 95858A0005
X-Rspamd-Server: rspam03
X-Stat-Signature: 5mpb1rx5mjxnbfrhbun1u8pdmisbr969
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502797-997124
X-HE-Meta: U2FsdGVkX19c6wSX+gv1Zv6Uui9p7P60QNagepcR/QAU0Pnwci8nsbRgi57sQD7uMDiSDYFUdH8LKokTmzzERrtgrETsI2l00NgoEb/pztNxQSlGNWfZf2ZwMDr+onImh1oVk2IlQE8K1zTCL4toFvNQmUvMxm/kulxdUsBKRuBUiaE182/bdC1AG01qJsLYVCoZDjZcEeaKonTWu+x0YUjJm3GTINEElFLLMcm7SpHLwCNB83npTdbBQ7NVfBdZQSHrQuqcXznBiejWTy12jbg6khoXLK/vpQ7i0z0zv89ZbGaXzgaYEtfu2SK19vcynp5tuOFmEhfpMgFtUckELfeH6Db+l6Cs0RoY6K+eI+fRPgObpl9Tmjp7l68jZAQzU19/q5YgRW0ATv+Kqsg19WmFkf7Hp6OuKA7S1D3Iqujjnd6iJUupjei2gLsJ5W3h1Ln+him89Hbjd2+96GqCdQB1gkB3rfnu7r2xZbu8qnrp/yY6LCZ73amEKXTWkEPtF0ql+RAkz2narXNnV1hYaPhFS6tfQJXlRIqbyuKf+Ems62IrYk15Ze9JPEdCRJS2aRiSH9GM8WLNYqIfPYicHoKK+y2Y+UsNHjYYXWlX9F4rpVB/yKeLp3ZFJ/qJp1A+KOVQXn24FpytQwAm7c+fUxkOZrz40j+GWhuTfwg1NjGyBQojClQBimXeYfLORGWpcP7Yk5vJO/MmGpq7g+800h8xd9SgQg7Vrd7l6D20YA3S2xk9upXrO6daCDGoYxwcIFKMQWfh2oR6usj0cctGcykbt0qXsup6XLGUrODg3CV1pvdpbh8h9Bq/r3JQ87PQmPqAmJPESxbRWWuGW90k1Xl4z40Lc1TeJ+N0wcvFvnohnHfb/0Bfxix4Y+BoduLFkG6fJPZByszuzwqD6yPVwFGwVHFiUZ/OUO5BcJZa1FWlwseA3PVegCVqa9WHqxMTKwgnIA4HTIahgpYvUXv
 kpInvI0q
 UYlNWSqTIUJXJLJJSSCZahuxtQsHoN/CGdMJ8Ad6g1GAsjPjQ5jkgI7WqsVFM5hTpkGwWU/5N8uE8DXHYZcPInNzaLHrkU7Ij8MjEbZI3vE0CWX9HaxrAh/Bix1ECy3ULIUumaUPRcyDJePbQ1J2bZkqs7BHlxmCq0lVSSUY/9rBCvAvHh4VYpiYo8m9x8IxzylxmrvY9w374Z7mk/XhC+HQSDs30KGyxN3EGEO+ZJCPeDs87iJmzONb2SFz+hlfVAQg4Oz3THOh5offX3iWVcA1rJQZ2NyAWFcC+KbMQ+S2vT1D+BrskxV7uNaTSkpxPANVXads2No2z5iNszL+N/WUffgJXYcSeOS/EsVQArnMM8eBX4MQrtzinJ/flluLFhvXSij+Y9ygvuW1Eo8SWnYBRDFdWTKuc+a28ilA7hAgynNwflv02h3yKZZuNSHH6QDDwdUKFC0N/ovwaq69ehml9F5gejr+kyiA4iEpYAyg2tY6vp+Itcl6D5Amx0EiZOdIFukjBf1jPIqc3W7SwxJYESFNzopc7Ens1etkW+Ng54G++v2QA/FG9xKYGdd3k2oLQqsLSsBz/m95ypz5CePZ9fpmUeomRofwdEVvXZiDfxAj6ZUICkw/Sw+JXVPZWHy7QfD57XWdo5pSG2Fny0uzTmwImVgqP4ZQdg7lQhWa0+YHMsIWWvb/kFE+KMrhwhXFBfOxqNN3UIT5BDZeegQGl1mPpomqQDOV51hFCMdM7aUSyoWe7wMTPXiljbXBp4MFnjCzxISRCkDjLZdqbu/Fm19SJLfuznp4oC6ueWw1Pt13VXmDM1lxkI7D0aXjzOcVW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: ne_slot_pool_grow() stalls enclaves via
  enclaves_list_mutex
- [Medium] nitro_enclaves: ne_slot_pool_mem_donate() pins 256 MiB on
  consumed_size =3D=3D 0
- [Medium] nitro_enclaves: weak stagnation check in ne_slot_pool_grow()
--

commit abb7c4023a1256835b4b59be23633ab2f7dc6ee0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add a helper to grow the slot pool

This commit adds ne_slot_pool_grow() along with multi-run tracking and
memory donation helpers so the slot pool can be expanded at runtime across
NUMA nodes until both metadata and memory slot limits reach the requested
target.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 6f3f5390713a2..3c16c0b7811f7 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -864,21 +931,362 @@ static int ne_slot_pool_donate(struct pci_dev *pde=
v)

[ ... ]

> +	taken_paddr =3D cmd_reply.mem_donate.consumed_paddr;
> +	taken_size =3D cmd_reply.mem_donate.consumed_size;
> +
> +	/*
> +	 * The run the device names has to be one run's worth, inside the span
> +	 * it was offered, and to begin on a page boundary of the span, since
> +	 * the pages given back are counted from where it begins. The device
> +	 * places the run on a boundary of its own address space, which the
> +	 * span's physical address says nothing about, so where in the span it
> +	 * begins is only bounded, not fixed.
> +	 */
> +	if (taken_size =3D=3D NE_SLOT_POOL_MEM_SIZE &&
> +	    taken_paddr >=3D span_paddr &&
> +	    taken_paddr - span_paddr <=3D
> +		    NE_SLOT_POOL_MEM_SPAN - NE_SLOT_POOL_MEM_SIZE &&
> +	    IS_ALIGNED(taken_paddr - span_paddr, PAGE_SIZE)) {
> +		head_pages =3D (taken_paddr - span_paddr) >> PAGE_SHIFT;
> +		tail_pages =3D span_pages - head_pages - run_pages;
> +
> +		run->page =3D page + head_pages;
> +		run->nr_pages =3D run_pages;
> +
> +		if (head_pages)
> +			ne_contig_free_run(cma, page, head_pages);
> +
> +		if (tail_pages)
> +			ne_contig_free_run(cma, run->page + run_pages,
> +					   tail_pages);
> +	} else {
> +		dev_warn(&pdev->dev,
> +			 "Slot pool memory span kept, the device took paddr=3D0x%llx size=3D0=
x%llx\n",
> +			 taken_paddr, taken_size);
> +	}
> +
> +	list_add(&run->node, &ne_pci_dev->slot_pool_mem_runs);
> +	ne_pci_dev->slot_pool_mem_nr++;
> +
> +	return 0;

[Severity: Medium]
Should ne_slot_pool_mem_donate() free the 256 MiB CMA span and return an
error when taken_size is zero?

struct ne_pci_dev_cmd_reply in ne_pci_dev.h documents
mem_donate.consumed_size as zero when the device took no pages from the
offered span.  Because there is no branch for taken_size =3D=3D 0, that rep=
ly
falls into the else block, pins the entire 256 MiB span on
slot_pool_mem_runs until driver unbind, increments slot_pool_mem_nr, and
returns 0.

When ne_slot_pool_grow() hits a level round where mem_limit =3D=3D meta_lim=
it
and meta_limit advances, returning 0 here causes a second iteration that
pins another 256 MiB CMA span before returning -ENOSPC.  Handling
taken_size =3D=3D 0 by calling ne_contig_free_run() and kfree(run) and
returning -ENOSPC would release the unused span immediately.

[ ... ]

> + * Context: Process context. This function is called with the enclaves l=
ist
> + *	    mutex held.
> + * Return:
> + * * 0 once the pool holds @target slots or more.
> + * * -EOPNOTSUPP on a device that takes no donation.
> + * * -EINVAL where @target is above the number of slots the device allow=
s.
> + * * -ENOSPC where a round raised neither count and the pool is below @t=
arget.
> + * * -EINTR if a fatal signal arrived while a run was being zeroed.
> + * * Negative return value on failure.
> + */
> +int ne_slot_pool_grow(struct pci_dev *pdev, u16 target)

[Severity: Medium]
Does ne_slot_pool_grow() need to run under enclaves_list_mutex?

Each growth round in ne_slot_pool_grow() can allocate and zero a 256 MiB
CMA span and wait on synchronous PCI commands, yet none of the slot pool
functions touch enclaves_list.  Holding enclaves_list_mutex across the
whole loop stalls unrelated enclave operations such as out-of-band crash
notifications in ne_event_work_handler() and enclave teardown in
ne_enclave_release().

Blocking ne_enclave_release() also prevents exiting enclaves from freeing
their CMA memory via ne_enclave_free() while ne_slot_pool_grow() is trying
to allocate 256 MiB spans, risking premature -ENOMEM under memory pressure.
Serializing slot pool state and growth with a dedicated mutex would avoid
stalling active enclaves.

[ ... ]

> +	while (effective < target) {
> +		u16 meta_before =3D cmd_reply.limits.meta_limit;
> +		u16 mem_before =3D cmd_reply.limits.mem_limit;
> +
> +		if (cmd_reply.limits.mem_limit <=3D cmd_reply.limits.meta_limit) {
> +			rc =3D ne_slot_pool_mem_donate(pdev);
> +			if (rc < 0)
> +				return rc;
> +		}
> +
> +		if (cmd_reply.limits.meta_limit <=3D cmd_reply.limits.mem_limit) {
> +			rc =3D ne_slot_pool_donate(pdev);
> +			if (rc < 0)
> +				return rc;
> +		}
> +
> +		rc =3D ne_slot_pool_limits(pdev, &cmd_reply);
> +		if (rc < 0)
> +			return rc;
> +
> +		if (cmd_reply.limits.meta_limit <=3D meta_before &&
> +		    cmd_reply.limits.mem_limit <=3D mem_before)
> +			return -ENOSPC;
> +
> +		effective =3D ne_slot_pool_effective_limit(&cmd_reply);
> +	}

[Severity: Medium]
Should the stagnation check verify that effective actually increased rather
than testing meta_limit and mem_limit individually?

When meta_limit =3D=3D mem_limit < target, both halves are donated in the s=
ame
round.  If one half stalls while returning 0 (for example, mem_limit stays
unchanged while meta_limit advances), the && check is false even though
effective did not change, so the loop runs another round and pins another
128-256 MiB CMA allocation on the stalled half before returning -ENOSPC.

In addition, if a buggy device returns oscillating SLOT_POOL_GET_LIMITS
replies (such as alternating (meta=3D1, mem=3D0) and (meta=3D0, mem=3D1)), =
one
counter is above its prior value on every round and the loop never
terminates until CMA is exhausted.  Computing
new_effective =3D ne_slot_pool_effective_limit(&cmd_reply) and returning
-ENOSPC when new_effective <=3D effective handles both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D20

