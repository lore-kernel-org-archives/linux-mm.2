Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A427606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTNJ2JQS
Received: by kanga.kvack.org (Postfix)
	id E08C06B00EF; Wed, 23 Dec 2026 12:11:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE05A6B05B3; Wed, 23 Dec 2026 12:11:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1E116B05B4; Wed, 23 Dec 2026 12:11:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AF5296B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:11:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3403EC088D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:11:20 +0000 (UTC)
X-FDA: 85575888720.02.6385CAC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2678614001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:11:12 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lTNJ2JQS;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798045874;
	b=SxFa5At65oT4dR9pvovqfMqN6uSCzQtQzXIWUKzcCXZiKfMmrYe3cg2D3hUsLBTIDMCoBe
	RkGCA+ElCVMnaArKUenm0HU6HFMQzIzqch1LJRA2jn2qECea8aFFe/JTUDA5r/Mf863Rr/
	WHNjLGJj622hLblUi2bMhUYqW2WJ1GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798045874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ee9qkb0j2wlzAW9VqCB39eXd4d2jIC4hgNaeR3eiMBs=;
	b=OEtLcreXVQ8AXi9S5cz99KzSb2maBAVve5yW7GluiltDYF8dExxdNLapTQZ9gIDnBYLiUg
	8HowkQpMZW+KAGyiUd8lxtXYgW1fwtspXrLFB6UeBxRyOnRqbpkg0tXRSDGVZWK1o5ma9i
	EakYITL2qutFwfLRfofZQMk/Q0+zjEc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lTNJ2JQS;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E88E5609F6;
	Wed, 23 Dec 2026 17:11:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF001F000D9;
	Wed, 23 Dec 2026 17:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045871;
	bh=Ee9qkb0j2wlzAW9VqCB39eXd4d2jIC4hgNaeR3eiMBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lTNJ2JQSTmdvTinLgqxT0FzUB0MLsG7Y/NgEMuRgytSvsm3W2zVhAEka/TCM53a3t
	 2N/ONAZNzXcL25mHmv8AA1nHZSSSzjzIhsNZGfaHLAcaQNW2NJh8vgbnPBj343zPga
	 UAxP/0cPzr+rIYewWlJfvnyg8M6CiVNEwmTCRC17e6IzIEzW9y458M0QHSHFsxuUrC
	 Z6jpfr/gBTziwYgnkilLo2q+Z/kJnX/v0N5P3rb5adEQRURnO2R8VFCzy6pPtACvbL
	 lVxwZ4eNGkIHqsKsAzN/9qPhah7VaLLeMJ7ouPGOg/LsuNfL/axVQQhWywlI3DXrbH
	 fv0YTYRzgPwUQ==
Date: Wed, 23 Dec 2026 12:11:10 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
	Christoph Hellwig <hch@lst.de>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aywArsAxbVYqAJaf@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org>
 <20261222070233.GA7845@lst.de>
 <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
 <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2678614001A
X-Rspam-User:
X-Stat-Signature: 4om985gz1k3u85hg7pkix7a1duie3ucy
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798045872-187758
X-HE-Meta: U2FsdGVkX185xvgBwbRoNEhxq25DlFU5CP05lM7n/68G8bEpWReHA9fXPU8MupTaj9SUJO12g7CehjmCj1Ke96C9502zOB+5Udbmjk6zB+5YgCH9CJYqTGdwXgGlh5gpNYMstFIKmbbfaECP6u+y5QPRf0P46q1aRZG3x78+MjYCxdPPLcPTMFIxSWDgGmZcvoQysu51WqiR0WDYClFgsg7eXlymjESQmMsVCGIG3jLDjQcwujO1FNPVTCWtRoMda+REh0/s8H+AIyo+orn05rxe+W/TcNpWaoYDvaDR4rv26V5YTPwjANgeuWl5h0gAQ3y0B7ASZh4Zarq6ar6Yn6unDSnkjp94RKzfUjGWIMAEk/XdHeUA6X3m/Bzo/s+OoDIVjVjZeI9VZj5lMGJpHLz6MofFv7BalqkK9GEWKOShaU1RNrpK/D4hIo9MKiHq6X7sLLHLWLYwfveB7Idp7qwyL4yrjCz6zLIJm1anwSy/rYyVtjTlVEVG4Xi5G7JpUtfKOd8DZ5MMMM6f0de2E3+f+7Zm8B7QUcpmRlPCPh9Ay7pRU0rftGbB0Fewfge8ZYjEHe121iW1eGg29JHry/Qd7vpcsnsYbZL7RTnB3QgE4TlWXcZaWUrfetIVz4OABr31Jr7eKOc8wUzfbFX7Jd39E1T/y2X5ceHZkFZkNvGQA1TTXaLKaBiaOYJJsfzFBT1GmOQmbZk44se6OKiRK96LyWUeCU+rHzzvevGRyzuSTJEn+EsCueJpx0+dIGkEOFyPQuYcW8VF6dlgzRWZ7s4URWJYi8+pk3BYnnBKdFepPtcBc+uQl8OtfIDi7X701o7Ey4SzSMM96h49mK8Sgw1yO9wMo9Vy71Qpqsk8w3dHWli1OKO0OrEvAoHSsGFjQXob7Cmrbc6DpSA0/rVJSp6lkdZAZNyXHerdJoMEWbAdDzOgVdWCabiDqGQCczgBJmBf48wkQXRhxXMhmeb
 X2xiWJB6
 8WVoEVI1kCLaNajikrP0RMBNDX15Nt8LQTbnUuv8Ofwpk36TQAIAQtktn3dwlk91+uHSyJkjqKEzdNW0zjl1fCtgVZJVMXS4JXGHGOkaMixXIlufd2cpKHdSf3YnaYqG0XywAVj5Y8KaXOMc/aUzpdfFwWo6TphGPnd9VHtbwO0MazKpiBOCwNp5eQysm4iATWEN/CEkTwDY3SF5blPLrD3uvnOtcRBHJNriPCShuSdaY+4BjUuWjdq+Px5Qo2IdaBQmKeXxgP4InwTuhwSIwq7vQkbO4rUq3dhkniqmUEkBFAR2DgPDjaIgpXudLCy5efVHAyltUizgc+Xw/VaUrGTkoO44gGA4BppxsFEYOMYrIhWPHsGKZEmXeJEe8b8Yg+tyMPrQ5/nMxgSVvxZvH6HTuM0X8M4GINpMiFSYm2jmfVktf+Im3IsO6o6R6NZ2+DtS2Ry8UteC3cDFLFEbLJjW5azgZZK2XJSt9o68CVO9ilNhd9tZae5sXHgKrXW1OIJQJUP4lNz2msY53gC5yc43AzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:42:31AM -0500, Chuck Lever wrote:
> Hi Ben!
> 
> On Wed, Dec 23, 2026, at 7:55 AM, Benjamin Coddington wrote:
> > On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:
> >
> >> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> >>> Can a maintainer please pick these fixes up for the 7.5 merge?
> >>
> >> Only 1 and 2 qualify as fixes, the rest is still as controversial
> >> as ever.
> 
> Breaking up the series and moving 1/5 and 2/5 first makes sense to me.

There is no validity to these changes being "controversial" yet you just
gave it more than it has any business having.

For the record: I disagree and respectfully request that you look closer, 
because we need patches 3 and 4+5 and there is no reason to kiss
Christoph's ring, especially not in this instance.

> > 3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
> > reviewed it. What is the objection to that one?
> 
> This isn't an objection, but pedantically speaking that isn't a fix.

In previous versions posted I did actually have:
Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")

I took it off to appease our equally pedantic Sashiko task master.
But without visibility into that counter we're more blind to bugs like
was fixed in patch 2.

> Neither are the other two: you even used the words "clean up".

Awfully quick reduction of importance based on a reviewer's choice of
"clean up" vs "fix".

Patches 4+5 eliminate a flood of needless work that will otherwise occur
thanks to e1bf79628453e ("mm: kick writeback flusher for IOCB_DONTCACHE
with targeted dirty tracking").

On my test kernel (your nfsd-7.5 + my 5 patches in this patchset),
issuing 51,200 O_DIRECT misaligned records to NFSD makes zero DONTCACHE
kicks for split FILE_SYNC WRITEs (and the flusher never started like
expected).

With patch 5 reverted, it makes 101,600 kicks for the same workload: one
for every DONTCACHE segment (about 2 per WRITE); the flusher ran about
51,000 times.

> But I agree that these need MM maintainer attention. <nudge nudge>

Thanks,
Mike

