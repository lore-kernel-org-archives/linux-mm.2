Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CABDB606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RDOX/yHb
Received: by kanga.kvack.org (Postfix)
	id DDAEC6B05D6; Thu,  3 Dec 2026 09:29:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8B616B05D7; Thu,  3 Dec 2026 09:29:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC8D16B05D8; Thu,  3 Dec 2026 09:29:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 686046B05D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:29:24 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0AEE8A831A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:29:24 +0000 (UTC)
X-FDA: 85502904648.01.967F7E8
Received: from mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	by imf13.hostedemail.com (Postfix) with ESMTP id 28CD12000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:29:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="RDOX/yHb";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.105 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308162;
	b=zP7vcNMct7ph9U4k2iXb7Qh4u2TjFEoFXrK3L6lieC9qbX3HfuKnbkWFcRb7euTVlFKJ8t
	IRMoR+eYaHTNPfgIrHmGPJWMX78D2jXMSVW5NXiGMI/897TMkzMeSGqwQLVlimKSxNF12P
	xi365LXZ4v6eAdvgQ7xtkv07DKXqJdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZfIWeUkLgKwD9uOjyyaHuM2ETMB5FE7mHJtMmgutLfI=;
	b=2H80EEaJcQhncGvcV+HKDnyjTk91VGR0BFXfT8GTg/f5Wy7UIxPJi3Btt//a3cSbFe6So+
	9ptBoipC4E5oOapyR69NtEI074jlWSRu+awiQti8YhXUTHsFlJXGTwC8O2j/0oEWA07dXZ
	rHGsO9xWfigwdw/1qIwMh241ZukTLwo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="RDOX/yHb";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.105 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sDpN/V7ZZ+tvVqaRsebHUavraugGN6uMyfkjPEzzLe8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308159; v=1; x=1796912959;
 b=RDOX/yHbh3vApQXIQAab7LBNq+MRV731ojU56SKfIRcGBLbp9qoN/jix6jMh1NOLlRd1Bua2
 j/RG67yXpIWdDeEpqNDGL08arBv8/gSh3xRdEwptVi6vaR6HD6ojifUjCuOfFUDasrxrnvSB5N3
 4gXBkD7bXNuvepNUab5DLSes=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7eb592b1862e2177;
	Thu, 03 Dec 2026 14:29:19 +0000
X-Mizu-Trace-ID: 7eb592b1862e2177
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:28:59 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 04/14] fs/buffer: specify SLAB_MAY_ACCOUNT
 for buffer_head cache
Message-ID: <axF8lYTLSa4XsoZX@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 28CD12000D
X-Rspam-User:
X-Stat-Signature: g6wnebi9ubmdb3k3wydc4mp65ck85oxb
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796308161-330950
X-HE-Meta: U2FsdGVkX1/FiVoLFWYER1Z9u9fQV4Bz5qb9zLns/PE1fjveO15b1uRSGrCxTf+/ux/6k5dMXgOI1sq4Ijhj4sJR319H2h3OwuSqD9wmu2YOLlg+kCWiM86ejRNY5BgDnWiVXWEm6qRWW3X9QCnO79Umkh3WDa6+TpcEgHaDk9tn8sTqKJ/Cvjf6ek7R8BfvLO5coHYplDfZZrLnca41tjUc8/LigGT6R9+i9w8nd57PWYnRV3CjG4QgjWc5l7O/dGOfnlStllBk1HuberxtcwnPRn8VhLwp8XP0srZky+gWMQzoLRphrSWVakg9lXi6GXOcm6R48cYrz2eEzTw3snuGdnIidtHTEzEp5gNGTdFUCUbFebO8wywzHOimHuaqE9Jc+MgAj145SeKxutBuC2CXPUSIk89ps6eqwWkz4lIO/KzEFaSmd7G+IMHZi0UjgujkcrY0yp2ofbFR462sPg26k0Ik6bSLaZxnOvkvMarckHb7Rdt/mfesS8y89MXHrjtlhJ34xWSkAglEOyDV45s25vr2jz/BH2qQ7n/0ac6zPe/BlwwIjP4rlbY5VF6qojRVGcUt+3FCelVo/9SBpj0YVAPwxZmX2CiuOf3lak0mdq7G8W95t3UK9n+B7ynslyfC9GCHZTVq33ZgRkc1CgkUx0JlhwnBHwZw83AMqDQ/3FmcfrMfaOld+6nE2etTpIB7C4nlJrxExTImyKvCmHSw6D42U1BgTbTNhN6Ii1pEVTrBTUCHfOOzWT+Bz1XwEHifzg6d4AnlPyetJ+rCF08lQP1g/wFQ48EMnKbESQMBXvW2KGGnQVvN3QAVkRN2A1AOM3NCKAruy3P0hsSU9hhChZLjrqy4OlrklPoYsb8MUje3LZNpjxBL2xXMaQ/HFQZfpV5cMSgMI+SDkPFWQU5oYwv2mpx4nn4k1l0Vt4mXl9+B/btEhqluZAfkMcq0Ntw10UPo4gaGh8KfIkM
 TbJGMJyb
 uKCin/MINoD1ngtPSrBQothmU7Vzolact1v8ifR8nX5QbPfM61cCr5/ZKVRSs4POxlOsnWAv3I8YpxfrblmvKamcnZK6CW3EM2YlVcZnCSzgplfxYxwZM8dITA8OM+ZZi6HJPMwF0MOwxStTYKuinWmmXuQl/q/PNZewRNkyzSOFH8wtR9mUOb/e/s1glCBznzez9k7j6B1C4a3GIlXmqQhp7tGQ0GxckLD7e9TZylY+rNZ+iC8Xcbjskl8RQdz0W+HeSIETIlTaQUFnVvvi1jupnjW9LUSEoE+ys6FBFnNaqVQiidH2dP0783g0YPZYGtE4IIf7/ivFnTuFlO+Z31uGeb3B48uUPS/hNpS+u92aqs1m0uzBbgnF8Y6XIvA7uM0CiKelI/KH6QzqVK4MRelHy2Sic0xBojl3lxHqG3OpUyeFWSCQMpVOwYnwgpoVyCxxEVFG6vlUB7yT5ZHicoAwsbN4Mun+SyOHgegCqzLlOPF+oGYUt6Gwq5/Qygc2ChURudzDMRxwwLMy/lFAGQK9BaiTURWJw60iDmiJylDse+1C0eUsuWngYv+rCb6selO4YvzOSW6q8IJZ+Nh2NZ+cPIX8bmbMAdzSNvDOm0LVoXrE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 21, 2026 at 12:46:45PM +0100, Harry Yoo (Meta) wrote:
> Buffer heads are allocated with __GFP_ACCOUNT to charge them to the
> memcg of the folio they are attached to. Specify SLAB_MAY_ACCOUNT when
> the object may be charged to a memcg. __GFP_ACCOUNT without
> SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: ext4_getblk() -> folio_alloc_buffers(GFP_NOFS | __GFP_ACCOUNT)
>   -> alloc_buffer_head() -> kmem_cache_zalloc(bh_cachep)
> 
> Assisted-by: LLM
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

