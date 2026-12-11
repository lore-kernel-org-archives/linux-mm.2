Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75064606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 10:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bfeKBSI8
Received: by kanga.kvack.org (Postfix)
	id 2F7176B060A; Fri, 11 Dec 2026 05:28:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A7A36B06BD; Fri, 11 Dec 2026 05:28:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 196DD6B06BF; Fri, 11 Dec 2026 05:28:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E7AE86B060A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:28:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DD3F31C4363
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:28:08 +0000 (UTC)
X-FDA: 85531327056.26.EAB9957
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 38A1D80005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:28:05 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bfeKBSI8;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796984887;
	b=mJeZ1S3dLbbbzi4eO6RH0nGyGyU3t7LL8b3vazXd1qBdqHWwD2M7JC3Rv9cFgLPwJCXUt6
	oo7usoUporw3xyeDTGlRoGhPzLmfJzTKnYqB7ZscSAdRHGAUW9LxHJoSUb/h8HWygeljtC
	EztcTn1auttvt9YJ7j2DCKTgFL95fsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796984887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hvFNkHOZTarAZPKwuMQBwdNnE+f2MMrrmSER22l+F68=;
	b=q4f+uL1jnsdRaXiL91re6atSm5xUYMi8omP2Yw+Bb66s/mb0E5jA9jekSvayWE9eJMyoEK
	EHv0jMN//UUX89PBHGOGhX/fkE/ARgr45j+FlU+NHgrDcP5CN038QKGIuC1xGwcPNNtawI
	OZW6f0IguO2JE9lJlwKqKUmiWbBKWYI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bfeKBSI8;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7E981476;
	Fri, 11 Dec 2026 02:27:55 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C732D3F86F;
	Fri, 11 Dec 2026 02:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796984878; bh=AjL2gePO4PiWYpIc8PHW+/VOVvIzPKpSG1Edn0/sYpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bfeKBSI8jtO9F2qT+fIO4Kmo+IaHM/gF246GdahzgoKYl6dtzWQUsgGYI1Ie8vJuw
	 /dLlsbIDxyy1GlnHwrKP+IL+cg+Ig5Sq44Ohv8ATp/pBOv/KG2oCwNl4dsoUx7m465
	 fJhbvcYUJ4xEpY/xxNnvU7pYZz0uSHO3rntEVSNg=
Date: Fri, 11 Dec 2026 10:27:53 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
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
	Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axvQKcJZOV6gW5CF@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
 <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>
X-Rspamd-Queue-Id: 38A1D80005
X-Stat-Signature: 5fe1bntgw11ioaza3779qqrytfyscfw3
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796984885-718848
X-HE-Meta: U2FsdGVkX18yHtruBTIV5bthDpYupETYOui+enKqVPbfe8DVfW7xMPPGDyuu0Yqsq8ZDcrEYrMfdob2hXOjqPddNt/7iBo4tlRhQz2/7nggVZYTX08Bni533igvMuDNxdU7BRCuq+01U6XP6VC8fBEWN2TIoNkdb9NyXqvIvHhAWrNuUbweNIe07oXQ1SQ4WOpZ/s2PYXfqS23HiZpBxTf4m1Gjt+d/1ioaitSXcplitzW/ImeK6rTBiOWCgzEQMYsb7nQqQSincF/tK13cz3rj6Lu6hTHzcYAp9/J/g0gcd2Pfp1nzWMhVloXDqsukMFhZawaJUcNDBg9WuFyCe58GBTew+Iq/LRXdptrX/aKYjRZCCHqlIYV9V0+CCy1dWbEvxMsmGagffpWm7QapXMBy2Wyr/OnUHuIvIjc/4Dch36MbWy0lFaV0ipO3tS1OE/is/wQJqQhu1Y0D8S9XdAQfoli/qsFfSMex/+xpfwOzuambItk2kzZ6yS5hudfxWbP0wRWr3/L8sxuIExuy+9jZN3f+XmItngYkHrRun2ixxxL9IJb7tiBTsGplTR6cHZWmRCUY86naO88z5p38+W/bXb+qKhtVOplw6LMYyIXbAdfvH82NJHwgXnk28haIsvYIP1TxRGUtFgZJ64zurXKFldbp9CQXzswuur7EMbMIjbDz5/exGotC95wsMSJb9JbD4Qd2qsV2LAtAduyGqro6FRZ1niuZC+IN3o8ZK1mNVcFs25iukB3zr1eJZz6+W7FKsyLiHsoDaD5khAKbaBumMCaVMzS66ftp1jA3jjXKM8VT+ekvyy25tY9qcYmQzza6f3Rxw2jLM7A1GffXC83rfcfaj5NK9WAIKJxGImYhuo7DCWDYRkh/XDzgDObThjgQzXX/ZNzPQH1yjeHFFLS37a9JB/HL6CSFfJNtYO6Pp+qtR11LvkJLNVk6+qnkngxNR3DjlGhGnWlT2E3O
 6ETUAs15
 tlDVSDF2m3vtEQ+0qIgdw3d8yVmAHJgQHIcR3gQYwgsUspoTwqwV9HMi8drjg07pWrZ7jmNR2VrC72tmvaFgYt7INIk/i0mAN9BzCfS0eLKX6yh6eAWZVmkWpABhjPO1Y8b1Y5YLbOJzNwnrypYYde+2KNhobfHTp7Nq3B2Xt2yp1/tb7xMMlAFJx/0mVAa1BYH3KXbze009+zoCqjGLPAjSueFK2N4vTKtljsudNZra2LavByQO/wZB1DZXyOoYl9ByrZluXe1nPlNJHNu8sjJs3eHnkR0JiHhPAi2VUXrATH7y6uquJfNRVWQhjilj9fKSyYw/V5twBeqtDN5zdyBLu32wQvI6u2/wwJYR6whHGxO8xh606hOhW5HOy1k/ySg15rUZyfeHDBYiTeuQVVmHYq1merbpgQ/uDZIv6S8rvZXxrYsYV24Lb5CbmA4QJ5CHdsU5vGuQKvG5op5+KE2NYyKvZWF01npwOmpVu0QUOiR6O7Jyh6i7cvY1w27iWMK/EJ798T2to11WUDHw9PuuFjbw37cTVv99iqqXMb01YcHBGyYZapU0W0JhsEX3RvdD0GGntwdy0sRcMpKGSz8gOUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:45:57AM +0100, Jose A. Perez de Azpillaga wrote:
> On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> > When populating a file mapping whose reads repeatedly fail,
> > __mm_populate() can retry the same page indefinitely.
> 
> [snip]
> 
> >  		/*
> > -		 * Now fault in a range of pages. populate_vma_page_range()
> > +		 * Now fault in a range of pages. __populate_vma_page_range()
> >  		 * double checks the vma flags, so that it won't mlock pages
> >  		 * if the vma was already munlocked.
> > +		 *
> > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > +		 * reports errors instead of making us retry forever.
> > +		 *
> > +		 * The VMA may have changed while mmap_lock was dropped.
> > +		 * This is acceptable since this function looks it up again
> > +		 * and populates the mappings currently covering the
> > +		 * requested range, rather than preserving the original VMA.
> 
> these two paragraphs can be a lot shorter, something like:
> 
> 	* After VM_FAULT_RETRY, fault the page again with FOLL_TRIED
> 	* so errors get reported. If the VMA changed meanwhile, we
> 	* populate whatever maps the range now.

Much simpler. Thanks.
> 
> >  		 */
> > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> > +		retry = !locked;
> 
> why not have __get_user_pages() drop FOLL_TRIED after the first page
> only the first address fired the retry:
> 
> 	nr_pages -= page_increm;
> 	gup_flags &= ~FOLL_TRIED;
> 
> and here:
> 
> 	ret = __populate_vma_page_range(vma, nstart, nend, &locked, retry);

My preference was to keep retry handling in the caller, as
__get_user_pages_locked() already does by retrying a single page
with FOLL_TRIED.

For __mm_populate(), we also need to re-evaluate the VMA after dropping
mmap_lock, including the populate-specific checks and the choice of
FOLL_WRITE versus FOLL_FORCE. __get_user_pages_locked() looks up the VMA
again, but retains the GUP flags supplied by its caller.

I initially tried adding a corresponding locked populate helper [1], but
handling VMA changes there made the implementation more complicated.
Keeping this in the existing __mm_populate() loop seemed simpler.

Therefore, I would prefer to keep this fix local to the populate path,
without changing how __get_user_pages() handles caller-supplied flags.

Link: [1] https://lore.kernel.org/all/axJ6F_epADx0JFqx@e129823.arm.com/

Thanks.

-- 
Sincerely,
Yeoreum Yun

