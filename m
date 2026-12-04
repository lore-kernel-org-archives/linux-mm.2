Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1320606A69F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BHudNCFY
Received: by kanga.kvack.org (Postfix)
	id E67D96B05B3; Fri,  4 Dec 2026 03:38:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3F746B05B4; Fri,  4 Dec 2026 03:38:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D55ED6B05B5; Fri,  4 Dec 2026 03:38:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7B4E56B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:38:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B24C3A02C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:38:46 +0000 (UTC)
X-FDA: 85505649852.10.D8C7194
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id BA2711C0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:38:44 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BHudNCFY;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796373525;
	b=Lm9IVa8sdPB0MCF9wYB4Mlte21X/+zL2xs0aXp7okfM5MECkK3MJBNkYBDhv/uYy/E8UsL
	Bpm4tK1RWGvvkgw9zYn3JDYwcMKY/wVMJ78JkJ5zo7DkptkQYVc1gkuZU57gs+9/qM1N19
	eKkL9ysPn7qBUvF2Q+IOUOAcQS5lbM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796373525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t6lv6dNW16GAv0ZuBHVQPwWUdeT0uUJtWLzpagFL2/c=;
	b=EHe5zoLnjrR4+YGrOeOOJ+7hvy9mgPpDhioK+WjHvylw+tLo+gSj8ByztE8Z94K+W+8+ty
	M1/T59rvudf4FGqW26czH0/f07/VtgXhMza7yYHJJ3bTAkn/UDYNBf53LxntLgFoa6f8Al
	pDIk5yxBROu43jHnoAKgcZRodu67rV0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BHudNCFY;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3875E14BF;
	Fri,  4 Dec 2026 00:38:41 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F3BE33F86F;
	Fri,  4 Dec 2026 00:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796373524; bh=XmBiaQycffkYrsQkzhQm1UzUdbbvvt7ZE0N623mnctI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BHudNCFYPbO0GX306SLYD9CpgCEuOpBOD5rLYoQo/JPlLJbLBtIE+fv4KUG/R+Xul
	 kFXWHSivbPt5GChOlm62dKpnKrFU61qU7cS98EUwAQdfYFYInBvkp2/c2pw4jfj3eS
	 LA+nqyEuppDsqZtOK5dzc5Ii7zT3OZxV19R43iyg=
Date: Fri, 4 Dec 2026 08:38:38 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH 3/3] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
Message-ID: <axJ8DjItdojfkJxD@e129823.arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-3-da5f1bccb3a2@arm.com>
 <a5k4fwls5ca6i3ebsfvjmkjftj3r47o7ih3nf2reql653daoaw@earub2fhy7bz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5k4fwls5ca6i3ebsfvjmkjftj3r47o7ih3nf2reql653daoaw@earub2fhy7bz>
X-Stat-Signature: d6ckuhrunpj1ordfusxjgqxxmip6jc73
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BA2711C0008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796373524-659920
X-HE-Meta: U2FsdGVkX19MFyKg5/XTP3PAHyoGhVzGmYFAcBlk7E3bP3DhfAsDGM9mDOLgDfS7FQyJktQT8afVF77ex7j118+e4W1L0+leJJpq+dfqHLFIKQVu61OxZPzOXNFCNBxmP8ivFMTbYy/KRe6DRsGs9/mch2Mq1C4bK00TCOrMmyBQ1GFu+0kk++Ub0/eIlIJg3T4DDPCVuANwWcF3TpDzz7l3DZQosLjGINvm6rEiUiWKuWYVq5IoBCcLx9zqrNmvQIfD/TIWCfU3D7cqej3V1UGK31Gz/ivt1kBs+oFRNMOi4FmLSz81IfUt7xPsGLWtwWVyJBbpctaFi5gnGL8L+ZpC1e7Hbz3ZCADBugkyxyiG7VxHmgfMzWH9QlQPYjFK2RHlKV+W5zy4psLYdshXDJyEcA4GUrFOt+DUoVPuOScechGa+HkOgW/rdQwZg9LziCYzENhY7PO6J4qw5Tjxo19uHQY+Kcr6fpi1PYPk5vCTrZaNtB62tJ8gKIuJ7suMbz+H4Bh88/XG0UdtPSCC448LskpKuz2E5vXKzjOWTcpQw7crmhtVRs/rB25mlm8m/F5iIPWx9hmsmBLvJPcowk9oEmgBAroRhmaBzrl5e2n+s1jnr6GaJ3SXvYz7c2sNzE0KTvb74x4Gbo5IAjsKAcSvfLsO+2Sil+ZoGrbu6aQXGmUgW9Qd/zNBNANyvQrYYF/rarEz+xKGAuy5gGrvW+AeLkPjUrVFKWZ/gTl//vD7WIFz6DDqIVVcE2alC/LJZOvEy2yY/Of21Hg2jBVgPaQYcEHde1BGRv0oe0hJef2MFHfpp6/Wvv8lQmG2VBW/3b/avv9D7L/b2l4kWHzx4Wth1pd+dbK8nZUiWsOrOWRkk3hE4Nt5oFUyww3eaoKSMhlSNc4AfpYMG5vE+ZeMJBTvAVQWCK/RunQmKc/xTeheZAcmROlT+bB8vsITTuaWG3LlC5+3jtPXHrXZQyK
 5vIB+/u9
 yBbNrKOuJrG5ggSKHUnSp1VMI1X0Et/wO3cNZ/5ThUgV/X+SGWch1Clh/98CKQJkBC4OHmO39/AGsr61556OmrVJ5u4COBuFgWXlmLOYpVKXk9pMq8KXZR1w0i2SSJkBMji34rW6w/eNzzANwYBeoBU7NVmz0+af1CRnr3Gh7+9ELNJtZFZKycAn7R/dVUsh56Wo2XNZLBObxkfIDf9wN6mjv34Au+rOsJKWhtKBSQ0VOs3d90eGBKLc1vsV94JJ2XtW9Z4wKGZ9ZaxfW4PqdgXtmarkD4LZkCIb79o8WJAVC8u7Y8ZS68z+1biiLWnGvDjQJEFX97jGznXZ9XczoNZjoFilL8JATFQPv1UMI8K3s1Mfmjl2sEzvR83vS7/rsG1gWPQmWzjevocIdaDXeg00EalFJi+j7jIFppy+mXNn6UcyclAMO4jWhJrASc5h5MMAOKoz1SS7ShT69DFBk47j75jH4TiueOgJczwcN01ZLOcqzJQekomWvtM15AcQHoc8rRPo9jVxUFvG5eX8cBRTZ+w9hft8lIM966+6aUQjoqxn/pCyavvO/MfO5qQ2ft5j1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:35:44PM -0500, Liam R. Howlett wrote:
> On 26/12/03 03:17PM, Yeoreum Yun wrote:
> > __mm_populate() uses mmap_read_lock() to acquire mmap_lock.
> > If the lock is contended, a task waiting here cannot abort
> > the wait on a fatal signal.
> > 
> > Use mmap_read_lock_killable() and exit the populate loop if lock
> > acquisition is interrupted.
> 
> You are restating the code here.

Okay, I'll rephrase it but just allowing a fatal signal to abort
and making the locking behavior consistent with the retry path.

> 
> > 
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> 
> 
> > ---
> >  mm/gup.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/gup.c b/mm/gup.c
> > index 4c0d00c37c21..65ce0c5a8e02 100644
> > --- a/mm/gup.c
> > +++ b/mm/gup.c
> > @@ -2049,7 +2049,8 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >  		 */
> >  		if (!locked) {
> >  			locked = 1;
> 
> Please move the locked = 1 below the return on the failure of trying to
> lock.  It's fine today, but may not always be.

Acked.

> 
> > -			mmap_read_lock(mm);
> > +			if (mmap_read_lock_killable(mm))
> > +				return -EINTR;
> >  			vma = find_vma_intersection(mm, nstart, end);
> >  		} else if (nstart >= vma->vm_end)
> >  			vma = find_vma_intersection(mm, vma->vm_end, end);
> > 
> > -- 
> > 2.43.0
> > 

-- 
Sincerely,
Yeoreum Yun

