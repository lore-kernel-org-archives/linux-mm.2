Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D361606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ky/NhYW8
Received: by kanga.kvack.org (Postfix)
	id 606CF6B00EF; Fri,  4 Dec 2026 14:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B7FE6B05B1; Fri,  4 Dec 2026 14:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CCE86B05B2; Fri,  4 Dec 2026 14:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E1F236B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:58:52 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7E95F1C3BFD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:58:52 +0000 (UTC)
X-FDA: 85507363704.20.1A29DF9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 834464000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:58:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Ky/NhYW8";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796414330;
	b=RdQi9k4pqxeTvfHG+t8ilrGNxODuaeUW7aimqbrsIj+/nAm6bdGF2y+SsGQ3xMQPUVJvL+
	BoDnI8xJawuzaftFPV8YltSyW1SnMiMlvMSBPD/RAIasmR3QGikoJAFsdVBt2JkL4+DFjD
	m0ckYBOgjSemwsYzdV5kdXnrdBCN5+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796414330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZG5ScCZV8dejyiTBbe9WqN2xBMoGTV/JS5j7dWCGZK0=;
	b=LwktXv4PtsmAUryOr10RHFhOYqUg0vUE91JTdX9hqPcQauOF4IDHAx6qFEHKuMrcvBJFdZ
	MrfLzYhkrJ8fhY/JFlxX1+HCCmJccbMmQZ7n9UVcQ+sxH8y3kPEMYLzPzaFIotwnU0mW5Y
	UNupt95qsZuqos1wltr4UD9nGstdqTQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Ky/NhYW8";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 893DA14BF;
	Fri,  4 Dec 2026 11:58:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A4EA63F86F;
	Fri,  4 Dec 2026 11:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796414329; bh=O/y/wdXjP38zD8DAq89+9NdQz4UWzPif/9ErdfPvxjA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ky/NhYW8VL5rjpgvvgvM8bd/7rnFZGXxm+wZZXag3fGCLpkNa478wQ5oCBW88ADQs
	 6xphqXny2a3vqz/vGUWoY+SGSiZA6gogxETlngOH3z/ihGZj49LZs4mBOd6wgmxBpQ
	 Ua4c65/maaSf8nLnFeqxr1Qvdu68Bd0Y647uEMcM=
Date: Fri, 4 Dec 2026 19:58:44 +0000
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
Subject: Re: [PATCH 0/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axMbdDQN1_E2JmIf@e129823.arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <dufbvjoaistiovzwoghsbw3yoxg4wlwmjqrlhdnpwqottib65l@nhqbnaurvgue>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dufbvjoaistiovzwoghsbw3yoxg4wlwmjqrlhdnpwqottib65l@nhqbnaurvgue>
X-Stat-Signature: iu3b3hgzxa1ef3wjqoxzff51i59rda8w
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 834464000B
X-HE-Tag: 1796414330-224537
X-HE-Meta: U2FsdGVkX1+betDJ+tP4PxqTYHfORMaqgmXEYMb2rew+bCS/QhG6dzJFEHSl88lqM2YuDD9jrrZgw0aS5jkSg0uixZ5/7/PgvqFiaeDd1mASM0xNYT9oeRc+ocWYEp2KijPGH5olwarkUWvS+j496u58v3nekk83suxKjda9D9T4sD/iZSCRYM8MKbQG7m3W18Yld62wBCTchMnIng667Vpj262mT/Wo5Aj+KBFDSEkrONa7Ur1DqgvlnoMmZYK5Yte8lb4dZCngXwJ8xpyjAjGmCWFHnrA5JJJOLFOh8ntfpYI7T8mdoFgG23LgQpfuD10Uj69vUar4wl3+KHqOu3q1K53UITVrmnVwBjjfDMHgdkPdnjRZgtmNSVIW5k1BDxI+IHcqu1IbYlBtwy1/IbiZheltEw/Hi2FUFHIy6srLMAlugvoji5Wzx0jcq+6GTZPVEsvuqCuv6tFB72EahujHM7pytoww9fVRWg54gXFgREaQGk8bfhlYTQXVEbu5XLe92wfIE1/vltBeDsedkBJh+2yBHpNDtdys/6PEhxP+HTMsbgteJoVGlnqgHF8ZG/yDY03+aJ5zgRKlK2Ya1VaFyHLNgce/pMgWaAlXDSNLVEZBGOmD8/UywdV6tY4jnDRiIuvp8P5T/8bkxLg2RImJwqQA7m7i0zEXz5tgDd+Kv2zTzDdkiVGEEfTDGyEWbEiEXSwlhzGLFF3StwvWB9Uo3QPZhK9kyCbW8Ozr1aKzPYu6D4sp+0UdwXd9xn11f8deDiRzwxzTfa3pWOdeX1iXCVQ1QehAglZD+gKgkywpbbt2IZ68QPP6oJv5zD/A2u2x6XIB0NLG04gu96cizApTj7clyAXcfPZ0n8l8iHRMdiQ5oonuLTbsaFPbjefklmE/6xHKovCPIeIDcLSax2YuLHi1LShQMK7PKowj7z+iT9/a3NvDKeVciz+5wYmxGdJUvuTVNHbgeoZD6qs
 c8pW92Sl
 bvZqnzCnZdejBSGyAWh/UGbcNfJNesbF5GKzosGzADwBVkGwKzrB1wvTXo0dAXysouRAeWCmqAQO9sQeq+JnJy3YHI8C/Jc8oQMfJTpvZjmz4KIzEnkOiZ5UEcnDk9CsBFIgBKk8ldC5v+GfYCh+T3OdicYGaiKr+/szOSwHMPguRWFeW4OzqH+1rXdPT3xvpJM/8BOVnN9ly87/w5+NR2UImm8Vptv40sALNBMtT04ABmNq3ol3xUm1ySttHiotO+BSdsE4mJwwrRwardmnFVPIJEl8vzRrXnZ9NxOuUv2qbe7JUmRv13llG+YfA7ACL48XsZqHolVJ4pOdqaOdhFL7pHqpHCpVOD2k5g+GBOq4G7S34j5Qytvn37sJHXlC4zBgyJgzBOrNLrh64aPybixgeJuIWXgwo64RAgx2eBl2JPns4zKvrod1Hg7KshNnFJswUBDqTY8OMt6mae2lNWRRwvKwUwSJl356CLKTvbWXnKs55V/uimkZcKlMCe9gAZb/spJgUJYSqp232ljXQ3lE5F/hz7TQo5mjhNf7kC0bd1nwupRT9WoMyI32ZOQeQfJmv7Dgd2xa8h13UExOL/cNhzF1rJqVzOnagi5pfL6VFsV2e4HJOFJDxCtm3unAb9AlVZSvaRhKNsxIgnNDJwx94/E2trplhZmZrTMLJdZRHUQ34qKn57aOLpfAXLOPVAdGOw2HxZBVY2nNowidhFQdJehAN2TIq7IMVu9L3dgZeZsMFIalHVuuYUIoU1mINvUaOZUQCsNGLz4gBlCHLmMjFd3xZrHz6btudEI1C0HLs82JblSeSDHdWWamKwObtXAYsL6h6X1kOdb7g5xeNHhTmuy2fRKc9IgXBgRKE3wLRFJGNjRg6cQMCZCDz7I7qiivxSXHnCP4pGhzis+1+iCZlpo3lTK2djBbsd2RPzfZWcFajHyZYDFK2qB9BfusQIBJxnq3U64UemFr64QYbZ6iMRKR4
 NYBYJaAQ
 xN7HL0N2RUhg3CgHu6L0cQk66hwaWZumEIJaVe7xBBI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:23:50PM -0500, Liam R. Howlett wrote:
> On 26/12/03 03:17PM, Yeoreum Yun wrote:
> > When populating a file mapping whose reads repeatedly fail,
> >  __mm_populate() can retry the same page indefinitely [1].
> > 
> > On the first fault, filemap_fault() may drop mmap_lock before reading
> > the page and return VM_FAULT_RETRY without reporting the read error.
> > __get_user_pages() then returns the number of pages processed, which
> > may be zero. However, __mm_populate() retries the faulting page without
> > FOLL_TRIED, allowing this sequence to repeat indefinitely.
> > 
> > This patch series addresses this problem including small cleanup and
> > based on mm-core/for-next
> > 
> > To: Jason Gunthorpe <jgg@ziepe.ca>
> > To: John Hubbard <jhubbard@nvidia.com>
> > To: Peter Xu <peterx@redhat.com>
> > To: linux-mm@kvack.org
> > To: Jan Kara <jack@suse.cz>
> > To: Josef Bacik <josef@toxicpanda.com>
> > To: Johannes Weiner <hannes@cmpxchg.org>
> > To: Lorenzo Stoakes <ljs@kernel.org>
> > To: Liam R. Howlett <liam@infradead.org>
> > To: Vlastimil Babka <vbabka@kernel.org>
> > To: Mike Rapoport <rppt@kernel.org>
> > To: Suren Baghdasaryan <surenb@google.com>
> > To: Michal Hocko <mhocko@suse.com>
> > To: Jann Horn <jannh@google.com>
> > To: Pedro Falcato <pfalcato@suse.de>
> > Cc: David Hildenbrand <david@kernel.org>
> > Cc: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Harrison Crosse <harrison@crosse.dev>
> > 
> > Link: [1] https://lore.kernel.org/all/20261118-mmpop-populate-v1-1-9c561d178d11@crosse.dev/
> > ---
> > Yeoreum Yun (3):
> >       mm: gup: handle fault retries in __mm_populate()
> >       mm: gup: remove unused argument in populate_vma_page_range()
> >       mm: gup: make mmap_lock acquisition in __mm_populate() killable
> 
> What about the test from the previous patches?

Ah. I forgot it, I'll include it as-is in next spin.

> 
> > 
> >  mm/gup.c      | 30 ++++++++++++++++++++++++------
> >  mm/internal.h |  2 +-
> >  mm/mmap.c     |  4 ++--
> >  mm/mprotect.c |  2 +-
> >  4 files changed, 28 insertions(+), 10 deletions(-)
> > ---
> > base-commit: c03465593e556e594b4efb1f6cb26565f11dc8b8
> > change-id: 20261201-infinite_mm_populate-6d659390695d
> > 
> > Best regards,
> > -- 
> > Sincerely,
> > Yeoreum Yun
> > 
> 

-- 
Sincerely,
Yeoreum Yun

