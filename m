Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C5D5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcfrB++p
Received: by kanga.kvack.org (Postfix)
	id 9950B6B00EF; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91E886B05B1; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8343A6B05B2; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E79C46B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:40:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 23E1F40208
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:40:41 +0000 (UTC)
X-FDA: 85546932282.10.6392043
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 67E0E4000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:40:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TcfrB++p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797356439;
	b=aJBHxj38c4SrF7uTMkKHiw5AkhfOgof8RuldDwWAQEEF1w5d/0DsVGYa20wBtpYnt3VrAb
	SL/n0A0c4aPBw0xpCFnmszGzbkV8zmaExmgEZRRp3wfPm/RMEK2p3o/5HIVsINKXWw2TCS
	VlTey+mu1POmcBsoGKmihnX9BHnfgNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797356439;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Opjbi2qD1DGE9HhECWWmuOWRVkDjtRo5ZlG6/iX6iCs=;
	b=45XjsuHxGFMp2SA51aSy1ShnLsI3pSyebTd4ITIMEkhkOduanQdLQLqVcaTSCROmG/Q4xx
	G8Hh05GMOZVNe6XY8mnkMvXrJN/PwkIQzjLIwGRS7KjaeHgdOsRXGT98DG2IODj47GGNjP
	7zwEeCnZBHDAKvt9jZqjgF7MfFEKOvw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TcfrB++p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91F5A625E1;
	Tue, 15 Dec 2026 17:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A853B1F01564;
	Tue, 15 Dec 2026 17:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356438;
	bh=Opjbi2qD1DGE9HhECWWmuOWRVkDjtRo5ZlG6/iX6iCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcfrB++p64A1XHlIXD2vuyUscbhqvpPaAY4mt6P24KIzs1vpknM8qetURsTm8sMml
	 bkar/4uimsIfYnMm9TWJgsjRgpCo0mow0QC8Vrk+uRVhHq0fQjbUT6seTB0kt93/dt
	 kHn+23/VmuKO3XrLlzzgEVKa7O57ahWvBCQzOgl0UWzuj4yhguDNe/OfFRtJuqvep+
	 yDREdWXv54o62EXVdyh64XnEAzErJ2oXQRGJCZIU3GlC0UTf+ZXvEMz9tNM6rg0uqh
	 DRekzexspfCdI4yWZFEQFRa+l8oHblG9w2tsYh4Ik90YgqdfaQXbvhi6f69Uh15/cp
	 GVxyOZ7v4j7yg==
Message-ID: <sashiko-outbox-271178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>
Cc: "Frank van der Linden" <fvdl@google.com>, "Jiri Bohac" <jbohac@suse.cz>, kexec@lists.infradead.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261214174009.95841-2-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-2-ekffu200098@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:40:37 +0000
X-Stat-Signature: pnekqnr4uykfi5ctc9qwxw8znc77jppu
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 67E0E4000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797356439-819413
X-HE-Meta: U2FsdGVkX19fiQoU+sPekiAkdZN+HWiG+7teTNi2gdvfaI7yiIMoKlIR/VAVJI7vwV4gmxIhYYLM9IGjzejIHj/3IbRp/uhQfT2TO7/ncx9vKI0pE6IUlJfuzI2s4U0GDAhKLz9AHyhLz9q06nkjBIPaNguz/mH6fvXrhFgiDXY7tR2efn59gdTJYa4Ll856zzLVIsKZ7sNrUIKl1FS1W9FP02z7uw+Zv+5PPNYhd/VNqrTNluO8R/YNRXqiCUJaKyPS+KTLJWbgm6E8WpXM8milM1q9VPpQ1sADF7cz+vkxkuJH/TtGqGmZ7lObiq8y0bfIDDeSTDlmKINnrE2+50Lyk10EnH/pzXEXv+W30KY2A4GzVEq+d//Ib6JPNpAvkFdswXHmvhpen+wt640kexHDIsCEQAe5v2JvvgVshI2FNHFKEFbaiyRjJgO9GVB4j52PFKx3727jV4qEkv2kgVu2QvdvpQGXdc99qFyckdh0rpCWGM4VofAYfalFVybotHxaC9SJIycHqIlAD3vpgA3ZQar4c/3DpdFpByomSTIwF2JNsmEv9aGdh5kWtFo+/s7ant7JCVD4b5nMdmPWnMgfutiHIDR9UDeDo9kLVMLRs+h4mN3PdkmLw0dXonRB/XhtOeEeHRU8e3ivrAxEww1os0CGHMmcpJQs05iaLV5gExswppssngbhxX7RQVp0DvDylJoLSY6R+YunFajcVCpN6C/aV1eVpCOv1KT71QIdkOOPQpgJ7pxaY+kk/FbEnkWXL7ZQWfAxuU4v8TI+nOdEbkzLLLDFMuFrBOSiGrAbNa5U5MVPRvPCpQyKWaRlF3qX61xtUyft+Lt1HlhcH/B7wBF2Ap6BOoKj/4tZ2+mYO6q2lcBxw5H/gg1hdeE7KVFYpaLfpwD3hu4nAacVq5frukq2jeoK/rXiQrAJf2SXO9ThhmEymRli4N9qjp1CgnqNgU9FDtCLQ9OQ9wV
 z3a8qPC5
 ofND52jx/5NUCY5OjXJ9PlrsSUk+Hl3SFth9/Ll1FgnGwLDXFIqRt8UgFyFhRqNa18AGuGBNoZ+qEuL2xqPWXpjnQ6ofAwPQ9FlN6f0mieek+AmhCqCXctiyg40sOe8nE//ikc6tqe2SVJvVT+uygOGKaGNy3TO0ISf/TmhMtfw71SVfOOldkluWXv2j4Uz8W9qWQv28zqWHVx8ab3gPNgpQY+0I8cP9gJl4yWoLWGTHye1OlZDx1N6bS40rFTD/mVvDFeOVBaGfXea5RF10tbk+VIhnVHqJNETCizp6xMdb35TIwqKIgMJFhcd3j0m6Lkm6edjsc4W4Rl4obbtWvh+zXETkPuQsarMPHjMI0/1MTv9d4jnPaJzoEpSuFSWkeZsnG37Bpt+Lbgmjivs1NGFD4AXjarkAVjKeGLsbZbNAZ4XL0D57MIwZmXqx2wOskqhfGi6HVEE+F9i4Y8a1TN0rYfuMk0nb3gxcQZjwG9w4RNKYqzHhN6vZStG+42TOleS7ndGuIvjNyu1LWcVvfCpqEcEfy1NAARliMfaaJdlDWiMk47ivYPj6PkyQWaeeMUc0VHLPGkNFHzZaWYGQAgsPfKE7+gVv1y9TFGm4ojeYImqKvEHAfbqQQEOka6ARs1Nyc9EKwG7V7zlMi/vTKTIVB0b8Pj6aS4E6rdA4feW4IZ/vVWxKIH4cj57bGSyylNbZShJpTkZIxXJizxaR6TZ8EVwKQLx2fUZ17VD3dS69G1ErUQhULohzsOzRkIgoTj9QRo/tNYs8RSFs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/cma: cma_get_size() overflows 32-bit unsigned long on 64-bit
  phys_addr_t
--

commit e2d58bf3fe02795df7563818217a6b9e92aa4b18
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

mm/cma: fix wrong reserved CMA size in log message

This commit changes cma_declare_contiguous_nid() to log the actual reserved
CMA area size via cma_get_size(*res_cma) instead of the requested size.

> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc023404..a380df91417b1 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t bas=
e,
>  		pr_err("Failed to reserve %ld MiB\n",
>  				(unsigned long)size / SZ_1M);
>  	else
> -		pr_info("Reserved %ld MiB at %pa\n",
> -				(unsigned long)size / SZ_1M, &base);
> +		pr_info("Reserved %lu MiB at %pa\n",
> +			cma_get_size(*res_cma) / SZ_1M, &base);

[Severity: Low]
Can cma_get_size(*res_cma) overflow 32-bit unsigned long on systems with
CONFIG_PHYS_ADDR_T_64BIT?

cma_get_size() computes cma->count << PAGE_SHIFT in unsigned long, while
__cma_declare_contiguous_nid() aligns size in 64-bit phys_addr_t and
cma_new_area() stores the page count in cma->count without truncation.

An unaligned request just below 4 GiB (such as 4095 MiB with 4 MiB
alignment) rounds up to 4 GiB, so cma_get_size(*res_cma) wraps to 0 and
prints "Reserved 0 MiB" instead of 4096 MiB, regressing requests that
previously logged 4095 MiB.

Computing the size in MiB without shifting into a 32-bit byte count, such as
(unsigned long)(PFN_PHYS((*res_cma)->count) / SZ_1M), avoids the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214174009.9584=
1-1-ekffu200098@gmail.com?part=3D1

