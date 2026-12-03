Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40E3C606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOhQYE4L
Received: by kanga.kvack.org (Postfix)
	id 291246B05B6; Thu,  3 Dec 2026 09:46:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2419A6B05B8; Thu,  3 Dec 2026 09:46:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06F206B05B9; Thu,  3 Dec 2026 09:46:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C628D6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:46:55 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AEE331A0713
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:46:53 +0000 (UTC)
X-FDA: 85502948706.19.A0BC377
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id F27584000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:46:51 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WOhQYE4L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309212;
	b=43h4iLs43EeX782fBKWHnt0AeqXziQO5vPZ+2YYr8qleaf85ke/BNeUNjqCAwfPGxHdG2g
	E0r9YoMsPAi0IjcR2pvhTku8YQygWqpHaLPi2EmJJsZ6mFaoqGtN5IL8SH61021ofcWd0I
	hauRyS4dyBmFCOkm2jqXm99Tqtgpx+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6EWUztHmhiTkBrcqDZ+f7uLODjWFek2K7WQ2yJoUw3g=;
	b=jMrZTDjSARMTnap6xSFwt+9gHdlL8GJfIgfqS/DX15c/h0UVK0HJpXiSYJMYOtqwGGeIxq
	T0WbLBe4k1cVdhgpThei2ncFGB7903+Xu8K+3meIMHuuFb4BWC6XALucd6FbjaCVQa/rin
	1qDAr+VGraGlYCeGoJwJulvCZ4GAL/4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WOhQYE4L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1535344F50;
	Thu,  3 Dec 2026 14:46:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DF91F00893;
	Thu,  3 Dec 2026 14:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309211;
	bh=6EWUztHmhiTkBrcqDZ+f7uLODjWFek2K7WQ2yJoUw3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WOhQYE4LJb9lUtyEBRCfqx0KWO6EzZAJjRo/Gi3iGSwhJw1nhm1o4o8paON4PnW3P
	 W03Y+lU0I9V9t67q2CSV6vbVq1vevn8dz5cGNuOcMu0Rjs6sQ/t7OiSugWn2lXt+pZ
	 ngPav8CAazZEBYUOVPJTGfN4DqIqSm8SAx2bwDe1y7Z/9LgBO7JM7r5saIDpS9tw7Z
	 Kp0u109Gl7QKpq59uT6TAUFsRUw01XAp22bXc0cVf966eVKx6KblCDzIfTDtYWlK7d
	 4uUt6iHBmoH98pFDsy/2+cYCOk2RovRITmZHnuZNgxFcxMcY9VuglHyWuKFlnc5Ixm
	 eGE8A/l8vS3FA==
Date: Thu, 3 Dec 2026 14:46:49 +0000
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
Message-ID: <axF_9PFvl-Ypa9dD@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
 <axF7O_lIG4zf9L-9@thinkstation>
 <axF9JUMywglaob8D@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF9JUMywglaob8D@fedora>
X-Stat-Signature: ezzw67agmkumopei7crn4yhs18tpfcqj
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F27584000C
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309211-244942
X-HE-Meta: U2FsdGVkX1+8zTFIYzvqEqLjHKHHac/Q5UQI4LxA5KTVStcYMoYW/jNq2ptWC/n1Y6vYu11nCBlA2IoGdqKuAK7D8PCkluOEj0rBfOGl1jqj380uybqm7Rgi2WnZXcGJ1+sJMhT6AQzNGn4eu6Y2zCUzi4q6yWJL6J52kFQMg8FIdueDOEtMiT65SWE8z4vxBETmhaDFl5L0pm36QiUjI6ZXmoLMWpCPmPj9uy/JyniYkMg1aQc2fC0I79hBrM4xR6QLnkMbmCY7qVC8FJhi5XaF9F0XOLov30wREsFvWPuKVPqum9VSVsBNzZVCwsSB+RWFNWVbnKyFh9rhlgUA8cOVaI+smHUwmkNOj0yPQ/SEAUk1gCi264rBN/2rffzN2dmTmprnFTiQVJyGVmY+tvbPdHZggt9x3+TWeE13UGV7+eW7u71ZJ48/0gZbk6PetL9oNbrBfYb9t92+LObcqGL7XkqwuWtLZAj5SzaI1Zun3KVvegmaX0Vb3Xhzo4UyUWHPCIB0vicgZ3ushD4wCFSjGyCoVZhEylmQkvZPXIUqGP3CcZ0HX9pDhTckdb8dkrAcJXwqqAclk/WwzALvYxLH3XTyjzLzRFl3peF9240pgUJL6T4hMecJGqh5WKA+N6nyrRlubb924UG13WQZD48hDnDd6+cXqE3XW5RZvztt62uEmfUbTP43syi0zYz8D25r6lGC3iGXDocc7M0yTXR/nd3uzHjVdiQL1o7tNmDYk9oKp9kasmhJwBLPMJyynUjShvPmC0gBhUp4TBkFEmaals5hanDWA1lEmhl6BRwpsL3ibEjja/e1PjtRWQvrZcO4adTFkeQsYETZZ6wegv1SdFUKXt5YiPd8CUgLaLBanicVNDMRsAwqBt/azuVGbg9iwCKtDH+WFjeO95zqrNrG3ZuzIR0nuMgCDYTHROaNNRw8QVIun2UulKA7l9Wxeps25C7oLG4zqwdcTZ9
 gOEqFBpn
 rKShxK8bqk3ibxDSoCkMzD2D+AmWGWXFGwxM/nDI1L3HtqdlLrSsMKc+w+J6ulI50GvyoSapTY4XDsZemWoRv8CvLVXya8EX4de8PBaS0rfyxzjlzzl/USDjzLJ1HOIFmsvGPepQjmbyraCO5vkuLwBOEQvC1eYNHB9wiiUtccH8D9RuTx3yPpLqQxbKQoKiG9/nSr8wNm1eZ0W26mhjEVIGS5B0JhB/IajPP6J3/RYba5jOFEKLIAEvovCrqGBMDdOSsOvr45kq7GpKXmfXgNQpYSHwf+wuT0Y2ugEVTTqbBRJrRsgObsACLyvg262CtKZO89+6o6uLrBXiBlZTyNI+SZU9THuMBU/7YhS9YUlc7B0cfoI9cXmPdddlb7IKJnnOp8SopDskLh/CXxevkZAiAGsAjQyGE4quXEQDuwqgiXM9544tLLzh6unRChKYb0YIEmK8Ny7opumiBno/3SoZabiWlyFZ/anRokjrXop9p4CUbSRX8UnoJgZxK83j3s2bRANxobfKKp+XnRv/jBjjkhLfQB4hQbPzjlghMwLncFdw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:36:57PM +0000, Hao Li wrote:
> On Thu, Dec 03, 2026 at 02:27:25PM +0000, Harry Yoo wrote:
> > On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> > > On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > > > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > > > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > > > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > > > the objcg slot in slabobj_ext for caches that are never charged to a
> > > > memcg.
> > > > 
> > > > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > > > ---
> > > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > > index 193b5a03bc47..464695504248 100644
> > > > --- a/mm/slab_common.c
> > > > +++ b/mm/slab_common.c
> > > > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> > > >  		goto out_unlock;
> > > >  	}
> > > >  
> > > > -	/*
> > > > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > > > -	 * may need to store objcg pointers for objects
> > > > -	 */
> > > > -	if (!mem_cgroup_kmem_disabled())
> > > > +	if (flags & SLAB_ACCOUNT)
> > > >  		flags |= SLAB_MAY_ACCOUNT;
> > > > +	if (mem_cgroup_kmem_disabled())
> > > > +		flags &= ~SLAB_MAY_ACCOUNT;
> > > 
> > > Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> > > patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> > > maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> > > though.
> > 
> > Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
> > run-time during merging decision with cgroup.memory=nokmem? 
> 
> Ah, not really. I mean, assuming kmem is enabled, before this patchset
> all caches have SLAB_MAY_ACCOUNT. After applying it, some have the flag and
> some don't, so `if ((flags & SLAB_MERGE_SAME) != (s->flags & SLAB_MERGE_SAME))`
> in find_mergeable() might not hold anymore.

Ah, I see.
This is intentional and benign I think :-)

We don't want to merge cache X and Y when only one of them has
SLAB_MAY_ACCOUNT as that'll bloat metadata size.

-- 
Cheers,
Harry / Hyeonggon

