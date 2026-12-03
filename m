Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519D4606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xD+cvTdn
Received: by kanga.kvack.org (Postfix)
	id 48E0E6B05B2; Thu,  3 Dec 2026 09:47:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43F086B05B8; Thu,  3 Dec 2026 09:47:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32E6B6B05B9; Thu,  3 Dec 2026 09:47:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B0D16B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:47:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A05D3A8270
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:47:38 +0000 (UTC)
X-FDA: 85502950596.11.3BEAA40
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	by imf27.hostedemail.com (Postfix) with ESMTP id AD23D40009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xD+cvTdn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309256;
	b=KqUO+V1H18AO9p/i5urN6iXBmFcKdBgNoJwmnQxbaYKvebj0q7yPyQre7vmg7pxhA0DNZ5
	pQnUm3vkmj4BmFAql0n/jLHfKyY7Q1IEC1OsDTtAMSubTVUUc0WzNpOH/7g1wRJMVcXnnu
	8jMX+juCoFNlQf1SD6kdvTn7ilEvDro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wjui2GO8GLvC0QNAQzOto6wyLlmlAMICZb3PdGmS2yM=;
	b=AzX78sA8fnEVNM6Ra79VFohUsZYS0z2kpBtfW5kJLO9zFBMZeC32iYFac9xO7L7ReUghWK
	TC0662kXKF3nX6HwuAuyT5KRfNyi+hwk/wx1K22kgL1QeT1ZJ5+F1pya8QuJgRpZx5s3X6
	S97nA852Q5b71wymaF0LD2Hvimd1ioc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xD+cvTdn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=c/a/KmDEEa+uk2wDXj42bQrfXGJq2fw5eWRRnx5eO9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309253; v=1; x=1796914053;
 b=xD+cvTdn2o6I9rkKn/9FQVo4jf4CBV/GfUTmFKsjTGLwnqeCtsJXoHgoFLgP2qDK9lpHniu/
 nQ3qvrA75PkLxdHJBazbFZcBtCWywGBZhkVEO6G/MVdwKMS5r5ysRJCqNmASHHovEkBuTcYY4hw
 d33wUzHLbOk8OGd6tAyzhE9o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 472e7812724dfb38;
	Thu, 03 Dec 2026 14:47:32 +0000
X-Mizu-Trace-ID: 472e7812724dfb38
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:46:58 +0000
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
Subject: Re: [PATCH slab/for-next v2 04/14] fs/buffer: specify
 SLAB_MAY_ACCOUNT for buffer_head cache
Message-ID: <axGAPSLRmSWOXiBT@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-4-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-4-7c680f02a734@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: AD23D40009
X-Rspamd-Server: rspam12
X-Stat-Signature: 5ge3u9wi4zbaac5ergj4zcksrb6y7ii4
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309256-370944
X-HE-Meta: U2FsdGVkX191J4TrghjYkAOXDPvVs0EJekxFueJulR9fpAcdpER+Gbul1S0qN37wUAKaRkkGjDcYTqvMbhw9AAhl1lYuQ2XOpBTA2mmbtXUWQYZ8QFU4CIoAtJCwm+jiw5f6V73m0EZOJv7VBfckhI4GLoLV6rLU99tkAvwFUyeE5aFg7pf6uPEt6VhK/vfDh/0qff9TG4OVdgaa5//xvLsfMnkzG/wtEzktVlbCihEPCNS25flp/gNX09kBBgm1wb4wKwF39gc7L844mxy95+GKLCzKxvTZOHgl5CKj/ke7mxtWs17FLGU2/zLAmB9sWihf7Q04OEqWnLOYdvgpZ2FhEBqDeKjJ/aRUBuwPz+JAe+PGBu2T3ZUuCuE2lpCYfifRjM0s859SR97IE911ZnHrQrn9p9w3IB3Sgwbkp2En2F+iJo3bxe5meVYDPAF78Z3UnpMHxO4ZX6a1ep0n3qfTa+jMpuCcSpEbFo/sR2avfFCvx4Xr71qi6GkCjPdGNWa2Y4iHwnuvUH9JPem041c9yZrhEI9ZRGIYCdwGKIrrqWyEtwhLUvbBvQhyyhgJRRXWchffsumzfhsdrhIdX21HCzGsScOpOeJ2/L2jOKNcDxLQ99OEE2aRIv8tLwWHkxPaZoHPWeVuil9eLLA4OZIG7CnXyzU3fR092511Yz/a8QzbtLQ2STibVivSJhdBzKWy4yA8RnTRNiHo4lQ+yssws8P2picuM5uhnXbGWrhuYusuG4aq8ro9SGNp9Fqh8Kr3emDNjEenMkuFwGSunT0OgiK5lTUwyetVD7njCqpY3XHJ/HBlK7LP78Jlywt0hUqZKYM5sDi4vxsLr19LiG7e2gty47U8QxTQDg//r4HRP+QjA6Cg/QcWT2XRAy07+vfNoi+mDm23dgHQHGF/G1BfrjWDeLhnAbOrJFRiZJZyBFNZZbpA6R3K+xM+Oha30IuEXXxzxHom0FOs7y4
 YcZ16H/O
 b4hPv47WEcs+KRwCXZUp9FZ0MSjmzfiWwZrvuAnBHVLiBUC7ENQ3ReWRUXuW8q0PPRP5Petp7cAvK2XhVhj3iMCvDksoGzbnlvDGT7fN07L+8gUZlhp9cx0Ic6IhBJ9vjgZYc1bu7MdmXOVPSCMUQxy3b58lqPBMiVdy2j+zX8IzsyH60YkUBQVq7JXi6DQHy4dhzyHKqM3nfuo3EFoSR0+fH/Lc0g+BJAs17ggpv8pVOHtiYtL+kcwByj4iQz5Cf12cwQ38kf1dct3IAkK25TUGRFIoTSwRLTrL3/lehqJ1a6gAwQpMSUv8UN++V3QZVB3uKykZkyXuudi9fRIKUPNAB6UOMcijddhjdYDCLch3dWWdCJ6gIkVf0KwhCnScj0CaiuIqSDYrNeSobeO2uGy3RQ9j1E5PLYIU5YpM9alzwf2ebJrNT8rhBIZqGV1mOwDEsgr2ILG7mg58JXKkRA5HW2urwIXNwQ67MEs7FHemCX4CmQiwYCNQig9jtTnFHBEtG6ruHKg2uiQv/IRsgm1+dMD0bkJM6W762Ju3fopsDjz6GM3nDiF6UWFAthdnwhriSKtogKsqYXFQoWPgr1dMd3PYtX2PUfXeuvKv/rXwyzRE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:05PM +0000, Harry Yoo (Meta) wrote:
> Buffer heads are allocated with __GFP_ACCOUNT to charge them to the
> memcg of the folio they are attached to. Specify SLAB_MAY_ACCOUNT when
> the object may be charged to a memcg. __GFP_ACCOUNT without
> SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: ext4_getblk() -> folio_alloc_buffers(GFP_NOFS | __GFP_ACCOUNT)
>   -> alloc_buffer_head() -> kmem_cache_zalloc(bh_cachep)
> 
> Cc: Alexander Viro <viro@zeniv.linux.org.uk>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/buffer.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

