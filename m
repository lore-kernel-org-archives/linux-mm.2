Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CB61606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtlzynD5
Received: by kanga.kvack.org (Postfix)
	id 474A86B05C1; Thu,  3 Dec 2026 15:08:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44C8A6B05C2; Thu,  3 Dec 2026 15:08:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 362A86B05C3; Thu,  3 Dec 2026 15:08:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 19B996B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96A5A16014D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:07:59 +0000 (UTC)
X-FDA: 85503757878.09.410419C
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	by imf17.hostedemail.com (Postfix) with ESMTP id 811B940015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:07:57 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TtlzynD5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.149 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328477;
	b=WQuWiiWGCGN2R0qOyDnPwi/IqtoB/IjkA4CMYHlEjo/dTTwpMuQEcjnivxtxp4X9Rq9qHG
	4JvPQ2/6FalWoqhxEf56jdUy1qK7ic0nJoG8FCeoozGqEXZVKujmUlbpV0ksbd98VZR6VA
	3yEQRR14vDKJQxwqViimTd43KcEJL4w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wS0aDssTTqul0ENIM8mUHVnwouVeTVgGoVFbJcA8Crg=;
	b=dubKNGHZ/iNWYBpDjjr9epfdw0aggpgpv88EpBeevcyBwJtgIJz0dSOIX5cbtbeNb5PT77
	Ox3pGuF/96+GZbge7EQVXfFt6XZPv3CkxwYiK+M3SLN0Cq1+fJMlUI0E53CJ/YaVjBNEvY
	YDTXbMrVscdl6s2vjb+pkCKcuYoxemk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TtlzynD5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.149 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RZeP50Vrv8qyfUswV8ryoYn/O1LlF4rrtSFpBNqks1Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796328476; v=1; x=1796933276;
 b=TtlzynD5EJpqhgW82gTPwwRaRqdPArgFIJC4z3CFLYAc8b6uwSuBTRIzH25NKzBdCo+YkDu0
 QBD+OjfJkrWa09jzquTPJUVeb9d1fVmWNsYoFQFLByQr/3NHEYSEEB7IMt8o22Gwf446qFgX+iu
 HMHdAWQlm7vL+P/s7vsiyi7o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 734d12786da5932c;
	Thu, 03 Dec 2026 20:07:55 +0000
X-Mizu-Trace-ID: 734d12786da5932c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 12:07:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Jann Horn <jannh@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
Message-ID: <axHLt5GiyFV0DvGS@linux.dev>
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
 <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
 <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
X-Rspamd-Queue-Id: 811B940015
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6xzmbqc8ehot7ebutigj8px65hhnbm7x
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796328477-258440
X-HE-Meta: U2FsdGVkX18TQZWhaxRvsU30tNv32r7Ax1LusGOWfiC7As4PxYeXgEBW2lGzJ6Ianlhse4LLZhs8hOfuOLovMqPCnA+/pAgkROCWnR6aW5PVNik4wzrcMO/mcmHTeiKaN/KJqHkeTHwiDDyZgqK0vxax9Itk7JLxX805agbcXpjphhjrbhemaL/EBEkfW4O+YhXsGJtPIRenou7dQ+xpWDgcrx88vOrCfn2Eseo3EzYomSYtuWXLLL4Df5qpmOZz5FoAnzXNHGAnH6pOqA2z9a/3Buaaw53udcEqEgfmaQ5MlfvjHmLjjMYV8ILetBSRs8d33tSqe0o6eHbfSmg77yCeUZhXpcKE/PNi9uZiR6SlzCHAiqKiGYl8V/T5BY0rjakz9LTcn0/5OZMSVTsZ6UtbYrggfyHOTWzzAVY4XznSsIuVBlFi1BA5H2Rq+zV3oe4c/zyjC3zidUbMXZUhB178R7MWgn++X28Z+bKfDE1G7V2vS5ZRLfwGmmKtHw6344jOhHbBkc5+j9wbrSZrHJTCDNllRXrQy6CxNeEAzUXJAC8NjksNYKeCYLwowVnoA/S8WMH4pS2YiMO7foaO1qQ5yA1YXyO2bygvwdZyxkAKaEX+pxm8mRuCcZzSX0SFCY5BB1SNnv8i9hhYSWt7Y4ahl9vlEQur4qQW+bON1YTXC+sL6+PsaDlbbMKXGsHquLVppCYyLKjDlPEBmUTtIutZozv0DSc0UltbFQJbUuuk/gVPzNAq56fmzPJoHIPgi1TKzorKSoM7NtD4r3Vuc0ujVr/+VapBKufMjYIvKbCxIfWzuThRKYzQrG+zL2iBNL6AptgswP4LjmBLsS2hGX75XUEegkv5jThY4jYCH9fpeSABxN4/69kEcozT0pa5IhbZlXJWEOE0b5FPWk63rZlPUXmiDoa62Q3kDfZ8YJVGR1uiMWQtmE/VxHLptA9yZgduvmdc+aLNwyC+tVf
 jTvGAsdK
 JmyItXTEIdg4AQm8VMKK9yoGVa69yOI53GaL3pps6XnUFSvBCsMtbC6GxfCJXb+aMPSLda0d/DftwXO9iT8v3F8HZWhT36bgTLeJVXgeRUrf9hWUAg14K+aqT/2r0qALzWYqSBMwj9D+tp8W/9eXjR4otJkQ2on+hUuF3YfVdSVX/QGQwIljKPyVd6lTSKWTyxCQmjffcrrr4PILIxpCzIVmoACmaMDx7OzW8/wIw+GLfESKT3bOMbBES2yDHxX4hlzmkBZFHr7/7dkTFf/UgCyhr2WoEE/tbw3EMIRtHB68ApWiisvlS/bpr7ijKnyIWEqWJRoweXeZAi30fMmBXjGzCfUOXat6uCoPxW9C7DPMe+ogGq5777fJj6rDY7n8zmMuLWcZPTWCv/RAAv+dIjO2t++2W5BRjiWGrdVFD61VDvIfqV9n6C1kJ0gow9jfdvvfl3Tk66agUp3Cvx2OdseC60emH348AhOb1W9KkItXucNjR65l+UipgzrsHObVjRsR9qUZg0Dt/aNJ/k9sTXfDsprhANS9K3Zge4ELlWNpsV5jefgiFTt3DJN8XW+8/988UpAkDUciO9KmlWaL0WGfhnoAN/kPDUnXh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:36:31PM +0100, Alexandre Ghiti wrote:
> Hi Pedro,
> 
> On Thu, Dec 3, 2026 at 4:08 PM Pedro Falcato <pfalcato@suse.de> wrote:
> >
> > >
> > On Thu, Dec 03, 2026 at 03:53:08PM +0100, Alexandre Ghiti wrote:
> > > Hi Shakeel,
> > >
> > > On Wed, Dec 2, 2026 at 7:04 PM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> > > >
> > > > >
> > > > On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > > > > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> > > > > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > > > > stays allocated and charged as a whole, now partially mapped, until the
> > > > > deferred split shrinker splits it under memory pressure. Until then the
> > > > > process has lost the PMD mapping, and the TLB reach that comes with it, for
> > > > > no memory benefit.
> > > >
> > > > Isn't the actual problem higher and unexpected memory usage? Application or the
> > > > malloc implementations do madvise(MADV_DONTNEED) to release memory and expect at
> > > > least decrease in RSS. Why not fix the cgroup memory usage as well by
> > > > synchronously break the THP as well. See
> > > > https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.com/
> > > >
> > > >
> > >
> > > The memcg charge is not the problem I'm facing (though it exists!). My
> > > issue is that the allocator leaves many partially mapped THPs, even
> > > when that memory may be reused soon after (which userspace can't
> > > easily know), and the TLB benefit  goes away.
> >
> > I would say doing a madvise() *at all* is silly; at least every time a range
> > is free.
> 
> It doesn't happen every time, it only happens after some threshold
> that needs adjustment.
> 
> >
> > >
> > > If the allocator stops purging hugepages that are only partly free,
> > > the THPs stay intact (along with the TLB benefit) but RSS grows
> > > noticeably, which is also unacceptable.
> > >
> > > So what I'm looking for is a way for userspace to tell the kernel
> > > which parts of a THP are free, so that the kernel can reclaim that
> > > internal fragmentation when the memory is actually needed.
> > >
> > > But since David says MADV_DONTNEED means zap, I'll try something else.
> >
> > MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
> > idea (from Kiryl IIRC) on my post-LPC list that splitting off these
> > hints onto a separate tree (freeing us from VMA splitting) could be a
> > good idea.
> >
> 
> I thought about using MADV_NOHUGEPAGE indeed (and all the other
> madvise flags)...The hint tree sounds like a nice idea indeed.
> 

MADV_NOHUGEPAGE takes mmap lock in write mode and malloc implementations are not
keep to do operations that take mmap_lock in write mode.

> > Either way, you still pay the system call, which still sucks.
> >
> > *Something something *transparent* huge pages*
> > (I didn't have time lately to work on this :/)
> >
> >
> > --
> > Pedro
> 
> Thanks for your comments!
> 
> Alex

