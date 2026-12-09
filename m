Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35344606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8pAxH7w
Received: by kanga.kvack.org (Postfix)
	id E40C06B05B0; Wed,  9 Dec 2026 11:32:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF0936B05B2; Wed,  9 Dec 2026 11:32:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDF066B05B3; Wed,  9 Dec 2026 11:32:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACCA36B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:32:09 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 31F2A140468
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:32:09 +0000 (UTC)
X-FDA: 85524986778.17.86702C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 929BC16000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:32:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T8pAxH7w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833927;
	b=WDEwr4eF/1UMqj1MrMzb8w6HZNJaC1hBwx7sSWhUway0Nfu8SYAJNuIo9fMzz9eVsVaIba
	XsqsRYNLnMoh7xHUrPlQsOSKeMRBxUgaagVE1NPwaF62HhhG37dWLoSdW6gtaKb0g+jamF
	mJp7KasclDMZ8rcv9ssc3GRJeTImUj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833927;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F4v7L7tm4syVpeXVpExDXujU5IeQt9mRROizP+VFfwo=;
	b=oV59+EClli2u+qVXGoAKg08C7q8cikspx5Fr2VT8ThPA7Hr3KmOsWlWmpOYN6HouiH7VMV
	19/fARCcwni9hPaV4CqvHaDXOmUHM4cstPJxM5EhsXZvC/dW04DsrTJHPfmBWAgpepG2rH
	/3GF9OGf/ylMMbGaXFRaUwF4hA1KCKg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T8pAxH7w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1453D612F8;
	Wed,  9 Dec 2026 16:32:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534021F00936;
	Wed,  9 Dec 2026 16:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833926;
	bh=F4v7L7tm4syVpeXVpExDXujU5IeQt9mRROizP+VFfwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T8pAxH7wYIbKB/xCsJHK3XMtMbLTnoEAFmrCOdpw0+Aq8wHUyvz5JW1Rh3CV8lsba
	 8fTEV6gM2ndxGAqbCzQoC/IlOS3P9GGrCvba7QK+OhLS5TSxJcYl+X/Ya1qQ9hre8u
	 oSVKePWoajNoHQxgWHSEI+L5yfmnj6zFywJClM1QwBheEVGKQbhySpZkbR16qLdKkJ
	 8+uQPIZL63/DWNFmhqoQezKlW7tC/D6WCNrGd5ehcKK7ME7CGDNbmdfb2xSUv94t2I
	 sT2QThnxy1/EfL97qHGN89X+/8hXD08kt6mmXaqoqQMhxeFG9xX8hhas6OI1UJZjZm
	 Lno2emhGwS51w==
Date: Wed, 9 Dec 2026 16:32:04 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>, 
	Qi Wu <shijing.wuqi@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Mel Gorman <mgorman@techsingularity.net>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
Message-ID: <axmBnaCTfy-CISWs@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org>
 <sashiko-outbox-256263@kernel.org>
 <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tbcwhm35ouiw767kekzkiz1n9w4mqeg4
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 929BC16000E
X-HE-Tag: 1796833927-840138
X-HE-Meta: U2FsdGVkX1+4In2OuopxojPVmV44THmf3qIHXwsixQKW218haGgJW8XTUGJlEVyUZyga4gpP6VZ0+Le4wgf2DOQ5nZWlV46FMUMYP+BMd2M2d001DsqyN/HAjkBIzx5kpAlboEdvxXPWEngBWHR33pK11oKjtmDx/buxEhTmQ39jU7Ez1y2DFEjavRX5JmfKfNu9QCnfmLGyTL0GR1sze6rtOnK4nfhQurholwlVLVAvVvAMlvFITC6oF7vH/Xux5J4a8FyDICLo7GusZzvUjo7jnOm/BcReXNTKcICs+2apR1OcIy2olQm0iJcBGxKYOh0mM63+y4GP3dkTli4CP6x41E5DZptVfrSb3yCo8enoITniz5MBLN3TfWnt4knkFRJHNCmanD0mgObETC7fFV3R97zeRRvriSsA9HZiiwu/9xOKHmgk5LJPfw1uNSpy9ZVmDrF6NmkZhTo/KuyuxTjMfTAczV6S9MYiN4ogZNj98tmMqLyD1GJ06GPIRApbl0ZS7GU7lLqihoYg+RZ+67YU+TTvtBfId92mq7It/iP6Tl5vSRcV+AzeHCSTAgONZBqF9VnJ5doCfQo69sUpNCK/8OlgsVDh3VlV+OIzAn2JvlD9duq2HswzdAh2/nUknm2bIAYp/BnyNtAa8iFJ/9YG7csP7oJ/UCu8bSBVfZRSeMxA8q54jORrp2coZMN80uEGbdRA8MeC4fSJFsiwedZjeNCRDuIrnQOA8/ErMItwiZH/YRQSqqX2BwS43f8rrmcgkN5Yc5FJEzDTnJ6TYxccFwsrSv9n0tbDeTYTm1Z535v7MiQYWQEiO7tPZN3c6YOyPYtfZZ8Ehu8DOW/B8bKMhv5ouTUEJyRY2fMX82mTwqg046mp1F5U+1TzksgMqejTkZeOzcSuoifYC/gVH8w0YYhi6wtwLTiub+9YC1VLfet99GHzXphRKYgxJxYF9a2RI53cNk0Rm9vCpKc
 ET7YrhVE
 /Y+QmJab5yzcbIHwgOl9oSmfDKgMk+2zo6UyujYMjIyrjxOSbhC+3voGSJMleuJ0oVLZpR+Gy0snfrTnhYhr353q3vKolPyRUSKDyAEpLTW7NP2n/HTICbh4wjGuLYwAKjX6qAidabn0i9qNi0OYhZq5bePnyLca/M78JGc6OtDQ9cGp+nwk6cnzTIKRk8ONncdIBFeZo2mw71G8qjw7sA3oO7/eMcvwSYC7kM/uzOqQpqQbGcbGZ2IZHoYGYm8SdprGtRONLzIuHO4hyWSrsRlTIPpwiTji+gnEzGYglGbHkvmDnUnH0g9LkqRcPNxu8EyiNSLnofrW6hdnQVmdPjekMijt6ILZk8NwP/2TSHV46lfFL+2y30NHu/X8vA33CnMiMknENWCJE+OpkzYEfc6UsNf3UPrMN9rcvnYkgd4aGe8Rv7Ds7TSJEzhSid78vr/coY0FZpQLjZnYWiFeypcxlVT+yjN1T11pUzUZ3Iy7ZGWmIyHQO3xt+/onx5Rp3d++WsP4i/wjk1Ir5wOrqGQl1WnitgHZj21kGwYcClWCdoQk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:39:55PM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/8/26 12:21, sashiko-bot@kernel.org wrote:
> >> +	/*
> >> +	 * The freelists convert a whole block they hand to another
> >> +	 * migratetype, see try_to_claim_block(). Do the same, so that
> >> +	 * pages freed from it later go to the right freelist.
> >> +	 */
> >> +	if (order >= pageblock_order && migratetype != capc->migratetype)
> >> +		change_pageblock_range(page, order, capc->migratetype);
> > 
> > [Severity: Medium]
> > Should change_pageblock_range() be called before
> > trace_mm_page_alloc_extfrag()?
> > 
> > The mm_page_alloc_extfrag tracepoint derives change_ownership by reading
> > get_pageblock_migratetype(page) at trace time:
> > 
> > include/trace/events/kmem.h:mm_page_alloc_extfrag {
> > 	...
> > 		__entry->change_ownership	= (alloc_migratetype ==
> > 					get_pageblock_migratetype(page));
> > 	...
> > }
> > 
> > Because change_pageblock_range() runs after the tracepoint,
> > mm_page_alloc_extfrag always records change_ownership=0 for converted
> > whole-block captures, unlike __rmqueue_claim().
> > 
> > Calling change_pageblock_range() before trace_mm_page_alloc_extfrag()
> > inside a single migratetype != capc->migratetype block fixes the
> > tracepoint output.
> > 
> 
> Addressed locally, the resulting patch:

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

