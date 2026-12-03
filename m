Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05528606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwpGIV3H
Received: by kanga.kvack.org (Postfix)
	id B87C86B05D1; Thu,  3 Dec 2026 10:15:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B37846B05D2; Thu,  3 Dec 2026 10:15:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4E0E6B05D3; Thu,  3 Dec 2026 10:15:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7BF496B05D1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:15:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8D5F51A0722
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:15:50 +0000 (UTC)
X-FDA: 85503021660.12.083F131
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id A3CEBC0019
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:15:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gwpGIV3H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310948;
	b=r86uISCu/IzlPvnPzgb3J+oPxOX0H8OoHu9PAvMEDNVdDxBtQjD7a7LnKPLsvpcnRyhlkz
	JW/oHeGCcXCKeE7+ke3CdPleLBICMPZ4fX2w20fTx6FyIyEZoz2Ksk4c5Vm2MlI1vgLdH5
	KBofjRic1+mCuwGJ0TFyMpVPAXi1ngE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310948;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JFYCcvjWynDaLhb+xM/dFz9RogHfygVjqGaa9gaOVEs=;
	b=qN8dxLLEweG/Kap6OS+QwPNJrFgoAlxo0N6R10xnXyMlFLQofcws9x9qD30QoCPnz7z2lC
	SQh729yHOtZer9tKNNmfihcitt/gqk3EQegYIDgfRd+SWYVEzipGVwqw5amvJu4Mct0OQp
	3S8zBEfiK/4wHqgSOzlD5oyUm97y7Zc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gwpGIV3H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A353618AE;
	Thu,  3 Dec 2026 15:15:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36CD41F0089A;
	Thu,  3 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310947;
	bh=JFYCcvjWynDaLhb+xM/dFz9RogHfygVjqGaa9gaOVEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gwpGIV3Hf9NnL2MywHTgvu0GZKA+af21UCPkvyznzE9QdiWovYa1CqNe3ZUPgn8ZO
	 MdY2HP5CP5rZYhLdHFclJUUcV122LhBKUVBBYISvtj0BEXbjo9tf3TVZdBn56qdDlE
	 cFi4jjiMCIyauqLBIMbWmbqPFvGUfz9QjvRhHQEJkLMOMhcCAo/K5c2ZocoeBWTSdG
	 nRAs8UvFaCDRKcTQyJvXCkgK8cS6Tudk6aj061IAv869aXE8VV9+8VcsRYRVoZS9gO
	 sUB/aYSiFvSpQFI+0Ks2NA3Nm1ro04VS+JCELBNj/gQ9A44hL5xQzzprAVCtQnmUoc
	 JOrxEOd71G4Lg==
Date: Thu, 3 Dec 2026 15:15:45 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 13/14] mm/memcontrol: do not allow
 charging objects without SLAB_MAY_ACCOUNT
Message-ID: <axGG6GrNXeJ4sKux@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>
 <axF6fxtwhiVSmpwI@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF6fxtwhiVSmpwI@fedora>
X-Stat-Signature: 47jmda4gia3q83m65snytdc89skyg9uj
X-Rspamd-Queue-Id: A3CEBC0019
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310948-54062
X-HE-Meta: U2FsdGVkX18zmoisJWp8hHibReEAPQwv/PbtF3P9RSoZ3IKONjgpMQ/CzjbrFZvf+0cngtDKxRfmpFFsBx34+kF8y4dFJwX/Rr4emZRmedzrmeZfC7TQbAo3ENVGMlSzqlBQiKX/FXS5C/TB46XwuqSbjPCAkDOmnN5PSBVe+hZTsabuh80EOYVD6ENxPOB6tFGOrKXIVdlGtOrgx5UMfzw64bmD/scPUwErRvAPiVS1wpOYXyhHEw6lCptxi9srBj8U4uXmezCoKDXU/d43+SUM0Om/oAxhlCCpDOoeIXbLKpiuv0SUnQzd1OmHAu00MqO76l/c1B+zysrwW4uy1CveJWouLRG+W/pWpchuU+EEQhf4IMDd2S/qJXqEYQjFKAfEOKDtwqTYtSYLAb9mB9MoJ00GFBSOZ0SX1Z5P3r82otiJabbD+UFYwMHwztLfK/s6OMjXVtGou2XcSpULqSnn0757Pcpa/qnDcrYML4VxyLKp7liGhjq1tZObof6yTmYbeHuC1RdEXs0pynCuFTY72FpNVU+u2M5IL3D60lD8vhtkmU3CXzlIklZYj325ZUbEtklvSqCz6rH6jYe0zEn0Qh6tuemE7DJBYmUgu3bl7JU4qpenbKrrkMrf2w+kCaASdv4O+Z+NPpo6DrTKM94KpUeS8Pu5BxXhm9FqWbHDdTM8+6itXHKy50FhpbiJryhIMzLSYjt6sU3f0eZca+fKKEY59B5E1aMYQz63TES6p988RIMURhtYDf4mRhf5EhpUjgUXK+lNfM33G+lDWGOZFT/NOyv+MqAaXQ3/hRZhp01DRHJLMleobkolFSYEDzo43OXGurxBtluq8pgP8QvuFh6b1JXm4/ZkOgTFLiND3r5oZaRFqCl65IprCPYDagiO0vUuc1w2bQuwhdLdMjjfHQQCvU+wgRlOg3KPp1sfwvbRbTJdAz3p/JPe6C+EXGdT7QgEHInKbDG4REj
 oQ48dB0v
 bN35TJtO8TUX+vbcMCvyKcDPfr8Thh/+tslmaBIPed7g0lXuY9sHVKGPMQb8jcjJ8Z7jbNXSh/tt1ivakCSTmOqQJK4kev/F6+r5VS8gSqcFHdmL4qQnN2W8EORLOyheiY/dPxLvQsBp06F8N5BAfPywEcKuLNWCqt41i56RfuHimlrliBnvPbOsR0WUGaHB4cWyqBXONR6GPvifW3cFXYDllB4YeER75t9dZijQ5TD7XYIQD6K6aRy7F5ZYPPe/w7Y/ZzuMASbh6JRCHr6G8OsTdoCtDal3fGzaM+KdyRh5pC/rfjM+WFaQmtEFkVJDzT+vvhuYFasp8vQoX6mm4GF+v2Nhd28G8Cgg3AFF1NYg5OAOmVKEXzsUHFProXyIHaLwiw64d8XriizBcKxfbsb0BrmTY5XdTiFly6ShbruCX3AwB8UJ/cOpLcJa+wbNEfJG7nzKXkCmsRalnRbvtF6PJXlF4+5KTpZXoiA94oqB8Nz5zf/OqtOtG2WVwsgLxETJtRKHXmlsIWlao17CcyH6X3l6YecrKhCvGWBNMyewkS4ixZve46l/iKMp0S4lhVQvos488O0fIwfUXCcn6ckewk7gKLOIIXV1J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:21:00PM +0000, Hao Li wrote:
> On Wed, Nov 25, 2026 at 09:37:14PM +0000, Harry Yoo (Meta) wrote:
> > Objects of a cache without SLAB_MAY_ACCOUNT cannot store the objcg
> > pointer once slabobj_ext space is no longer reserved for every cache.
> > Skip charging when __GFP_ACCOUNT hits such a cache, and warn once under
> > CONFIG_DEBUG_VM to catch callers that did not opt in.
> > 
> > Refusing the charge here is sufficient for correctness: an object that
> > is never charged does not access the objcg slot again, and the free
> > path already skips such caches via slab_needs_objcg().
> > 
> > Cc: Johannes Weiner <hannes@cmpxchg.org>
> > Cc: Michal Hocko <mhocko@kernel.org>
> > Cc: Shakeel Butt <shakeel.butt@linux.dev>
> > Cc: Muchun Song <muchun.song@linux.dev>
> > Cc: cgroups@vger.kernel.org
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> >  mm/memcontrol.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index a07cc73acfc7..0eddb16173fd 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -3707,6 +3707,12 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
> >  	if (unlikely(*p == NULL))
> >  		return true;
> >  
> > +	/* Do not allow __GFP_ACCOUNT without SLAB_MAY_ACCOUNT */
> > +	if (unlikely(!cache_needs_objcg(s))) {
> > +		VM_WARN_ON_ONCE(1);
> > +		return true;
> > +	}
> > +
> 
> Would it be better to put this check before `if (!objcg ||
> obj_cgroup_is_root(objcg))`, so we can catch abnormal cases more aggressively?

Makes sense, will do in v3.
Thanks!

-- 
Cheers,
Harry / Hyeonggon

