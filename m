Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4422606A338
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IDCxiL2x
Received: by kanga.kvack.org (Postfix)
	id DAE0E6B05B2; Mon, 21 Dec 2026 02:28:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5F376B05B3; Mon, 21 Dec 2026 02:28:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9C296B05B4; Mon, 21 Dec 2026 02:28:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9AEEE6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:28:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C99804141E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:28:43 +0000 (UTC)
X-FDA: 85567162926.22.E880CBB
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 05431A0010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:28:41 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IDCxiL2x;
	spf=pass (imf25.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797838122;
	b=CRMX0Fju6swVWThBRYAYxGjt7dQ9ENmCr+s0lIlLFNF/l3oWfCcdw3oCQmJhXx73WiNGfZ
	+AhBCg9SMBhZm6KIhIz235AxGI3dhhRNdSPxLQus064hD7Dd+uCMqAW/ftppfOgL6i+2lN
	zTBZgGW+Ae9+9jOas5gSayWe30ZUZP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797838122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bNs/BGNn7f9oYZ/osZdeEYR3n2SbCMq/0YsZDibUW+w=;
	b=VoN/HozOmab5TtmByehiauXUo/IDodJ6tmSxWyyTppaHoSmrFvmZHa6U9fkNLeL+g/YJK2
	LMe+Vc0mxjbWKjgGHlviSB1VIGhmJs+fcm9q6zR4/UyUbIpqCPcxCPV1kKfDrM/NNwJo1i
	gXA6e1pIhC77NFjDTAundax7JCXv2fo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IDCxiL2x;
	spf=pass (imf25.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 41B041576;
	Sun, 20 Dec 2026 23:28:38 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3147C3F86F;
	Sun, 20 Dec 2026 23:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797838120; bh=LZxBk5xScssF5m9saANaYWXfHj7yVDoQn03fW0xFeP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IDCxiL2xDkBCNPqnWpY3IQMuGlzcupXJtmdu6b9+1vHdGXF8Nnn3Z3GPONB47abWT
	 FX2ti7raTbVoHDr+z3jvUZqAYLUnZrxcvO6oLv6f/pmoab5nfWR5keZHWp69Y8MQ+V
	 077kYeEkwZQ9U8hQLQNSLZyWYC+X0WrnEhFYRG6s=
Date: Mon, 21 Dec 2026 12:58:37 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
Message-ID: <hqh7qesgwv2namqg2lr4gcgvnotzjgy4gjuwqqhrl7stzk4dw2@sjksgie5avpl>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-Stat-Signature: 4tc8fy5tna4on18f8p9iytaywdp4n7it
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 05431A0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797838121-869943
X-HE-Meta: U2FsdGVkX18LWMggR6Y4AYO6a3pHSYjv5LLmfcIadEij2y11ZuubitCPRY9bGfMRcUroM2LboQFZlS+m0bhTXRfD+jy5REoXX67fhrd4TDiK3BmvGnpUSF4I9blYza2hK5i+qWhdLlVuZ4a6HI5cuLi+vyLzMCnZr1XE2QMpolso/JHc3oO5k64QAJZfnbffhc+NoDAz5Cb7rAv92S1DhCFdcF1p2kF4YJ7UTnLgRF6IVDeHLcS5Fs4ArK89gYflwoHI1pXr/JfftSzccfNHcTokFqRSy0tDNmeI4GVaPAShssAZgbZgXDRvMBuZqtlOERxypoqmYNtUz1HZDMMSYskrfj5ROZu9EbcIs4DqCtefGN4xSzMyOiCj8/CmYf7dcgMy3nkou2EmlkvXlbigGTTdx0yR6u58OE1aOFoFQ7IWN10NiDYm4mV+LE+U3b35pjnN2qhoqD5Ysb0jiVJovw4xaqG0qI76OOHCDtYsl5M9tBjVYR+t4h94YbNyAqliJ47wF0uGNjtQKtljXQGsd8sw5eNCRiEMk07X++xFmJNo0tf1aQULNjU+X4SpJNFlkpk8BkcO+BM+FyZhcSlfKfxKz+iD5U90ITR+2VRXKgpr89F8jdM07NJwgPGEnAkv4qVd8EaTmgBzwysutRGY224/fvYHwpMnfKjNv81cgMKIPKjiS06vnWDMl/REghYgtXsFNamRVMfgeypKY0eOMQ0hRBKWyZpZJAaRLldtdylj8jzL/xCz1sFCjOqxGG0ybaG0yf2w1j3Fv6aMQKOBWkrw4/G467VVEllexZSdZ3u6lgMcCofMqFcFPA8Y/HEIhRaXIjstT7OjJ+gDlvidMsBfr2pZqpkBL4cJz0Ug17kUkVQohZBznb7PQN4BOkQBd0VCl0ved2sZpJWD/lAdIRsC1NlU7n17AUDSG3cjTJK+KigxbKWK19Rv2/8ENFO1Xk9E3f2aL9JEZcxRaDf
 k17H89fI
 jpKy2dhV9CrNuktJ2ixP/2nK3t9Z7KurXZtH808MQtwbg2rw92Zs34ezqib9bzCb37I0CK9hcXbUvtN8B0U6tWd2kZICHSI+C1Ws7vDV7qLZe3iSAClluAWEYYdU8tjQd7ivvZK33L06bSyWXSQcDJtw/Y0UfK6wWzp7qWEeGIdJs8qmV4RCrNY/ZFTTN3461NKb3spydVx3PVgWwTmzqblSYJpAvkcl0dmjsmyPbgwVxvBVClYBJSfTLXjgESI8SeAErHL9ihrAzcvt3YPzF62WkhOkq1CAOz8cUUwQJ53z/Y+vy6cPKVmallVQSTuy1u10Di5ttV9/FeEQvdWZH5vS5sSKrt0m4XoVBbYgrmy/YrTsWQ05vIlHzXG563zQuo8CbvNLrzjbToZudO1wDvUbKclafkBIRkEcM6kkc4+Kz7qhhOq2ZFoqFoWdCeUQZ6Izi72iNgVL2M9G7JyqoAtVzFm7hs7AN5Mankmm9ki6cR3JBCFkid5IxwZrG+ZKYmeFK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,

On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
> > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > flushes pending TLB invalidations before installing a CoW folio, but
> > uses flush_tlb_page. On arm64, that issues an invalidation with
> > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > level (block mapped).
> > 
> > Use flush_tlb_page_any_level for this fault path, which defaults to
> > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> 
> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> implementation is wrong, or it is incorrectly spec'ed for this job and we must
> use flush_tlb_range() for all arches.
> 
> I was the one who added the optimisation to the arm64 implementation. From the
> generic docs at Documentation/core-api/cachetlb.rst:
> 
>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> 
>         This time we need to remove the PAGE_SIZE sized translation from the
>         TLB...
> 
> So my interpretation is that we can only use flush_tlb_page() when we know the
> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> there previously because we dropped the PTL before flushing, so we have to use
> flush_tlb_range().
> 
> I vote for changing this to flush_tlb_range(). Alternatively, if others think
> I've misinterpreted the spec, then we should improve the spec and fix
> flush_tlb_page() to conform.

Following the offline discussion, we concluded that
* flush_tlb_page on arm64 doesn't match the API's expectations 
* flush_tlb_page documentation should clarify the expectations  

Hence I will drop this patch and send follow up patches for fixing the
arm64 implementation and clarifying the documenation. 

Thanks,
Linu Cherian.

 

