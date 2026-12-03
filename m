Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE9F8606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GgCXYd7+
Received: by kanga.kvack.org (Postfix)
	id 05FA76B00EF; Thu,  3 Dec 2026 10:47:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0383E6B05B1; Thu,  3 Dec 2026 10:47:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E91696B05B4; Thu,  3 Dec 2026 10:47:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BFDE06B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:47:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ADBA616074E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:47:54 +0000 (UTC)
X-FDA: 85503102468.06.9E3535E
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	by imf11.hostedemail.com (Postfix) with ESMTP id 78EF440004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:47:52 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GgCXYd7+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.105 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312873;
	b=tuVf3wEkxIRqUWnPXnp3qYJLJsy+2zllnudkMZM0gv6nIfqggOanuKsg5V6pptANeAwnJO
	1V73LiAws6Ae0EdzRg3PGk4VjbBECde71sQcO/kK71pp3/tV8R6041IzzYmF+kLcX2D2MV
	Hkzvm5BasToxmLi8uedPFfHsvJI5PWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iVqFyx4eEKm5axwDGZ5BFHB9motCDI788uXhTdfQvRM=;
	b=MV6gu0K04dw13yvr/vYC9VWX0GrRkjqGaEf2DXoAyfZf+/JvIT8AUqGYZ6WYSNJ4ATfo0g
	gQLZ1ya+CZuM1/3gzqeNKyU0foghQMYWaJg5qeJzrlQkUkf824k4e12XhvC4Ow38vpTnwQ
	gj+CTX4Y4VdUVt/XrCklDkezpKArpt4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GgCXYd7+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.105 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QqlQlGmxu2LmbSPTp+tsr/hojjHy1g55TMpi9cmZi68=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796312870; v=1; x=1796917670;
 b=GgCXYd7+acVheLtVLMuuMSKLh2Jc4HWWusk6Ho63gOqUNGkb4e2YQJXZUOi3zp2jU5OS6jtb
 sVEYo5SgcRKeo9+VpnfHnFhnlBJ96GnxvkmF7IjdnwLj0haX2l/aY/sltbK45M2nd5olzHnaZUJ
 WNKfaCPwJoi7E45yQ2I3Ibmw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 339cfd8b1d3524c3;
	Thu, 03 Dec 2026 15:47:50 +0000
X-Mizu-Trace-ID: 339cfd8b1d3524c3
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:47:25 +0000
From: Hao Li <hao.li@linux.dev>
To: Harry Yoo <harry@kernel.org>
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
Message-ID: <axGEqynYEexukm46@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
 <axF7O_lIG4zf9L-9@thinkstation>
 <axF9JUMywglaob8D@fedora>
 <axF_9PFvl-Ypa9dD@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF_9PFvl-Ypa9dD@thinkstation>
X-Rspamd-Queue-Id: 78EF440004
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: y1jdu35i3kiun5sogph6ewhncppkmum1
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796312872-818343
X-HE-Meta: U2FsdGVkX1/1GP/9we+N7iq2RxwghjMUmqE1S5TKZ6m0M+/5MmDTxhQU3L/8RmPjeCWraKk/Qcs6eIYkv/2dQnFUH2Z+dMdpS4vpZUdHgYna6YJ72h/9p5ZcZX1KO1nUPplFP4skdjdYgXcRN3pnD5NnSrsyAm70/8AZ6wWSOko3J3pDB20VcUuKfAXYDXf+5ZDqNzwRNrUqS1B6BW7gQCDAtmkfuTutsHF+DWkBsVDD/eSoKei4XBBAn7S2dBPaXWmQIYcoYYrGOkQcnyhgsO3s+YMGgCJ+W9vPd9+dBFulJP/qkRe+Dtxst1wdcFqi/lXRum0pgLK34EQHkijYfIPjExIo0pPi7oKsVS8alY3u5NuHtOYvaU3tERhM5dlQTRFZvJShk6/xBH21hCE6MGizOWHijVOorrnAqPqr800AdBz1gTTiCoS4v0sBUc7fe5IY4fw5Ns5iR+VcotKQHR9vXKq/t0e9e+BaNH+aQtORZkuIJkwBcQE6fkE0r1s6IePcWpMMYpex4toV4C2cvbjQg9hof43R1KEYhvlYmictzYx2rofNVEdGtWsIuLwllEbd/toqeCC6B1IFF8YQ4XE0OaCBt7W8EsrPxuhD5CO/NeQHhijZZ7yhscYq+6PEJk2Q8pd0I5vezJVQXo3UWj4MPonn5N8mAw2chbLRrq5sBC+pt+0CXyoSHo00vwKujnyv4G6V7AF7wrrxU4auxFJLrm/MGXFogqGXi6SzOdpS4A02zS3zRQh1WeUa31jNUzZhLztE4GnghSDluveXxTBlKnmstzyEGKfV5YyAgDHa8EpQxKjo+oWzECcmxcAf/tWxtBtrXLHFKCETv6H36vMoj0OuHBEukcZMjnO0jeOqQS2xEFt5uV6nSDezspK8FPL04Xmj41pt0KdMVKX+US7C7R0Jg31M6lV7w/scY1zhXz/Zpxkm9Efsi34nRXqt53cRCOzQFAYQFgHjljB
 5zY7HC1z
 QKvkr1rYR2tb2FYgrP30Y5v6miomyIUKxZwd1hM5T7JKq+NguyrkPndVhT3qw8AtrK8rdcjB1RUqMBDvPC22QcM6H/B/nvmtyE0K+QRbYeh0B1G7GVdikR0cQHvG+RepBEYLhGFtBtCA/VkwnG1uuPYcTPKs2lMVwLNA2MeilM5hLTrwp1dZRstZ56aE0U3KIBGneKR8d/L0HMc3mfjsXbkKMNzdlWWiLvyhxZvcjA6qUIQnoF7f/i71FMQTne/F7+XLMF6Wgkaavpo0xM94MXcn/5c7ge46X42TmmZ1GWVT61X/M9qYSm1+Ztfr13BsQf7otXlI/LprCXRRZdB5q02o2ylgJLCB4IlkmtdgsIZJV0CyjGI8Bo4DFjv6x7NL3WQbUxu++zV9KzgbztDQ5b688JHpQckj4QgBCX4WkXYdWlwJVgQ9up0GjJy5masIuxdrBrvCNKoxR++i6QTb3dAp/J96anWqDwktRv6ngVMgqNSTxJBJ8somV2ZSytVeMwWakjh1rAJdjgSVqDykbSRN7rqWEENOG2MV9X91i7MZUlTA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:46:49PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:36:57PM +0000, Hao Li wrote:
> > On Thu, Dec 03, 2026 at 02:27:25PM +0000, Harry Yoo wrote:
> > > On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> > > > On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > > > > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > > > > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > > > > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > > > > the objcg slot in slabobj_ext for caches that are never charged to a
> > > > > memcg.
> > > > > 
> > > > > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > > > > ---
> > > > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > > > index 193b5a03bc47..464695504248 100644
> > > > > --- a/mm/slab_common.c
> > > > > +++ b/mm/slab_common.c
> > > > > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> > > > >  		goto out_unlock;
> > > > >  	}
> > > > >  
> > > > > -	/*
> > > > > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > > > > -	 * may need to store objcg pointers for objects
> > > > > -	 */
> > > > > -	if (!mem_cgroup_kmem_disabled())
> > > > > +	if (flags & SLAB_ACCOUNT)
> > > > >  		flags |= SLAB_MAY_ACCOUNT;
> > > > > +	if (mem_cgroup_kmem_disabled())
> > > > > +		flags &= ~SLAB_MAY_ACCOUNT;
> > > > 
> > > > Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> > > > patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> > > > maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> > > > though.
> > > 
> > > Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
> > > run-time during merging decision with cgroup.memory=nokmem? 
> > 
> > Ah, not really. I mean, assuming kmem is enabled, before this patchset
> > all caches have SLAB_MAY_ACCOUNT. After applying it, some have the flag and
> > some don't, so `if ((flags & SLAB_MERGE_SAME) != (s->flags & SLAB_MERGE_SAME))`
> > in find_mergeable() might not hold anymore.
> 
> Ah, I see.
> This is intentional and benign I think :-)
> 
> We don't want to merge cache X and Y when only one of them has
> SLAB_MAY_ACCOUNT as that'll bloat metadata size.

Yeah, you're right. I just happened to think of commit 08c78a6d33af ("mm, slab:
rework KMALLOC_RECLAIM handling of SLUB_TINY"), which drops
SLAB_RECLAIM_ACCOUNT under slab_tiny so that caches can still be merged. Still,
memory savings from this patchset should far outweigh the slab merging we lose!

Looks good to me!
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

