Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2484E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rc2jJJUs
Received: by kanga.kvack.org (Postfix)
	id DD43D6B05C9; Fri, 18 Dec 2026 05:17:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DABC56B05CA; Fri, 18 Dec 2026 05:17:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC20C6B05CC; Fri, 18 Dec 2026 05:17:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A43E96B05C9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:17:50 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1B072A0276
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:17:50 +0000 (UTC)
X-FDA: 85556702700.24.FA716B1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id 27797180005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:17:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rc2jJJUs;
	spf=pass (imf06.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797589068;
	b=AkHxd+wCV1PatKd+VBsIKZCrYp3PziEcsu5WUhWKt42Nq4Jwf2DK+v/bV1BcQuUldNa5fc
	Nw8n+W0DDnr6NFWA8TpIGt03UZKAKzeH7vyMog3BV/6FKJUV9FpGW/1WjZnYVlwAFbbNUY
	NqYbzLy2NOEA9YT4QBpRfeXoqy33O0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797589068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/pSF8DI0F6vkFh1nb3OlNTGAU0jJYGcJ7Cj2RmdRJCw=;
	b=3znG8SMm3Eehy3EYqmOLQBiKCxWvCqgzIdl1CfCWb1XfdN4gSZ8qUKo6YgvzZeP97euord
	TtHId/Bk91WX0pvzFTuqabjuanE8HlNBMSJrNV/xH7XjvbygGWJUtmZepQCY3V5GUzGv2J
	lwwIUssGQ6/NX5U7Cq77yaQXge40ITk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rc2jJJUs;
	spf=pass (imf06.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0D82D143D;
	Fri, 18 Dec 2026 02:17:44 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D1E533F86F;
	Fri, 18 Dec 2026 02:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797589066; bh=1ABD8RK5Dst2akkCa/Uv5LjUQTFCry8pIlZUghVMXyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rc2jJJUs3CP4V/CoFexUGdgir3G+GvjmyaOuWLupxn5Uah6eFKRwo31dtsQUyJ6FZ
	 qg2HOaJanqkgF1Gkig/kZHrprMhxlEot1kLRQn+gsWDM3wO6a8TSOVAaUmadfxGWq1
	 uhTkZZoxwPOkmQ+BxsdkeDxDry9DfFfPN0+Sapgo=
Date: Fri, 18 Dec 2026 10:17:41 +0000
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
Message-ID: <ayUIRZiT1Ogyib5t@e129823.arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
 <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
 <ayROfrE0uAdSbhLO@e129823.arm.com>
 <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
 <d23776af-b420-498c-9574-331d9875bb18@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d23776af-b420-498c-9574-331d9875bb18@nvidia.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 27797180005
X-Stat-Signature: 6ptgm7eiftjane6m648q8wndn1guzn5n
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797589067-523099
X-HE-Meta: U2FsdGVkX19nhhAgQWwgkVfxh+aTDbDku3JHEYjwux4t7NdWTPdtUm/Y9IDnoYKkJPr8JMwOuwj6RqxJRIPrRDES3o37PiVyreSR3afz8OqJ9J2kl5i3BWrCmZt9c5K2Hr4y2M9TEEZRFpsIB2rF8Xhc3Lxe1PIkUUflNYuE/Rp2tNWDEDII2CB8rsoflMfl6zuLbWJEFqZ9vcISFWsCvTpqLnE++cYqutrJfCpCwVOTtUsiWsTy5g7+57BMCkRpXX++w0ve9FakeG7oqT1JUGS5nRTO7e048zBLPWfJF/e1j3FEojAZ6ojgBhfaSzDvvpDAhLm0NKqfgCVbRj5hJl9pFk/9I1Zui2dSAF6yO068aDRXFuHtOwqnDgCGHv7OcZGacM0+Vv2W7BFi5BowSd/ZOOxt/W3YhH3plydN+jNNpPUzXcv9SOv2mCeadXJFQzd/QJs3R8vjLAhgpTle+MnoyWysAwTubrT86u1kKXXQw6ioIpGbvQJQ/z4G+Ts1MdbN8yI3RCkdaPdth3sCBPVLFmRWPB3YFfknzc9o73hgpUiyb0mRAdEKN9v6S0ebnZ8vMIdRUXYYfHd+rI6E/w2zWq5dgSlk9XE38H0nLxdtQugTDNvsT/mX/NsjraJ6QcvwWVpIwlHkmSfios6amn00ABGgfZ4M07L3OwAwdmE0CT2zLAuffrqf0T1XDpDZ33Dg48TqIhbteXPlZ1Omt38L/Srtla4O7LLlI7OyGnYfKuoMKHufVVDaYPmzFoEIofetotn9jSQwG2haOtPAH1nOO4e8jFrJHlIcy/F1ry9byHaA8ThWVcnLXOUFI2pxjIxKFlWQzp3iULIP8w+exKmP/JalBWlD3j8IQQFT0/Alw1ffzKS7J/U9frixPSkyLCh6ScbXOR08mOA5rCIfQoX/UgjFBTqSz10GOEyrTvJZKmtUXJZt4su7RDX9rn/bayBJRlJZyJG/+A/7wiN
 BCEyHe6/
 MA7YN2qFw30Vr/SlcYtuwU8AcxM/IY1hR1gkIjVj1Q51Cbpc24ve40l4R/MG//kE9GSZhE1HPpgkCGdm02fntW9hPxVKVdpNvM3Yvqk/iLYFIy+pbqXHWV59OaIivM81de3/fv5jnyEqT18BK/jwgcHozuhRXzTZJnQTF2JAThDMZwQJN/+W9wvkM96/BTwQjVQkKa6Uv0rsQ+vw92gpL1L1jd1qAndyC7zLxZN57aW9SD3/mvZvvrY4dPXl6W8HS7F8YVK1Gj6WMBqHxuUHdxNQXGWyPitDmbEbtwQv20zCTYfc9I0B01rFexM3wXCFtkjFgTbVsrQMBQLa8qS43KTJFxKk+mbzc4vI+e6+y2kmZg0Cy9cL8m0A4OIv9KpCwG/Gxd+p1ukjuH+Qf+bcD3RAVHcK4evNGjiDHQCLJhoal3mbrh3P/BlRbNgbQ6lyXiCB2fiJiIPPw8YMZ9vtSdAwq7ceoZso7aUpiJTIJ+2H8ggzaP2x6VsNVYu7RUg+i8ffij5i9coQnqeCqDNI5SBHpkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:42:10PM -0800, John Hubbard wrote:
> On 12/17/26 1:12 PM, John Hubbard wrote:
> > On 12/17/26 1:05 PM, Yeoreum Yun wrote:
> >>> On 12/17/26 5:56 AM, Yeoreum Yun wrote:
> ...
> >> On a related note, continuing __mm_populate() after
> >> __populate_vma_page_range() returns -EINTR seems unnecessary for
> >> the same reason. We should stop on -EINTR even when ignore_errors
> >> is set and I'll apply this in the next-spin.
> >>
> > That sounds about right, yes.
> Correction: that does seem right, but David Hildenbrand already
> has a patch posted to do that, unless I'm misreading the diffs:
> 
>   https://lore.kernel.org/20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org

Thanks for sharing :)
-- 
Sincerely,
Yeoreum Yun

