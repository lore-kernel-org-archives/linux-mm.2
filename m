Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BA0E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmXOB+j5
Received: by kanga.kvack.org (Postfix)
	id 14EAE6B05B4; Sun, 29 Nov 2026 22:57:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 100946B05B5; Sun, 29 Nov 2026 22:57:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 014CB6B05B6; Sun, 29 Nov 2026 22:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D52B16B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:57:07 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 315481A0882
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:57:05 +0000 (UTC)
X-FDA: 85490424810.14.DD4B077
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2A48C40004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:57:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vmXOB+j5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.218 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796011023;
	b=wf7eGNOvU/L6tIiZU361Zg7TktfCsVa2yFzizvAaC80tEXp36X3EvCkKjI7k7NbzkkCKzJ
	CEsO9wnKj7c+Yt86hgwsVc5wgSzKlRN/2WK2EeZaDH4/nZa09iFDpLnKQi4q4ZUFws2hA4
	S31P72nTtIBx/PwJ2GnFvJP28wHtD4c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796011023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cW30ydq0BtWSM+lLmY0Kqa9E3o66lqqL4imBrv7IaxU=;
	b=lx9nSWH4zyf/XO5dITnwQB2+wxwLJn2ThtidhZ+65RWxWBdeLWcExjgWJ/gcwPYTCDIvma
	/ZcB1D+2M7dzT8y2eqDP2iTovRvBD6gDWXR/kJk5wCWwik4p4lxBT5TeBBU5gjKJaNuWtn
	xh6cI+xOjhh0r55ti4SCe9EPfRJ7PXQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vmXOB+j5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.218 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=E+1bXjd5rsaWHyO+Mg/4/a2jLnJDx/HYYCG9eIiS8eI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796011021; v=1; x=1796615821;
 b=vmXOB+j5si2dt/gE3Lx7B3R669Z4DUQPdjIXr8v4G9YC4xoLp0Wdhxg+Jv9MHh4YIb7cfmxI
 apGPaoXNUp/sxK+JOOzLgi1EH5BcePbKpS9d11d0oVpUmi/67osuFWNHBSvvdav3LLOkOIufu0K
 hYvxw2mbVWhhh0e1jOR7nJ9Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7d9b14a34f30ac68;
	Mon, 30 Nov 2026 03:57:01 +0000
X-Mizu-Trace-ID: 7d9b14a34f30ac68
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 03:56:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS macros
Message-ID: <awzv3V3ioGi1SQN6@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-3-37b1631a67b5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-kmalloc-entry-rework-v1-3-37b1631a67b5@kernel.org>
X-Stat-Signature: 9qa4wi3q846sffs44ug8yog73zsyzraa
X-Rspamd-Queue-Id: 2A48C40004
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796011022-994593
X-HE-Meta: U2FsdGVkX1+m1p8npWqafYXyswEKPdNanZidfr4wuqizqDRKToceNkCMYKzpB5yQ7KMisCl5N/Azjt7dCvGizbh/47uxXIFfWPGoQPv8I5BsBNU46ycxFl5wU3AYuWASJlkWw/kD49XXIzZtyeB0VH+aKGWr8o3PzpTGfKMO+qTt3XZHPxYpBT+EHgDhPWeH9AG+cRiVDwHTxja0zwKkjXvxNcE4aCAERs1sVAWRBYrILLgqIc7cJOZ0FUIWFsYH7Dx/+tYlX9OQdnpBaBBhwS3wBgzB5H66pcPXJmdcqQnMBQl9U5P1nann03gTOvYNx0ojVgpojuWYLQzOKXSW1tPUKbI02i1AJqKw/pbELDV8aiGdmtU3yJinT6ZyDDTgirSHsSkhh/d8Pa9JZ/8em3E9XnrGDpNpCVYY1W1QvmmPIZ0K89PXigfZ8seSOXx5DdqKvR4Ng06aS58fgiLZ+mbWVWQYGRzzrgUaVEDV24Cumlf4EqolUnLI/ryq4mmuKuOK/UbZuft2kYsvBG98zZeVrWp1dwo4KOiXD1EiLTDWI4KKc6Osj5p27xuxOzNZfojLH53w7lRA3W/RnKMhkBQCHMAJtjjHoAG/5IQFXYDX64ECvKaiEoo+g2T2nTU8sGvz7gCBzps9MHKUAGCGz3WdTMXb4+vAUojzpQekcyFBum6svKfaB3zCqh5S3/wWDistBq9YAZnTNIXd0bYSnq0gFj2GKW0wf+JtM4VxsqVvbV+K2TAZg5NTialGL7N4Zhz2c7MHBcyCXo+WwA4Y/l9tJuoCb3FBUolEmL4vg50hHvCBXXJOutog5b0ZnFK1n1cFwDoFn19ZgQDxn745KUxlzjppLVQxT6NUOeuUbBPtJFl0zOm9c5T239FtDqMACE9044SCOQ6zfftcW5Pt9BwY95CbTdLL98LSngKZQSfCgwGQrhUlKaGjoQho3PA8SgfvJVCjRuGn6xR0D1M
 Vha++zpX
 Zfvh8VlxiMu/qsqVQbE+/UmbmGjRzCeRNATl+Jfm7ayf2lFuiUEsoN8OWYMI3UIjLfzLrSBSrYH/ytMAIBQsLdZDY9PCOIKUNLcvlzp76Wsk7z7kvmnijTp1eWLu5kGL5VZAnRUwf3Q4gu7pVW1NL7M/I35Qw4daN4zoaX02hGHhxkBoEOP5UoWaWcSYOOY7qTIGESOCUKzVJ7U8hmM2ndLB5uTa9BrEikCkgOg3ATqV4yOT+RKiVfu3y6p1ZIEVleWwMop34pYs+FQr0cc1B0xwwZy9Ya/xv+TI60ZXOUtrAxqUczsiHubHhMdR8pFhGMYT600LphX1G1rL29gNrtD4vuDV6AMnPoM9GP00/LjZTe6zfA491c79oecVycDiSDZTmn2x162jhjM8rMhlbCZ8qGPkii7h5SEV1R0Kjj/LbewEWzBcNtRVRpLRvoan0KZw3NncjOKmC4w3Zy6iCdmA0awLIUhE0Eytz6e5xSUklxMqDK67Kkky6YHNxN8TDtdGfIsJiYOOC2dAe7KguLTsf9ZSQfPlI6Q2ycI1CKy5ozZc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 05:30:04PM +0100, Vlastimil Babka (SUSE) wrote:
> Now that kmem_buckets allocations have their own entry points, we can
> drop the corresponding macros for kmalloc functions. BUCKET_PARAMS can
> be dropped completely and KMALLOC_PARAMS users can use TOKEN_PARAMS for
> handling just the randomization tokens.
> 
> Passing hardcoded NULL kmem_buckets pointer to __do_kmalloc_node() is
> cheap because it (and everything that cares about the pointer) is
> inlined.
> 
> This has a minor reduction effect on kmalloc_node() family of callers
> not passing the NULL buckets pointer anymore with CONFIG_SLAB_BUCKETS=y,
> as expected.
> 
> add/remove: 1/1 grow/shrink: 51/217 up/down: 1316/-1798 (-482)
> 
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  include/linux/slab.h | 37 ++++++++-----------------------------
>  mm/slub.c            | 19 ++++++++-----------
>  2 files changed, 16 insertions(+), 40 deletions(-)
> 
> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index 46ecf99f044e..bf6ce52fd105 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -933,27 +933,6 @@ void *kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *cachep, gfp_t gfp,
>  
>  unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
>  
> -/*
> - * These macros allow declaring a kmem_buckets * parameter alongside size, which
> - * can be compiled out with CONFIG_SLAB_BUCKETS=n so that a large number of call
> - * sites don't have to pass NULL.
> - */
> -#ifdef CONFIG_SLAB_BUCKETS
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size), kmem_buckets *(_b)
> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size), (_b)
> -#define PASS_BUCKET_PARAM(_b)		(_b)
> -#else
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size)

We still have two leftovers:

tools/lib/python/kdoc/xforms_lists.py:95:        (CMatch("DECL_BUCKET_PARAMS"), r"\1, \2"),
tools/unittests/test_cmatch.py:351:        (CMatch("DECL_BUCKET_PARAMS"), r"\1, \2"),

> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size)
> -#define PASS_BUCKET_PARAM(_b)		NULL
> -#endif
> -
> -#define DECL_KMALLOC_PARAMS(_size, _b, _token) DECL_BUCKET_PARAMS(_size, _b) \
> -					       DECL_TOKEN_PARAM(_token)
> -
> -#define PASS_KMALLOC_PARAMS(_size, _b, _token) PASS_BUCKET_PARAMS(_size, _b) \
> -					       _PASS_TOKEN_PARAM(_token)
> -

-- 
Thanks,
Hao

