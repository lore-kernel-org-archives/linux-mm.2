Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABEA2606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 21:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ho0o7WSh
Received: by kanga.kvack.org (Postfix)
	id A721E6B00EF; Wed, 23 Dec 2026 16:03:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A221A6B05B0; Wed, 23 Dec 2026 16:03:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 910AE6B05B2; Wed, 23 Dec 2026 16:03:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E86E6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:03:55 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4D8E7121A91
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:03:10 +0000 (UTC)
X-FDA: 85576472982.18.C4F0BB1
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf20.hostedemail.com (Postfix) with ESMTP id 472B81C0124
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:56:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Ho0o7WSh;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798059397;
	b=nv8v0XzLioKrVPd2vdMgzXPrUTmWvx/GtvihnKY12V1CEvrwOOLzpSjtbKfwXwpk+ZwBGb
	RanpM+nfhzt89+50qlLX5U7+p3SImRU1uFdgMbjOamNWZ9Ec+V40NW8TKap6/2TOSYWbEN
	Use3i41TZABbqxHB6lHIp20I5Bxuhj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798059397;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NuzD60Y7OZdM7S8V6zMk7DL4nUCr1L2lollfkenwxYU=;
	b=p1MDB2KXccIiu1LE6XaON7UUxeDb/1YPZ3FSHq7EkxXr43/WAV+hRJPXGqfZcTi1dxb3HY
	lT5KhdRRs5Umm+Ohvpa4633oAY16ngQd2l0a1lEipNyrF4Zvf8Y8WRSeogRhZkPnmUeiXZ
	KYaXeG2eELQnv26OtXDEXXpstUG+zfY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Ho0o7WSh;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=NuzD60Y7OZdM7S8V6zMk7DL4nUCr1L2lollfkenwxYU=; b=Ho0o7WSh6fhoEeIHr09S2c0lA8
	pe9nfeHeLy9aiiDy03sRpESQvnD5xZGCnJnjoXee9hrCgnGwflbVxda8pcbFnYcBgKgm6R9Mh4WMU
	zrbRlJymqg8S0nKwIjiH/FzAxHTiKbOpQEtvZLU1NDZKsXmX1UvS6+ev6h3fVvhBJCESlPy63chw+
	tIu8UWusDljS2afrRfMVGMJZX8DSKV4imv+YrI0JDiuPmG/oqcEAkoc2FFtOyfdZZioPygcrxVDrM
	FXQ8n4f+eZn5OtYk5xixniXq25F5UkzeBDZ7oxAsoV9pq8TYqempOzz8tDn7OtkE3cJAccbZh+Xm1
	/Oz+83bA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgTNu-0000000E6kw-0gap;
	Wed, 23 Dec 2026 20:56:32 +0000
Date: Wed, 23 Dec 2026 15:56:27 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, Manas <manas@hacktron.ai>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-ID: <l2snmygvrzerqid5gmgvpvb33rdpplsrqegtorm3efeuksmakb@6xc66rnryotr>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
X-Stat-Signature: p5f97yex9gcz7r6y4cjwj8w1fh5zf4hj
X-Rspam-User:
X-Rspamd-Queue-Id: 472B81C0124
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798059394-894566
X-HE-Meta: U2FsdGVkX19z99aTaE+WuQzy1HZMAL423OX+Pp9PgAqfNA4UoqXTVLG0E1CPo1RoT5Fj9qF9wSs5GLOyGlk1OR6a6pt720901d+AO7ASXozkNznFHBFIU+MklhE96LqvpXZFm4ann4dsnG7+JDCaFSmMnHHMz5HS0mvtu+divKDnTsOkos+QMbPi9iIymGexPtLeTfCF6U9L8/MJDTv+DG8/Oy6SGkbO/C57xoCwB35T0Up+OtKYGkL6NxpztOARN02ztCXWrfP+USs+OEkaOlSZgsT9UM6cJRY0mBX6qNhTsMo47aOmfJtht0u+ARkon/bLhL6VQvtNUIhQjzREnrPl17Ma5yeBSexYXDXmShsoqizYXFaewF4PhzA7Z1WKfIyba/874HUooi8WhP+zdtW3vFnO438sbF4IS1ZWQIA5FyegPBi9ZGNde/9YB9atO9cyVbCf/8J/tDcKoZbfMaThfoQjp2aeWkVI05eDJgv7+ZKwdptxd/SR5UkHKaPznFW+MegZXjqo+sGQPg8pjs5UxaRy9zmH7A/X9v7e8USZqtIo+crtBIQi7u8HIgw/zE8i7CCfCCCz2QkRvgLvzzDfJ/1i9F81BJGtSQ7TcbovnzvhU7FSCu6aZc2Emsh3eqBuGCsdFbT6uwgrwroBzKNVAa9mShal8DvyDdvIcEXdKqcOR1FEy8hdiaBfmFrEga9lEPGBqYzag4DrkZJrHdY0HS0eGzSRO/QB0Trv+aJzvNLKlIa4U3UzMgcLMdNs1r2rZD3xEmBvvF6dTl/a84QEZsFC5T97W5qRgHhS/6SGEJ/vbX3UuNCh0dJY7Vt42iAVDI8kAfO68q/+A1zF5nZpt69ryp1nwvOs6Ezn5NpU7UqP4FwvJui7aUj3WIEUsfiQhSO/kG3qPutFZCGkrBE8I4UY5/Uv//uS6VoOGCqojmT+yd6/11lN5ALmyAZ2RIJP3BxkfTfW+vmHSuR
 OxXAdYcd
 FcZKXo8N3SOSkLy+imPxYJccuB3VxXEtsnex0ylqkDk1tu5pi/1+JeCAr0C+1pHSqup6t4i/bZajep8UHPaTDwZw1BUF27OG40ghe+h32ekbsh3akO8VNJQs5a0JcRg99wkI5FHVTz0GXukdA83//jIGk/QREZR7xkjlyzFq68lOMpX/I55fI8wt6V/xa0Vb16jqqAkxTgDLeSs9DgMA3FR14kCpyUKqQ8lXsZ++4rIT2Tocy9pMk0JndabseB199eMuRQV5VdpqS4pEtO6uaC8Kr/6tjdF8B2WiwPEARCdAUBlEAmNqsq+NV/2huT3kUPP/49R3s5l1Bknz3+m3tFkDjimbiPuFyAROkO9x3CNrFIfKUrZFPdcYB9niNPgOJuFkSQsmqOugl/d5mi2gvrj9LNd2c9AJippxj8AecTtCccqdUN+0LSK2hsAZoOztlIZ1bCJS/QSTyFb5Cu2fVzBX+0bMnU7xwr5JYqW9U5Lc5BoB/ZGqYIRWXbyRZbSaT01yHZfCnLYyULuALyHPc2BkCUgHkIsCCAHNovZBQy1gs2gYFx5IEC18vElfWby10aJAlvXia91zM9KwggSjUdc7BiVr3slDECNn8XsmxZowSXv2sl0AriPVu5fobLExJOF9yTvOv+BnZLwxdZRHiqJPeUS7skhniq6fzQKxHFN6MpjNaY5evnGgVg6KFShkWcP75
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/18 11:25AM, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> Reset the page offsets when clearing the anon rmap.
> 
> Since this operation is repeated in a number of places, introduce
> vma_reset_anon_pgoff() to abstract it.
> 
> Note that in each case, if the VMA is file-backed, the page offset must
> remain the same. Only pure anonymous VMAs have their page offset reset. The
> anonymous page offset, however, is updated each time.
> 
> MAP_PRIVATE file-backed mappings also retain their page offset, as this
> indexes the file whilst the anonymous page offset indexes into CoW'd pages.
> 
> Despite my best efforts there are still 'special' VMAs - that is VDSO,
> VVAR, etc. - these have no file, but are not anonymous, and thus correctly
> retain their page offset.
> 
> Add a check asserting that no VMA undergoing reset has an anonymous reverse
> mapping - as resetting a VMA which has folios pointing to it would be
> incorrect.
> 
> Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
> separate vma->vm_file check.
> 
> Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>


