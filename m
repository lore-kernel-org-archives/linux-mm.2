Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61782606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=d9sRBp4l
Received: by kanga.kvack.org (Postfix)
	id E4F7D6B05CC; Mon,  7 Dec 2026 16:12:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2A776B05CD; Mon,  7 Dec 2026 16:12:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D64C16B05CE; Mon,  7 Dec 2026 16:12:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A4F446B05CC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:12:20 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2E2F840AF5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:12:15 +0000 (UTC)
X-FDA: 85518435030.29.98B7017
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4BEE74000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:12:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=d9sRBp4l;
	spf=pass (imf12.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677933;
	b=GCKd+uCX5JUPJ+7H20yt470s/ihCvs8DXAAw5ekrQrO+lms65JsmaKcDbxpBtGr+KIfVLx
	YWCf1X/48I6gwaQ3t064ku996MSZten10JSW/spInZEMsR7kqEH2S5xEoA5YB6T4GciOWF
	YgcqVlqUQh+yq29zxk8enwzqRNDT86s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hpxp4nRT+iYeOI9re4HmcvtVUaKaEpk/VqcWKRsEI1I=;
	b=EPG5vWeW4Anrtn6zd4Y2eYZkPq9Z5ZdMQAHuPZkduDS26Ji+2J32of+WcVH+Iem/mSSmHE
	nMC9TUAoaDoj5XlKOPYivRf4OM2wNGQjoUg0Qi6xJeDoC8FTFW1XfEUPs4spstKg7v5YeL
	I3IHWQM4WTFGaVow/Rp6YgSW2lP1Lbo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=d9sRBp4l;
	spf=pass (imf12.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Hpxp4nRT+iYeOI9re4HmcvtVUaKaEpk/VqcWKRsEI1I=; b=d9sRBp4lDu/t0Vlg6m0lAFpDQz
	Op3y9g+lSMNaIschAieHjgNloIc2zc9ceCeIgWsqtShleUWioupXCyLdaGM9EY0egVBUcQfzq9I/Z
	FU0iCxiWmyu/8hQTzGD2mpFqpBePYSWKUFY3YmcQj77LEqnSdp2wAA0dly0yBVJcHk7k4tPIRgLBx
	7OjWxAdfgP1oLBmLX3mIAo7aTnYzTz35iSCLNJQloOdant14Taj0WZ4ihTMbc10QGT1nmMVpPjytb
	anWzdrp7d2v9Xbz9OSoZDHIpC8eenukBuzuAiPB/eZ/k0hpWVMagWgmaCWFoF3UHTy64z+bff1MAM
	1mJwkobQ==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0J-0000000DaAT-3jqU;
	Mon, 07 Dec 2026 21:12:11 +0000
Date: Mon, 7 Dec 2026 21:12:11 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Carol Soto <csoto@nvidia.com>
Cc: jack@suse.cz, akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks
 below EOF are uptodate
Message-ID: <axchK-QQGFwEeB2X@casper.infradead.org>
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <axGf1SvDeY8TGboC@casper.infradead.org>
 <cda86b75-dcd8-4958-8f8b-af89d0fe8133@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cda86b75-dcd8-4958-8f8b-af89d0fe8133@nvidia.com>
X-Stat-Signature: 76yzhxmbih76a5u34hnwsh9spwcpdjyj
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4BEE74000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796677933-66135
X-HE-Meta: U2FsdGVkX1+l8e9iZtw8RfQi//l0O/jAP2Ki6ygPH9PzNFSwbsJcsmt4JvNA5QCGJbge5nYaYqXZLlVrxy3GSxbv95X/fS4tkVwSybHCVYWiRi9ksmVA7gINfZfd79rbrk6H1MmXf+UZ6zLUPq++8MdWLlCWk1z74MZkCVAiyK8Fk2VO75PIHbX5Hf63lcgHi1YKsPhI71Z8QU3cf9Kfs3J6ysR9v2bbQbnQegVcayXHHbx/wP6PqtrlsFPhgGKigcI0A9fDHDnLXjhLLp5Bs7dgdvCHNLf0zkjKIYl7/H10i1TuvGGGQm3QQCIeRevgyGPXnn5EZl3YmubOM50iFS/2P1csJbGe5zOFHA1Pe/AqmeP9OGOKegzVey4NMjLY8/vaJli+W5KmoUUns2EjB8rlNRkHx7Dna3NKIr6WU+TYfSyXleIQMX/avteTZUe2lPtEYf0hIbmt1yNB9L1NNf+gUoOOJviNIc3+Cf+m3+Qz64AjaUvsX3pa+TBo3nkns/piBKoYd+BaAV6VNtgxBXOzsqyhT2C/q6Ds+p0cVFG8w5zaSoxmun1GpmJ+1A8dVuqfKfZOFlroz0CYHOrRqReqeuz2XTmt9OXX6tDGzz3gw1yV9UzwXrvsGXpixPBST0EW9/VfRX37xrw9ieQDSTTLAynTTCjGDphtoyoucs3z1S/jJI3TUbbB2O8u4pV/9ZOtdR1Lk1fYOYNNn5Sqyj2m1Gv9HCLnsxw9Saywbmsw2O9izgx6gRyRsHDz+w5mWN4T+JokdF1wN1G4LTUEggwCSW0stp55hI994Hh7NgezwBXz+6VNZBR4Rd9wOLti8ysZfDXFMabbDVhPzbD73MSsExIKe0pmzBXbIgQFyq2F4ZXhQWFmpFYa+qI2mKT3wbluy1J6B96lirFS1S/jl1vrgrAtyRdExSEop2PXcAFJWxrMuEPDt/feppqWeHsvQm2LvOD0OHIxFAWEYqU
 IOg1dCm2
 VvSI0v4L9aIBV2eeeArXM8T6vhxcx5fp7YfEOi810n+1fwJIccajdWBnyFgSEf9Bj9j7L5C3SrD5aGEy6Hmw+ZmR3wWtvXvi21XijeihkShZLr3K0BoCXwCaKOghrkwL/zjF8f90Lqg9i03H0GPuhN2txen2MItGaT7V3jZ0Y2zSLrPqVVJ+ND+VqMAEA66PC4kLPC9T4shHX3km43iKdV2+HB9Ol+IQZCIQ7K4F31C35hOr4aOkOZUplbXWdyrKQ/G9jHTeEa2Z1vrcL14zWMemCmmyn9OEVA+DIGgTd7Xbt8i+YgmgHe224zk7kexTgO5QphdO7bmNqKX4OrbxGO9fVlTgkexFWbtI/IwYqHBgAhgvHy0r+5DgWJmOLPqa5JuqP+6RegC8EWtx900lmgcG0Ad0Z/TvV4mmemMPGE6rlWJ7XOIRy384ilQJOeVyNbtXeqp//vHxGgN4tfpa2nc0RqdvhfQgcz1J4A0QUTMait2U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:26:51PM -0600, Carol Soto wrote:
> On 12/3/26 10:59 AM, Matthew Wilcox wrote:
> > On Tue, Dec 01, 2026 at 01:21:40PM -0800, Carol L Soto wrote:
> > > When a filesystem block is smaller than a folio, a write that ends
> > > before the last block of a new folio leaves the folio partially
> > > uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> > > clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> > > file is such a write.
> > Thanks, Carol.  This is a really interesting corner case, and it's a
> > legitimate performance prblem that's worth fixing.
> > 
> > I don't like the particular solution you've chosen, partly because I don't
> > like spreading the 'may_read' information into the helper, but also because
> > callers that set one of these flags are supposed to have a fallback.  eg,
> > io_uring will use a helper thread to do the read_folio() call.  So if
> > nginx switches to use io_uring, it's going to see the same contention
> > on the folio lock because it'll always take the partially uptodate path.
> > 
> > A solutioon that might be worth investigating is marking the folio uptodate
> > in write_begin for the special case of an extending write.  We'll need to
> > make sure we always zero the post-EOF tail of a page before it's mmaped,
> > but we already do some of that to handle shared mmap writes beyond EOF.
> 
> Hi Matthew,
> 
>   Thanks for the suggestion. I tested an unposted read-side v3 following Jan’s approach, then a separate ext4 write-side prototype. V3 retains the nginx benefit but leaves the slowdown in the buffered io_uring test.
> 
>   The write-side prototype initializes unused tail buffers for writes starting a fresh folio at or beyond EOF, leaving folio promotion to the existing write-completion path.

Your description of what you've done for the write-side prototype leaves
me unconvinced that I explained what I wanted correctly.

When we do writeback of the folio which contains EOF, filesystems already
avoid writing blocks which extend past the block containing EOF -- they
have to, because there's typically nowhere on disc allocated for those
blocks.  So it doesn't matter if those blocks are uninitialised.

Where it does matter is on page fault.  Mapping uninitialised memory
into userspace is obviosuly Bad.  And we can't limit what userspace can
see beynd EOF.  Fortunateely, POSIX provides us some guidance here:

     A  file is mapped in multiples of the page size.  For a file that is not a
     multiple of the page size, the remaining bytes in the partial page at  the
     end  of  the mapping are zeroed when mapped, and modifications to that re‐
     gion are not written out to the file.  The effect of changing the size  of
     the  underlying file of a mapping on the pages that correspond to added or
     removed regions of the file is unspecified.

So we can defer zeroing the blocks in the tail of the folio until the
folio is actually mapped.  And since most file folios are never mmaped,
that delay can be indefinite and we actually end up doing less work.

The fly in this ointment is that some code may assume that a folio being
uptodate means that all blocks in that folio are uptodate,  For example,
the iomap code contains:

        WARN_ON_ONCE(ifs_is_fully_uptodate(folio, ifs) !=
                        folio_test_uptodate(folio));

and that would need to be fixed to understand that we've changed the
rules around folios and blocks that dangle beyond EOF.  There may be
analogous assertions in other filesystems, or outright assumptions
that don't involve assertions triggering.  For example, buffer.c has:

        bool uptodate = folio_test_uptodate(folio);
...
                        if (uptodate)
                                set_buffer_uptodate(bh);

... but Sashiko seems to be pretty good at finding these kinds of
assumptions.

>   Results on arm64 with 64 KiB pages and ext4 with 4 KiB blocks, using rc5-based kernels:
> 
>                                 Unpatched   Read-side v3   Write-side
>   io_uring short-create (M/s)       1.970        1.746         6.355
>   Short-write call (us)             1.862        1.753         2.303
>   File lifecycle (kops/s)         113.463      117.391       110.302
> 
>   These are medians of three runs. The io_uring test uses 32 threads reading the same 1280-byte file. File lifecycle includes create/write/close/unlink; the write-only measurements perform no reads or fsyncs.
> 
>   The prototype improves io_uring short-create throughput by 3.23x over unpatched, at the cost of approximately 24% more time in the short-write call and 2.8% lower file-lifecycle throughput.
> 
>   All 80 targeted correctness checks passed, including short/failed writes, extension and mmap cases. A separate probe found the EOF folio uptodate before the first read in all 30 fresh-write cases.
> 
>   The prototype is deliberately narrow and excludes existing buffered folios, encrypted/verity files and data journalling. Would you recommend pursuing this direction? I can share the prototype for review.
> 
>   Thanks,
>   Carol
> 
> 

