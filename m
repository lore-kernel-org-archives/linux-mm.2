Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C931606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGJ/SXkz
Received: by kanga.kvack.org (Postfix)
	id 3B72B6B05BD; Thu,  3 Dec 2026 09:21:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 390486B05BE; Thu,  3 Dec 2026 09:21:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A5B86B05BF; Thu,  3 Dec 2026 09:21:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B8B626B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:21:50 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1FC3D1A0117
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:21:50 +0000 (UTC)
X-FDA: 85502885580.29.9A888D2
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	by imf12.hostedemail.com (Postfix) with ESMTP id D41254000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:21:47 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YGJ/SXkz";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307708;
	b=jkCOael7EbueCKRei67B+KRB4GXOixPtVxeGvoXfXIhDSyDMb7ZqUYzNjTnlC1lMTmaJ5Q
	rFRNh2lvSrKYOtuYlIF1BZQOlNbMQSa2V5ZBgOJPPsBSgtcVdPhTvfrzwYXd879L6p13LX
	Mbetf+1WV2fJIRmcKxZ2YfVGK+KOzxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NQ6Bf3IqVk23A8Rl2YbWxLunbsPV8/gtBhqHBsRkwzY=;
	b=htJDo/lbd8+B+s6tMz/aboO3SWHH1OB6ztp/I+8Ai1SAtQonUhpXgaHhVl1EddvraAoINB
	q+X1NIgcIz6Zy7arDCl/JEEN0P0FKKnYL0Hpqx2491sNALp3Is+zI6hK0RqMuoy6pFeMDx
	GgfYKWo0vmPIDlHzMjYIMgLby1CKCtk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YGJ/SXkz";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=emgn/yDVRMTecepzvFuRi0o4KdC5NKjw2dERziCK4gM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307706; v=1; x=1796912506;
 b=YGJ/SXkzHiGOMHqplM1+9OOugLWS1znrsPxNKOiiW+dJXf19nGBF5WMRiRJN3uF0xjtoSpPW
 FU5wcEnfPQkQR8bi/8uufLd8w0aDUL2BuCyRHXxVTY5x9ECgaVMpARYJowCJH/He9725H9ooVpO
 bGoPdadGENl5gooXM9axywBU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 28e63dcba7c177ba;
	Thu, 03 Dec 2026 14:21:46 +0000
X-Mizu-Trace-ID: 28e63dcba7c177ba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:21:00 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 13/14] mm/memcontrol: do not allow
 charging objects without SLAB_MAY_ACCOUNT
Message-ID: <axF6fxtwhiVSmpwI@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>
X-Stat-Signature: 4up3hxaj7e6c35ez3zxnkax3zyx4jis9
X-Rspamd-Queue-Id: D41254000E
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796307707-578068
X-HE-Meta: U2FsdGVkX1/if11aHKHSW+kgzHknOKcaqtfP66xmYl0qcClHjccVMpwWNeoycBoX3mAOTXonF4g9k8vmLP8f9bToitufy2VJt5gn6rAgSY6i0NAMHkrRyDUOEq58Dw6cpyCtXAa6LWBR0EUDLgoNabn0a6LomV8Q8naZLveS0lh90qA/Rf33GAyDOaWKQISGWkQWVslVN/t0SzfPIdrdpjBuZwz+7BpgZCdxB+oGOQd+dTsWrIFrr1syiNLNjrlGOLnURnhuFuWLn8VPRLXmVDX8nXQL7BQ/SKIAc2s2sNL1tNJ0od8kBvdeoVxXu+Y+6sfYOl8TGMs/liaF768qxRvkyUdlofBT2P+f50t2WiJYYDVPwOyK61c5LTdcl/KhP7wJhIavYjjlRBeGKG0prE4ToJ/Wco0AEfykdls+cQMt5i7Iye/3gdHLC2FX6wBXXMHjskkJvQ69K0L0Z3WD2LK4tesuB3BFD6tJlmJErvP4FbbDBrZ11qKyjEbDUCAFH9UIrV1TR1wwbVOu4FzBvCeLBHPNwxbbjMMfNxgGg9/eVbUaeDImVW5PFtUNDj2UXswTdvdTHvF+6zZvRPPMagKy7nxoA7hILh4tQ+VGJfF/XRtb7Je8cjoaZ6/vEb4ZkGEfvXF2jM2HynPlZ9oRKHHhEc34nJkQAFdvD+i7xMJUnjiKbV7s6UbbCRsc+pvEfdzh+9+4n+fjJTCoICC5xcA4Y7Tbv7ElO7HC3KAGNPE9NBCLKENBhT3FnI3wtWSWNgywNp/Z3GGMxXlmZIF/tsbMc63iG0RFsboxOshDezqZFhNTwUYft6iHs4MEIrt7Nz5yWXon0MXnJ+ad3n1dRQNGNtjpCOU69IwS7itk4QzbgTrciIjJNWGoCjirVuRuDn41v5knN6GQ8TE3VocKYaDsFalLb0fN0EnCDeqUEjSiADedCXXxajRuSoiVEyzwczo9QrT4Crrun3flNmi
 JEbS5MMA
 ADgpANyag5NbBpdtH/UYUB/wbJ32BsOId1aTvy6orbIJusNC+kUhEU0rBCgq/uo8Pa9mq7uUFZ7psuP+rUGLKy4ncpjDtAwf9hqFjqDXeRqqzSw0KqYrpTfsIYLlyXsr54qQElXvH3W07/TUdeUsly3Az2t/fUceffv3njtScFDPa8wGBsEOqrgC5cH6+pddGv7zyWGc2C9VIdVdyKsUCpkhMCbN9dtN4Ao++3/oGBl00A/ubhVwu2MnaXmC7AZLABab9AZ74IkwlpXDPTRyVfHZY/bVzp5QFiGD6hS2NiBpr171fcDFXhHM+eTFFdsh1Tq/999jpuZhXPRPp//ZYQ5OinulALcDtd/S8fuladrbF6i9GoF+oxBEBjP/SRAsEFLEqFlmr2R39PR/Lz4YspEnjCMqMrt/CRKi9LSjWVK9WhwFg/hf1YMz8KYTNYvN5IXXU3VGJaSV+4GCg+BkRk5Hi8kIVVd+MLAq0QTPatNHu85L+fg6JhTciVl1vm9GeqaLrLFktH3Xnk7AGVYHLRByczWzvpi+7B0q+B/zeJnojen+ocIoInYpRDeQAsBJVFvjKsoaDM8drqDKjkDbyEBEkqDbEIpZoouxh9QU5V1gko+4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:14PM +0000, Harry Yoo (Meta) wrote:
> Objects of a cache without SLAB_MAY_ACCOUNT cannot store the objcg
> pointer once slabobj_ext space is no longer reserved for every cache.
> Skip charging when __GFP_ACCOUNT hits such a cache, and warn once under
> CONFIG_DEBUG_VM to catch callers that did not opt in.
> 
> Refusing the charge here is sufficient for correctness: an object that
> is never charged does not access the objcg slot again, and the free
> path already skips such caches via slab_needs_objcg().
> 
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: cgroups@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/memcontrol.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index a07cc73acfc7..0eddb16173fd 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3707,6 +3707,12 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
>  	if (unlikely(*p == NULL))
>  		return true;
>  
> +	/* Do not allow __GFP_ACCOUNT without SLAB_MAY_ACCOUNT */
> +	if (unlikely(!cache_needs_objcg(s))) {
> +		VM_WARN_ON_ONCE(1);
> +		return true;
> +	}
> +

Would it be better to put this check before `if (!objcg ||
obj_cgroup_is_root(objcg))`, so we can catch abnormal cases more aggressively?

>  	flags &= gfp_allowed_mask;
>  
>  	if (lru) {
> 
> -- 
> 2.54.0
> 

-- 
Thanks,
Hao

