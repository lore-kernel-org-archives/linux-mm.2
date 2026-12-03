Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A4BE606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW4LzWR/
Received: by kanga.kvack.org (Postfix)
	id 260E16B05B4; Thu,  3 Dec 2026 08:00:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2116D6B05B5; Thu,  3 Dec 2026 08:00:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D9886B05B8; Thu,  3 Dec 2026 08:00:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D03786B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:00:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BDC53A8233
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:00:04 +0000 (UTC)
X-FDA: 85502679528.06.8B0F657
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 05DE1C000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:00:02 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WW4LzWR/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796302803;
	b=PA1eDuKb/zBF5Jx1ARmxgi19tj+WUAw0QehGA1xZUnLWY+fBubNgAZgUBz9VRM9sjP6SKG
	94YUN9KaceNgYILN6cIojJPIWvWtj2V4a9tRjdVpLFYo4jggdeDLIEtWX1Q65bLUJ9YEsY
	DWkf37wFAKCIUSBCkSKfwwwNvw9cTyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796302803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y76DtkQU87RW5Jm0rtuSdsXudhZc62fvADer6XJZK3A=;
	b=GXtAaCH9+L3Z1PMHYgsoQRTjgVrsTnehFj2gJEmVLf07t1pm0SBoLQPgA9Psmx6ENg6WY1
	Bs7unIFFnlR2M5v7JmVThAFr/ThtN+XnAqBtmKKgEu/mPSDPYcLUMFwFdRAadHhDV4CHDQ
	ZyvSgp73CGGB2DkOJK8/eBQElys5llA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WW4LzWR/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 026DF4052E;
	Thu,  3 Dec 2026 13:00:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2794A1F000C1;
	Thu,  3 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302801;
	bh=y76DtkQU87RW5Jm0rtuSdsXudhZc62fvADer6XJZK3A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WW4LzWR/MAsUbvZAaJD9RFqSZ9D72Y/buRMdAq1DsxvTKF1ZAtk7E+7i76AfSGViu
	 2k21Q/moHa5aqTblw2oj5zrAjaHr9d9OVSMd98Er9BxT9yJIaEBu6TLGKbz4SAn3Bx
	 ZqT1YUNLTyPUQvQBksMyPCeW/i8FKlAGzhjbQS66Jsg6piJ+JoaHJAXzCgK+Y6Jkhx
	 NSpPSp1JR0v5P3Eq4s24y9tWt2DiB5U/ejxEuqoslLcNB4WYCS/1VbAKqJHMiVjeTF
	 w9juN9wtKwiwceGbON2KkquZ7H2iuwIK4BdS6epJ+EBe4gaWFsBdIceEc/vfxF6Cju
	 vh1K7jDzF/9fQ==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Samiullah Khawaja <skhawaja@google.com>,  Pratyush Yadav
 <pratyush@kernel.org>,  Tarun Sahu <tarunsahu@google.com>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,  Alexander
 Graf <graf@amazon.com>,  "Andersen, Tycho" <Tycho.Andersen@amd.com>,
  Anthony Yznaga <anthony.yznaga@oracle.com>,  Baolu Lu
 <baolu.lu@linux.intel.com>,  David Hildenbrand <david@kernel.org>,  David
 Matlack <dmatlack@google.com>,  "Heyne, Maximillian" <mheyne@amazon.de>,
  James Gowans <jgowans@amazon.com>,  Jason Gunthorpe <jgg@nvidia.com>,
  Pankaj Gupta <pankaj.gupta.linux@gmail.com>,  Praveen Kumar
 <kpraveen.lkml@gmail.com>,  Sagi Shahar <sagis@google.com>,  Vipin Sharma
 <vipinsh@google.com>,  Vishal Annapurve <vannapurve@google.com>,
  "Woodhouse, David" <dwmw@amazon.co.uk>,  Luca Boccassi
 <luca.boccassi@gmail.com>,  Jork Loeser <jloeser@linux.microsoft.com>,
  Chenghao Duan <duanchenghao@kylinos.cn>,  Zhu Yanjun
 <yanjun.zhu@linux.dev>,  Sourabh Jain <sourabhjain@linux.ibm.com>,
  linux-mm@kvack.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <axB_E-nx98Y57s8q@chrisdown.name> (Chris Down's message of "Wed,
	02 Dec 2026 12:26:59 -0800")
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name>
Date: Thu, 03 Dec 2026 12:59:53 +0000
Message-ID: <2vxzmrqmtt86.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Stat-Signature: 5z9hhpamkm8mrn9jmdd7zxzrn8m3nb13
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 05DE1C000F
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796302802-508408
X-HE-Meta: U2FsdGVkX1/WzP2peIEGD6dOSDQsR45wLz9kvaIIrZuhprIV6rtO2NQ1xlYBhGBImrv9GGyU4YS96OX6sRNJHTvTmTYCkjuUTxuHS/PGfxVp08sYqufZ3zNyFZVqgqFatfMv1QZ5s4nWdhPUZ/gRejBGPI+Z69MpLciYhDCo8ejXOxtXQDsqv5tNw5GVMkI/gpyh2bVKFIY9PjVR8V35XEjLi4+zeVvsxFx0LfsDbijU087UtZ16/FhSd7htFri+Rl7mknJkizRofFWx4nUXqtSd+ivpVmcfOo0zW5KUpJywwT8Re4B6utnATsTiOElv9siXUM3Byz8n2EfbwnzhpzwANdxhW4u4OU8Qd/tr8Do2kD/XDdWjCVgSjTzq8LWUfug/6Zyj1gt8WXLA6N8d1ONpq6hhLKzqupwNEpaP2rb9Ywwglqprc36PhORTt6D3zedKoC3VGBvGsceaRC61wtvvBxX1HbQPuyWOL38uui+PMIBguTemvPTfWWHCW+QcIkMeW5EwnbxxAqAGndOWgOH5HbMxf1BofRuuyLovsCDuzlUU7mZOnOEhAirG8pfvkctUFDX+QsZCMRXdIpu4MJsSUihF8FEFs8nlgkDlfywHQTVzi5yiC69UU2ViEr08JjnUbH8/UGfBhGLp8j6AI58aIZ+/Fv6+V90vaM8mdkVkKNk5omzmtPg/4PaJBMmbJuxyiMbpU2np32TbkFHLy0Xrf0Kk6l64v7HzQ8dKRrpnD9IvfBn6knXiQq/U2UCSvuUR3ACE2Uwciire1J+mPKsI4hZG2X+SS4SWAYh3Xv7mPvm3ZA3fPdKUUODxe4F1+CYsN5byn5TJghHtkIrRKR1R2hLqSKII5l6P/DWlnV7gBppT0G+1ApqJzdwaaF3B8dX+R5nxcfxNSq9pLZIYpTqEvMFAj1OoHkmLPxLzq4by054FIPP0H25AGiZbpWaTUXJ/yJrysTbzYtBj0TC
 7qvetfqD
 kj9GYYTMniQQxcQ5/j9DC63JAR1wnrzy/JpFsJug/WuFVXPJUbZtwZNd2AoAHdy6UB7xwy1B8WZwRsJ0jQH14yFGC2P9FeZ3U4N6YGS5loOrdgFlmSOfRj955V4IYyTyCq6W8PIRAAIu48pAIclzlYrBe+21u1w/8T9lv6cHLy7YgCGZhvMiSzFX5l5U79T80O3hLWsMQiOCa0KqknCU92bUzu8t/2iwLdai1zJ+eHrjYzLhQSk4yksjP5iZ+cVZ+r0bMzcLiCd0R2DlB70KmGCP98FwFr6gXEqEt3D25/tXxRDHIQEuUSDKpUtDCacZ68KLbTj7mMEdt/RTR6aBa78wR/LVQAr3gTnOO++OI8HL1p8mkAy2d+Zm6Pw9ZT/VA4xvhzJWtxXhZG3H4VxZz6J7rb92UxqT+tdg5i5VpI56KuCGNJLzEA92LxcO97ENvqIBo/XUm/jrZZ9HXhlj8QD87/S6RmQY/OcNotxlPZmMfSN/JwrRmRHJ/KGpCKLoF6Da1CF8fSEVZYmRtkUARwJ1KmItQidk0C7Bsfg1Bqy/aD70wnq+r+jfk0IHX5XW4oh+YJLRPasl69UnBu+zESRoBuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 02 2026, Chris Down wrote:

> Hi Samiullah, Pratyush, Tarun,
>
> At Meta, the size of the bootmem reservation is currently the main thing
> stopping us from enabling KHO more widely, so I'd like to spend some time

Why? What exactly breaks due to bootmem size? Did you try with Mike's
sizing fixes?

> on reducing it. Before I start, I want to make sure that I don't duplicate
> or get in the way of what's already planned or in motion.
>
> Here is my understanding of the situation as it is right now. Please let me
> know if I have anything muddled!
>
> - On 21 Sep [0] there was discussion about dropping the pre-reserved
>   areas and relying on dynamically extended bootmem instead, perhaps with
>   a small bootstrap region. Samiullah wrote up the initial ideas.
> - On 19 Oct [1] there was discussion about the report about CMA pinning,
>   and Tarun's work with David on migrating movable pages into CMA.
> - Mike's sizing fixes are now in the liveupdate tree, and the notes in
>   this thread say that the bootmem layout is still expected to change.
>
> I have a few questions:
>
> 1. Samiullah, is the design doc public, or could you share it? I couldn't
>    find a link to it on the list. I also saw there's a mention of a Google
>    Doc attached to the calendar invite, but I didn't find a link to that,
>    only to the Meet link itself.

I don't know if the design doc is public, but I can share a brain dump
of the ideas we discussed.

The main idea is to use kho_discover_noprsrv() as the primary source of
early boot memory. So we probably keep a very small bootmem size to
bootstrap, and then try to discover unpreserved blocks of memory at
boot.

The algorithm currently works with 1G blocks of memory since the main
user is hugetlb 1G pages. But the 1G is a pure hueristic and we can tune
it to something that works better, or perhaps even search at a smaller
block size if larger blocks don't provide enough memory.

I think it is a promising idea, but the main concern I have with this
approach is reliability. The number of blocks the discovery algorithm
can find depends on the placement of preservations. If the preservations
are fragmented enough, you might not end up with enough memory to boot
at all. You are unlikely to run into these situations in testing. In
production, I am worried that a few machines in a large fleet will fail
live update, and it will be quite annoying operationally.

You could further optimize things by computing these unpreserved blocks
from the previous kernel. This also lets you make sure there is enough
memory for the next kernel to actually boot. It is slightly better than
failing the live update _after_ kexec.

If we can solve the reliability problem, I think it is the way to go.

I explored another option that is much simpler but has some big
tradeoffs. We could simply turn off bootmem-only mode right after
memblock is allowed to resize. The cost you pay is that now all
preservations are in memblock so all reservations need to do more work.
You also run into the risk of memblock array not being able to fit in
available bootmem.

If you only do large preservations primarily, like 1G, this idea isn't
too bad. With a large number of 4k allocations though, the performance
really starts to drop.

For the VM use case we have today, I think that is fine because most of
the memory is in 1G pages anyway. But other use cases that need 4k pages
might suffer.

>
> 2. Is anyone working on an implementation at the moment? If not, I'm
>    happy to take this on.

Not that I'm aware of.

>
> 3. Is the main open problem still how to guarantee that the next kernel
>    can boot when the preserved memory is badly fragmented, or has the
>    thinking moved on since LPC?

Yes, that is the main problem in my mind.

>
> 4. Would smaller reductions to the current scheme be welcome in the
>    meantime? I haven't measured anything yet, so please tell me if I'm
>    missing something. :-)

Yes, if the changes are simple enough.

Here's one thing to try. Currently there is a single global bootmem
allocation. This means on NUMA systems, one unlucky node gets the
allocation. This node has more CMA memory than others, and is more
likely to run into memory pressure. We could spread the global bootmem
evenly across nodes to reduce this a bit.

I haven't ever looked at the actual numbers, so I suppose the first
thing would be to measure if it is even worth doing.

>
> Either way, I can measure on top of Mike's fixes and test with our
> workloads, and I'm glad to pick up whichever pieces are useful.

I think you should try Mike's fixes. They reduce bootmem size a lot. You
can also tune down bootmem_scale, but that's a heuristic because you
have to guess how much memory future kernels would need.

>
> I'd also like to propose that as a topic for the next call if that sounds
> good? Is that scheduled yet, by the way?
>
> Thanks,
>
> Chris
>
> [0]: https://lore.kernel.org/r/20260925143000.2729890-1-pasha.tatashin@soleen.com
> [1]: https://lore.kernel.org/r/20261025143601.2564170-1-pasha.tatashin@soleen.com

-- 
Regards,
Pratyush Yadav

