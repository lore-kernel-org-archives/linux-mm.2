Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B49E4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKwVIrpo
Received: by kanga.kvack.org (Postfix)
	id DD9026B05B8; Fri,  4 Dec 2026 08:04:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8A1F6B05E6; Fri,  4 Dec 2026 08:04:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9FC46B05E7; Fri,  4 Dec 2026 08:04:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 673246B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:04:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 08CD6A03FD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:04:47 +0000 (UTC)
X-FDA: 85506320214.25.9EA7444
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6D66C8000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:04:45 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKwVIrpo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389485;
	b=0mjX6N9Fn2mSWtAO/EfjQcDihtA5baqi6B1PD/ipdfXBY6xXiCOV0pH9DHPWHVmlukNmJr
	YjofREYLXzA7AqefIY0ChiOspk/QJJ0lP3IvO7s8/dLRHGPK189Fo/MZz7/7k7A80LOmr5
	coMNm0bNIzVnjMQ+9myUziTxEdlEH1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=psDK/e5SOhHJirAU7kO5xrbB19S9rQ8RuHWfpcs3Azk=;
	b=QK3lemxBOcdVk5gx0IKSK6q5Xf+ATA+yIIjSXGutTc15QqKv7+quAe9Afh6Gw6V4ibEy4K
	etI0ptflAIwT+NmI92K8069tI35+eexCDA8NKJ/EHK/YA/cDD85m+yuSxm6fuLi/VCUjqm
	RiMnd/mQz7xSP3hDLkcyVnbnEBc3QnM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKwVIrpo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0249463410;
	Fri,  4 Dec 2026 13:04:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF381F000CE;
	Fri,  4 Dec 2026 13:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389484;
	bh=psDK/e5SOhHJirAU7kO5xrbB19S9rQ8RuHWfpcs3Azk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PKwVIrpoNTz4d9HGLjS9oaX9CgGo2PXRsHKEuiT9HNwi4/FM2MNCuUPfJ7cR1Owd0
	 WkEc/S+XOjDy5GJAvHsh6N6nQPAQmoqXBzwhmx3Lwmp69vMaxI108Wyxr0XShGAOP+
	 ZDzsHbrRTGekHYOYu/hSOHbUpEeDI57amEB5XXrvvyFTwQJkWJodxibtSSwCZveoCL
	 KbxSH7BbtZcZye27D/UQBhf2kAhfuf60SDReVe9YNmHwMe0RuBuF0N4QEqS9MYsJ4p
	 TEcVXZ6hNnXnTcX9+C93KxlU3V1jX1zBT/3hULd5lcPwp7OuarzettX93VbCleRztO
	 SmgY07JfivBzQ==
Date: Fri, 4 Dec 2026 13:04:42 +0000
From: Harry Yoo <harry@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+527fed49e5b988882c9a@syzkaller.appspotmail.com, Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH] mm/slub: don't let kmemleak report rcu sheaves
Message-ID: <axKxt_M_jhbaj5Eq@thinkstation>
References: <20261113151837.123795-1-ngocthang2710.1999@gmail.com>
 <0e626675-c6f9-40d7-a4ae-de069154ada2@kernel.org>
 <avzduIJralOKBgxK@arm.com>
 <av3NBYxYXyYk_tjS@arm.com>
 <awbq19zVSt5cqM2V@thinkstation>
 <axKZT5kyaNJW56yb@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKZT5kyaNJW56yb@arm.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6D66C8000F
X-Stat-Signature: goare486s8399zpdxctqouu5jcuoeb6n
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796389485-151983
X-HE-Meta: U2FsdGVkX1/gHB8pHe2tFxaPwXHY9GYGNUno7EOwVe8+KDZQ4XK0j0CPQ2qJ7WO4KjP4LD5jLaFXOmbQ6J/o91qs6HOr2hv6c95k/oZDJljZK24J5g/uudJaqwP5m6QnEtTNVHHkRm33HYMoZiC8Dpmz4dY7Ge1RG7M+u2PtQQxRMK+o2nQdzVoqdIa4GvdDvvwwzI6FFyPC6SrDgjo2aT54TDzM9MkrSZB98tt8gdIgkMmgYKQ3ytljV+qz2RE0UxuHZDGlwHUexWEIvzTeLAi39sm/SrIYR0yYB21rLKnDuFjbS/9L84VYtB6lhsr1ZNJGoPNK0OmLV/c94UAibjKTnuTsh2b1YI5/09i1Cv5XWyHy9kjSB+IL6n2/7gyumO5x/C1mDz+wPG95BhNio8nvb+l5+FlMvXDMeSlLPw2KclrWtBmj4xDrWtGkH4ajrUGZ0sAtFuwshKJ4lvhLUHOihqARv9wq4Rxea7PKtFC+mMzs1cZ+Pr1GS3d8s+oY6zpqkbtdoNlJTnJ76E+vNE/ibal9mvC3qdLzpw0E0+hwQb4uOIt0KIQxoo34gIjvCIwji0NEzc+aphAGjL+v2HybcLFXEtVFZIaKio2zhHlQpQ3cH5IdAvCQ0CVrc+It/obecrw7ZoBPiugzCcE1i+1k4dw0B+3vpVC4T9XIc4uimOVqHkZDFO9zt1ns9YV8hhmzJ5nzaY+fDBihAn9WI9D6vX5akiPlJUgu/o9D5qCRG+N3XkdCnppc0SEnOihL5U5eq/hijn2AUNDa5msF8TW80riZ9Oj19yfZPEk0xWZKPPB69B7UxXS28TDKM5ml8PaKTN2tNyfiuFRT96dIA13HC9z2HHie+05T2HElbKNAvNLI+Aa27vdI2FOkqiK5un4VvEvQ+yqbTMp3VVJJHDkwLZ8AC1RX3WZkuTBntbRn0MWG9xvs/QOwp2ykGpFVWOF6Sx3FWZx9euks8jN
 PhDNshab
 Hn0dynlIXaehSxd0fUfy8dAmjkQn1EuDc7ZAVM978w2m2qA2VArp+SUeZBHRxk0PrOIg4aDOI6FV4kgtV1u3A2HSzbkypXyyNbPbXjUFF+tkY0NysVOM+t5ovUPt/txI7yj5a5VqncmD7PbLufhyjfSfKQlaxJ1SAKLtEKMmFcR7iLA1SNCh19E61m1RGlTviv/MoQ4tTv6Wmb2iE9N3MqaO71RU7UusDxcqPRuImmJKy74mb5ro2CxvYLd7hlagZ+kdFSMWNt+KNOO2fqv4mDfM2Oiu7Cv5EdhlM9rVQLQWSfyAzLXtz+l30fm6IoHWev8HAmBVaDzmeHpvoaixZ+j7zqIhYWflnxMyNnZyY+ILYd7qq2FQZFDdfVV3MsZHQU04PNVwSkaNHLWEilCDZu3fjLIKMaC1cVeZJJZ+wGsFBZm0YZiDrLvI6d3Rdsc6saqyBUHRNi2hzzVqGlWwYAzeaUCeEsrIsS305fdTryHLSjpIi2Ne4D/4NS5Ej76CP/Yuqa4Tar3jkzlxFdADxYwXIgItSg0sMl6///onydt0XKEVut/l8FD+iMRoFEMIWEvg0r5IYs6Mg23hIe5fnCKTjKDUUE1Mx5WiHKle3wJwwjWCuant04UwVa57ZbEl5xbh3YkiSL+0g92MGjXjI324Q62jcRhbtVLhmcglsOkC+5tLYWmjNICe9EGoNHW3kG9w/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:43:27AM +0000, Catalin Marinas wrote:
> On Wed, Nov 25, 2026 at 02:10:45PM +0000, Harry Yoo wrote:
> > On Wed, Nov 18, 2026 at 04:06:29PM +0000, Catalin Marinas wrote:
> > > On Tue, Nov 17, 2026 at 11:05:28PM +0000, Catalin Marinas wrote:
> > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > index 45e077c7526c..13b8e57d6dae 100644
> > > > --- a/mm/slub.c
> > > > +++ b/mm/slub.c
> > > > @@ -6278,6 +6278,14 @@ bool __kfree_rcu_sheaf(struct kmem_cache *s, void *obj, unsigned int free_flags)
> > > > 
> > > >  		local_unlock(&s->cpu_sheaves->lock);
> > > > 
> > > > +		/*
> > > > +		 * A sheaf allocated with kmalloc_nolock() is not tracked by
> > > > +		 * kmemleak, so neither its objects nor the rcu callback queued
> > > > +		 * after it would be scanned. Fall back to defer_kfree_rcu().
> > > > +		 */
> > > > +		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK) && !allow_spin)
> > > > +			goto fail;
> > > > +
> > > >  		/* Don't wake up kswapd, it will cause deadlock under pi_lock */
> > > >  		empty = alloc_empty_sheaf(s, __GFP_NOWARN, alloc_flags);
> > > >  
> > > 
> > > For the objects queued in a sheaf, rather than the !allow_spin fallback
> > > above, it's simpler to move the kmemleak_ignore() call in
> > > kvfree_call_rcu() before kfree_rcu_sheaf(), so they are treated the same
> > > as on the non-sheaf path.
> > 
> > No strong opinion on this but kmemleak_not_leak() would let kmemleak
> > track objects queued in a sheaf?
> > 
> > Wondering it'd make sense to mark bnodes with kmemleak_not_leak() as
> > well instead of calling kmemleak_ignore() on all objects.
> 
> bnodes are allocated with __get_free_page() and these objects are not
> tracked by kmemleak.

Ouch, right :)

> Instead we'd need kmalloc_alloc/free() on bnodes
> but I think the existing kmemleak_ignore() is simpler, it covers other
> cases as well.

Agreed.

I'm kinda debating whether v2 is ready to be queued to slab tree as
it doesn't handle a sheaf allocated with !allow_spin and you suggested:
> For the objects queued in a sheaf, rather than the !allow_spin
> fallback above, it's simpler to move the kmemleak_ignore() call in
> kvfree_call_rcu() before kfree_rcu_sheaf(), so they are treated the
> same as on the non-sheaf path.
https://lore.kernel.org/linux-mm/av3NBYxYXyYk_tjS@arm.com

Thoughts?

-- 
Cheers,
Harry / Hyeonggon

