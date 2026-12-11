Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFCDF606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LmKxlJbB
Received: by kanga.kvack.org (Postfix)
	id BEEE26B05B7; Thu, 10 Dec 2026 22:16:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC6046B05B8; Thu, 10 Dec 2026 22:16:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADD216B05B9; Thu, 10 Dec 2026 22:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 849D06B05B7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:16:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0BC2E8073A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:16:16 +0000 (UTC)
X-FDA: 85530238752.21.47E92DD
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	by imf23.hostedemail.com (Postfix) with ESMTP id EFBF6140002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:16:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LmKxlJbB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958974;
	b=tOr3X3bpWwgRwNeBThq6E7oiRnsTbJI7Z9B96Ye01UWC3U2RZenPwBaFDN4yifPVlNHlD0
	MopL9VgmbHuJoW5Ir3mC1CZQepq3n6vn8USiDpLzbzlDJaGc1Fbs0sism/4lBUGjOuCgq/
	pTxWtSxzh3wtm3d7ujgaDD2aPyX1Meo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=soG3yGc7CGVuPLzPv78o8xbUUIo0cafQ9H2FWr17osI=;
	b=7kLOX0wvIOW6waNLVeCoNqNWEUDBjleThAD+swqL/VXz9oXSDhHGWc7TZp0WTXtkwpCQE4
	Fcx0t/F6vR2jfMA1bPvYcjLgQYdVS2iv+Jmk2KnEwir7JWmlzWeClbzsinMre36CYuKz+t
	dU0bfi5PATu9O9pxdt1p8fzlc+uQkKA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LmKxlJbB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0YZAFBQZtZh/jJ1AiqJi9KqM4Z3hC4r0fWrEawMdjmw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796958972; v=1; x=1797563772;
 b=LmKxlJbBcHL0jcrObMWZqdd5IqhIscRbYMpMnMhaV2IkLyGdS4JjQPVegGhQwR/pR5thx44Z
 STRQKa/bJ+zokCONgBLqv/3vPzNnRmrCmadTroFrZvY8MqGXCzwXOTHRArFQiZreGZ7O4EHex3W
 imEnTQMqGKndEOQGH90hjFUs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 50d9f2e1f46f3158;
	Fri, 11 Dec 2026 03:16:12 +0000
X-Mizu-Trace-ID: 50d9f2e1f46f3158
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 03:16:06 +0000
From: Hao Li <hao.li@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: vbabka@kernel.org, harry@kernel.org, akpm@linux-foundation.org, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org
Subject: Re: [PATCH slab/for-next 2/2] mm/slab: simplify conditional logic in
 new_kmalloc_cache
Message-ID: <axtnb0CfWOivwoac@fedora>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-3-hao.li@linux.dev>
 <sashiko-outbox-261769@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-261769@kernel.org>
X-Rspamd-Queue-Id: EFBF6140002
X-Stat-Signature: 3drpugym9auiram4bkricj8mnz18m3rp
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796958973-910627
X-HE-Meta: U2FsdGVkX1+800gZBu4nEGFbQ3iqnc+3UG7KpiW5OJFKv9DnOlM/F2Ch2rH5Y0O+krP7xfcXadgP8H8DZlpCzXSagJ2qjmr2dPbT2L3c9p2XSlcTsHjYdhDAuqS0S/Sh1oP0HQeRKyJRkZBCFiqy0cOM+mEgV4Pnl7HTMQ8ubInCPS5gTdIzI/01XPNYdgitJ80v9EStPr1+1Wky+4avee26SoCXTEEw6w9yE7LL2rJbCK6njoQUgrCzTHhnSpSsuDtv8IaaKf+Ase76QhnlimDWHmoP1kI76NPMfYsUbz1mVHwRbedn/YWbUaVooHVNnS+wxJxh6EGjCQS3eBpLDIOcgfbmWHvL9uQwtb8qZ1hUc4wAPXu5b5tUmh6DeuP571H/NsAnCeF475DwyqfrJhQoUo2J6USNWYUJLRz9c6qp2lsf7KFFEUCODY8q3DVllbhPQEu83We2paVa1o5wAepjEzmtfRbbAP6qz8hWTGsQhf2kYLutRDG/6w2ni0XzI84MBZ0gvd/Ng5OJ5fExf6OW+qA90M51c6k/ACD+gbX7NL/EOzkFRWcoClxdFri+audBYyVdtzbksOnFDFU86rtCcdP6bCo43VwnQl8BoDh4gVd/u9sLhbIaWqQ+TOuW1Cr/ShqOEELM0DSx223H9bx3t9dFhAVZLRPyGq4u/AcSyEsmK/Z1Qi0b5oNDdGb2bgs24yfqm2cUkhJh6kykuESWSOKQ11oDoffcTrMuuGZ5ovI3E9D1XlspT2l0FNDcQmxmk0+mN/qWeNA4pJ4+Q7xV4HYflSQtuFbZMwBoww1oBQ8IYZXGj6WHX4hu5ov6+cjZkdZmgoqKII6uKqbhSwmWMUG1HdPFiK5ELy8zpYGyEOUPDGks6zymh+2kotSzfjW3mB9XzEvisDn/bk+gaSoWqmGLecY43uLFFCd9BpZuMVmKEhI8zOWViDOvHJ/Ds6WBQzMd+Js+7DgCbJv
 9rQQk74L
 /Pre2Zz3aVDLixo4I2WdIx9a44wUVkomATv9XKd+g8RNRHMpJaM8gv5HVva9qiVW8ci2mogiugFhcN8JJpX15J95fk5ueE9bWPexkEBCwfXhfnDkF1AbFJJpsyY/4XS18htkiTu1bLnv+FdLfeho4U58FMNbJryZQ13xf81tlN1I6a+yRPRAy7JI9KdgLoR5vzi11VnNEmgmxEOZge2qfa3D3grggiKl5jimZbYFgprZzGoyucBjYZ783McYTOC6gKsspCkg85o4OyxiNr5+sX1NV1kd7Td7LlM4YjmkL4JYAgfgCJLznVCNnE5J0fmskYgXlCMl41IgnM2LhjPDtgZ1sOBBeNisCud+86dw3SdidclAprEJtsxE/TlkyCPu4sI9wfbN6HdrRsFY546zlTz4HWMy8Rj7ZqxMV/QJ9UVWhl1BD4PLNOy1VRqY+t1d3TruODc3rNiwepPzuPYuWD2PeokIgx/5KnzjBBjXUQvXNw1z5osrI2ktbS4sRUKTxVfYB04Xw3lo6Dq6hlO9CzkZUNMMq5XgexrKpx+pf1stJnfTzv/eZ2cWaUDi2sYoG8Aoj2ehFlQ9WIA3AcNZCr2qAuTvRzqZ61BitGgHmOFz0YYvTgygIYAysHRue41I/0o0B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:44:14PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: sysfs unique ID collision in sysfs_slab_add() for
>   KMALLOC_NORMAL
> --
> 
> commit cba6402a0d073bf46de5de54db22de812a285856
> Author: Hao Li <hao.li@linux.dev>
> 
> mm/slab: simplify conditional logic in new_kmalloc_cache
> 
> This commit simplifies the SLAB_MAY_ACCOUNT and SLAB_NO_MERGE flag
> assignment in new_kmalloc_cache() and stops setting SLAB_NO_MERGE on
> KMALLOC_NORMAL caches when memcg kmem accounting is enabled.
> 
> > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > index b369b1d9c28da..14871e2cd99a3 100644
> > --- a/mm/slab_common.c
> > +++ b/mm/slab_common.c
> > @@ -1024,21 +1024,17 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> >  		flags |= SLAB_NO_MERGE;
> >  #endif
> >  
> > -	/*
> > -	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
> > -	 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
> > -	 * make sure it's never merged with any other cache.
> > -	 *
> > -	 * In other cases the kmalloc cache may end up being used for a
> > -	 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
> > -	 * KMALLOC_NO_OBJ_EXT cache.
> > -	 */
> >  	if (!mem_cgroup_kmem_disabled()) {
> > -		if (type >= KMALLOC_PARTITION_START &&
> > -		    type <= KMALLOC_PARTITION_END &&
> > -		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> > -			flags |= SLAB_NO_MERGE;
> > -		else if (!(flags & SLAB_NO_OBJ_EXT))
> > +		/*
> > +		 * 1. Unconditionally set SLAB_MAY_ACCOUNT for
> > +		 *    KMALLOC_RECLAIM, KMALLOC_DMA, and KMALLOC_CGROUP.
> > +		 *
> > +		 * 2. For KMALLOC_NORMAL, only set it when slab_tiny is
> > +		 *    enabled.
> > +		 */
> > +		if (type > KMALLOC_PARTITION_END && type != KMALLOC_NO_OBJ_EXT)
> > +			flags |= SLAB_MAY_ACCOUNT;
> > +		else if (type == KMALLOC_NORMAL && slab_tiny_enabled)
> >  			flags |= SLAB_MAY_ACCOUNT;
> >  	}
> 
> [Severity: High]
> Does removing SLAB_NO_MERGE here cause sysfs name collisions in
> sysfs_slab_add() for KMALLOC_NORMAL caches?
> 
> With memcg kmem accounting enabled and default settings (slab_tiny_enabled
> false, CONFIG_HARDENED_USERCOPY=n, CONFIG_KMALLOC_PARTITION_CACHES=n),
> KMALLOC_NORMAL caches now have neither SLAB_NO_MERGE nor SLAB_MAY_ACCOUNT,
> so slab_unmergeable() returns 0.
> 
> Meanwhile, __kmem_cache_create_args() sets SLAB_MAY_ACCOUNT on every named
> cache.  Because SLAB_MAY_ACCOUNT is in SLAB_MERGE_SAME, find_mergeable()
> does not merge named caches with KMALLOC_NORMAL, leaving both caches
> separate and mergeable.
> 
> In mm/slub.c, sysfs_slab_add() calls create_unique_id() for every mergeable
> cache, but create_unique_id() does not encode SLAB_MAY_ACCOUNT.  A
> KMALLOC_NORMAL cache and a same-sized named cache therefore generate the
> same sysfs ID (such as :0000064).
> 
> The second kobject_init_and_add() then fails with -EEXIST, triggering
> boot-time sysfs_warn_dup() warnings (which panic with panic_on_warn=1) and
> leaving /sys/kernel/slab/ entries missing.
> 
> Keeping SLAB_NO_MERGE on KMALLOC_NORMAL when it lacks SLAB_MAY_ACCOUNT
> avoids the collision without changing existing /sys/kernel/slab/ names.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210124722.154275-1-hao.li@linux.dev?part=2

Oops, this is indeed an issue.

To fix it, this patch would need to be based on top of Harry's series [1].
With patch01 merged and the resulting condition already quite clear, this
cleanup isn't worth the extra churn. I'll drop this patch.

[1] https://lore.kernel.org/linux-mm/20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org/

-- 
Thanks,
Hao

