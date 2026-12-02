Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 601D4606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Wt5dr3yb
Received: by kanga.kvack.org (Postfix)
	id 67D136B05D3; Tue,  1 Dec 2026 21:00:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62E586B0607; Tue,  1 Dec 2026 21:00:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 543CD6B0619; Tue,  1 Dec 2026 21:00:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 30E846B05D3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:00:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 20AC9A0183
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:00:33 +0000 (UTC)
X-FDA: 85497388746.08.526D44C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4F5182000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:00:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Wt5dr3yb;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796176831;
	b=5nx2iWkHYYGLr7CxKHgp80PrzI9ez1z86bT5Q00dzRi3OYmbxW4BzmWXfP0l4XRLBTjVNh
	vilJhtp+HQaRyMuHviTuaH10MkQPv0x5WbOnrqSwu9GQroGzclnYtRvaSfG7StSZd5v+NL
	5XV19rdsMzt0Orod3xvFTooJU6E8cII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796176831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YHOnSNobzkRMyOw3t5vfZeHY5rRsjE4SD3F/N7aRqMc=;
	b=WIUq0ZFGtYUxvbgur2Xiqz34T424irSlrV1IgcJbm9D7WEOHscKLv/9237Wh8zifcsTedS
	cxSmh5oZVtGsty/1k6gVEGhoK7CvAjjmbNfdBOSlPlhkQmDLbUh6iX9LZXTze/bIsP/+mD
	lJ3D5jhzD70TBZd2dttc4P/PKK/ybfg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Wt5dr3yb;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B66E760546;
	Wed,  2 Dec 2026 02:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3DC1F000C1;
	Wed,  2 Dec 2026 02:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796176830;
	bh=YHOnSNobzkRMyOw3t5vfZeHY5rRsjE4SD3F/N7aRqMc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Wt5dr3ybWPDQF66tMUHu7okct+T3IIXwWGqp2pU9LMxCsEnQqT4zSIuWAId7xyOo3
	 5o0X5BZ8poGCjT5280CSp1q4yorMNXwd3pxDOYIsTmQPg2TmUzOgsBxR8gqgqn/uPK
	 4RzajK4FAHwLSs/u0c/zDg2xFUqO4RjnnyQBw/LY=
Date: Tue, 1 Dec 2026 18:00:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, Mike
 Kravetz <mike.kravetz@oracle.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm/hugetlb: serialize subpool release with folio
 reserve restoration
Message-Id: <20261201180029.203aac3aba254186d1a3b9f6@linux-foundation.org>
In-Reply-To: <20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com>
References: <20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dgzde8z35da44dxzja1zibs6csxthr1a
X-Rspamd-Queue-Id: 4F5182000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796176831-376053
X-HE-Meta: U2FsdGVkX1+sW4DjYFyAe3yGfXedYQiltnjpv9asBJVnEziZoljtZXVvv2KljxeWDo8cMOvMDk/sFyAvEztNTVteT8gMpYKcZl4GsJKYpm37gUYEXkY+eEbFyiDy3OJ1duAYq3rgN/mCOwi/QyHXl2ujLt355CEe8tvTrDJfZRAG26cnwL8987t4a2zdRe61qPWuvN0iMwdtErxLz/hdTLFZAJYxP9Tn1EoNZNBnYKiijOQr0gIYJ3eKQtLrYE76lHzKDICqwsCrfcEi3h14gVZOiP4rDOTJexTPmIleCZDDwBJAeOq0U5WOzR34eX5A2d6VZSYzGDxTuueTQZkEveegxp6oV7y6NB9b2uJ8aB3F660skPd5vLzWVQckssnaklRlNv+BFB8Lat2LdLdRKBg38ox7AK45iexqx5TyqQWTQFAvaxuwhwLvGZsFdc33WN+Q2BB/xxBwa1jj3gEBgrQ+jhZfPZrpzVG28FxR+Hy28df50Lt9TDgjPu+Ri2NhPhJnrmb+RE4dcg6HXK5v78pWJzaswzg7VN1aRUu5kf8QaZ9I1MMoQeFPTwmkPuoZSJjT2mVF6cU8RWbImxyBM2gGyoCPMLU6HrQGof1hibJ2KBGCpJpOReJUTZojxBes5SwGB5Q35SrAIwLIHCMrS4pmjzmNMG/ovuk31C7x64tIHN+DJEAkN9RDXl6AcZ/KKzlTSBEJA8gP6YdxOYnIiaX3PzGBVuuqQEo3wJyBoBnWaObbZtOSDZaEgKRqcJIPbgQzGW1/nsC+uIyG8ujI0KNOuut7cBhivs08d328PUcAg/Jydv6zgU//xrAXYgLxx76hxm1oF105Z/fUh9Pf2ZMRmTV1nH/TWa84NlhmkDxhPQ4gmZuC08Xgy79koBkTYA5GhHf+lTej2iMEkxNi5oJkIX12xRDUok9WzC9svGotLCXB0AxsxeD5RR11kkXhShEEbpkMsYnthGIb/R/
 6zXFSBR5
 TYgxa4CIkNoj43SPAoZmRhAaZov9p8UuLtVChbZ7d5YLLP/nf6PJykDeedJ7PEkAZlijq857orc4Mup/ab91VkHQ7xqH9fMhQBxpFnFr+i0Kp7ZSEOX8jlJAzWcrnrecV4q8/2r+VmX0uU2kAMfBGtXiDz35TH+7oqeCZvPNYNfM3g0omxY4YW7Mim9sWIsfeUAKI2PpHOe7wBwVwjI3jyjpX2FCP9XDNvUdv3YKtResM+yDPv49V3EVUaFFeHWhHOpmKcC5dcNIz8KTo7mx/OR+kygf1qly62oNt6LTwQ98HQNejYtpB2fWOkb0BFOHXLOEjF+d4XhNP5xj7zFmJ6qwslgVVdydpHfkzK9MsS/rydl6GH8E63iUMpfDphxLmPSKIItHFMZM+UP2hmeU9Bo69akitGWFhjGfSdfgC81DA62EbCdMWqQTpWUwMxRgSwHEjJ0742b/GbPw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 19:28:49 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Freeing the last folio of an unmounted min_size subpool can invoke
> hugetlb_acct_memory() from atomic folio_put() context, where its IRQ
> and bulk-freeing paths may enable interrupts, reschedule, or allocate
> vmemmap pages.

Well that's not ideal.  Is this actually reproducible?  The Fixes:
target was 11 years ago!

Seems this happens when a few very rare things are done at the same
time, one of which is hugetlbfs unmount, which nobody is going to do
while there's a huge amount of traffic in flight?

> In addition, the subpool minimum is released before the folio's
> reservation is restored, transiently underflowing resv_huge_pages. A
> concurrent allocation can consume the refilled subpool reservation, or
> unmount can release it, before the global counter is restored. Under the
> available_huge_pages() clamp, this underflow also prevents collecting
> unused surplus folios.
> 
> For positive minima, take hugetlb_lock before dropping spool->lock and
> restore the folio reservation, release the minimum, and collect surplus
> folios in a single transaction. Keep subpool accounting outside
> hugetlb_lock, leave size-only and zero-minimum puts unnested, free
> collected folios outside the locks via the atomic-safe path (which
> defers HVO work), and skip zero-sized minimum releases that need no
> global accounting.
> 
> The ordering came from 1c5ecae3a93f; the commit below made it reachable
> by enabling min_size and releasing its reservation on subpool teardown.

Thing is, the worst-case spinlocked-irqs-off region on the final folio
put is now nr-surplus-hugepages * nr-nodes-inspected plus
nr-surplus-pages of freeing.

<ai>
For example, with a 1 TiB minimum and 2 MiB hugepages, N could be
524,288 if that many surplus pages are available.  On a 64-node
machine, the upper bound is about 34 million node checks.
</ai>

AI guesstimate: order of a second, possibly several seconds.

That isn't fatal - it's well within the watchdog timeouts.  But it
isn't good!  On big iron a lot of resources may be piled up on
hugetlb_lock.

I'm not seeing a good solution.  There's always our usual cop-out: give
up and punt it to a workqueue.  The problem I have with this practice
is that it permits unlimited resource windup - we punt more and more
stuff over to the worker (because we couldn't figure out the locking)
while permitting resource usage to go up and up and up.  If <things>
cause the worker to fail to keep up then boom: out of resources.

IOW, if we have resources to release then we should do it right now,
right here synchronously in this thread, ASAP.  But not by doing N*M
operations under local_irq_disable()!  And that number is just going to
increase as machines get larger.

Ho hum, Your patch replaces awful buggy behavior with undesirable
corner-case behavior so that's an improvement.


