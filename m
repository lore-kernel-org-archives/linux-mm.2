Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8618606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/YQrz74
Received: by kanga.kvack.org (Postfix)
	id E39916B00EF; Fri,  4 Dec 2026 08:12:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE9D06B05B5; Fri,  4 Dec 2026 08:12:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDF546B00EF; Fri,  4 Dec 2026 08:12:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ADB976B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:12:39 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 46CA81203DF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:12:39 +0000 (UTC)
X-FDA: 85506340038.19.6FCA269
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id AA22D140012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/YQrz74";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389957;
	b=orBei2c/9zqVjIPYNPdkdySnc+50L4048EIkQe/Y6rbtofcOtN9+oVlDLmjsEU785B2Vbl
	4vwyx48xCFetEON2RNYM5bmMaIsgc3UJ6DfKbSyFmw6/MBZyLAWwoCIhzo0kgN97F+bgPs
	oYVJXaGbCSZmgyyubD8hXsH9Ebo36EU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k25L8MeFmrutFXizuhkt6gnrpLU94U7k2xye3O6/GiI=;
	b=ZJ1tBKIrQ6UWQ+X2efCe3bPW8wVnFM53Rf6oGSaaCKniUHz/mz1TatVOOPvJ28yaCALFEN
	5kIxje+nk1B78gmt+R93+ASjWdGUzi0I7Lu+88Wr6v5jttNXkJk+zL00r8vZiQwOpmd+qz
	dfIjBsr+9qvy+jpgEj8tohwfqTRQcnM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/YQrz74";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDB2F454D4;
	Fri,  4 Dec 2026 13:12:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D74D1F00A09;
	Fri,  4 Dec 2026 13:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389956;
	bh=k25L8MeFmrutFXizuhkt6gnrpLU94U7k2xye3O6/GiI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S/YQrz74n+fNIVryevuhRhugAkWl/YPU/aEdBznTB9jsF2CMvOvLAUDYOTzD9Svpy
	 mPOYtlAkq+YzePP+cUSF+LfGhBpkH1KM2T1mDplb2ZEO7wlJRFGTWSrdJQKOoW1E5V
	 1aZ0G5T1Z40cprZqX4qcZmy3Euw84pMqRtqHjQ/8+UHZAjcCWW59MXC7+EG3ib3JWw
	 ocsoH6Zts69OkXef6haVPrOr7HvMKoja0cGmdWC70DPSHOeLj5JaP8ZxBe+DWA3RQf
	 c0/KjkOhu7nyUajc6rc22s7Rf3IqqNPY7fSE3WVCS0qv+iZ6IFG9Qt51vs/4WvGCZC
	 v9uZSxTOWRogA==
Date: Fri, 4 Dec 2026 13:12:34 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, akpm@linux-foundation.org, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, jackmanb@google.com, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axK6nSmiF7FYG4kM@thinkstation>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
 <axHjfsDZpq0Oj3-W@shutemov.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axHjfsDZpq0Oj3-W@shutemov.name>
X-Stat-Signature: ukwhtnrauyo4zag7hdsr3pmiitb7iasf
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AA22D140012
X-HE-Tag: 1796389957-872338
X-HE-Meta: U2FsdGVkX1+q0gxT2G9/nH7NxLvUyZjXewjpsJrpDx7NRoTpDXfMQ+jQWwRupwIxxUJFDsi9xtmwWJDriRnD+i1zUOOHGzbhMKu7YsnsKpviLMVTOPKenU2cVJGzUojWjTjfqKa9AYjgvMAYAGE6VrckoCQUbdfPl9jBMV5s1OsKFMyi2FgGMtAvWVTjyqRQe5Nz17mCsQ+pNrLQwWKTsNqAeM3ClJoBEw4LLcgwmOA83LOp4lCDI16p7Gmi4er3oE6ekpVBQxDJ3c1VNINVtYzzKVIvYvVnc2ow8GhdZs8r6fTnsRx6GIZ/ONYhxBy2b9Cemi46GLZIynGUi6zVnu9/21WTj2Rv4nN6xU4KiNHeDImVjNh9vjz/wY8j6LU78zsNxFDWcPq6VM+nv2NBdBDpX1ibvIiMFS3NXYcYfUDy9Kj61eKU+/pGo3UBSbYRS1Bu+HSQnKUSBe3eQlYRIKlhmlApxdvxESdqzBK8yM5b9CVAE+gv32G2Re4gQuiE1dCuRvWRS6FQQEXa2vkx2oWV+NFEd5z3Q9SaqRSXH5nLqc7vjRY9JQE3T+cGpzuaZN14XsQ7SWAHEFPrv54wETKTJzqjA1FrNOHuNDYGtqn/Yu6iNM7MSFZCsBb1+J4e8z8VPIzy5MqgieKl/EsbzODqo5NdYGRpnsSgKeFEhsLPAcp2rFJIkaq6s5F8Zacf+g8IhCH08Q5cluTRPsfO+t9wmljpEZ+q5KpSrQBDxjMxCAtPnxJDpgnaSTsaBkjUq4AgCB1mCqJsOuHSZ8ddQDxnSeKDTRUqOBmJL2T4Lqe6acfb+4RFoPtELIoUmX5xQ1VMSm8ux1wjZQW/pQ5jAr6k/0/RwEVjJf1ChR5o+0UcmdwKva9tZi1JEJ4UdVSNhc20fbxNOMgR2UhyCRBCLAD1Y7KKrWOQSi/aH4rCCOL32Ue33XYEA3xUy9gkldg57/6wO8boSHUMYe87x5j
 ql1h1y9u
 FvH9rmYJ1RSWNUdMMEeed2oZZm02bDhjZ5YnqFPtDKJrZcEbgiv8/Y4g9CA60hQvmAeb/K3RhPL0QTn3x9GpgYO6zi5C45jkjM2fP/E41Xq37TN+PKw1SJKOFci06q9UIqAGfzfXb4wByOGK+a5bu2gnJ8FDrAWseuNiE7JJzCHKDnx69sZBAJcF2VTllHo/XsYHyEfI8P5FOnKIKx0y9ZhekWm5IvAHFbCv091ukwujHx7LV9Z0zkAfaIUFMvmyoOd17kZehwNx4TDMQSEgssMGjOIlspyyQKWLaLbrMYaRMHKXPrunz6w5DddULGRXdKiC95Gh5ViQH2S8/PhgtSsfe6y3fwQcSisFxu+zFT4soSNgkTNQSNnwZFCimx6lrmsgUuQY57AZNFszyM5jZE7QrbPG0CAuMPHjiiYZ6Mj8dD/9tx93m1mE06+ttN0gsIMLrEFo1jXIzN/Y4ocFmXrlDVsTxmlxFtan78m0ZTpWM+IHWKIBJdOufVWtst01JenlewYc3H+FsCY663qNfHMShLJJPqlb6E24iJIJ+vV30xxnkjE5sGOBRRz0Gpq8TRkdEx7gES/CxulLbLDvGoqZ55zDiY2wd7Ke2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:05:24PM -0800, Kiryl Shutsemau (Meta) wrote:
> On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> > >  	bool can_retry_reserves = true;
> > >  	unsigned long alloc_start_time = jiffies;
> > >  
> > > +	/*
> > > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > > +	 */
> > > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > > +	    !(gfp_mask & __GFP_THISNODE))
> > > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> > 
> > Does this apply when the order is not costly but reclaim_compact_order
> > is promoted to a costly order by defrag_mode?
> 
> No, the check uses the request order and the promotion happens later.
> 
> I think the question is whether, under defrag_mode, a __GFP_NORETRY
> request whose reclaim and compaction get promoted to pageblock_order
> should skip direct reclaim like a costly one does.

Yes, that's what I meant. Thanks.

> Such a request of order 1-3 currently compacts at pageblock_order,
> reclaims at pageblock_order and compacts again, then fails without
> dropping ALLOC_NOFRAGMENT.

which should be avoided given the purpose of this patch.

> Buffered writes to a block device look like they hit this: the bdev
> mapping is GFP_USER, so its large folios are unmovable, and
> __filemap_get_folio_mpol() steps down through orders 3, 2 and 1 with
> __GFP_NORETRY. With this patch the costly orders fail fast, but each of
> the three small ones still pays for a pageblock_order pass.

Sounds like we'd need a follow-up for this?
What do you think, Salvatore?

-- 
Cheers,
Harry / Hyeonggon

