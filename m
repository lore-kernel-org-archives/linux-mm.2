Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C3DC606A339
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrcUM9t7
Received: by kanga.kvack.org (Postfix)
	id 9B72C6B05D3; Thu,  3 Dec 2026 09:26:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98E5A6B05D4; Thu,  3 Dec 2026 09:26:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A3EB6B05D5; Thu,  3 Dec 2026 09:26:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5BC8F6B05D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B383514072D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:29 +0000 (UTC)
X-FDA: 85502897298.12.055D114
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id C7CA9180007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:27 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UrcUM9t7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.42 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307988;
	b=xAwlpXsKqGHJ8SWSNOPs3UNUrfTSDTjTdR4MOmvjwmilDsaiGvIgbJT60o3by/JG7lnSGx
	9Z1GXXolfFlLhD/KhAFMtuh8heptG/jVy0QnIyZT6oIjVQju3MEi1/tQ7uqK9YntJDYCxM
	xkIt/yPGda3QYgXOMLLagdV6w3c4Acg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=96nMNz4eBPVfhJs76UQC0+J7jgYW1EUN8RqkSBfXYuU=;
	b=5CmsBi9dZa1kizccgb/Ga9Uar+pBzzEi4ztMkCiFre5hgxxgX9QQoWzw0dJQlAftTexRIT
	3mOMOd+5Tn6kZNEsL8Ph2k1YA6enTzB6xuM4i1ACUOyhDKdqEIR7QHF76gd0WA/LhZb1Gv
	uZm4qVq1aALMntKISo3eq/WSsEg2NKA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UrcUM9t7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.42 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fPq2xnPdH0E7yQqlP8WOy11TG6TE8WLMLPP0+q6c4Ck=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307986; v=1; x=1796912786;
 b=UrcUM9t7FnuSXIT+S8NOf1WX3rVDGuCtBuqospQhLdBEaDcqhQ1rLuFvXcVX3gTDssyqM9fC
 7pFQKBRhFQbrDy1PHhxsTjZUdo9CxAeLSdaYAGh+GVTDQyqtPyTUHXo4izcMk7b4/Y491wgqu3M
 95aVqET/rUg9izV5ietzRRoo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0d80a69b2cc2e80c;
	Thu, 03 Dec 2026 14:26:26 +0000
X-Mizu-Trace-ID: 0d80a69b2cc2e80c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:25:43 +0000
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
	maple-tree@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 02/14] lib/maple_tree: specify
 SLAB_MAY_ACCOUNT for maple_node cache
Message-ID: <axF70-_7sA3e-82n@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-2-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-2-7c680f02a734@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C7CA9180007
X-Rspam-User:
X-Stat-Signature: 8bntgox438my4p89masxpi1t4gsjp9a1
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307987-497399
X-HE-Meta: U2FsdGVkX1+njpY7389jz3WOK66TOr5CexoBTsEo7K4wT1+vtSDm7/X3vNiuXRZ973kTHU2t56wPlmFsRpRUv4rIlfVBMyw/1va+A3e4wDg7cOXYo/gxCox2nyAVJ+ba6ml1XHzfFb8Rm8bve3OBLtcqorcRWud+g731YzlRb4HcwzSCr9aXMS2Wh0C7JsPD7KyKa8C8Ck3y5wZYJCoxq2fHFADlUxMfECcWPw4auzYHiMi3a9fBRbYBroJKSXVluIHiz4pQnHyricoLYoJECgZv7zHSXaipKDyIqjiG0OXTBdu2aLTSO35j+aUcM2kzvrk0CW9XgZVHQ5hL85h/0XM5W0OMcytvgX47fJZZldlKQL2urW9rfRDop5IgPtsitqevf0ZFUdbXW79ZQVwGNo+caAjVWXUk6cIStTivRwTLiwyIDupjrBxB1vwMOklKRqSHW4aPpScwBr1v/ZcuJyIH6kJWYe8VJd/VQMqIvp2pwriwTCUDy+lvVxXiGB9R3XoQyahY44xKmRzTJzh4MoR+N4mMuhJT7Kdf3hei69XKb1NOfDqGa+oowkvTjRuz5mAcMkdqvCe1XLmCff1VqpyDsV9sT38TA6w8IBM7neY2JCs7jGfCalXHH2j6axSqw9pLa3g4jKAuS4W5u8sDsufdrIjXB2UuXYZ4C+N40enAoGhAjvxTGY40b6v16u+NIVDM4HWogavS0ITuFCqMQTvZ+ehKsd+tszT9jE5zBEWun942CZRquddRJ/BufI5vcCnOTTWptSJLSa0CQKYDmyF2A/VUg3FUMfzC9f9rhnIk5DbghSYwRIFBvlqLKccS7Tv/Q/vj3acSzG61D4mCqsAvOj3kc8RW1X6s4FtFJ+pv4N1i15HPinQlYtzPvxoCy3B4TU/nAvgT5EFHizNT/04NG7hNPy+PRS9TGyRF8Kt8hx1TCRVbTsSmxFsH3s1f51zgWkk7daZW1zzUF5Q
 sKjkaxNB
 HOprNgPHXWs8lfvFGhJ82UfRVns/F2ftceNnZnpww1e5X+v3OEJliAb6h+18D0HX/etu99Mj3m8e7S2Rcth9tbG05aah+V9t5kse174Nyhf/2LCHXX+qdugwohfGMdVFrrFYChnyZSmlXCvWT27Pm9+Q/sx5Csu+FXQ5fSHvD/ycvJGwtRYS6MXF5TTxiEYIxG6scFSZ6kXv+R9P/aUoGX4QURdNBMxfAnafTT7q4bGu4tAe82s5AV3gjb8n8LGzyZK+EcdgRa4VUQ0kQsgwraQWuBGAXv0Oz54nnumylBiEuqcAfqmSqR9ExxqdTDSD8G4pppqYn3/8M6Ag77geTYZBhehJQQHjjpdx0Q4IHJ61qiVefolqi7SIoQ5cpld2LDxnpyVG2kD4tvM7Yl5hP9MIPqlcXfT0EbKZBjZTiMxE9XEBm18Pye3TdWH6VxU81QXQtLup2vtCsusDeO75n5lC++m41YNZGHHhXTB2BRrrF/8dMizltmNtktKf6rJ+CIMtXArlrpg876UU/hBVoiq0kox1A+oKTCh34l3F8bxuh9uDLaAg3rae2XWq2oBGbFH4NaGFD5BmcoL/fl3n5DPjPwl9Qb0CquzW/Rjy1gij0ttSYBl2qNg/mAArPmblcDHDnE/2yQgd/MYMDhU69TEcBEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:03PM +0000, Harry Yoo (Meta) wrote:
> Maple tree users can pass accounted gfp flags down to node allocations
> (e.g. arm64 KVM's smccc_filter uses GFP_KERNEL_ACCOUNT). Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: mtree_insert_range(GFP_KERNEL_ACCOUNT) -> mas_nomem()
>   -> mas_alloc_nodes() -> kmem_cache_alloc(maple_node_cache)
> 
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Alice Ryhl <aliceryhl@google.com>
> Cc: Andrew Ballance <andrewjballance@gmail.com>
> Cc: maple-tree@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/maple_tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

