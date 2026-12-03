Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B3CF606B244
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XIGYMy9W
Received: by kanga.kvack.org (Postfix)
	id 3C3F36B05C3; Thu,  3 Dec 2026 10:01:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39B366B05C4; Thu,  3 Dec 2026 10:01:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B19E6B05C5; Thu,  3 Dec 2026 10:01:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 107B86B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:01:29 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 57295C07B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:01:27 +0000 (UTC)
X-FDA: 85502985414.28.7F2E7A4
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	by imf15.hostedemail.com (Postfix) with ESMTP id 44667A001D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:01:25 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XIGYMy9W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.241 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310085;
	b=n5y9YB9bZZLudwz30+BCI2TqJYdUReypzTAI+6UwP6hDxYl5+QuRDR6NNJ1Fu5KudtS8/e
	JXdmpY0XApQOqjHdvrZ41c9xwOApJeJyASB4OlE0KvLfL4KxnR9Ilc/gA6EcIeJ3F+hAso
	aFECxYi6gc1dlZDje12m8QxGR8E1uzY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T8QG7tm8vW222A65PmGFA8JUzQDRWT8MKE7FozTwyvI=;
	b=BadkyiZDfqiG7mCQFYhYJerHWuAzmFY9qJPehV19dcaTleUUPYC6lrqpnXVjb037RcqVgL
	2DWFL77Ja9A57w1AtuvSP2EaMIrk9HZYLFbWF1h+oQk9BDDlhyTfQ6Z+ozxsxoFVPEuWro
	CljD48GkFppiWvU4cqyWl2ogo2phv6A=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XIGYMy9W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.241 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qN0UP3JSXiTggxHt9vQzkC+Pr01SuIbbRfzUHP6FY8o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310084; v=1; x=1796914884;
 b=XIGYMy9WcyuYKvNoI2yINc2NR/OQZsYmNifRZ0scJB2eKOu+OmVNDMCs6obF1hgK61+4BaEb
 Dxd2qUno36RzDZisjHW9pwS+m3ue8LIiK3A/fSVO5cnQjbsSVWh0igKUHpaEkUTZkDYW+e+EJr9
 hw3JN3UKrCR8E/Az0iYj2uuE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fcec87ee07399798;
	Thu, 03 Dec 2026 15:01:23 +0000
X-Mizu-Trace-ID: fcec87ee07399798
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:01:03 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 11/14] smack: specify SLAB_MAY_ACCOUNT
 for smack_rule cache
Message-ID: <axGEHmj68V7T2p39@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-11-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-11-7c680f02a734@kernel.org>
X-Stat-Signature: uxkghey6m5p8gumrok15wdsu4a3n7n5y
X-Rspamd-Queue-Id: 44667A001D
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310085-793152
X-HE-Meta: U2FsdGVkX1/Kl+WhKvnEUqmjB+7GiclT5jCXFhWs+L1c1+cr+q1Yqr+TkwvkQs5gbnsTkG+1LZ2ygL27QoclGqJc0QPPLrQQvGw4KBYghO3QkI7Zavsz6tklr5MwDKr2qfGPITseMRr5NQsNTzB+hHJ9ei2xiwrM2/N+2ytnBJkRIUFgdrUor30ZcGfhhfIT5hz3ai9QL9FvOpDc7/yrNXJfAalY3e5XfGsSIJowIaBCQMnF135kgcwKXsG1LMnpx0idTGNyHFZqXOh1sh2uhwwp6jQsAZzXM3RAcgnx8psj/08u2yKcOLeIhv7/a9YFYStqhNJMlFAZYOqUxVlNdDI9f6DAPUI1Oi4gVvyYLN9U5garGo7kthCJObIVgcEww1G/q04r2+slxKZfZFHyQ3wf7C72Wu9YT9mjpFJwoWT/1Z7YIibUHZN0MRT39RgFQamaed/kTZlZMm5EbbTeklAr+xxymbxIMa0iSnS5YBum9bH/x4mNKLRnb1wnIa+lSKMjhRYiQG1ulDusX3WQU1Wui8TED4GQRuucLOLkLlX7f3ktbDDtQiE5HHKKN70pMmcBHnhvcQfCx103Zg3ydq81aiPeIgu/SmICvYpYEyYFadkKJrXD8muRaBbQ3vWc6vzAECxAnNfSy7if2GYA87O0kiuMrno6zXofTjetZqUnhtQLGIiMWE4Wq6FpOWKPJE16JW3u5XHgJr5ums9PpyxwcP2oFdJJP60m9TFrX9//iJ/o9NNgliysTmwM3MA/Hb3hqFnhtGGxOvpTBpni04jgluAXX8D7V79bsj2EsX7UzGJnOYAvWPISe5IrIvSSHKlcJQtC5h+x3Kh98Hjb4XDbWR8VIAgeAo2SdFeefUX7OaXrlFjkjW1oN+7jSf6ngWKTzsYNFTdADPD2fZ2SRvszXXkoHkAZlX/J3KpjW6hOd7toYZ5ZyylJqgJSWt1tYxsyLGVfZf9WbBqTmIB
 Ytljr4nQ
 AM+nkvMFDuUtOGB74MTz41hjxZUILp6X8eHhkyHCyOdrlwOM8kyZQr4zkqX5UHIQXDZ2LOUmUlhW5mTO3vFMY+ftnX1cbn12PLlCfwXHgupn7mvYNAKbhbqei2UAQONNBGHmfW0XGW1jpG435sXEm9DWWJDDIGolfTzYI4jGXK6Z+eWnCbZwJAEb0h1ruJP61ODFvkgnyk4HNsmGiTK/8mK66OPxTQwH6hXTaGYvpoVHaY60ABydphiKErDmf+v7W2GZG9pj1UZdCeo4kfOTh55/5hZFRP57D0gX5iPO5WW/m9vkXIyY++SwCAnvDu2ZLU9DXOadK+zfKwp6ImpUGxJqY1wCYTyvzsu9BiG2KS0tmj/GWPvQDPpJYfpipQmIU8nPitf0chzZX3LeaWfT6btW0pHmcYjevyiQ4RduhI2I7QW6e2N+VDkPCD252QnsuKxlrlke/xph+9F5c9QeRmfMbdx87NYI11t3mbJgD5im1dmspV2+XlTV+4ra8SXEduFAIYwjPDZHP8y8lvmgLAZ+nMREDFragbM/YYLpGYQnmhbhZxb4XAxfz1SYOnWWUJ4jDZ7hpChH9h+IXKetf7qaDq7/p2tbbtO/u1D5GTDn9mEzRH4tlluI9ZTQ2mQqm+egewTZHVpgdbGvWY2LBHfMXb01TDkSf43CtoK0wGuWFkGOdQCf2iu2Enw0aAJrhxwHxBzrNLiMdJT0wg75pI3F0cNB6fojwK9c7wbuMYjM78kN5F6InfLNWQz/QwgIcDeO+aCkYSV3L4WjJ7CQnfSQwwkAIiYC4mC6rcNhvpQU3QlUpU3BAMNTh+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:12PM +0000, Harry Yoo (Meta) wrote:
> smk_copy_rules() allocates rules with the gfp passed from
> security_prepare_creds(), which is GFP_KERNEL_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: fork() -> copy_creds() -> prepare_creds()
>   -> security_prepare_creds(GFP_KERNEL_ACCOUNT) -> smack_cred_prepare()
>   -> smk_copy_rules() -> kmem_cache_zalloc(smack_rule_cache)
> 
> Cc: Casey Schaufler <casey@schaufler-ca.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: James Morris <jmorris@namei.org>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Cc: linux-security-module@vger.kernel.org
> Reviewed-by: Casey Schaufler <casey@schaufler-ca.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  security/smack/smack_lsm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

