Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1384E606A682
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 03:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r6PXNznU
Received: by kanga.kvack.org (Postfix)
	id 1A6336B05B0; Tue, 29 Dec 2026 22:58:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 156F66B05B1; Tue, 29 Dec 2026 22:58:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06C646B05B2; Tue, 29 Dec 2026 22:58:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D635D6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:58:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5D8C71C456E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:58:04 +0000 (UTC)
X-FDA: 85599291288.16.D3EC7DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8B29340011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:58:02 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=r6PXNznU;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798603082;
	b=O1MNy0IFam5KdpoEUxB3cXTG94E/AYVW6hrdfJ2gUvd4Hqx1HqoJ+hGYKxw/gsjV4gzykb
	g25wKe681dUWTxFbSertwZs9lwF7THghQ6wp0od0t3qqhuuR5cwdBhrLIJCRNLwEyn5OLP
	uzBeWB9O4evAZ9dGm6vIKli77iNT+gQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798603082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iI/3ifE1h07ev0+/BWzrHdhlqzYUZ9GUaWOU6HfYJZg=;
	b=hnOA3FJcTy6Srks/Rw6U6VLdhAgM4loTsm93+kWbwA70L3mWtN9CLE3+oUSKDqT0K5F/hu
	4KVqXCpVwBpQ1Z6J39vQMrpustLI0TMQLEX7z7ikFzlDxYV5y7rPLH0ziWZEb2Hntvx65R
	ezks90f5KdxwiqrHX/dIZzae5IWUcwc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=r6PXNznU;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE592601C0;
	Wed, 30 Dec 2026 03:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B61F000DA;
	Wed, 30 Dec 2026 03:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798603081;
	bh=iI/3ifE1h07ev0+/BWzrHdhlqzYUZ9GUaWOU6HfYJZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=r6PXNznULxx+0yKBAGbJKrK5M8+xUk4NgzGi4SK89Jq8f5kYIYAvOLcY4yh89IRtO
	 XDdQ6zWBTQ+Z1VaHvwSRkge75fuWdEark1tDol5X+h8JTGC/EpcsRovVduPGSorl0D
	 XwmQhXm5BPIVa122S4inO5SehQedkBYY85cKmCIk=
Date: Tue, 29 Dec 2026 19:58:00 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Vishal
 Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>, Roman Gushchin
 <roman.gushchin@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261229195800.4346e02d6ae8285f37fe9737@linux-foundation.org>
In-Reply-To: <20261230011901.1318728-1-qiliang.yuan@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
	<20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org>
	<20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
	<20261230011901.1318728-1-qiliang.yuan@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8B29340011
X-Stat-Signature: xwtw1yexogqgqen5offnuihhyifmgje9
X-Rspam-User:
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798603082-450319
X-HE-Meta: U2FsdGVkX1+mBIhp5NeBWcCA95x0J1b3Y+RfWMgUOgj/gITXbjc6aH4Ubut7V1nJQVyREHiPrIbQUaT1drJOv/SCYYaWu/Oq3qTG+pdSFCgpTiN16qqh5pVSfqWBCYvd5R+WOG4IBcwU/kY6bDGQ/Eihg8FY0vInjI9QwlzcqZjW8W0BgR2tu0sTs/RcRs3a4+JkE5L/tEsg8PWg4WTbhrK7iIC1t+tX6mlhfFOXBJBRNvLCgD0nwYzkgcZpaSkfxedDbIslq1GpxaSwhrcyQf5V95nuGQkq3h/zkpsDbf3SNQ07e6FZTx8IuJdXbagzNLx7iBcvG8S9kfK4m4bUi6Wf9yOky5wLfpcqrkMNMBiZ1i+tIXdGts4uxH5qPiPdQlhcOsUN92lz8A5YtDIqGHKPzO6XYLn4DNJW7NTKz2qNqFYXL5DKvMxnjaKlvE8AnHkvkFaUokRN8mzxaEdb7SxvOf3sExFzyTBDZNqfikS9oCy8PdgPQ8vSpAfjvfwfl8Bn0QI/ATt/l6s9p02f8ZbfvWmNck2DPi/3dXHQ2IrKn/VXGWoxEH6UjV/Xvu5i24eVC2rkKAOQg+QjU0Az0vDVlOErwOvFs8Nr0pJD6e8kgoV/WpzVXoC9QyciIoiYg9yigcjKepN53ziDRleYOJ9fsioQRrQpUetpmR4W9EZTvd4Mx35Rg59/OcmlwzJVobTOhO5+htNCkeWmymFO1vk+7vbpfgXgoHHtWnQxOJtogWACv48cbfPambIS//d4vUh3Q8cV0szQZothk9wTPqjDRMFjxIe37eX0F/DdWIA5V8C+oxAa4+DzNzxQD0mf7MW/zH1vYol5nQZtLFMwho2OzD7XbDaqir3wY6Dy8qpLeAlRDB1hwc9/jpHfzoG7STuYwcxUif1jR5QVgay9U9rnYl1XVESrCBjHaKjXifaVd2yZZpQaHK1GHFlXjIpfgZk1uWivlAR9YdfBIzm
 3noYqQg2
 O9f/i8wzpUfdrd8IdnAVCUgtnIhoO3JvaQ2nFxwX01fMW6vm4t7rJJNK9A4N3P6tC5crIphja0LZeSWg3oqfpuSzvw/EEN7UaFtS54le8UinUr7zFPXYW1pL91FIyx13ixk1eOjSREOgzQKmEEu4jb1OpYAzR9c2oxrFenwkNyxR/OP9+kWXdYPVRXknlkTs7ykDOavFrFiRJG6fivgymG0zyEDXuk7Js/uiYDEcmAxYVWaDKns8iq0FLTBdZiRyxsBsJ9CXaQsGWiGxjnAxROyVv2//AnrUeJTrsC7WlF6issuXT+BbG4uUULKTELceHI5mAqMT5f//0jdAQ5oMuJ7eT4tS+oz1TUNqcg2N+MUPi2+S/Cq9xr18gYV2zgU/7atizCXZ2aYACfNL1H0N0pOWl6tGwOUbWR9pJ3NVRjAScpoZFxzbnGDGVz7+V0VY8vJXc1sjbXrWMhtSzcNZhMAW/zaXJ4TuOW9AAcZNgt3mbHRbJPgi0y08c4UzNswJRlrLuuH+lvd8dlxeDT2NDm4DugMNOgEyHoDDBBgI8examYIy826EX+AbAFPGKn4ZYCPS/ASd6jc+N+A6G1EU/o9LPW3HgQ1c+cQRp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 09:19:01 +0800 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> > And boy I agree with myself now!  I've done ~7 rounds on this and every
> > damn thing I tried ended up regressing some other case during testing.
> 
> Thanks for spending that much time on it. I ran into the same thing.
> 
> > Qiliang, am I correct in believing that we've never adequately handled
> > this access pattern?  That there's no known previous kernel which did
> > this well?
> 
> For MADV_SEQUENTIAL, yes, as far as I have tested: it was already slow
> on 6.17.
> 
> For MADV_HUGEPAGE, no, it worked until 7.2. The 2 GiB walk took 1.42 s
> on a 6.17 distro kernel and 0.53 s on the parent of 0b9c0aeba938, with
> read_ahead_kb 8192. That part is a regression.
> 
> Without madvise(), current mainline does fine: 0.6 to 0.9 s and 514 major
> faults, because read-around also covers the pages below the fault.

Have you done much testing with MADV_NORMAL/MADV_RANDOM?

> [...]
> 
> > I'm presently trying to find an adequate solution which avoids adding a
> > field to the vma to track corner-case readahead mmap access patterns
> > and which avoids newly introducing page-table-peeking into readahead.
> 
> I tried something after your first mail that needs neither. When the 2 MiB
> range above a MADV_HUGEPAGE miss is cached and the one below is not, read
> the faulting folio, then the one below it in a separate call, and set
> PG_readahead on the lower one. The fault that reaches the marker reads the
> next folio down. Misses still count in mmap_miss as they do today, but a
> backward walk hardly has any.
> 
> The walk then takes 0.38 s with 4 major faults. A mainline run earlier on
> the same day and VM took 16.85 s.
> 
> It is not free either. With 8 forked processes reading a cached 2 GiB
> file at random in a smaller memcg, it reads more than mainline (medians
> of 10 runs, 20000 reads per process, measured on an earlier prototype of
> the same idea):
> 
>   memcg   mainline (MB)   marker (MB)   change
>   1536M             928           981    +5.7%
>   1792M             729           840   +15.2%
>   1920M             547           622   +13.6%
> 
> This comes from random misses that happen to have a cached range above
> and an uncached one below, until mmap_miss stops them. I can send the
> code if it is useful to you.

Please do.

> I have not run your patch yet.

Not worth bothering, really.  Let's find a fix which uses the existing
readahead machinery without introducing that pte-peeking.

> I also have to correct my cover letter. I said that loaders copying large
> files out of a mapping hit this. I have since tested memcpy() of a 2 GiB
> file in chunks of 1 to 32 MiB, with 1 and 8 threads: mainline takes 0.3 to
> 0.4 s, because the copy only runs backwards within a chunk while the chunks
> themselves move forwards. So far I have seen the slowdown only when a
> whole file is walked backwards.

Well that's the access patterm we're trying to fix, yes?

