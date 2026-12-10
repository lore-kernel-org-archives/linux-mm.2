Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C41F9606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeW5IdDt
Received: by kanga.kvack.org (Postfix)
	id E632F6B07F0; Thu, 10 Dec 2026 12:23:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E14016B0833; Thu, 10 Dec 2026 12:23:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2A126B0835; Thu, 10 Dec 2026 12:23:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B51A86B07F0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:23:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 29FB81C410C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:23:13 +0000 (UTC)
X-FDA: 85528744266.17.73DC680
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6DFF340017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeW5IdDt;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796923391;
	b=77/wLIw87L/EHcwU3TW2EAgal6rlsiwTGLnsdlVkFx8VvWv2rybZ9nT87bTnDbbpSWNc+v
	lx+xhMjPIu5uX2q05CedtxdHL3xFE5FCUw0jvQ8fpf9Uk5LsL+WpCMuM+Jj5E62yxXqVzb
	tJcDkYgktM/ubnXH41mGCSxQmQIFF7Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796923391;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iLkt5siwNHOWb7WS7x6Va2YA8sJSsh7a+fhMOm6EfVo=;
	b=WPsxZGuGT+P06jN0PpiSSVNz5GKrDwFp8Ph1F0g6B11r6mXJCw3Po7gBhPECzR5iioEY84
	yyv+YOl/dxBQkfUH9D6tV+DwKWaGivDUj9EqiHVGkEX2E9u32/8nU3alsgQCWyg3TGQgpO
	DzvSF9VgVxMQsJq0PmwyGnrQKyF6Xqc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeW5IdDt;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D861E60CCA;
	Thu, 10 Dec 2026 17:23:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CF01F0092B;
	Thu, 10 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923390;
	bh=iLkt5siwNHOWb7WS7x6Va2YA8sJSsh7a+fhMOm6EfVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SeW5IdDt/A9/QUQsbXJx0fpQCDIRVx2OBEg/lhBftALd5o82GiJNi7MFd0jFbDhSo
	 //ZYaVGQhdIO9sSfrVvJOoKqijH7qpRqYyCUWM18X66RXWtLvJIOVEs3GhKMzNVlOZ
	 xc+li62PedehF8UR9oa7ZbiBcOfgt75jCnQQWF1BcSb81ZMxzNogvte7E9rzfRgghF
	 9nqU3Wa8QJXH7vmhNL0MtOcTBG32/1VKiXURlvWZO7LOGOm6Bf5g2eY7HC990d/R5h
	 oSwHFQ7i9x9VCprypPxaOdwBZ2Kqqkv5+XIFo3206UlgjymAY5bRtPYK5xXoOGKNX8
	 xafetk2kaEjww==
Date: Thu, 10 Dec 2026 17:23:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axrfGQTyFVpxAcvB@minisforum>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210124722.154275-2-hao.li@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6DFF340017
X-Rspam-User:
X-Stat-Signature: 8re1e84zrrbnyd7rhysb6ipntmys6nou
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796923391-690105
X-HE-Meta: U2FsdGVkX1+skT04KqTzZW7BuuUkWoGTsFBP/dIo5spEwThz9bgOAmkmW86+Z9biIQOyVkcPhZvZH4ffUW6H5syvYkB9pK0mv6S+6j0ngbnpVbPfArIzqAxrrALc5Vsp35yGvBctmMIZgsHjBvZ8JVAJM4L5jcZlK5zRVFhxfmNf/iwV2JMn0XallJa90UkpG959D8zP/9IxU4WjpoRFjpDh7y8bgRpXcrIfhraolAlBJ9r7zi5l5mPX4sm5dtsnKW2vwa917PQ6ZvUIg08CHf0VJgBXcqVEkIYC0yyvbFM8nKfIB9i3Xz5G3tDkQYEoaFb/STl1qFzgSHXeCRJ56U6+pL2eO56ykN+maIFpIXVo+pJd0WUCMS2TKJ3+h433P5n/aRX0Qc06QAiMSS5ZT/fWU8iF/6rln9Kcp9lAAf83aIs1mUfT10uMwcJNi5NiiF5QnEM/7pWjQ0wsdQ03AkwmJPA5Wy63Gu3wS7SMNI0DByvNxAbWBExt4meqcvbRv57yvT0l/g7i62Nw/9dvZ1e6uQK7tC2J3lp8WvbIGz1LYjZQns76S75WtZ1uc1py21MeChkvi6zafrdYN5kxsqa1XFDlaFxlL7RMKpnSSOtlaJbq6Z39lylWlEsdzh2mVlmJku/FFlBbLj0StD+A0ewInUH2g/2O8pwn7yA+fBHLrAld9HKOR5dIAB2X0VVToy+QP61rTTAZQIVgKKaqaKOFbibIHb/V0wMdOJJIUNDqGc1O2FdIajhKiYTE/L8Src15azxDH9YHFaerWkvNxEIPfgZInrPfTC3qmU/rx0np2jlNvxYXiuYRqF9jACx+RJ//W46nPUxteKrSeXJrkbq+9evXwwGPoicjCte5Ujn6Bi+OYf6vTSO3OMLbaxNMMD53WnoPx7rlK189Vs+HFW+5+uXug1H3maOUr9GZFvPl6lEnZoNkn6xte7f5gTKdIq0F59ZTqMWOnKIj+O+
 Q6zM2zPC
 g7mLYmPblPMAdzLzbRvbnjp6BHEYI9YUHVCz3E1C31Na462qU7x//Wv18Wey3eXZ2FVHfcMTFuzSiqRi7tsYhFT8PG8yuoxMoOE65gBeDBxh546WH5aRSC2hd+qzpGH09xwkrpHzF7c1IyZovFLOEbBawr7iPKv2r9z66GhRuENL3GRvDhooX6FOhhJgm0n82PDvcFBIoOTGyOZZCnVOsN0ZN7eUtgic6+96hYSn5283VJAAW+EgvaZTyWq8kXj6yVMQgiK5orDZqIOWN7KPtmEAjhnLqbfh/JhiO57o7EyEB9D55F9Ea/PeEiN0NbWAFo4LByp1REJ+OOtn6DrH3LKsAxGbZg+H4BP7YFNbLaHghFU1F8RCSodQt3L7g8Kqt/Ayc6fAYBCNxkmWuBpKaTUMy5Y6nm5OSOcx3a7wmh5dP2/ELZg8OCNpr+hFaIBM8n3FBOW1WFhz1YLyBvm+rnvtRF+XDj7bdzCz3KIJMZncgUncsMHxpPIsMAiQ9a4CI99xQfUFSNZxHmfQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> 
> However, the current code also sets SLAB_MAY_ACCOUNT for
> KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> __GFP_ACCOUNT allocations can reach them, so we should exclude this
> case.
> 
> Signed-off-by: Hao Li <hao.li@linux.dev>
> ---
> The Fixes: tag is omitted because, although the initial logic came
> from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> 08c78a6d33af have changed the code structure, and these two commits
> are not in mainline yet. Mainline is not affected either, since
> slab_tiny can't be enabled together with partition caches there.
> Therefore, a Fixes: tag does not seem necessary here.
> ---
>  mm/slab_common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/slab_common.c b/mm/slab_common.c
> index 464695504248..2c36aa74787f 100644
> --- a/mm/slab_common.c
> +++ b/mm/slab_common.c
> @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
>  	if (!mem_cgroup_kmem_disabled()) {
>  		if (type >= KMALLOC_PARTITION_START &&
>  		    type <= KMALLOC_PARTITION_END &&
> -		    !slab_tiny_enabled)
> +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))

my brain paused for a while reading it :)
I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)

and squash it into
"mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".

>  			flags |= SLAB_NO_MERGE;
>  		else if (!(flags & SLAB_NO_OBJ_EXT))
>  			flags |= SLAB_MAY_ACCOUNT;
> -- 

-- 
Cheers,
Harry / Hyeonggon

