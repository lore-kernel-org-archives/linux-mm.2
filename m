Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 216AE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp
Received: by kanga.kvack.org (Postfix)
	id AED226B098F; Thu, 10 Dec 2026 16:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9E3F6B0991; Thu, 10 Dec 2026 16:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 965E66B0992; Thu, 10 Dec 2026 16:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 741226B098F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:13:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E37F9120831
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:13:00 +0000 (UTC)
X-FDA: 85529323320.20.875C0E3
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf29.hostedemail.com (Postfix) with ESMTP id E02C4120013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:12:58 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KimNg3Lp;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KimNg3Lp;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de;
	dmarc=pass (policy=none) header.from=suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796937179;
	b=YkkmGM7dM0tL7hoXEgRjZTS4yLaVpeotoRbQblQ6waNLKT9os4RhUDYHUUMPVes5GMfIQY
	BVyyAPKITlSAj+4kXiIdNKWrz7Jkeb/ZipY1aJQJDBIQkfFATsIO3C7CkobTFlQ1QkSadC
	khGF0MlH0SftBnS8E3b9WWsRMdbngSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796937179;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=aETN2wgA1tAACKRoZ66yAngiPBPY8PO3se8i5Sb/zq/8G9DnV+iHS5SocE7WwW5mPLV2xG
	aOz/4NE3Us/eet1+g0vOZMYiVRdIwY9FDOaZ+ggWQVVJOP8n+PO6grhaNJmrwaS9EfW9XW
	r5MCk0zC4pTaim15VcnOHuQThST0Leo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KimNg3Lp;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KimNg3Lp;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de;
	dmarc=pass (policy=none) header.from=suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B9EBA34123;
	Thu, 10 Dec 2026 21:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=C9uZmlE5xOo+hNP/14djzgHBHfvQ4pS75PuwZQTS9+YRxj3cikMXXc1K3grj2qxz1sMwh4
	U35cdC5CWppCrK9//WcGoMNhezB5rMvvXqUx0emk6gGUf7j7LtPJpxOOx5HmnKF2izl7Zq
	EjDVTLmm+1wETOh/mjSnTTNmicXv2bo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=KimNg3LpqH5cAgnEUFlL9tP4TDdF5hb2E6ywxcH8yJn+L9qvtp30l7wirdH2L6DolngyP+
	46Am5CXVjIU5H2Aw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=C9uZmlE5xOo+hNP/14djzgHBHfvQ4pS75PuwZQTS9+YRxj3cikMXXc1K3grj2qxz1sMwh4
	U35cdC5CWppCrK9//WcGoMNhezB5rMvvXqUx0emk6gGUf7j7LtPJpxOOx5HmnKF2izl7Zq
	EjDVTLmm+1wETOh/mjSnTTNmicXv2bo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=KimNg3LpqH5cAgnEUFlL9tP4TDdF5hb2E6ywxcH8yJn+L9qvtp30l7wirdH2L6DolngyP+
	46Am5CXVjIU5H2Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C800413682;
	Thu, 10 Dec 2026 21:12:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HI9qJ9IVG2sMGAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 10 Dec 2026 21:12:50 +0000
Date: Thu, 10 Dec 2026 21:12:48 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
	linux-cxl@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
Message-ID: <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Spam-Level: 
X-Stat-Signature: 4hoztanuho8zhg697bhi9hp4opnctwtg
X-Rspam-User:
X-Rspamd-Queue-Id: E02C4120013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796937178-853569
X-HE-Meta: U2FsdGVkX19rVsMM9cXNQDzzDP6z7P2+aGcrGZ5g8jdH4ss5/aRDTAkkDhxMWWNOpt/1dnnqYgag2ywMEDWuMVP/le7E6i6ufkG7xOSZagkfanKnqMLYda6+kCoVInj7Sv0y++yJlfdZ5RXFskY1Tct3MUGuTMNe77dWYtKU8MIAHB5pLACD0DnRTtb5SX1EXZwdrV8CNMHf0s6gO0ctYG7TG1mK180gHvSMw+sPZnOJTcslvPoS3gy+lXZx3ROBawqBePPqJS1Ij/Fy33cfduPmiVXTh/cIZiVqJrKPyLa2AcHKQpvtkMXJBguS5eToqNKGMzSdyMmACvJX1381lVoitqAgYemyTBz0OPYLiAD4aY3YjwE6VQN6Xp6dKlweYz5HPxtd/hlT6qXAX2pyVJ5F7F1sjkTmwzJilUXrHv5Q2oS/c9bdvAGMbhHDwhdQph+GBtcjVsjpqaUeHsEiIYH7jgCvJlvlTzZ3SHR6durZLmLx1tZh1Eo5fKET7X6+sCjTdh+QmpY0dqFC1w8OkN5X50F4OJ35jUR+R7PLnPVovVbNln8XgzThZPhqqDzDdqT2xGGLk/VJGsqr65tIjM+yY3nCkQU5uZs9u27o4dzqemZ/B7p2CiQHknXT4RmOAIkAqSdIDOlevTzxgf5iJLMYk316+vMfhStunRamseWFSwEcpjtbKOHGCl9l7OD2BEk+n2RLzl4PF2n60TkzUt3MKjmFOSXfsXT1H++5cIZtN33kgWBZJN6OWzkkXI9T3DdlVpYkYANu+sEXitk7LZFP6oofNOK7dtMSg4wpEC7MB+UhvbxSNlCpM2ZjEWBqHi3Ur16gOJY4VhG+mdHBQTEOVo0qAN6naHRtfft6+MIxhU7yBkyKqLI3WdQ/ZJYWJ6eC+T4JWlEjn9db/Yoxw0EjCNnWJ7x57FebliZXOCyBffeJs6aqsWNslPl4HhyUEsAAXaZTjENAEWeq8zT
 w0FGqLwJ
 h2D4CL+W38c+r0X5xFf7FnErzhQ0u3DRuQGAaQ3ty+2wdBpZHlbNQNZtn0lCAVPwkJsbRcO9VXgJN9QuXaMnCM69ZzEjry2uif4UfvgiDEb2B02pqQSrj8cOmkDTMp2ycYWx3z0tyICNvxKOkKZq81cb6cehE1Tjc8T4/hcnukif2qsrhETyIQIQDbrXXsM/Tfvt793Dou4Oajt29aroV1PimOndlH9ohgf91Rm5vQCfh/xwoo3iDoo6sw0lomvki7Sz3c5UgeJs3yrLjwUxjmTYFZ2IHPHRxNlO7yUMT3ls5f67VmqQOcadpwh5U5PoPl11oJnqfbRn/sYffO80U0s800ErFi50Aa1Wovcosx+H0nFG9qke61noQF/x+nta6ObRm1EBQmMBPZbybu5UZ6AXHqX/JwnvQfdGYUzSjebpIcnRZLRAHrMwsutK/V7Y1UJ97u3be3hvoD3eUTRjTPbwEwhJk85mCkQ2RF2T80JX5vCUXRQXor3xTmtVNQNtanfmsqRujhZ7pH/sBkwzrYlI3Md9Hgw3opYME//ZDBhW3HqPKtXSjWXcINA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:20:08PM +0100, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.

Ok, so I should probably destill some of my thoughts, and our off-list
conversation about this:

Mainly, I looked at gup-fast's try_grab_folio_fast/try_get_folio(). It felt
weird that we do so much speculative work on these folios. But there's a key
fact that makes this ok: refcount never overlaps with any other member. Even
in cases where it's a tail page, refcount will be safely 0.

Could this ordering be avoided? Yes, possibly if e.g. you had tighter pte
checks in GUP-fast. Essentially something like:

	pte = ...;
	page = pte_page(pte);
	atomic_inc(&folio->refcount);
	if (pte != ptep_get_lockless())
		atomic_dec(&folio->refcount);

where you minimally touch the folio, don't require snooping around weird folio setup (the
whole premise is that, if the pte matches, you've definitely observed the folio setup; if it
doesn't, you shouldn't be touching it).

But it also doesn't fix every issue and it's flimsy and invasive to other
speculative users.

Anyway, many words just to say

> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de>

-- 
Pedro

