Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30A2E606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0CIsyru
Received: by kanga.kvack.org (Postfix)
	id 412BA6B05B5; Thu,  3 Dec 2026 09:27:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EA3E6B05D5; Thu,  3 Dec 2026 09:27:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 318646B05B5; Thu,  3 Dec 2026 09:27:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 118C96B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:27:30 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A5E2A1A06A5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:27:29 +0000 (UTC)
X-FDA: 85502899818.18.65FC62A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 06E9BA0006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:27:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0CIsyru;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308048;
	b=R00Vwo5jOlpW6z824rkL6sXOgoPYAfDBquiT3LFfyylA4wSZkYVReYDZn5kN6OtyjXGHmK
	oPD8t0U2Btm4u5enSNTd1EWHWuO1p2aZXkcMf96iEHNQISSxao9kTzt4MzVO7zRGNxUXhw
	3FxqQNSY/7XVI4GrvQmtiQmGUty7vZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q5+pstrq33v/90Pm42Tsvow7HsVOQOP8WDBMlqDtk80=;
	b=mlQcaGWuWD9TewDsRJK8aLYI7+dVzJ+99meMOieIuPnTyAC7BUrY7BNScFjV4tJFb1j+AY
	d0Uj9rGGbirp5EAnK3lMZ+b3hbEbg13dIv7+WKHuXZHrhyMVFR8AmF/TRgB4K5gGVUTlhJ
	TFDxvkv6I+DTk099gdqpwMvlOabPwko=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0CIsyru;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31B2D41B64;
	Thu,  3 Dec 2026 14:27:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9031F0089A;
	Thu,  3 Dec 2026 14:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308047;
	bh=q5+pstrq33v/90Pm42Tsvow7HsVOQOP8WDBMlqDtk80=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n0CIsyruqAvdvHt9BOvyZnQQ1mtfLKGojyla258ZJiSBquYg8qYjZ9Mw4CdwvBULF
	 Ag1tng+p5XBUniR472WOHRQM0aMZXIWIxshhk4JYoCsyvOtMJxnCqcx097au5fR7He
	 LhVKiY4UmSk3+HPAKeDDmDblh1d+vPOQqRKxCI8/6kVu9A76BXsBn6sFEqvab9zA8A
	 ORO6u2mYi6LtBkPZ7FP60KZDt2Xoae+/I82azfFAF/CstBCBwim2EB86aRIdRA64cs
	 ra05aWUwPnxBNosipHe6xzvo3kRUrUVS3c9FYj9OI0CZZ8y3jChA/sVc0E+AhZT4I6
	 3XrLpdIAfGEYA==
Date: Thu, 3 Dec 2026 14:27:25 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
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
Subject: Re: [PATCH slab/for-next v2 14/14] mm/slab: do not set
 SLAB_MAY_ACCOUNT for all caches
Message-ID: <axF7O_lIG4zf9L-9@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF1jxUBKq0Y00tw@fedora>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 06E9BA0006
X-Rspam-User:
X-Stat-Signature: jgmdazfhq9yyiikgj1wj71fbe6b1ewze
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796308047-622385
X-HE-Meta: U2FsdGVkX1+JmTAQUvEfCmyAAV2fwp5wcfH9B30xF1460xPHLlcB2g7fonmE6BGsiVEMZ8H9Vhik0SXD7BX2iEiU1cFyk8IXOzq03QpA1GJFa1Npgc4o8G4sVRqqL6QBO1CZN5ettO87lUlfReykwIX2sp3ntW56XsCUv/k5246HbbNGXOuKM5uU11UyedmAYUV+S1upC3Ws7V4ylldBASCiho4oFgV9nWp7lf18MEHmkd6/dXnmSHw1xus7MvZK0aC/OIsW/E1Li+l0bPv5MPmqO4+IBRpduNA1Cmb9MLDhpHG1CVMvSqx5W7RGJiNXWl1CY4RvAmlIoy29p2eF5dMnbuDtl9HuaVhB5P8EPafMX49atUWk6rgOEFPB5zTBSAtAtmOY7k6kzRR1BCagymxCPoMGIP456oip2zW2D7JFMAoK+U8LMS2BvZVBG6zul7W/awLWSyokn/CyK8s34xelZKkXmzel9XCyNmHbgA/1wUYED6ZxWxQZjv/5h+ccKrkFwwMxa/n+x+i6BsWGMYUhTTMagG29sELTOyqL2UVLt3xWV2xTtIQeOzJsvAPELYm7JqOk5kmaalBkMU13V1VK3d7am+zalw++r43xb2D/hX+8rNKGWiMUEa/2ApSbbl4ogEAMAQBrUtxlQyQdGrnTDJIE4N1TEkbaP9Ldr1Oxo90q/Xs8NcEMU2g0GkocJn+IW3Wcyv9XAN4wS9ffeuD1KhgcdXRoCSPBAtfuQXAHsZ+y8PkGtGYKE3sywE5PjtBXWPoaWpcDkAdcscoR6cMXih210v2+oU/ghaxcoGKrCcndGcynqJjAJUkn0jF+sPeoAJImGMgcAL3Jdwu4nkGe7ZO54p/HtoSJbsmQRvxB0XTNbnNUMxWfwtTR2kc5kFVYYesphL2jpZyNFsNKifKLX1QBnta2bQyTLUnZewl6BV9EAb9/T9IHW28c4DCfEMjTrVGJ3O8ASIp+BnL
 H25e0WpG
 vQUi/V5hI5MrhtK0DDipTSKczBcVP/n9fEwgpcTkaugixfQucj+ky5wP5fTKEjn52a7JkCQGo8xeqpdy3eC6/c0Tuk2Fp5Lq8qe7NV5BnWd+VYs9U6z8gf+YXHOmYGUwn4HAhYdVJqdLXekoFWvxoUvYJE1Ol22vtpihPKglWX6PCGNSXZL9xj15Q13Lp+cqztLd4nNWL9Ugy6ybRDpXKjyU6+oVF82BP3B9AK5CDce7s7Z/yANgHZCFE6mXFc6U3DRzIOTXlmUY09kqq2CvvdAj4IUYfyoLjLco27o2B2vCDIPI0p3kfTIWgCmnzxOdgHEdZdvtL4gpFGpNtzGbKGCIgW0FE0jEDpborVRyhyGGmGX7HW1MNnbQ9NFmJLdDl5Pl4+taxM4+9ZrvJEI235iyXhLC8FVo3ocABFNdj3XmIzXFhC3SHBH5sFNQIat7vSQ6i20n9kbH52rACq7w+YrYbozKCbYo99xufGcmMmopfAxb2TbQGDrU8L7hHKp9eR6jH0f6Gd1y8xqsNaNPDz0l0cZxAz+6P+t4a8xaH5jztzIc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > the objcg slot in slabobj_ext for caches that are never charged to a
> > memcg.
> > 
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > index 193b5a03bc47..464695504248 100644
> > --- a/mm/slab_common.c
> > +++ b/mm/slab_common.c
> > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> >  		goto out_unlock;
> >  	}
> >  
> > -	/*
> > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > -	 * may need to store objcg pointers for objects
> > -	 */
> > -	if (!mem_cgroup_kmem_disabled())
> > +	if (flags & SLAB_ACCOUNT)
> >  		flags |= SLAB_MAY_ACCOUNT;
> > +	if (mem_cgroup_kmem_disabled())
> > +		flags &= ~SLAB_MAY_ACCOUNT;
> 
> Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> though.

Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
run-time during merging decision with cgroup.memory=nokmem? 

-- 
Cheers,
Harry / Hyeonggon

