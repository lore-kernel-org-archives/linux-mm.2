Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2F96606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTke6d0k
Received: by kanga.kvack.org (Postfix)
	id 48C646B05BC; Thu, 17 Dec 2026 05:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 463636B05BD; Thu, 17 Dec 2026 05:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 304376B05BE; Thu, 17 Dec 2026 05:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0F4E36B05BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:59 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9DDDE4026F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:53 +0000 (UTC)
X-FDA: 85553079066.26.BEF3E85
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id F281040006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YTke6d0k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502792;
	b=k8pcqgOhL0hIlC6f76S4QQWZZx29lYtyFbUBW4Ln9BaLKfRhnUvXU8qKYLgjO1IpaTWAk1
	0ld6vWevEoA6qMpF+2xxA4tpzLsz3Ptyd4qxU4W60xYVsXE1ZhRs2keYZR2bfMAmAvrGXh
	I8pzFVBThsma3b7fq4jdvMQ05caR/wM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502792;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eqDxHnd8hlTJoShdMn0rDk4eQou1fM0ChHZnuuYujYQ=;
	b=Kor+5rTiMtKxotoRmJ6wbkFTiaLb5is2iN1pNTE92qzAau3sa77GDPQrcQ8e1F7D6dfKh0
	Ullq55yfVTkF26FwApouwmQUs6QK4TySsxbV53jASSQ6qRHmlGF7rXG/fGgIzL4xawMhJz
	24DDNN+belNsxSGthYpCvSXVb6yFckM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YTke6d0k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9FFB4543B;
	Thu, 17 Dec 2026 10:19:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B005C1F01565;
	Thu, 17 Dec 2026 10:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502790;
	bh=eqDxHnd8hlTJoShdMn0rDk4eQou1fM0ChHZnuuYujYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YTke6d0k6Sw7F68mH9DOepMo+NC9F7orEujiMjqN5Wt76t+/fweR0ZqFrPNquppGg
	 CM97THd20p36K+qfooDLcrepp5IzR8C59C3BhaD0t8m2sgHdmZpwsxqp8BNg96b8Yd
	 NibluZn8zYrW/CNrMkSehp7wIodti1Mx0VYLUqS+V0CsbacnZL/1BchkyOA3h0s3Df
	 MyHkTogxhiMNmayeNDz3iSG5GUpQzeC0uhSjm5BenKX/hS51uV0Pt+Z3ZnE8s2jDXA
	 Ie64Bl4xgs76g3FFY/qakqEVqy1Qrz0kUL4CRAFFk54TAQNtgF1siNChPAtiRLPlTh
	 dnuq6SKTC3B0g==
Message-ID: <sashiko-outbox-274981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/40] nitro_enclaves: Document the memory pool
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
In-Reply-To: <09a17f1e7bfdde1a19c3bab16b730cb22e6f29f8.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <09a17f1e7bfdde1a19c3bab16b730cb22e6f29f8.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:49 +0000
X-Stat-Signature: cgecgy9daets8apn3k6rumzjfdu1pucb
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F281040006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797502791-812569
X-HE-Meta: U2FsdGVkX18qFK0SPIE+xw55QHXOn/5o+inr/Tz1snFrOH/244Ty/yWjU1IrM6znD4zSedstVdj4rNyskJRG8z/dh6UlQlD6IpVqn9etxEQZ1RcKJciS4wC3EYbaIj8miQnbW0ScaFfzizRxWoXZH8r+964S/3BwadJ7spV10XR3GCptdUfHDkuXFUixwBSemhvqY/TOM/crOw9t6G+Pl6OZC3rYh9XXMvMvnHzP2JLUT+rls8EH3obE2eNl1tdbrHoobXdib3E6GBII4L5BJVbaxmOJ6D8GLOkT2rDnX0+0SbLtaGh05TRZO78FEYAocyZ0pacVszlmddYQ9W65hh7VLrKEnqS7gHEk18xYnHqyfV3PIfZTLR2H7VqNiuweDz/Y6RGYFsu2rMegyYQi3AJSktNa10WNlYjpuTWwdpyVV5S6egQT2UpwBGpQWZEemV0tLadQ5oWrA6ONSCxZLJR/1iGKPwJXR8bddWvOxD8hGgBqZ/mzE2L/JSAQAS8KKB+dZniRg2z7MsKx8z73o6MPtL3n9JXsib7gDWV4pbIiHECZ/zMYJ3obnkFIUNZCSvUJxeG1ThI+9KInLLO1S5YthLqOglTawCxOiGjTvmJqlSPnuxtyfPeD0+panmzj30vFZDFqh+xZ35an10LdzqOvVTiz04CHxTNoyqOpWlFcTnZBeMR9pndRkl/9qVtl3GE/199XLIMyZkX/d4zZ6Y65dv9Hs3nESvfS7cnrTF0OfeCgeq3w4RzH9s/0/tlBSp0NCvGo25uZCGu/VzBpSMT0aiR/T3F7IgSKSq57uWZTS82k5iZ7Lx+O3FZ+Zei+5Zwwj/iIA9qGY/Fddm/d3igOWmca+q9elKHkPuGwRbh98WNvW2unvyXQucQJTROiMgXFJyi3QKEdQ8POmUkTtR7lEXrrNhKZ71YbGuBgT5T8FfWh4B+u/cLmEc5XgEZ49fPDd3fCxTAlhEn8xPE
 mKld7eNr
 FJhWulYRzIv68MPBsik9/HAgVADbvcAhET+vli39EqLuJiybKwj2GVpBSYEAI9v1nrWr8KD8XaAicPUVApHiFnrzyJiTmAqEUcoVqYHzgu7fhJvn8Mkyvl3vAhvG2rIh3+xdSo9/Yd91mXfwLBrFExnNtNbMK3ucvqu81lDTHVR0/UzuZ4qBr7eQqOX3k/+Ah+NptFQQr8EA1ILWdIVVfIXeUYH75ky0R9n8sCUc2Tk+sXCCAu4T0Be/YNPfHMKEavQv85vOZ9MadhQJh48TjQDzm0Q+ipQZ5/f0n7fRxfFIupZURuluWV9s8AMV9/dIPJg0wTdUwdZhgIxS80naYs380oHHxr+WJ/ixJZuMJiOG/uatRWmLN24P0ukmus941yjhjQP0W86YTuaBgZ/fKD2pjSekRDq0BV2K7dRNNUjW2b06G+XvkA2/1dF+k/QboUhMo6lCG0HjZ0d4uT4CtB83M5jcyifxwJFmCG2d1iObDCanPSyqfN22m2a0ePs2JytuGDmEI0cNSwXJvPiZZA2PmlRbI7r9xjWcIj54gk1sZAMlUosdkAQJ46icgcpmyQjAEJNI7AMX9vQGlFITcY8d86UFsOEALLOnYtqA8nTkYNjvMPET6jv3nVKEY7yT88Fwlt2wyqNdzEDKUAcFv49jSK5zNeyzE1vnRk251nasobyhr1tYyYrIYUU5xgEtX2yzJokbrOUkvlrwh8CX4H0CnGDco43Kdu4Hb3eNXe4IGXHrWT9a4uOYH7W8hILU/ZPM/Xz/6yKc1q5ENx+VpqV7V+yt3w9HMv8p0STVhyFroi7Y8bQ6K56Ndk9DvNrKIOqdI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: nitro_enclaves: cma=3D requires CONFIG_DMA_CMA, not neither
  option
- [Low] docs: nitro_enclaves: NUMA check depends on CPU pool, not
  enclave cores
- [Low] docs: nitro_enclaves: arm64 hugepage list omits 2 MiB and 1 GiB
  sizes
--

commit 1accf01cd25de4ff08482aa5d27fb1a4b8793142
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Document the memory pool

This commit adds a "Memory pool" section to
Documentation/virt/ne_overview.rst describing CMA reservations, the
NE_ALLOC_MEMORY and NE_ADD_MEMORY_REGION ioctls, private vs. shared
allocations, and allocation lifetime.

> diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_o=
verview.rst
> index 223ee7fdec51b..4c4b7febaff0a 100644
> --- a/Documentation/virt/ne_overview.rst
> +++ b/Documentation/virt/ne_overview.rst

[ ... ]

> @@ -124,3 +125,79 @@ online when the device was probed. A node the pool h=
olds nothing on

[ ... ]

> +Enclave memory must be physically contiguous, in chunks of at least 2 Mi=
B,
> +and, for an enclave whose cores all sit on one node, on that node. It has
> +traditionally come from hugetlbfs [2], which provides the hugepage sizes=
 the
> +architecture has -- 2 MiB and 1 GiB on x86, and 32 MiB, 512 MiB or 16 Gi=
B on
> +arm64 depending on the page size -- and needs the hugepage count managed=
 out
> +of band.

[Severity: Low]
Does this arm64 list omit 2 MiB and 1 GiB hugepages?  Per
Documentation/arch/arm64/hugetlbpage.rst, arm64 supports 2 MiB hugepages
on 4K, 16K, and 64K base page sizes and 1 GiB on 4K and 16K, in addition
to 32 MiB, 512 MiB, 16 GiB, and 64 KiB.

[ ... ]

> +Reaching a reserved area takes CONFIG_DMA_CMA, which NITRO_ENCLAVES sele=
cts,
> +so the driver always has it. numa_cma=3D and cma_pernuma=3D need
> +CONFIG_DMA_NUMA_CMA on top of that, which a host with more than one onli=
ne
> +node enables to name the node a reservation lands on. cma=3D needs neith=
er, so
> +on a host with one online node the driver's own select is the whole
> +requirement.

[Severity: Low]
Does "cma=3D needs neither" contradict CONFIG_DMA_CMA being required for
cma=3D?  early_cma() in kernel/dma/contiguous.c is the sole parser for cma=
=3D,
and kernel/dma/Makefile builds contiguous.o only under CONFIG_DMA_CMA.

Saying cma=3D needs neither also conflicts with the rest of the sentence
pointing to the driver's select of CONFIG_DMA_CMA; cma=3D only omits
CONFIG_DMA_NUMA_CMA.

[ ... ]

> +It returns a file descriptor for the allocation. For an enclave whose co=
res
> +all sit on one node the ioctl refuses any other node, so name the same n=
ode
> +here and in NE_ADD_ANY_VCPU. An enclave built out of a pool that spans n=
odes
> +has no node of its own and takes memory from any of them.

[Severity: Low]
Does NE_ALLOC_MEMORY really check where the enclave's cores sit rather than
whether the CPU pool sits on one node?  ne_create_vm_ioctl() copies
ne_enclave->numa_node from ne_cpu_pool.numa_node once at creation, and
adding vCPUs never updates it.

Because ne_alloc_memory_ioctl() checks only ne_enclave->numa_node, an
enclave whose cores all sit on one node inside a multi-node CPU pool still
has NUMA_NO_NODE and can allocate memory from any node.  The opening
sentence of this section has the same wording.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D9

