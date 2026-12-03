Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41B0C606A696
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oiO4Wpa6
Received: by kanga.kvack.org (Postfix)
	id 5D96D6B05C1; Thu,  3 Dec 2026 09:55:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B17D6B05C2; Thu,  3 Dec 2026 09:55:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C7D76B05C3; Thu,  3 Dec 2026 09:55:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2DEFC6B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:55:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B20D512074D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:55:46 +0000 (UTC)
X-FDA: 85502971092.27.32E2176
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8DA1D40012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:55:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oiO4Wpa6;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309745;
	b=QjLfkcgnb35UwoENgSqlEGBHLxip3KvrsiNW1aRJ5parqDUeoRh8W+BaJ4qrm6nUfTDI3a
	zDfUy9dCdvSgDgR+hB76OO87FQfVGMP76F5j9p4d6tPG8PY/ZizY9A+NYOaDvvllaPOxo4
	26/2N6zCE6Oi6InzQMVWuPNJqejcevA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V7SCrIhwujnY2HkOncONxs7M7ohZk3fLlk6xY4QxqXs=;
	b=KdIevrsDX3HO6hJH2p7i4ZmnhXFGCvoBbwu0WaBH2xae2XG3H7hlYtoQXUyoqCkiHYMTdV
	TSW7cYO4Yw5QJYpAfmMPh6UwP/C6ROLnFFzMSNNrMbK+euGnwEzDC6thc8VB5ZIUvkaIvQ
	XeGjMRou+bindNj7Lag5awhskcmyOHQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oiO4Wpa6;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dBh6ss7iklwS2EJhIWOEtKnA5Hkr2R2LiT8MgTp818I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309743; v=1; x=1796914543;
 b=oiO4Wpa6cR2EHv2Xuh7kL26eRoiKqxwn0w0dGYn5DD32J6nLweyNtNpeEruIseL5VL3SSBVV
 E8zL2mYMo/TA+PHJf/tVo70YsS52ch6BkSNAhz80SiNmvBtVuqNfFYy1iTL19vQCT1y24rlnHeQ
 XXmStE9Xm5mQgr5H9j5WrVGI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d411ee7e151e7e23;
	Thu, 03 Dec 2026 14:55:42 +0000
X-Mizu-Trace-ID: d411ee7e151e7e23
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:55:06 +0000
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
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH slab/for-next v2 08/14] powerpc/mm: specify
 SLAB_MAY_ACCOUNT for pgtable caches
Message-ID: <axGCrkl53C9R6qxj@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 8DA1D40012
X-Rspam-User:
X-Stat-Signature: zf6kfxqsrkcg7zpgm63ht8rb9zkaaoxp
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309744-377893
X-HE-Meta: U2FsdGVkX19Zlx1Ks37Z6GJ5LVR0I6n4pryWtqx5d1H0Elq9UH/rFWexnqUBEcUMNnsvBjDLElFHlk8yyTnSTWFo0iMSHvnaWCECXUCGIPiDH2CoCP2BgzyvkT3hcRc93kzUX9eycQtdXHbJ7YSnp2WC774AQiEMkzdexowQ9UYQ/rYQ7rmaY1REwnMvp71UPJ0BSON+QcRVPIAtzmjemF+aSZc70J8ktXT6sK6C1ftgv61LQJA21Dm2tVTXDkEDNapuDLFfKObZy4uA/pPmIH4A8OEw5L/FLwzCbl+QUQrXoZ9qrdOwXFOdl84opfYKN5pv5bTtAfMzVkvnkfWkXBwKkwrkqgwE4MmzPcp7qx96oCDevQ7NjMeLHeCb1HxrX8IwZ9AJ2bnV/Dtyn1wk1TVAksQZy1Md6BFvwBlFBuhl0FtMqmqWGJbingIiT8YNTGzUTIJRdmsZQkHwNJuAtYoQhncZfb/rWmZxFN9KReYer8cuKm166wFETDl0jthJuvzEZvN6Kmuk4vu1im8SJgdZdjxZJCEO0h0sdDe/Rgx3xsKYpDGh2TD+Gjko/+EIP4EE6M+YH6MsOziYS+ZevWivfTJnBj/KhATBdYjSci20Hmo406yTYmJFrPr84uzap6lMHKm+BEV/PJM1lDUFjkQDIR65alWfB/mbAKEw3e3HaZA3ENiXkQfNuXTLWWN6KHd8lZqxDj4xEjyC4744xrSiuFBtTtiQiC3pH45l3+qBiY1D+yYqqA690U/3VAWwp+dwQweFDJL+AS0Ef3uLwudyqTssslvJ2qfqDgbpoKLUj4/qPZ0pDVoUjTbrbEOXeFeiYvwilvtrK3UfTMy6kijprtcNrkOpKr2cTUafwF4KQEPXVzKNuWdQMYTW+EmShPt6BYeDCsrKdA5yApEcxCT3wSIIBOXS63qL2A0VNFSdfWUlyRXPdZsdKlvWkP+8L/kFbZ8DQwEhbYOspvH
 5yRit9gC
 2vp5rRtvOhHiM54ZKpEMnlcWKUS3NBqkejHc7QQKalLAdkWUnrpywyj3GsgTcNBy+sb4hQmPfv01Noz7T7vo/6leexFqhaTLdSYcH8QX/Ue/NQ1ThcmdWVXQlYLDzfofxLe5IYuFY8YhjL9FH0qWSNB4WEqtxEv3s2bbbSW7EyXMej6pytEZq+2ZO10V4gpV+Ub2PJdD+bqD5vFUmOIhUeAJk0EE3uAhAGnipoBu8TRzWsY8GOAsOLkW9mqg+YhMTd2UA4ztiohaXa8HyLNkfV5szEGLjaAl8YLz07V06WSGMDm7KlCQs8TZYVJD7HqsA0v8Kc2jit6BEVbnT7+fWdWNUF2rXTkytXtzipHP1j7kPkMLLEM2T6zYiAQeZnemoURPYbztEg2TZtDPFLkLxNTZumHrKuqunPsrRiFBB76svWMsB1DV9bMGSccLguVV4J+z/tf1cVP0KcUITv6mUzqr0s7EPyQXpj1mvAcXZKcGipM7kt8WWtR8nrYdgnE3FJDpGO6Ci+tX5CEle9+HsFQGkairYIjIdxyeNfIdwvIKRagUhDSeXBmMGNvlOaDvJYC99VEvtFQGMnCwGOGgV+QzSgFA6q7gL2uKFnjo5cOmhw+F+Ptk7anE5QuuSbqfPYNieebwKvciiYFc5CuhHcZIFjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:09PM +0000, Harry Yoo (Meta) wrote:
> User page tables are allocated from PGT_CACHE() with
> pgtable_gfp_flags(), which adds __GFP_ACCOUNT for non-kernel mms.
> Specify SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(PGT_CACHE(PGD_INDEX_SIZE),
>                       pgtable_gfp_flags(mm, GFP_KERNEL))
> 
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: linuxppc-dev@lists.ozlabs.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/powerpc/mm/init-common.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

