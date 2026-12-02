Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32F4D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjttC9SL
Received: by kanga.kvack.org (Postfix)
	id EE7C46B0628; Wed,  2 Dec 2026 04:51:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBF2C6B0643; Wed,  2 Dec 2026 04:51:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD4946B0645; Wed,  2 Dec 2026 04:51:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B8AB56B0628
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:51:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E0FDA160239
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:51:02 +0000 (UTC)
X-FDA: 85498574364.20.0D866B9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4937440007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:51:01 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EjttC9SL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205061;
	b=T8M7RQ4yWIYlS4ofSMZeueABroLkSUIWdbxo7+6j0l2UHIr4FR0mzVhekwVmGtmCXpUELA
	bkcyliCxPgL9isJpdJclFs/tF3hj8nIxOXdQvWGcO6nsCTlHv1mQjks1KRN6Har+AmutAo
	y+Vjm2hzaMaj5wuYuPSspo9mcEe5+vw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5du5erQRICA6SYB+gT5BM0A4n7uToWxKlXMp7KtaYC4=;
	b=pgNcwpOB34mtQXdEXxGj64XLNO1vg2bqSb1LFCIVud+yIT+t1/MDJxCcwVXq+Csub5oQ/T
	jzWjgaIU+AFVIRE4TYhs4hfSUIuf6tIlTRfWsnDVc4MO6tkBDaekQB6/CRgJUYct9ieg20
	5dO3cP3U4hBXn0iXUoqNIKb1174b34w=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EjttC9SL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78A0F4037B;
	Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2195A1F00893;
	Wed,  2 Dec 2026 09:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205060;
	bh=5du5erQRICA6SYB+gT5BM0A4n7uToWxKlXMp7KtaYC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EjttC9SLVHoA+X5y/vY1OgIJ4gySuEYoyY7CNL/aZgXcaeWEs4xkct8FYtWThU+gg
	 /NE4WiFbywJdwsCOfs5NwSj5nErqrMnCae6W5GHxM+cgHTf/nD76by7fzfEU1XB76j
	 HNXJHHL0uaG7sfesXqgPFW3CvJ69oYWMWYspJD3cojhfBU3t/DTUgWxPyvXShDFxb9
	 Ki7tt1BYvc8XI2rUke79aCCKSxI2hL+YUoFxfGvIRZftf9px3/u8yhna31rDo4/0Ex
	 MEzTNPoW9veOc3neAYrojgwRtq0+ARNLzk9St9y9rTmUQGSPQwk2vBaHH2HpbYLnHQ
	 6MXwo3cqfgEww==
Date: Wed, 2 Dec 2026 09:50:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Noah Weinberger <NoahWeinberger2003@proton.me>, 
	Pedro Falcato <pfalcato@suse.de>, Peter Xu <peterx@redhat.com>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/vma: undo userfaultfd unmap preparation when
 unmapping fails
Message-ID: <aw_peySwzE_Rixs7@gremlin>
References: <20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org>
 <aw7cP2X55GmrAO9U@gremlin>
 <aw_E0GrHvFiXj_by@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_E0GrHvFiXj_by@kernel.org>
X-Stat-Signature: etnjnb3fgoxx3m914tfi4p1o1zxtt3ey
X-Rspam-User:
X-Rspamd-Queue-Id: 4937440007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796205061-230200
X-HE-Meta: U2FsdGVkX1+/Q4/VPbnOeKSiFrSf/6OKIGAw+qIgG6iGvIWaXLb2e5gwGTbS0nJwQVR9DwPIddbo3B6zlx8ZjLF+haXiv+V6e/Uoqk3LxLkO5avMUG4cpaq8NB+xVnPvm5A1YyARcu1XKxjmSyv3Spa43gvNbVOspS7ErbEmG7dyFLzd+WpgIBFH3cS5e1eJkJnA6gRqi9PLjsOYioAf0f2sAgC2CfZ6RY/sDJE2o+R4JbEh7RGigE9XubNPh/j9xdd48BIhkRW5QbIWwgkSqyq9OfybGjYfwHWRW+y/0+rr0DktnkU1rQh2L4NgEuEU/A5d2AjWDheZq3abhbII0FqrqYYD5CV2geEfIIQ4qREqDZ6vr8Fo7Qc3JSQ/JmIkr6R9sWefHZIUal8uejsJiQUW3Y244Tkg/WfB2ZczMh/55YWSoUR2355qW9OYi/jc38NqDVVXGZ/lr8U2miPFW8lb1VmbpcmuFwY1vDRxHVRKxNCem5zxc2InQKV8Z4PeUsy/BT3xBm975crOc9CCeliYEn6OivyNDOZNlqH1khGqOIoOjsNgioKZBY8aSdPwVTXd6e0y+Nz4/TFUS42uXM1DHhrHzvhAWstf3EO4u/2P1Mi0Bm9boEA5N0NI3+JKXRG2YPYlgNuO52IEisqrftRyjFPVhFhasf66rnmC5lt2Fl/ciCaGz5GjTJO1bD3E14dcajTcvSOsD8O5IEoXAjhMzaCxuA6yQNxBO+KfFMVFY91o8JLTG5IWKXBXcssryIZlguscJ56/9qGPz5+cGTALqCfrx53uaJ8hpn3FFPBokQI8gV7NwxzD1B46qXfSsU5u0h/mfs+OhKCLMX1ODPKRS9sjySQAW+RWaIayGlBRmjbvIfpzle4XPpmdePPfbeP3s47t2l9o/QyfItLFAKW3yU41IpTJpQm6oCh1L0oS5wgwHIz3bwAMZ2ZCKfcr4UvuHz0kup9qaC0/l3t
 Ti4VqFKC
 8IifrSn6y9h2N3HKCTy79YHahlxLCuew4qqBKTxcXxatEMvc0izYH3aZyRiNv933gm/Xw5GYR3ZD9VjisHyDOR6j6j2amUPYoyskA3ZCHlWsDkG1geZlFJWjMlZf8msfn0ZMGbCNwXfeuojDsa+VKIioU/waI6cT30k/R4dAKU+RwK0hYlRpxkVrIVvgBD0E4LT9oDRV6s+auh8abCpgtNzPyz1AtI7tGI3pwQntyYi8bS85YLsi/4ZgrW1U8nAABOi6LrFhRkJk6jY6y1DeZh7zYWqHXqd8OXeG351cE5ZFACUgSGfPnydEOje6/F4pc2T078Gs5WBWqdw4hVf0ensZS7X+2zZbBreS+i8sAY/bIJlQ2cltmvk48ir1kPi7XiGfrXZPgL+ULL5lnPw0qVCrXoyymSWB8ijlhm9TVinZtYg7DcN1vFp9a5gw4NbQViwk+i/Tqh1JW/R+c3Bb7+qrtxOMj+K3gI95Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:12:16AM +0200, Mike Rapoport wrote:
> On Tue, Dec 01, 2026 at 02:56:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Ahem. I see this got merged already without any input from VMA people :)
> >
> > The AI slop wave is making the workload nearly unmanageable, so it's easy
> > to miss stuff, you are welcome to nag though.
> >
> > This gets fixed next cycle when the VMA tree becomes independent, but let's
> > try to avoid this for the remainder of the cycle please!
> >
> > I wonder if we could have avoided propagating this terrible linked list
> > stuff here. But ah well, too late.
>
> Believe me, I tried :)

Yeah I'm sure, sorry this grumble wasn't aimed at you :) this llist stuff is
inherited crap and the AI fixes put pressure on getting known issues fixed.

>
> > Maybe not possible for a backport but would have been good to explore at
> > least!
>
> Maybe with vm_uffd_state in VMA, but that's a long shot.

Yeah, I maybe took some fields in vm_area_struct that impacted that haha ;)
sorry about that...

--
Cheers, Lorenzo

