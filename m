Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 562D9606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Y6YiZRx
Received: by kanga.kvack.org (Postfix)
	id 14DA56B087A; Thu, 10 Dec 2026 09:51:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 125146B087B; Thu, 10 Dec 2026 09:51:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 062F16B087C; Thu, 10 Dec 2026 09:51:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8A126B087A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:51:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 73A538073A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:51:07 +0000 (UTC)
X-FDA: 85528360974.02.01C8E23
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf28.hostedemail.com (Postfix) with ESMTP id 79308C000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:51:05 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=0Y6YiZRx;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914265;
	b=wRPgDYM4jSwEjmF7yLaag6ZGI1dFDfbkFXNhXtBuyJAbYNm08AcjmzY49/+Fpg30xbsZkx
	TcV69nSABuvUlqkE+rbLl1M0aC5Ef74E1ALQAN+Qug6IkG+e8x8vXO6BRlGfuoiytGbBNY
	XDIbdlExYpN/li/yEBQQe1zrCW+hULI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GxLP3+Zla5mA7vuF6iGJnS8qHuAW2LLwEbDee1qfjrQ=;
	b=xm/zff3VQFHdXSn8pRW2T3hJDLr4ICU3Zj+podo0Z01sBOSxRyNv280fQV7RuFUMi6j2KX
	aKGhTog3sGU//V+0s+gqq79sJqIVDf++As2fU6fvAUnhiK4NFiL3kzF+mXWEl909tVIAlF
	dy9tulfD6IIyUlQ8SomFxZ1vvYHPh10=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=0Y6YiZRx;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=GxLP3+Zla5mA7vuF6iGJnS8qHuAW2LLwEbDee1qfjrQ=; b=0Y6YiZRxVgo5iUYYMzo56udQXv
	ZQs7F8780LnWIQzFBp6CNXYQpc3FE1QQLeuBeIdwZhsAGy7/10R1X4ns5OwjimKVYobLls75VOWBK
	sprdDIxTr619NSJSNoGupUA04PGw9l/BozUvuEIKLJG0jxJ55/oXmDvSzvbkUEDZPKmlx9mr5fV9Z
	LwxVnDz4Z4qFtmIpKL3lnB8iaiwGZGvsB7x3W6NAPDLHLdz6bf78G2Qr4gOl5MPo3dUcQnvFxWJ8Y
	EJB9z0Pnh9lEJvxCZylfucVwvAOHtuQW4q6XlTqxJS6AAzkY0FyHDvjidTzQTTI2JIydIfiTjE/vn
	s4S66+9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTz-0000000Fai3-3y2S;
	Thu, 10 Dec 2026 14:50:56 +0000
Date: Thu, 10 Dec 2026 09:50:53 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Message-ID: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 79308C000D
X-Rspam-User:
X-Stat-Signature: kdhj67d3cdb5jkf1nsfizsxcynwj4z1e
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796914265-573114
X-HE-Meta: U2FsdGVkX18CiD7kwn8YlircVYtdjgtDwoGVtz1fXocZ/8/379xevS3L3iI3TQvijGCQZUT+V4NT+yy3VCI4EcGZmjiLOuPCcsQLVh8GPDZJqbbTjtZVqXq8Bw/zA/sLXD/SlEzcVWGSNNaolVJZjJKPlST2IzN1N5L+lMSw892ESsi3DF0ULcu1RR4mvsP0SHVYJxJUZx3DtEzFVj0Y3WnQWvoMZoKTaAQkuIPqhmIIYDicpB+8j2nZLCbutN0BAYp/l146MKDxH/Fiz20e/XvH4djTmsspXDx7jM1uw2v4hHIQggvpmdBmmRnDkBKGyGVpCEvSWOqGlFSqCQiRnhpwzrn1NqluDM6XBUim873HdkXEHEXuZQ6YN/eFfPTyt22GHCkHgfUSBTLwuN5kxwnLeBC1dqMWw0nELZ/lVu52cLqPlDqU+CWB2KcrHEUKfvntAo+pF7UFMl+lLDgQawt2da6f33TGKbxcEjcbPFVcIiNpC65vnu1SJ90Ccv5g8GobgJyi1DhRkpRhkN7MTq4udrNWg1ysObmbMMQnM+qaaLFiP3+/sqlRbTv0+0dux10ho8OVUacBQIZyPj+7y36h0VdMipWxLkVH00gwJHDnhFdzZc+6QTiOEB5ku5aaxx2uQ/FoT4d8UWT0Ybl7lK2FOOMEMCiSouPhKPUOIt+/mjYJp0zoPSHkz59s5c7DGxYmbBPsJuTGPBQBJq71HgK8wZXVWdHkaKMVCP7QNfd7YQPqoB8OMmiV5wUpdTGmkZ5es5lc/x5tl5/6r6b0k5JZKcHThEabX1NiVAqFoUljiCGSEO6RZib4Erqr+WR6gEciaVZMloQ+xwo1U3KZin706nFQSdaTpj+XBxERI1YDUdGE00USuznOThgkuNVpSADOfE1+HyWkXvMAuvdBMBON0dL7L9ouDKImUIZRwuVrnq66Hr7W3bMK8NCH2nYFnUZY4E+My40ccyYCC6q
 rnjwASM5
 OOYofjdYxgjxGTg5bUMD/KdTUuIjjX7jqeLa4/lV+WAwYprgoEQa0/KmMA+/iIB1orXyMC1cQCJDOvc7ETcm5GYTi/1hDgZtr2aeSpImHWg5IyYTtYwwnBp/QO6BAdWKvEFhBNBvHyUlxwLfKg6dWi65LCGYUSOzR6XtSjSfANUb6sKKWERRf+rVHDyoR9mU/5NT6dnVVpdtt/eb24W6cH3ZyCnETfi6BvkyjtxSiTcsMTMMghyqwelZ1Imopv0ddRJtHG6FhbzSfQPdfiWBFqX/ARUkqQi4mztmjB/eDMBBzfVKD1V72r082+Mt4hi38rGcXCDz08k52HRxtBeqRWck3kmn+BLhuZ18KKcMEopo+GAWMuQa3dj/fYL7K2YLVguB39BEF7YD5jn5UJQKAkmixALgZGPo52Uxx0x+s80wTeCxmd231lpqvlc4UbHomW01SLcc9F6WrUg8Tt/vtF1IPcv8v5nXY17iA1AWFi3aTnuTKUQG7kGztt8SIDJyAjm4TNseenzxMvvQmSri9zMNhhg4JxUEI/7rRMRWEKwW49z1MufyIGqn8Dsv8n+XkW4um
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/09 12:56PM, John Stultz wrote:
> On Wed, Dec 9, 2026 at 10:32 AM Liam R. Howlett (Google)
> <liam@infradead.org> wrote:
> >
> > The volatile ranges RFC [1] wants a cache to be able to give buffers up
> > to reclaim and take them back before use.  The replies pointed to
> > MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> > MADV_FREE today is to write to every page.
> >
> > This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
> 
> Very cool!
> 
> > yet.  It marks the folios dirty, which reclaim already checks, so there
> > is no vma flag, no vma split or merge, no TLB flush and no change to
> > reclaim.  Pages that are already gone can be found with userfaultfd
> > missing faults.
> 
> So, my involvement with volatile ranges was about a decade ago, and
> the userfaultd work was just landing back then, so forgive some of my
> ignorance!

Thank you very much for taking the time to chime back in and
provide a summary of your proposal outcome.

> 
> I suspect it might be worth adding some extra explanation here on
> expected usage with userfaultd, since a source of contention with the
> old volatile range series was around the different semantic modes it
> might provide so that userland could know if it needed to re-generate
> data.
> 
> Initially it was just a binary return value when the range was marked
> non-volatile (UNFREE here) if the entirety of the range was in-tact or
> not. So applications knew if they needed to re-fill the buffer before
> they used it - lets call this the "simple" method..
> 
> Then folks proposed an optional "lazy" method where you didn't
> necessarily need to mark a volatile marked range as  non-volatile, you
> just used the range and we'd hit the task with SIGBUS if it traversed
> a discarded page. From there in the signal handler the application
> could mark the range non-volatile (which still would return that pages
> were discarded) and re-fill.  This method seemed very useful, but also
> was also pretty complex to explain and seemed to give reviewers the
> most pause.
> 
> It looks with this series, working with userfaultd would require the
> common usage be closer to the second lazy method, as (if I'm reading
> it right) the UNFREE doesn't seem to return any detail as if a page in
> the range was discarded.
> 
> This may be a little more complex for applications to utilize. As it
> seems to require them to always have an async design around the task
> being stopped on a fault (potentially even after UNFREE was called)
> and having the userfautltd thread to id the buffer and do the re-fill
> (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> 
> So I wonder if it might still be useful to have some return value from
> MADV_UNFREE to signal pages had been discarded?

I don't think this is too difficult to add.

...but the migration of entires will delay the call return.

And never written pages would be reported as a lost page (does it
matter?)

> 
> That might widen its use for folks who are more comfortable with the
> "simple" method managing things on a per-buffer basis rather than the
> more complex page granular "lazy" method.
> 
> Though, I may be just reading this wrong, so apologies for jumping in
> with a very out-dated and foggy memory!  Either way, I'm excited to
> see efforts on this sort of feature continue and very happy to see
> others make progress where I couldn't.

No apologies at all.  Thanks for chiming in!

Cheers,
Liam

