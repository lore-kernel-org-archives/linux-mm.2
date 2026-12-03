Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33FBC606A682
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iqcgrCtn
Received: by kanga.kvack.org (Postfix)
	id 38E9B6B05B5; Thu,  3 Dec 2026 09:37:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 366A46B05BF; Thu,  3 Dec 2026 09:37:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A2EA6B05C0; Thu,  3 Dec 2026 09:37:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F43E6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:37:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A7E15A8320
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:37:47 +0000 (UTC)
X-FDA: 85502925774.12.C0DFD61
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	by imf29.hostedemail.com (Postfix) with ESMTP id A485D120013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:37:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iqcgrCtn;
	spf=pass (imf29.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308666;
	b=l1Z84T9j7/iK6YL3h4lVAaZrQE6cF3LJQjT96Dkduv9S//dj0JotnH3SPNVoZBLcFqZ47p
	lXWSB7XKogdI06C3qpT/1+hPuW7oq1DDjUKs7sa2X8VGICwxbk8rF7zgH//Npez4t/d+j1
	cyBb+mkiP2wTdOTZnvz5pDr5FJUkqRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u/sZ43CtsatgcLByph+Mszo24qr8McsuK03/fpBzrCs=;
	b=LEJOfdTuO8oXff3ZFpeF8Ua/NRSgpxvx4u5XccYs68hlAlIOfs2t1L/4TCih1nDqSDla2+
	AabI1r1ZsPlpGycXnDnlrg6NNp08wPZcwrPCrlLMD3Rnc62aY5LSk07WuRSxcvCJ+oTqBm
	rvx1OzXAyOK6Cnn2bnaqiu8f5FDhEhs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iqcgrCtn;
	spf=pass (imf29.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3tXayMbI/mYd3TxIlp6Hqm1HgvWj3yM63x9AbrEnjCE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308662; v=1; x=1796913462;
 b=iqcgrCtnSGIhv7kR2cVyR/FOMY+O20JonQQFG5lOnT90rwztW3pIZPMg2FbHIjjy05N2V7gC
 fNzQqtPxONFAxCqsTRPtpgyQ2coPhvdAhDNSKiA6H5z+wjLYCc2Sg9khm9Y9Ib5aKRn/Rb45aCl
 aulv+XTc5mrfZoSsX+Q68qZM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7f613f6d896ef488;
	Thu, 03 Dec 2026 14:37:42 +0000
X-Mizu-Trace-ID: 7f613f6d896ef488
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:36:57 +0000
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
Message-ID: <axF9JUMywglaob8D@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
 <axF7O_lIG4zf9L-9@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF7O_lIG4zf9L-9@thinkstation>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nuteu8wat19wdqcsfmdc5rcer4rqmk6s
X-Rspamd-Queue-Id: A485D120013
X-HE-Tag: 1796308665-793452
X-HE-Meta: U2FsdGVkX188xMoutJ4GCvVPvNjtwDZjIA2Xn1xTbIjcp4xak5FUaNw8Cayx36bNoR2fPh9YdJ9FWqX1Uh/23hR4QV0yucabaiIjjc3EpGC45TGJfEEFj+rUC+Q01B3WjQHNxy220reZuLLzMtapgrqZTppCXpiC4tDPk3cQlo+FSLsgdanm+YCUZBogqG1WroDrKgWJZDVU1o+ZvBRqkgCpyA7UfeIMPqs0YwyQAFM+XruCPlPGfly3wmOKwF6wjQoQs2qhP8Ac/KE7owPmQblZ2dErXn55R6U87n6/lh99rTFD+dZAhswUmAsW+G5JND04NY7SNWlhTKYclBoidROaWWMKNX6PS+FhCCofCNhlXwsU4Qcp6AyQBWi3HoOHc8WdGRwzg3geuwMenYlfXGMGa9DFjFUO1rRTZg+abOFZ4hnTBgl8fX5JTGS7rexvRY86MXE8HEqPLQW4KRi5r+Hsr6SdS/UWLPWEPwZejR8T3KR+L2iom5JkPF7FpwgbtDCO/GPJNp62gYmZn0K9S5t8Iyj0vXIY6gfd4kKQQnSTB/5ahG9Nk7ahgok7c7HyQzBZQP3WCV4WdYA9qAb4eAhl3/AWtW+byTSkxfq53dDv86xkw+h1FPdo+eWzNa2bzV8pHvp5kqGNospPGg4CmeXu+MyVaumfZPH15KuC21d8EraW+Y0e5aWDWi3iSW1fzpKXeDQaFQT1hvJ8ReXVzRxFUvsyjOKsodQMzCk4R99PCslsv1gJLA1caOC007A02iCOE8Fkgj2FH5wo8B6AINDvgdIlCILTgqpDtL3I3vIE29nK9TyhLSMrvndJLQTCzYPcAWXL7JhkySONV1Kc8gGXPqek7l8mlpe9Add+M2WthpGhcNzovf3mBf148HnGJ7sosOFgGOfiVNDR/wbz5Sh9fMgG5br9Unv8g3nRA6u0HaiccWZ3cU7wonxaMSOgcRVSDKUEE4q6fH/ai5u
 CxdbaMtB
 wLmtq9vyvkDajcGMq99xJChVoyToK38Hn5YpBYosH9hTyzSF6xtn1bQWhQdguI4WnDnLpcQkHfW90PqWOK0ocvpWfCRUr1QEYHjWcr95DMl6OdLWtVKa8Z1NlPCcZMsw/1oQi3Vctu4Lm5tr9KKXNzkCeOW8j3uJvHOZf+U28NBS+cqp4IaA2mlh4+OJHuqa+d0KWMA6kk/vMvAn0VKjzojZ/ICYEmJBLm5T1Ljeu3YjCSu3ACmzNI+sJpMWCulBgRauUrO477NFJZvHIgyuPdo+MOnnDfP1OfUbhFXZzBgrMuD/C3rqKcCmafZ5yjFsk/ZHC+5dYP5ZtAYiKcU16ZnTH3p+5vX2GiVCVhfuesfEe8stKXHB/BMKgiNo4uzXNkFmUIx0ii1QVIuF16SQTGYflW+GA4P2OZSyikQf7VPWzofwhBSmz3l/PR8UAbmzWyR1BL8RScloNLZQrnX5ntsiqn1VSzopMcAhD+q8/ga65W3o+7C6mOtRBaC+FBKQA332vyuw6c8MojeNb5CKuem+zxw4z8Njxy6AXwI3bMlQiE4E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:27:25PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> > On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > > the objcg slot in slabobj_ext for caches that are never charged to a
> > > memcg.
> > > 
> > > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > > ---
> > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > index 193b5a03bc47..464695504248 100644
> > > --- a/mm/slab_common.c
> > > +++ b/mm/slab_common.c
> > > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> > >  		goto out_unlock;
> > >  	}
> > >  
> > > -	/*
> > > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > > -	 * may need to store objcg pointers for objects
> > > -	 */
> > > -	if (!mem_cgroup_kmem_disabled())
> > > +	if (flags & SLAB_ACCOUNT)
> > >  		flags |= SLAB_MAY_ACCOUNT;
> > > +	if (mem_cgroup_kmem_disabled())
> > > +		flags &= ~SLAB_MAY_ACCOUNT;
> > 
> > Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> > patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> > maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> > though.
> 
> Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
> run-time during merging decision with cgroup.memory=nokmem? 

Ah, not really. I mean, assuming kmem is enabled, before this patchset
all caches have SLAB_MAY_ACCOUNT. After applying it, some have the flag and
some don't, so `if ((flags & SLAB_MERGE_SAME) != (s->flags & SLAB_MERGE_SAME))`
in find_mergeable() might not hold anymore.

-- 
Thanks,
Hao

