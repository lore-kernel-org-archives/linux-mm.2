Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E7B4606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gA9xdAXD
Received: by kanga.kvack.org (Postfix)
	id 5F9A26B00EF; Sun, 13 Dec 2026 23:05:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A9EA6B05B1; Sun, 13 Dec 2026 23:05:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C0356B05B2; Sun, 13 Dec 2026 23:05:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 26A7A6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:05:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 989BD40252
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:05:03 +0000 (UTC)
X-FDA: 85541248086.20.156E3F5
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	by imf23.hostedemail.com (Postfix) with ESMTP id 84E55140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:05:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gA9xdAXD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.113 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221102;
	b=ZfgxiR5b65P+6gYx/Wj202/qygS+U88VBuD3bdfJahcgRNao5DoOxw/rgzMKK22QPeJVln
	Ut3OI1r/uqUFm/bncTUCiZAiOapw8sB+gbTuCk3uCdvoSFArN2zgslc27Swj2X2o0eN6rF
	8XorhnC6Ds9sqqmQ9fooEik/ET+utpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h8WMS1Rfgk/R2VCynUxuf2xIbBtQSVQiujhbd+VrOv0=;
	b=5hAb+AMmx4aq+1Q4Tc2kDMeSWBK1U9KTV7eOTKkYO6rrzNQyG6l3gD3taLCb/qNAoWAOGy
	A5NWYxQ/mtIKwIsfE91CMwrTAg88vTDyW8WkyBPJ3rdRAr+IuIGe29e8F0hYn4bFdHyA6E
	dYbFYWtg0sxTQNL5tXy2WhksGnILUuQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gA9xdAXD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.113 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XGg0AzsQgTt1hTLxyK7gyjBZvU65aHhNrny4mYWlI+Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797221100; v=1; x=1797825900;
 b=gA9xdAXDIUggPHYdc8mb/EVnVJxG7THHn0jXWc5sC7PX6JbRRwWfoSMA0UTYbUWm2XpC5m5G
 ij74dCXqbNxWGpqi0arclLS9xGFXBYPwlX5/GkX6RU1zckNP8/xh+DvW+kgJMKC849fO8oFx8Py
 f3Z3RRNqeqilCCcztF6u+MAI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id c8da34a0700a056d;
	Mon, 14 Dec 2026 04:05:00 +0000
X-Mizu-Trace-ID: c8da34a0700a056d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 12:04:52 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Hao Ge <hao.ge@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax9q5EhIm12jEM0_@fedora>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 84E55140006
X-Stat-Signature: cpg53z48wp539yqoyqm9ikokhuajqd5r
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797221101-790893
X-HE-Meta: U2FsdGVkX1/ARCaZc5apUhJjOst8c+ZIScZw2ojb5l0qftJ2QCkHp3Dzc64C+9QFYiiFLETrriFH4RBiiSQ7jiS/lysaaQ+nhSLX/tGSTrkUjLag/9as+PvdP8ufXd3K+gs25UPkRV+U9l5aQcvCznB0c/uASoPrdfDLJ2OCCe7sMpjw97Fx9qrK4RFH2U9oW4CXrZg2evBWg5OJxUQRF/8EgF6FQxJ2P+szqOjYjCJYWd91MzQD6rQUYMQGOAFJtQeNw5w9GY7zK8Yelwt0EapmM5wv6lHsNIm1Q9zgEauDHU1GW8ctKlq+voAci3aaLgkLSoL/3+4i63zztPJ9cpJAjINC/VZmQHcdzZqZ21kASLqGwVv7pg8OCpcZDGXB8NeOlMBMvLUVxNcDT7Rb1f30ZX/UKnZzpD6ubNxjO9N/lLnHhEPF1KYVo3xCvg2oWCAKA/2D1AJwSLImHdo15Lof10Qb/GkkDquPPkzKn0XXu2yBcy2yToMLn00eoQzzrjq1QiEKwQUrdbdZjea4RP7F6NCST3HFJ7gD6wj+FUPFjuEpzEL8g+Cmm3eB85/lHDXwbPAL6hCS968+DSV86lXFzdx5RChBi0c6Hfbz/mlhrS+xW+j3CdJe5cWNrPJhvWdEGTo70v7eMrQk/t7w6TYiYs99uQ66BhwFRDaOvnWfbLT1mb+bjMO5H71QWrnqoRUzbQjtF+9xpmpPJOL3rMVlEriVb1dmMuDHYJiQXsRuyq8XxTenQPrwRY6Zgruo/RX5iTnq0Sf7E4Y4eWTHDDOyNsTLV9zT702HyyC6mkY2LmCYiqQHGlgnSDyovswssstnNsVWcWh2EZn8ZYpWTqYseAyjQ7Y+3gV5S3dhkktJ4H5DYHMYG8T7czNDW/UwUDFjtVtIHLPL3OTAGKsuqQqhiYk2O0nmorOvgWJB6LlWPCWYLMrUo6rO1y0XrUmfPJsAIeO/Spj2Vz3F6e2
 3jcFyEJR
 qNyqw3/aonBmwaL3/XTAmzaYs2mZbKN9CUs+gG56mjoUAcIj+K6V851OAJByENhMx58Yfe/+H+HCIR/rHOkQQrkC2/eKwD7iNg6Q4MeN+Ib2s+xLdpaSoyEHBW1iq7C3DoD+UPg7duhNf0xo2OoZv1bWjQZBWwHlLMYMoKQ5izaGCJ6smYQ94CW8BImN/wOj054ilEqkrLzrGwXDsxirsSK+h128S/32Khf2CycDCXnVv4zezII78MYDDA5mj6m2od/AFwcmWtGdS8pSAanAoIxVhh6THXF3l03HoBy0pkM7/ytLdn2JTcPgeR9A5mhPEydgsir8JMedP+MWxxtfgLIYeHlAMJTKU7tTvqdwCqdOwFF4KBxiTFzCKmxtcjJ2T5zHuFdPHt/gwqIka2Txg4cuzf3lEMd0V2GYcRJjX+UaKEPIiITEZSTxUtba9776Ltui+SoXs8u6yX1+OONsvZVE2it+9Wv0wc5Mbdz+5cDhy7tYYR1anrc5ZJv3RrrJ8aWbp9mhEKfoUHcZ+lxCPPl5RuKt9u/qQNojUTyoXd1BEdlPi1J3ddBHYWOkSFagCOctk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hao,

On 12/14/26 at 10:09am, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> > __vmap_pages_range() may fail during installing PTEs. When
> > __GFP_NOFAIL is specified, the attempt is retried without
> > clearing the PTEs left in the previous attempt.
> > 
> > The problem is that, next attempt will trigger a kernel splat
> > if PTEs have been partially installed within the mapping range,
> > the __vmap_pages_range() fails and the retry loop never makes
> > progress.
> > 
> > This can be reproduced with a map fault injection:
> > 
> > <snip>
> > ...
> > WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> > CPU: 33 PID: 2091 Comm: vmalloc_test/36
> > ...
> > <snip>
> > 
> > Fix this by calling vunmap_range() to clear the mapping, flush
> > the caches and TLB before retrying.
> > 
> > Cc: David Hildenbrand <david@kernel.org>
> > Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> We are still discussing whether __vmap_pages_range should perform
> its own cleanup on failure, right?

Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
the caller side for this fix.

__vmap_pages_range() has two direct callers: __vmalloc_area_node() and
vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
would change the shared error semantics for all of those, not just the
nofail retry, so it needs a separate audit.

If you want to move the cleanup into __vmap_pages_range(), that's a separate
refactor and should not block this one.

And besides this is a real issue, even though rarely happen. It's
reported by AI, David collected them and distrubuted to maintainers for
urgent handling. You can continue the rest of your patchset.

Thanks
Baoquan
> 
> 
> > ---
> >  mm/vmalloc.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index aeb1cd4a5385..ff04b4581dc4 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
> >  	do {
> >  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
> >  				page_shift, nested_gfp);
> > -		if (nofail && (ret < 0))
> > +		if (nofail && (ret < 0)) {
> > +			/* Remove PTEs before next repeat. */
> > +			vunmap_range(addr, addr + size);
> >  			schedule_timeout_uninterruptible(1);
> > +		}
> >  	} while (nofail && (ret < 0));
> >  	memalloc_restore_scope(flags);
> >  

