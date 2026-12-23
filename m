Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31A85606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tQaYdf9u
Received: by kanga.kvack.org (Postfix)
	id 17F016B00EF; Wed, 23 Dec 2026 11:51:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1570E6B05B0; Wed, 23 Dec 2026 11:51:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06FD46B05B2; Wed, 23 Dec 2026 11:51:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE0076B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:51:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1906BA8BD7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:51:29 +0000 (UTC)
X-FDA: 85575838698.25.5302DEF
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8D0FA180019
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:51:25 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=tQaYdf9u;
	spf=pass (imf24.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798044687;
	b=XtB3ZSnN13zx2oKG07wb1b31POBfNGHtBYoBahfN/fi6LnNpKR1FhbSbLMkz09CtNs8q4X
	RXvWrQHkHzgskf33w/FRWxneYeNjOItM7wV0WzcQjEFrh/NAFi1Epix9ss1vGidA1XfL9z
	dlTXbzXJr4tEqKYvv8GNBXXwjeRsUf4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798044687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVkDpwDXSf7xc7edLZpuhMw29N00Dh0d12eA9vZWkdg=;
	b=jGZhNQN8UNLWhwUeJJMqzNI6LL26yLM+i3bU9M7huK2vg3Y98fa5blVV1wq08y8q/ayF+M
	uIY9PHB6h2PeSe8SGW9lVO7lgo8Yzs9kpbQyKa5cEhDhfdym0Ju1nTJWPiLQ1Ws/Aq6J+X
	szAkiqjYdWURYdJNx6hGIav+/wiX6co=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=tQaYdf9u;
	spf=pass (imf24.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD267150C;
	Wed, 23 Dec 2026 08:51:21 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 23B8A3F628;
	Wed, 23 Dec 2026 08:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798044684; bh=QskxH/VTZBApu3NgCHXZ6UPJdLOVgdMpl1eMJ3AiLcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tQaYdf9u4pBqDRyKUvAIqBWq2l1XI8ZwbFjFKtSq0eil8BueC4ttNUwB6Fit2Gzt6
	 KcG0DNjJRmQOGsTJDHmMK3osWDPF7JMK8X6FmsaczrCNjUg4zh6rJSXiCJa59aElvI
	 hiP41PlT49+TT5SOXIW43s/1dlgQfYdP4+0YiPxs=
Date: Wed, 23 Dec 2026 16:51:20 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 5/5] mm: kmemleak: track partial frees until the scanning
 has stopped
Message-ID: <ayv8CIZteDIUUo9R@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
 <20261222161059.2390225-6-catalin.marinas@arm.com>
 <sashiko-outbox-286365@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-286365@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8D0FA180019
X-Rspam-User:
X-Stat-Signature: 8esriwr5w66xxjn7q7cbe7xjz3gqfkkb
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798044685-498981
X-HE-Meta: U2FsdGVkX1+5T6MIDRz0FSowhCQ9ExOlY/tPU9DzfR5Gl2rZN1uSaKSq7KCSEHXMfb8VAWJ01H6YR5iSwZaQXjIihRmhFofh1mcK0nB/jWNeFxLG68foXOI83Sk+GrzfmOXd2UoXFjHlWj+y3XXPjKOW0XEx92TU+/UC6WMx1dXautFp4lFrFf70HVZKi+9gVFJCAT26hV22utLZwTSNUIeG3gioqz4wMsO/KgMGwyldZ1xUTFYR2d+oLKFXCmpHLE342R4uO8qdRMhIPpsjS3K5dCTaUdtCF7o5TBAKIPfa2dQwvs48UCBxLo1+RC/nC+faeY0qF5FIyP7jo7DxXHY1YWHB705y5p39RJCMdyTXPQ5NUFf+R/LsmuXAtoMUzs/QQ1UQEvl6VbdvOQxNlayfrszB+5p+bYQZ8HoWADq59U5Vt26Anc4y4Cpkpi4tla6HszGi8ZwOFTyKH9B1G4RCP558GnwSVGpcGz17s1uQ0Dqmim4mLHKCsZY+OGNEoLQ4eKP8beZeTr4T0jUVrjDChSOxv0oHWVC6YOv2JUpCynxc853LAjgscDqCBKbPxDjANLszyab195XvLS3KbODDUj8xrXYlWZWKW1qXtfJnsp113pBYM0bOcuy1yhJXTMK1zQ5JWWCdNtxjcfSjGosIMulZqWHTpBCHR7pLJ6aOuUGYe+BetZldPya54PJKAOHUFK/t6dziMZps7h7BY0Tv6mYZkzfHY1ZZVc1YBYjZIpr3YfUkQqbem3eAix1NnHZAOwD35kqdYt29/lC03+k10Jd0qeY3Z9xXCcdEYwm2Yr7zEQQgzYyeQhkBgBEJH3R4/ON+S+ze7bviFE0HLhJBC7u37DZdm8eT2tAS5TyQ6PDtnr0lZJtdzve4cg12QuC/6vOSnB4B3quOgohsDTkEmgALSap6F/rDAM14BnMrIo8rTkWoS99ufL+V6XUQ712WKMS5bJUXmfWKTX/
 I678Q5hU
 UlJaQZUdidq42ZmdpWAsgkndWBHe+zgOE3BImwoaV122faASs0D1CxR8BBn/+NQsUwPqUPdkNwfxZluGlF4sIbGiUZMV5GRIEDA8+hbIoujkUhORtokWXmPNGiXW6RbRpfyemC3F1MRLoXPKyX4739FtqI96bsbW32cGdlNpwVI1ksj0DK2PB54RHCzEQL+Qs+thdnL5hDzfXvUMm1dxxBYMsb3LozsX+ofJe7zAtSnv968uoUDD3/S+Z1UOb2yrS/RxaQ1COfEp+EMAZ4GdaGHrM+v+0vkZPeevpnctmYaphc0/7bDtG+J6zqQ5IQEknD3NHlBazwxSxWfBXn5pAdbX8VK4va8WZREZBOGKS7H/o8W3oOdp3pBvvige520EcEiR3Ck6RqO9AgywD3Yp0ayJdMG2Lm22TC3paQHmD32r4cqAstE6yUmaF8s4ajwqnLohClzLDlKfUQC1B2JSbgUqAe9p3yn2HuiGST61M5a2IVRtEriCvtz1oufAm2hTfoTYKuvEMtsiSpCklMQoygXCse8938uecGMK+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 04:11:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: kmemleak: delete_object_part() allocates split objects when
>   disabled
> --
> 
> commit 57e5fd06d321efe190e1f60061aaafccad5bd3e1
> Author: Catalin Marinas <catalin.marinas@arm.com>
> 
> mm: kmemleak: track partial frees until the scanning has stopped
> 
> This commit switches kmemleak_free_part() and kmemleak_free_part_phys()
> to check kmemleak_free_enabled and updates delete_object_part() to
> remove the original object even if allocating metadata for the remaining
> parts fails.
> 
> > diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> > index d04372931f3a1..a85c8697de871 100644
> > --- a/mm/kmemleak.c
> > +++ b/mm/kmemleak.c
> > @@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
> >  	kmemleak_addr_t start, end;
> >  	unsigned long flags;
> >  
> > +	/*
> > +	 * Kmemleak is disabled if these fail but the original object must still
> > +	 * be removed as a scan in progress may access the memory being freed.
> > +	 */
> >  	object_l = __alloc_object(GFP_KERNEL);
> > -	if (!object_l)
> > -		return;
> > -
> >  	object_r = __alloc_object(GFP_KERNEL);
> > -	if (!object_r)
> > -		goto out;
> >  
> >  	raw_spin_lock_irqsave(&kmemleak_lock, flags);
> >  	object = __find_and_remove_object(ptr, 1, objflags);
> > @@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
> >  	ptr = object_tree_addr(ptr, objflags);
> >  	start = object_tree_addr(object->pointer, objflags);
> >  	end = start + object->size;
> > -	if ((ptr > start) &&
> > +	if (object_l && ptr > start &&
> >  	    !__link_object(object_l, object->pointer, ptr - start,
> >  			   object->min_count, objflags))
> >  		object_l = NULL;
> > -	if ((ptr + size < end) &&
> > +	if (object_r && ptr + size < end &&
> >  	    !__link_object(object_r, ptr + size, end - ptr - size,
> >  			   object->min_count, objflags))
> >  		object_r = NULL;
> 
> [Severity: Low]
> Should delete_object_part() skip allocating and linking split objects once
> kmemleak_enabled is cleared?

Yes, we could, but not worth it. This is a very unlikely case of
vrealloc() racing with kmemleak disabling. We also pass
gfp_nested_mask() which reduces the reclaim cost.

For the vrealloc() case we could just reuse the existing kmemleak_object
as we are removing the tail. But that's for a later optimisation.

-- 
Catalin

