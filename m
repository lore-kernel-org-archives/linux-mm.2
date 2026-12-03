Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49E0E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QDJvcQZc
Received: by kanga.kvack.org (Postfix)
	id 5AAF36B05B2; Thu,  3 Dec 2026 09:18:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55C036B05B5; Thu,  3 Dec 2026 09:18:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44A9D6B05B7; Thu,  3 Dec 2026 09:18:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 148206B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:18:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8A6D712071F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:18:18 +0000 (UTC)
X-FDA: 85502876676.28.7B517C3
Received: from mta0.migadu.com (out-126.mta0.migadu.com [91.218.175.126])
	by imf30.hostedemail.com (Postfix) with ESMTP id 51F8980011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:18:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QDJvcQZc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.126 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307496;
	b=rszKrbjQ4rLQGtEZcFas5FT8rI+Jau+I2GO373cCRAHGm1XsHWXVCiYpdOYkWAgoCnPmvN
	NLT7o2jJWaZDsvtWbDot7ikY5cPrgSSD985AohXLFP/GCMwQZcmwnp0ocR5/c0HRhjTMAo
	7ZS8Y8sqpUwi4qFQNUgCN7QZcMbZ3q8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QRsF9puGeyosF/QZRGchJAFRwy4XAM350SjW7HgBK5Y=;
	b=fDJm+1y+Cs7gvKho1KhRsbFaCu6VFisTwwMvFp6rBb9KN5tMKMN3i/DgQSjmGTclv8DKqx
	EcVNGY119LguE2gRofJJj2tJqVdnR3gTD256HmlMFAHxRXN8SEWFMGmVQCs2chEeuZ+8R9
	e50eUioeKG1cao4x+omGXEN1UBOX+GM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QDJvcQZc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.126 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Rg6K4h6/kySwYmiPvtPSiqCrai3k8yXeiiQqi+kiCGs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307487; v=1; x=1796912287;
 b=QDJvcQZcIdvqjEWx4C/hHA5YsxeFcSn5gUHZd8qlrDhpi9mRWVxxaDqlfIMLKp0xdgWs0GaO
 W9hE/emwY/lAJccjy1YrXZlEPnRH3e+ecgF7E0dCIcSMyQRN/OVjHQkCgZGYgpmPvLRGJJ9ZxxP
 EgCHuANxxSeNgrSXyNbO0n8M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c5f57345048f755d;
	Thu, 03 Dec 2026 14:18:06 +0000
X-Mizu-Trace-ID: c5f57345048f755d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:17:21 +0000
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
Subject: Re: [PATCH slab/for-next v2 14/14] mm/slab: do not set
 SLAB_MAY_ACCOUNT for all caches
Message-ID: <axF1jxUBKq0Y00tw@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
X-Rspam-User:
X-Stat-Signature: e3z5j6tmyykt1x13cu8b1tesszhfjwqs
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 51F8980011
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307493-343480
X-HE-Meta: U2FsdGVkX1/r7ws2+YoWgaGhT3943PxSm7ZgSvrn6danLZWg80Vx0FCJhJ9lxCkLFvG7so0uLdQHuyKzYFt+Vt8hL95E0gwIzXE/6XJ5xslHp5YcnxX46f0TGj56R992x8qvL28w1OUNg40fMOU2nhUXJLwhGf2CIJTTZvIESZFTSUULePjOuSDi4aclO09i2/749U2gmFYnNyDIm41d/4JwUEMPyJiynRwDsYH8F1IcC+X+68mT/I1K33n3WL9z9N6iJ2+vB5wepm6YEyA8NEQykLSc0XV2UhBd4JR6uPVy3J0dlQPJl/Ku2lyV6z1MhsbqrJezm7nYgTvAezmt6neJ4sus+LdVNen59v9ugkZ3WqX+qM1sTrvqc0+qTsmnt78+m4fcp0u0bDux9ApFv/hkWzF4LbJJdgBgQ1vdlEz7I7HBfZxPIjNIpHvwoQlTTRU549SMamISN1shGk3YcWtG3cTZOgE3TPohCjlonUXFGil0+Z7XOUPJW3UJK2bfPk3S8EklHA5ybw6AIMAe/ZIQE7fnF04gitc9zCEmQCi66BGkZ94hqrsisW0oqCVD5CbaCnS4WCLsWbaKKJw1b4OtOdpGyJPnUHNLgaGk7shIf1lUoTKn7gApW1D6nAfIMV83O+vnA1QSXBHH8z6c/E5SdCtkuV8GBBamA2GCauovhiPzrpO8jAQtijt9DVKXo++H4kndIOhEDiGEEpCk1yYkjFheNVead+SY85H+tRXOviMUc60zc21cA0lRpgnaqlpsk0noSdhdiBR0GkX9GwkSBicpbrNti4t9ci+fKPD6D5aJ4x0DhXa476USmdBHYdXfvMliRRjYTDIsFmw7cAIRr6Yau/Vjybgcb900IGG/KG7bJsXoZpGZkkMBKAzCzFOGMsvURWx1PEuE+ZkUGE8/1M/n6+RL/qUIks6BTgdQ9h+KSuUbCuKx+XajBFtOtILEQGsDm/SzAHKuqIV
 /QO258sm
 V+by8JQj12W39URZsYDCYW+kXRMN9ylNgGq6XRarygqbmWkyLJPvUuuEcW+DO/Fb3ts1KiMFU9mODsoChDMgN1vLpbyiqWn3YZv+3Tl+M9q9AT+IGTbEaiGNflvbxIiJ+tmCwfXNkhQ5H/hoDMj8tOU25NcbsELBKDii5bfvCgho6Mmq9ldSTkvvtql86+V3iDyp/uM0qte5qVX45Ct6a7uFig3sKJKhFxEI3oATVu+uum3p66VF57SL9j2TkorA1PX2n4J/IZ0Tk2aLgN/j3Z+sNR8wsZlzyzVBrePTPP65oaSvm7lTYsRtA9nM82aBP2t7XWJFMfi434frbGHf+ZkhJA/AvYh9C+bmQHuBHxrDNRX+1g7BIGpz71l3wbiXKoh9WFlyJ0RRIt2QnyrJBuCze7W4UpjiVpkkDV+lFtoMdibyoCTSSWg+xAjlp1mPxyWOjj5ke4VFlg1Yfl8Ea/dq4lZHHCJOIrAL/GlCfM8n1/cvHIrQQaAoP8MJRVZcJlz/wza1R0BoLhP7MLoa2aSUk8I5m194QJMEHxGP0G5pUpWk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> the objcg slot in slabobj_ext for caches that are never charged to a
> memcg.
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  include/linux/slab.h | 16 +++++++++++++---
>  mm/slab_common.c     |  8 +++-----
>  2 files changed, 16 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index ad645967a3ee..8525e70eaa76 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -201,14 +201,24 @@ enum _slab_flag_bits {
>  /**
>   * define SLAB_ACCOUNT - Account allocations to memcg.
>   *
> - * All object allocations from this cache will be memcg accounted, regardless of
> - * __GFP_ACCOUNT being or not being passed to individual allocations.
> + * All object allocations from this cache will be memcg accounted.
> + * SLAB_ACCOUNT implies SLAB_MAY_ACCOUNT.
>   */
>  #ifdef CONFIG_MEMCG
>  # define SLAB_ACCOUNT		__SLAB_FLAG_BIT(_SLAB_ACCOUNT)
> -# define SLAB_MAY_ACCOUNT	__SLAB_FLAG_BIT(_SLAB_MAY_ACCOUNT)
>  #else
>  # define SLAB_ACCOUNT		__SLAB_FLAG_UNUSED
> +#endif
> +
> +/**
> + * define SLAB_MAY_ACCOUNT
> + *
> + * Objects will be memcg accounted when __GFP_ACCOUNT flag is specified.
> + * Requesting __GFP_ACCOUNT allocations without SLAB_MAY_ACCOUNT is not allowed.
> + */
> +#ifdef CONFIG_MEMCG
> +# define SLAB_MAY_ACCOUNT	__SLAB_FLAG_BIT(_SLAB_MAY_ACCOUNT)
> +#else
>  # define SLAB_MAY_ACCOUNT	__SLAB_FLAG_UNUSED
>  #endif
>  
> diff --git a/mm/slab_common.c b/mm/slab_common.c
> index 193b5a03bc47..464695504248 100644
> --- a/mm/slab_common.c
> +++ b/mm/slab_common.c
> @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
>  		goto out_unlock;
>  	}
>  
> -	/*
> -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> -	 * may need to store objcg pointers for objects
> -	 */
> -	if (!mem_cgroup_kmem_disabled())
> +	if (flags & SLAB_ACCOUNT)
>  		flags |= SLAB_MAY_ACCOUNT;
> +	if (mem_cgroup_kmem_disabled())
> +		flags &= ~SLAB_MAY_ACCOUNT;

Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
though.

>  
>  	/* Fail closed on bad usersize of useroffset values. */
>  	if (!IS_ENABLED(CONFIG_HARDENED_USERCOPY) ||
> 
> -- 
> 2.54.0
> 

-- 
Thanks,
Hao

