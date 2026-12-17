Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C5C5606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jcrW7RxR
Received: by kanga.kvack.org (Postfix)
	id 3FB2E6B0678; Thu, 17 Dec 2026 16:23:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A3816B0679; Thu, 17 Dec 2026 16:23:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B9816B067A; Thu, 17 Dec 2026 16:23:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A21D6B0678
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:23:44 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E1761A049B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:23:42 +0000 (UTC)
X-FDA: 85554751884.19.78689BD
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7CD0C18000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:23:40 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jcrW7RxR;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542620;
	b=08gYlgTJqEcXTgfHY9jMqJaTULr3URoV0CfhE/He/+f99b1eX+TxrBmhNDudWs/Qr+vQlH
	bTZfIkxNf8f+bM39JMd+0msxYMfIX4SIFahu16dxweFD2hj6O3aMHcyU53hYw5gMgY6dzl
	zD4n6qpx6P3zCLy7kZ0AbL2vUOIFYgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZsqbWoRn7XcItAq0hfxrq+u1/cRwlei8BwNHWbEVOWE=;
	b=TNkYHGQXbfna8PEMJOe+1W+hnBeZS0Pn8KeRQF5El1IgZtBie+sp6Sp778mWgTcTcGICo3
	ZQoG/wn/O64Q4vkoN5aWd/KiygdLgQGopDDIEwAuhMeugPGH8UK+TM3YvEXxIHr4tKKl61
	l0tOw9hdnjDL8FdrupTgytLzrWhc+B0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jcrW7RxR;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7C50B143D;
	Thu, 17 Dec 2026 13:23:36 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F1B83F632;
	Thu, 17 Dec 2026 13:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797542619; bh=M2kDYnlBvWgcI0s2XQWcbkeNo3UzQokeUf2zbia2Y5Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jcrW7RxRE57jHukY7JrKpEs4fi0DmjEpV0VLhU8HGUffyGnG0rS8D96VSf1o2j3EB
	 w9qOKoZOseIF2ieOTHoAAc4q83lSbnM8QS+qHVFVkNikdP0aY4UpVP9EOcrQBsW0Hw
	 zaIOLoAsf5OFUoGNv3fWenzhhCpKBJ1BtV9J47zs=
Date: Thu, 17 Dec 2026 21:23:34 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: John Hubbard <jhubbard@nvidia.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
	Jan Kara <jack@suse.cz>, Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
Message-ID: <ayRS1oeyZlb6gpTu@e129823.arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
 <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
 <ayROfrE0uAdSbhLO@e129823.arm.com>
 <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7CD0C18000D
X-Rspam-User:
X-Stat-Signature: 33bg8991sgtntfnb7zyznwstfi4ffj4m
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797542620-70667
X-HE-Meta: U2FsdGVkX1//WDcBR0y3zt/6/+D9rtaW4znyLP9IYOTxWGR5Tzx5GfS5xrd82hyV8iCZ522ehkK721I+G1R8ORcyc2rSXjd8DmmJbeUcKSsAtubfWtdrXqO9nhMGdnGc+9bAdyauJ8tzycb4lLjO0otJgugPS/91iYFzI1otyYikgUoQN8dwtee/TsrGL3bW2787LQBVSG3CMMT/jLf4FlgRHi+pHSeYcxCK39DJYXsT9IP26EUix+CEDitO4/J9AuE++hu/eKE6dHrZSWcpu5u54y53Ie+qSz2YI/SQqyaa6IvGzCVUcft7ARiGQSgTJPoUcwxrXwkiw7EoUbOT5dXedKqR72xNIBfy9ZQlqLMtkDR2k1DPu+rwwij+VqybqMsVDy/2RsSvzsEJTdRm9bYBZ9SlzTucydmscnSMUOru/tWkMXtHfimrmILPGrZM7TP1jJjinDSm35uSf+SrZ/OLn190yw4udfq7+uH4gQaAtIHWjHf/euTyWivr5C0TJicpX0X2dLaNE74BPNAWjlLCl7dR+yoPJQ3HjrByTOvftXsGHhwq9H1U3E2WKOgIJkAya3S4zqicuvB8NXiF9GvJd/0FGlOALuJ+fMY92ke+YqwZWQ71ZG40X7sHbQLBFMSIDP0rKPcP1THRQmkXA6TYeZ2mIWmgCO1zR2MedR8q7eFqY3vGXAAIDYbTcMvoMskDNM1NP19RnI90UsLbQ0TKW3v+eiu7DeiQI9ffxExP9LRrlDX3cwCNd67nJyFwIl6qOsaNgObeaO+irEdtowfjAvncYUWbGWA3Sf2stUXq1pnoEjkK0oZdvZHMNrhq7AtGlzdtzwY26BJG138XYD61fLE+jIOee0Cq2dmWjqZSnS85Exe1Y/Yy0038eTEKC4D/kc38+WIVW0MxBhCUEmGL9h86pE7QUTkbYQMT8g1u13yXsM+2PjVJUEodRNFHF/TWXAtXEjtzMb5p+Cg
 RHO2bxD9
 p/05729//LJgwUl3SdF/lr1GpWjGxIO9ce7wT5k/ALraUHzcilMn3pyF7Gf52r9dFHKptHKqtLAvJeZAkhx9YDf4UntMNlONBozDM6yvyoTjEvh84Z2ZzBq6qOqpajiVjfqiW6T7QcCgs0xUQPYqKjx7n+8Ep47Zxa+w5OoGMPNxOSIKa/93CszwlEtPkMup9A7DWOJVzSzigZMYz4GrZVKmwB+J/Q3bUTiQtfFPzgcJBEOuTybgGXN+UnafDsdZ9MNK7mjjtwzyWH23sQcJJ1FHQP/7Ju1gUiJFR7YAQCCG5ruX94ohelSQxTRIolSrx1ZMAEHXpU11Jbx8/L798LGAVlXBdXpXRnjApTsYM/hKQg21tABrfBOklB1dAJpinTG8hXG+lrE+wVsSjPpIKw9zLUUv/6+YOs1jgxCyzpNQQWPzfY5lcPsqZnKA7nko2x1NHvvWtw6kluXZXaMYDRzXD6qGofHygA0yfnzZNHd4tXkcMzB56pHAYTtLdrdHXuPA1NmAAbciUHL+YQj0GENcA+fq9kJmYqvj2xOVe2g1JfiOQUS0oEm1GZsmmw9OyFGO/a7XPg18+t+gYSN+XR24Ml5dPy+hv2KfGSAMeepqAc/E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:12:50PM -0800, John Hubbard wrote:
> On 12/17/26 1:05 PM, Yeoreum Yun wrote:
> >> On 12/17/26 5:56 AM, Yeoreum Yun wrote:
> >>> __mm_populate() acquires mmap_lock with an uninterruptible wait.
> >>> Under contention, this can delay task termination even when a fatal
> >>> signal is pending.
> >>>
> >>> Make the lock acquisition killable so that a pending fatal signal
> >>> can abort the wait and make the locking behavior consistent with the
> >>> retry path.
> >>>
> >>> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> >>> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> >>> ---
> >>>  mm/gup.c | 3 ++-
> >>>  1 file changed, 2 insertions(+), 1 deletion(-)
> >>>
> >>> diff --git a/mm/gup.c b/mm/gup.c
> >>> index 2e564167c72d9..331c0ece3a6c8 100644
> >>> --- a/mm/gup.c
> >>> +++ b/mm/gup.c
> >>> @@ -2051,8 +2051,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >>>  		 * Find first corresponding VMA.
> >>>  		 */
> >>>  		if (!locked) {
> >>> +			if (mmap_read_lock_killable(mm))
> >>> +				return -EINTR;
> >>
> >> It's a fine point, but I think it's better to return what
> >> mmap_read_lock_killable() has returned, rather than hard-coding
> >> what we think it probably returned.
> > 
> > I think it is better to keep this as-is, since
> > mmap_read_lock_killable() returns -EINTR on failure. This is also
> > consistent with __get_user_pages(), which returns -EINTR when it
> > aborts due to a fatal pending signal.
> 
> It's not consistent with a recent discussion we just had, though,
> which is why I responded here. See Chris Mason's patch which now
> forwards the error, instead of hard coding it:
> 
>   https://lore.kernel.org/20261216185153.1391-1-mason@kernel.org

Thanks for shring. okay. I'll work with this.

> 
> > 
> > On a related note, continuing __mm_populate() after
> > __populate_vma_page_range() returns -EINTR seems unnecessary for
> > the same reason. We should stop on -EINTR even when ignore_errors
> > is set and I'll apply this in the next-spin.
> > 
> That sounds about right, yes.

-- 
Sincerely,
Yeoreum Yun

