Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3197D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs1HJZfV
Received: by kanga.kvack.org (Postfix)
	id 569506B079F; Thu, 10 Dec 2026 06:41:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5408C6B07A1; Thu, 10 Dec 2026 06:41:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47E5F6B07A2; Thu, 10 Dec 2026 06:41:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 287696B079F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:41:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B5014140673
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:17 +0000 (UTC)
X-FDA: 85527882594.28.456ADB3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id F09452000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cs1HJZfV;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902876;
	b=TLZqVErMCpyc3J3+7eWfl3lbT64k3Mkq732qLsLgUSZyaLBDcNnG044nz8t2eFlI/NdXOm
	Xr8a7LZ9KirVtjDfhYdfMZRUEIYF6eWUaTdpc56dGfGlN5v3ZgUGiDSa0PjhAebDl1vFIB
	FZ+S7pTQt+koz852J7gXewVFqFq0urc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JYOs6t88USkYMQcgsmxx+4hHgUD9RBwJDbSr74Gck1A=;
	b=V8lJ+Q7tuFTsToOMcmSsed5etxvK1zgbFpoC1YLiEHwY/GxiVUXWbQyqawoCE+yXUsdNDY
	pQdPhC7zDexf+Ld3ut8WppnIDlCfDJ1BlYhHhFk48OwNvMDRvRThew0jRhLpgH4J2SziiL
	SBpAwO06H1CeMrG7mnUNDW8jCb0mCS4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cs1HJZfV;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C8624038C;
	Thu, 10 Dec 2026 11:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1887B1F00A07;
	Thu, 10 Dec 2026 11:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902875;
	bh=JYOs6t88USkYMQcgsmxx+4hHgUD9RBwJDbSr74Gck1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cs1HJZfVv24HC4jyNkQUKF7rq4feRkFMtZAhWv/dJTAZwHoBTcSkJ3fhAr0WqypJn
	 G8Twd7V1KfTkGXH5eflfLRSP5o4ZAfaOAIUaTRZRpUqZTmTppDKTZzISJ60kM7FmTS
	 uPNQiYZKVnyLWUOE54B/ojZRgYMy8tEQ9a44hloAaFum+FaaI/hwPFNkfxwkSu13Rk
	 QvWPzkytGnlFRC66IKUxvSccgWsLnRWhB2xeL+x/hzqaifg82DxTgkUhq7IKTLWlp5
	 DvQ+dGCQTF2RONf2rGQoesxctvuw8Z8TbUGHCsMP7qodrwPMfOzXqb/nqvbGbp4YMo
	 BI5mf2TWdy8WA==
Date: Thu, 10 Dec 2026 11:41:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axqN6ZniqCtgcmIL@gremlin>
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
X-Stat-Signature: mhdq48irihpiokwfmpc66p57e5mewuz3
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F09452000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796902875-38495
X-HE-Meta: U2FsdGVkX18lViKoRwPLsb6vMd0NXyvrMu2++HDDEiZb50dPQWmtvGJSkO22+l3NkYZ8hAvlC5H+UqvQuLYus++LPVV53ivStW3P5EE4LNsY88SgQD5GJaHTE9jQ39kDRD4HZTTCIHrn/1FfXKCVvTvsdVKobGRSVHPj+v3kFusUGCxnCwsuMZQuee0IfDyEc9SLpnSlxt/Ycv2S8Kj1D4I+bXnUYvp8+HI5jsHEo6nfbynH+HPO/U+79geEZH/y9l47/o0Qj+u9Fi0eBXo7tELs+tHbC5vbfujH5LFMMgonlWTh3A0ieElW0vf4gT8bJLyrifV/2WOJ+AN2v0OjCPSeLviecRU/gHYRQj2OG6gi4BjHrC/R2dWiqCfoEzFI/qMAviTuaTLpNCt9wrb+wMj/LrU1wrdNTQVpWDm5xYyW+TVLJ7mZ/85SZyM+KBjqiLIGPMKZ8LTeVKIdqESn6XMkCi2FEVy9o35R7GmRRpH3uFrZz0GsnfjN65mfDb4trdDpeqji23yDLTbxEKdCY2waYN84fodCz708OTwRnqLnvBtxNJP2T6sxU/xJRekZGz+HbnuflgEAIQcmHV5QGgAFDt177R0DuLb656OlQH5L+3U/VOXNqlgxjaVNZECyMw0EbMhCYyg3s0DSKx1ZgMSIpLf2NrHOsRyk1NRa8ed6CWlWWi6xq3O9odCsengZDXyD4oIk0NTZRU/9Dd0m85k5MRo9vyyv7ocL34m8rqgtPkKo6iCTcjvuxNoAlmHtqnrZjogM59+gGtWENdjUIQAR6Nfxz7eS1vq7ZCfgDUVEXjV0bUUbsEMb2lIQDqgYrxsdrYrAA4BcnIPihOO4GWqFKo84XGBWWbQdYlCuEB7R/h4hxheDdVAFxrpaz1S8yLFh++g8pr/sxSUc3ZIxUqJAt6X6aT7hE0OuamLTEdyMekoGryuWubXyJD0JNV3SLKYwEVouL9p0oDV4IQO
 Vpw/nSPz
 EqSqumUlQduDfoMJ0e6SbcNugiaEaU+AcE6tdparfpOignucchVu92hmgeUqxFIu/bEcYx3eK9CYhAVKF/Uzk1ggRPazHyTbwaUxC8TaxfsdvxGhv3UjRNCaAtcSTub0zyKi/CgO08KoyK1rhIDtDC7Xx+XW00d0W1m+h6NMmx6AHm7ZmV8uIxCD1bWOiM1qgXx/tmVRAeNWxTBeemC1CZ2EpoBcUtD+ADXVwP8OJvBjGRPEvTo3+MJrGlO7iG3lXBtSEG82agbtTH+vWjKSGu8casdpHD6mJ1UKR1vAJNvuMFPmQGa8apxXadSiyN1gxe49aM/YdVuTRdNL9+vAsfQNyF/Di8SW6ffJHNg0jYB6sQmax3SRiWg/G/CwPP7o45e94eY0h0obkIjC7z9pYslFBIr6K98RWgxNfU1k9sWyGuS67LSy/oL3yHmGXqgLgMUQByloPFS2FQt+90nQIZp50/l8nhzRwD7HyRMQ8lpLcgJ1jnXhYeRve2zrKcLxvDuiaFoFG1l+/FlMRy+UtPs1XDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>
>
> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
> > > Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> > > options are testing-only configurations and shouldn't be exposed via the
> > > shmem kernel command line. Instead, they can only be configured through
> > > the top-level 'shmem_enabled' interface now.
> > >
> > > So drop these debug options from the shmem kernel command line and update
> > > the documentation to make this clear.
> > >
> > > [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> > > Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> >
> > Thanks :)
> >
> > The clanker points out that this was already all totally broken anyway. So if
> > somebody sets transparent_hugepage_shmem=deny that's parsed in:
> >
> > start_kernel()
> >    -> parse_args()
> >      -> __setup()
> >
> > Which happens before:
> >
> > vfs_caches_init()
> >    -> mnt_init()
> >      -> shmem_init()
> >
> > Which does:
> >
> > 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
> > 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
> > 	else
> > 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
> >
> > So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
> >
> > For force shmem_parse_huge() does:
> >
> > 	if (huge == SHMEM_HUGE_FORCE &&
> > 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
> > 		return -EINVAL;
> >
> > And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
> > somewhere previously.
>
> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
> either.
> > I think probably worth mentioning that this was already totally broken here?
>
> Good point. Will metion this.
>
> > But now we have an issue in that transparent_hugepage_shmem=deny previously
> > would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
> > be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
> >
> > I wonder in general whether it's worth having a shmem_parse_huge() failure
> > fallback to 'never' rather than to the default?
>
> Sigh, there is always some contradiction here. Before my patch, parsing
> 'transparent_hugepage_shmem=force' failed and it will fallback to the
> default.

Yeah I know, it's a real pain :) sorry, I really appreciate your change
here, but obviously the kernel makes everything tricky especially when it
comes to THP which is riddled with all sorts of weird legacy stuff...

>
> Moreover, as you said, both 'force' and 'deny' were broken before, so I
> think the semantics of falling back to the default on a parse failure sound
> reasonable.

I think better to go to 'never' AND fail the parse rather than the default
mode.

I think arguably you should set to 'never' on parse fail _in general_
actually. If you can't tell what the user wants, disable seems sensible to
me.

Thanks again for the patch :) I think if you tweak it a bit it's all good.

--
Cheers, Lorenzo

