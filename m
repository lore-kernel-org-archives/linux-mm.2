Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DBE6606A69F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XlE+oefo
Received: by kanga.kvack.org (Postfix)
	id 673046B05BD; Thu,  3 Dec 2026 09:54:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64B026B05BF; Thu,  3 Dec 2026 09:54:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5894C6B05C1; Thu,  3 Dec 2026 09:54:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 30A246B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:54:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0C824140761
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:54:26 +0000 (UTC)
X-FDA: 85502967732.12.563B669
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0CC3240009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:54:23 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XlE+oefo;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309664;
	b=qEu1cE9kBOdqcTsoYC6hZqC7Jq6Kckxi66ODeN2Bf3IzLs7vKWW5+eIp+hpJvM/8tZJY25
	pJPhgME0dP/dxt8bSuNO62VqhFYIR+N64Y6bDvr+RbOSfqxiT7LMDiqbjMZbeuVDc6ClEU
	+VY0bkHjBtT+ztolKWR4+j8n3bqamhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vr+TtZJgfVmeIhXaLogqILLBoPcEPlzoj9fxq4BzxU8=;
	b=WNLldBtEQO8Y3AsIxYX561YGh/Cmn5qaPnY/o1yAJVdX4qC/jaExpJTLUlOM7Cj9ZMB8ZI
	wwV1XgCPUS6Sq+Wv7Ocb+m5cSl1bD4NJwzA3GNpecuKrfnaLmHEzQfq1d9Ic62XA9669eG
	H04y/p3ipgYAXTjLuia6J96HS9smE+w=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XlE+oefo;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iwCUXFDxQLBnDBnEd5fjt8hGs5mZYn7dX3009oDR0Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309662; v=1; x=1796914462;
 b=XlE+oefo76xGVjyt8GZTxEP3yiXheoP13flppAaQrzvDp7WVDDDj4VAn89bBI6jDHZw4EbDp
 e9D5jiYVJjaPxhzPxW0gaY7vmEzKeAjJjESkLj3ZVldTdPbKz5Wrk6/Ny8FNNAVv4K29yKgwIvg
 CQy6IENCjNo8cxMc+bRnngNc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2d3019dcc0b60f67;
	Thu, 03 Dec 2026 14:54:22 +0000
X-Mizu-Trace-ID: 2d3019dcc0b60f67
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:53:47 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 07/14] arm64/mm: specify
 SLAB_MAY_ACCOUNT for pgd_cache
Message-ID: <axGCYYL4G7x3jnQz@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>
X-Stat-Signature: scon8ns9q9erixgbi39jxfmedafaqh8n
X-Rspamd-Queue-Id: 0CC3240009
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309663-352290
X-HE-Meta: U2FsdGVkX1/HViQl+Gif7ejd/o6gR84Tij9IcxidBWDVTOSlFdn8g7YBPxqvbe44F3utKkFNh2a29j9xKfxPUSL8bU8xpHzuHnp3kWs33KkEXL8l35JPqSFB8S6kibLV3m8rBCNBy91clY1Gr9GXI6K8t3B85vQmjUM/I9Wg58tJ7vC42/9UzlkB2RTsuDPE++iRqvk5v+4W8RGmiNxuo5RSU3K8takVH1hL2qEd45eHKC6VP4djKh2zZIGzwpAhxsCcOvMaNcqNfGv3A4CzEzTXvLN/qgTdybFp9GTAZJa5ojHVAovqMQWJ1N6GIlR2xCQ5JSLNW6NWdKQHJMMBeFSRu4PsnEucFJ2Zel4zZAUlik7ZVgtdqlqNdGzNITpoufOA0xpEfYv1rCAzQWq4YvlkRpyRzPYqadMYQOIPGIbblCQQMS6a2uaX0j6wTmCsUZNNsvlyr2qSmP7S9lmYIM6CA4EqbSlvKNw8iXFkWdtcD6r+Gd3n4Ekn1KCBco4rHOoYG7tEU6p6uHLKfeqs4FqHSiGZPSvvnwqV5ee3QWA4WPgEqtwCrBCdTlMNjdjKx+41SirJgosik1A9rO8ScKCrRoHzw2DTV7Y4ACDAd5FP39HSrNk9FjbnHDANv/94hOwzijTT7g9zEdbnYbI/Tec6WibsYSNzb3wLGLC9QQ8dpE1/TpVCQnQjn9JaPMpxBgYEeQ9YxsUl3qq/DO439kU7ZyxrBhS7EhXiV7Gk0Y1vF4QNOxtFmCeO/VwS0CispbFLRpeYbxxtNQTBZ9S/SwpHkN00UsA/VtK0XQZDG3qJWZLYn7USAVlM2fH9VhOD18JaYaOarzH7k11VqfEWnJl+sARmdPcWhHV+QBmF64TV+xtg8ppYC8d4LyAHXydyMjPFAMCMrXICIMm3cclLcZpRxC5vke/r0kpfQSCngORgKjchpyBLT0MMoomBBtqw/109L28udgdpMau/Hgi
 ypTEuFhc
 eeMa9gDGGLe1PE8Ekz7aHq9VfpeDJV3ew9d2z6OzZokebEQUOyfC0QBLA7PLQXyrGIPcH6iielD7KcLJ72OJHLmUTtvd6P6Hpf9TEKEEQFlVzzC8U1zYAh5CWKvFCrzmHPmrpDU7r1Te5ltfsLQIK+5AaZLCrVuyJChZiLEH6neGHRHCtKxWKW+kctGGRj1azrkYhJEx13mNW3itw2WOcI72A96ZE9GZ2gBHGkFn2rTewUPuAI1ntJR87aUquSzgHqqTEWsBDr8mHlRbbcxrXEYt5QSN/6F4HGzNedQOXpjDUbI/6vRIoNimuaXHRwn3CNNkUh+VZf8T2J2Re8pwiyAIxrAhuvMZ235Ju1aNOx0fR9QIXlOR2TFHFqDbDDfHSaCD8PFtPprhiuOEEtPNfIAPgMFifBAgbY8VE043wrq0KDSCIBFyGNkuieAF9MYPEnSY6d09UeZ5yNCQPOMkb9djbYjqyTgvcIVl0ZCnUdJ/MxM6Uyq16fj1PzGp18fheAQG7esM79Eikd4H6BHFBuF1WlSFLC3ySxjY+bv8pQg/6VQrzceXh/vBbxCIcxYPdNb9jvovXth0Xc1hE/omI+KxOiduV0JWlGGUprhcr9egFEejJ8NrswAkroNCBqFdfd2QDdT3tBWHv642RxOGn0Nwf+hBpgVmGnDvrj1wUILJG/bY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:08PM +0000, Harry Yoo (Meta) wrote:
> When PGD_SIZE != PAGE_SIZE, user PGDs are allocated from pgd_cache
> with GFP_PGTABLE_USER, which includes __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path (e.g. 64K pages): copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(pgd_cache, GFP_PGTABLE_USER)
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Mark Rutland <mark.rutland@arm.com>
> Cc: Anshuman Khandual <anshuman.khandual@arm.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/arm64/mm/pgd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

