Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04067606A680
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY
Received: by kanga.kvack.org (Postfix)
	id 2BE9F6B05B1; Fri,  4 Dec 2026 04:21:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 294EB6B05B2; Fri,  4 Dec 2026 04:21:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AB816B05B4; Fri,  4 Dec 2026 04:21:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EBE656B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:21:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 82582A02DA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:21:30 +0000 (UTC)
X-FDA: 85505757540.20.C851EF3
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6E02C4000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:21:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KXLtelfY;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KXLtelfY;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf11.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376088;
	b=M6/W/uIQW3xMmS4iMYVzxDb/UfyiPEw7YUCH9TYNxKJbdViaQvQiIJGdqGEd9yNjfCcWwH
	JuWHEdQB0cyHF+ZUn6VTF3V9j1e70lOh2sKOO35LupsLhM/LwRrl5oDAfRjEOxAeNgdb+f
	XN/R/DY8yi4F/9KlTse9yv4dqSQaLqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=PVB8K0GJJ7yWQ5QBrM29hwF5D7nhbxEam0IZgQmUOWtIFwLSqOIO64LfiNQncUqqz7koCS
	VeFaFWX1KxrOdbaZf/XLoRPGcb9oKSQjY/9COd/2KyntviXuMb0uOYiTsWE1NjJryjgk2W
	0fiofMjdski8wUOfE96ivYeWB4daDtU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KXLtelfY;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KXLtelfY;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf11.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CDF84380F2;
	Fri,  4 Dec 2026 09:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376086; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=uxdkD+5yomfJd4HPXJTC/dAc5oYTHNJh0//4h/1YUFfDP13S8naebYek+4zkVfFkwQOalV
	xgrB6x31Kdo5aq7dBy0l0DHjE3wGycWOHVM+/aja9JVddBraK50vxSk1ekxsXpa86pYc5C
	39pTreB/7v6JfNpk+u2CUZQRSFtoZF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376086;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=KXLtelfYARU6XQOKBEdeOMkcAc1kGVG2UCPmoEjTilDozBEX/DdKjLgrzAnKmRTUTf5qdz
	Lp6bin+R7Tm7KGBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376086; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=uxdkD+5yomfJd4HPXJTC/dAc5oYTHNJh0//4h/1YUFfDP13S8naebYek+4zkVfFkwQOalV
	xgrB6x31Kdo5aq7dBy0l0DHjE3wGycWOHVM+/aja9JVddBraK50vxSk1ekxsXpa86pYc5C
	39pTreB/7v6JfNpk+u2CUZQRSFtoZF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376086;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=KXLtelfYARU6XQOKBEdeOMkcAc1kGVG2UCPmoEjTilDozBEX/DdKjLgrzAnKmRTUTf5qdz
	Lp6bin+R7Tm7KGBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5050F1352B;
	Fri,  4 Dec 2026 09:21:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id nvDWOhSGEmsLDQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Fri, 04 Dec 2026 09:21:25 +0000
Date: Fri, 4 Dec 2026 09:21:23 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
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
Message-ID: <axKFt-fP6ipJc0Mg@pedro-suse.tail5790ac.ts.net>
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
 <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
 <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
 <axHLt5GiyFV0DvGS@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axHLt5GiyFV0DvGS@linux.dev>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: mmworwkts5ojomg1x66ffzqa6ybdf7b9
X-Rspamd-Queue-Id: 6E02C4000A
X-HE-Tag: 1796376088-540544
X-HE-Meta: U2FsdGVkX18rY7m2BHa1IQKBKTkwKCSw7h8t9e7B482qVdOC5PDmPWNxVTWKLyqQDprZOuYplGehCjrUESerrwL7Vvghb5FfFTDSFnGC4IjxBe3D8CS10tROkFarcfYzlWNLwZsDcpgYpB6W1WYtwzhxFwhHXkBeEf5cH4KvEdHyJazuIM1Ljx5xvSCvd92oGcBdY0I82ICYDcZvJGFnxbs5jOx016JfWgm5GiJiNSF+vv51up0nwl/pSfpc6rySqdawoUWe/AZIkhXg0+TGpraZVp6+zsflYtx3VsHNoLbbG0Z9+MhkMAbf0WaFgUG3UDwe72uZqX804SfVhY62eo9fmHHvvIIMxFBOCic8u+1CHonLU092zvLQCGYohi3Y2aWAL38OWjkut5Ee6Tfra8rwcaDBjY0neO3RGNpF1WKGB5MTBNT0RpKptbzt/iKoFLL2MR9zmj2Lug8JEWVt62hw/ZUkCvTo9cJA7a3KKg1S0wREyWQFxJt+k8m564yKUmeiz3MO9oh3Fdj7gTem0jkD8K8eWkv2dgi2HDp0TgIpalnds8SKJgA8W/Nyquip8DpF+R8B5ONplQ1QuaVc0yEI2QoKi2bcu6FTFpqO4oFVpsqj2/c7ORyGMbqMZ4Pf9+KunBbL0gXPZKxLRBD2D9Gppud6IkhA373HlMe4PcVDeWm1ML/dC00Yw40WE61kk3bsvVRtZ7XL+beTj7kmxYHcPt31xXXu3N3crrz+gK66SriwogtGkHHoeKJ3UE+YhyrE67QOcTi5eHJ06/srvIemAIKoFyzjtZyath7yXjhZonR0RVInL3N+QaJZJEww16SKIT++A3R7eYMOZTTCy/OcyJ8h3GRIG2RsF06btoiLw37l/yLNTPeVPt6HPhgus1ozRxBrfFbLc3cyFcXHwURC92lcF4rhYFssVFUxRj35+oYt8FiDpRxIibYX/meH6mx3s839CfR7Zp0BybT
 0LWfVNqg
 0+RJYiv+zsL3xhzXAVflI3QuDCGHHTdJlsxEh/HaMywf4ly97rvfq5Mx3prZwMbj8ta+6oeMV0TjXk/GmOma35ZzZzL69sAuay8M32on1KS+i/65q9IVfQ01dDr4jPgCWzx6zqWLJLNtgNPKMflo6Jfmb0UIPSiq0xAblQgVixtGbfgKmOAD2th7sjRXph2E0hDitRW/4hCHxtbCOPosdcgiCqYGh/l8aIv+B6g+A5VblnZPVcSbaz//510azPTze7dSaMRzPyrIH0xO4VWVNdhuahnYLj5SrWKu+l6r0mX8+EukzFdmHX2bbAyW5X+gvo2mt1eHIc9VTDyDM5tsP8s+vk8+c3JuHwRDcQks5QFw8YW+BeyYxsWz6KopyK7KHrc+WG9eWUeq+taS3OH24SUnRc2dEyQ4zEmjk9mAL/uzkW1vJnWocHQ6cdVechHhmWQUzeeKt3EIq1B2RUjO5VD7haphJq6rMlHKnEF46fqlIVDcpCElkGUWJCFgKFgQwuzoNhQH20D3TjjK3G6T1ib6iWQh9NjTQa0wv7sUpg9O9GzDbgKKmHehtsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:07:54PM -0800, Shakeel Butt wrote:
> On Thu, Dec 03, 2026 at 04:36:31PM +0100, Alexandre Ghiti wrote:
<snip>
> > >
> > > MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
> > > idea (from Kiryl IIRC) on my post-LPC list that splitting off these
> > > hints onto a separate tree (freeing us from VMA splitting) could be a
> > > good idea.
> > >
> > 
> > I thought about using MADV_NOHUGEPAGE indeed (and all the other
> > madvise flags)...The hint tree sounds like a nice idea indeed.
> > 
> 
> MADV_NOHUGEPAGE takes mmap lock in write mode and malloc implementations are not
> keep to do operations that take mmap_lock in write mode.

Right, that would be the point of the separate hint tree. Though I don't know
if the maple tree lock would prove to be a challenge there. But we could
definitely avoid the mmap lock in write.

-- 
Pedro

