Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8265D606A695
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwHDXNUc
Received: by kanga.kvack.org (Postfix)
	id 94C506B0661; Wed, 16 Dec 2026 15:30:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9228C6B0663; Wed, 16 Dec 2026 15:30:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8390D6B0664; Wed, 16 Dec 2026 15:30:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5026B6B0661
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:30:06 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CEA60140B1B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:30:05 +0000 (UTC)
X-FDA: 85550987970.11.8742E8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 087BC80012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:30:03 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VwHDXNUc;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453004;
	b=RX9HKXmo+TdD/JL8yAEv2fB8Cq8W+w/FN/JXr2QelhtCIf6F+tir2/Xi9qiLHvAfHGqEMf
	sw53t5TVp/DtphmYKefgcmiRG53JKAaF3MzAITPbqMDqXn19aaNYiohY5doIQns+gkOTvZ
	KYXtYTZFGnl1U10tCYLRDRcdfY/qUzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zCMMlN1PeZOMb9CE/XYGZPN0rAX5e4Vh+L49/fJO/To=;
	b=lf8JPNJm93W4bgC82rkMS2Wp2Gn6rcOBti6Laq34qjeL4IRMeAPpSEpkOT3O1ZfcEErlnq
	JmADSsXCztLqpLxeDWti4ZUOc1fQlkTIDZ42NDZJRop2qDTSjU34GLxEQYA7Ezea1l8u00
	VK9hOjeMUNyEIEJSuwMIs/Gh9Fz/F9c=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VwHDXNUc;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D4F460EE7;
	Wed, 16 Dec 2026 20:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44AB1F00936;
	Wed, 16 Dec 2026 20:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453003;
	bh=zCMMlN1PeZOMb9CE/XYGZPN0rAX5e4Vh+L49/fJO/To=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VwHDXNUcV6T/D5HtYGed2RTsjj/7lPoBg7qi0ewYJWRYzFxJdBujn2aoGf5ATWVgX
	 YBttuSzSbFK9vWvVxPPvXgMLptTQwrCBgaPXggwwKcXxojZoMW+AzvsMU0oItUrh1a
	 v/yV3BrqPe5r7IVNplIwyzjvut3aG1P3AXXNErj/WuVdzxHaNOOggzy3q/xyMC3NQW
	 UhqHFqYkGIaosB/H1TswiH/2/XsH2FQ8iUGE1uqSsa9r8eN8J5ZsI/YEqCtxmLARso
	 OY0FjZKn71WMIjnFxMSzpzGFZBiUoJkizwoUhC20eVnoOtlrIHkX635jnmQtyQTQrU
	 DYULfz+wHUgrw==
Message-ID: <bdf95ae7-a433-4e7e-8cdc-b8a5ad3304f5@kernel.org>
Date: Wed, 16 Dec 2026 21:29:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Manas <manas@hacktron.ai>, stable@vger.kernel.org
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 087BC80012
X-Rspam-User:
X-Stat-Signature: z5nrhdoj1kw1m6i8ws1uhuaopqp8upum
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797453003-927076
X-HE-Meta: U2FsdGVkX1+N8OcsA+EsMPpmR5EUCPp52E4TdLOr3ex9gYV6eMzP5kinYMWyugJeTBAxheKy3qgKousFQVcYIWbDdlDFe5bk689JweA/KO+81ORD4Rh8pQlOTf8anDelTJO3rLLmTC2sxcOMulexE0easrOTDoJeu1I/gU2/U/Sha1if7Ce6QQISVTWyoc7RbuNwCCM3tWxOROb8tICXuICFLRCB9zCQ3rz4t0uc0v3GJPkNyXQ6tPGmPfpsq1IWHL56sM0DnTmxZG/lLEK5MBREChURNoH0LpCvsc0aJ1x/TlOyPquLQvm6AG6fG6aFgeI69JMvjV5oA/9e/vTy+lIvBpnvDlkYYATXWiS/ogoxbdLMo5fU5cEVO9SWkIyDYwIQDa5AFY2F4/BkNThgUWJWjBcqilgcxGcCThLS7ggVqZY7eVrnNYBOFKCGcRhBLfEcIGAspMESq64Pags0pM5zgMg1ve5cj48PMGmYXjCoiFZ+EXOFnybnZ2ArMdk9SygWkS7F6P37gTgUvU6RiuW3m0750IWuMEZpUY+mKaoa3/cwvSqgFR245HhjKx1rUniFsrwem0jmyjMQR9rIqtuWFxZLeO5rjVj5RgXm62teFwnF/D6j5Px9Bqx2LHIArBFmVKX92cQvty4fR0/iAStv6fkyoGqbvjXCvklX0ebbJDUsiOPdan/cT+RypMMnAJq6MXNcUixO378TZTu5y24+hwVwbrdKJopzDXVHLmUEFlJBGHU5rOZqN65OQZ/6nTYPrNQ8qnTBnLHBXZYoPdDanZ9MzjYoMMYkr2CWmDwI5Kr8cDaQIIgzkjzOVbRPVJZIu7DYHbEXa4s3OTB65Gkccdzv/nD8YBZd+ZfsxjdHP9NJT7qjrpmilnbN9jRIoUAHhMO5B9ydc77/iYh6PUFFXAuTZZEL+HNrSE6mmRGkPNE9yGhmG42aW/AQKqXXgmy/JYTjtGUdT1YUjgq
 rUSISDlP
 UPNxeGaELhQHTA2Dqu4LsqDcIy1Q+jbWezOOjpdsOYFQw1plHdBPaUCGVsJuwdNNCAnQbHtY01lLKjThe2SabFeeaIoRMsnsWMld5AQlGCxG3xQ+5/V4EC0ap5EhjJFuGUJT/TBmp1OzWAF6x9h1CwWr88AVEwXfTSUzBt/2wRPI8v5MrYvN34oX4DpL1mnhIuI3A4hBENR9svUiSaSq3swK89AczENjNfJ18uOR7U5sJ5CK0zkQFWWH6ID6d9+0nEKPZXMvhlul5EmiN6G4VG3rRIIIXAoZYWi5rREGOxwrE8sK9lWO/RidodllZwcPlXwU9zRtO7JiLjPX1D0ELjskB+6rAYcKOvGafnKoDrLx2qxb87Ky9VZdkEEFFSZz4XgYWJa9enV8WIcCv6InkYdPU3nqitzIxJzbOu8P/U1fXqaEviEzYdNRnae13IGi8DvRvFIGrq9vDjCu39WiLIi5dO/xa9F74xPYxhB7QaffPrC+kzYkgngOVt+wAoS/RHGWZqho8+rBH+QnQNrHrt0EEFW1DY+GrCfYS2JXiG5mdZkU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 17:26, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> Reset the page offsets when clearing the anon rmap.
> 
> Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/mmap.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a5..0471c8d41b71 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
>  			 * don't copy pages for the current vma.
>  			 */
>  			tmp->anon_vma = NULL;
> +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);

I was briefly wondering whether there should be some anon-vma reset helper for a
VMA.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

