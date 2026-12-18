Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BC91606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HKNWkUcr
Received: by kanga.kvack.org (Postfix)
	id 5ACC66B060E; Fri, 18 Dec 2026 13:03:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55D846B0610; Fri, 18 Dec 2026 13:03:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 473CA6B0611; Fri, 18 Dec 2026 13:03:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1755E6B060E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:03:53 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 97E511C4151
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:03:52 +0000 (UTC)
X-FDA: 85557877104.09.1F8C3CD
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf04.hostedemail.com (Postfix) with ESMTP id A2C4940021
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:03:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HKNWkUcr;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617030;
	b=OKcPKMhWlRAntnzZAmaFv0mEqXDA+mIA0ztiAbltwmyl1luEE2hC28TGTAJKvO22+iNH0G
	9rUmkM+YtgxozZXfSMkktpzJtShU2/5jG6BdV/sGd4ri/5mJNSNhtgE6SgIWTcNxVBARHM
	1GDO1cmLcvMN/u1Apa0IFiMpsqxQ0SY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
	b=adrEmFh/FXTdXZfXVQjngE+w6ihpHGWBLRK93v+JO672wa5iefQ1YP1Wam35Su2ckb9pCh
	P9bxMsp357vnM5HzjS0AK4fxA2uX0VwpEKxCadib4FzvI03AZdTrmOie/IOcwLtISpGiHF
	KZuf+/NotO6M3Iccef4RbpO9obzQ9/I=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HKNWkUcr;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c847584b8so9507506d6.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797617030; x=1798221830; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
        b=HKNWkUcrBy7/N/FX+0GCa74U/aITDm56OJdSp3u74SMhME36vMT/uu41NtyKFktzfy
         rn8S2jdACFZKHLzCBBJFh4mw8Cy21VF5XHE13c3AqcYlG5dnlLa03kp+BKE09Y9ou4ib
         JjxNqO8tqteoFglVbjIQ33lv1YOa6OtQQOkhab9ZaMG2/ChE8aU0n13Wzad9T7KDeMq8
         pKzv+QtvaDSAPSInxheO6pTmxlyXEphNUsDVeZWOmUl0OlMwUyU1K8mH3C6L+NihMjGU
         AjG7NoHIBwSnYMR7/Zh8i3enpt3QfwSoXIi2UxYI9EmYDNCiiw0Mw0VsD8Bwco+8rZiI
         cv6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617030; x=1798221830;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
        b=NTWQkKujDDOMAd7Za6qL2EaGDm37ATNNRyUGg+Fos0tF4V7dZJb5f7Vlni5ARiFdZG
         X8vARCSkV4DpVyjbBLrP3zXO6b8WQlAzS097LZegZ/cVJtBrdy7R7/h6VuiujqYK/yrS
         DVEJ4hxMa6d1bVoCnrCHfjs54xU9yt3EHhXWk/t+8MR025I6mG+iHDTkb3vlHVpW3TvT
         8lhDTU7PMvtAlnd7mPPp0JVBQrRcRjXJYi8cUJWjc5jop4PZVkDj7RIcnRBay7cxMa+O
         1s4j/wC3ii0UonLNkofVwYNgZ8fCKmELgpoq1hbbjgsD499YavWc1jMcNrMd0q8YjxKo
         4MEQ==
X-Forwarded-Encrypted: i=1; AL+hErEyZzpbRTLoOynFN/PmaVzAK7Wcd0ZnLh09/T39wAyYPQ40FeZhBB6OUe0ejFWWso4ejubknaSZqQ==@kvack.org
X-Gm-Message-State: AB4q+uHCWzE7IeUZqRL8JocnjQiGDSvxzpNmWWC/ziGBmu8YQzXXFSry
	EM4EXdOgX5TQOtUOSF7ek+1cgQl8IF6BE0+XvQl4uUdWp1fGIftkkskNZ4Q7i+6q/Yp3TZV6V8F
	uClPS
X-Gm-Gg: AZFdTZdUaJpQf+XurSnJKx2mPH62OxvuzRAouX1mFKWWj/t7s2LWa/6CC4Rr0nuvpgH
	yGPXx+R7PyYc7AGobOt+S5R8thFF09t6n+0JZL6Vp4djjp9vmpwZw88gIZVo7O2qZaQu90TbRkv
	jLrgct+gS+ADH3BBHpwpxU8qltVS1JHE8K/ktlD0KYKcmleWnZPllmklli0fRFbeHdiKhUWxv/p
	fk5Lt4/ZewA84DPo5JJLKYJ1rwoz30NOYmMmXNJM+QScOR6cEr1hZHX4RYu6O8r/EMHXJ9AzUW0
	loBU7P8HGK4Yx92QaTh0UX6c5oedQXOA6E+KT8scRvxuP697y1K/IGs20sQBI0OHql+cNoEMn9/
	RV0z2svhBncGCBFZTaqXv2vrfFLtt/o8q7LzyeC1WFzHq4ucb4z+ftu5dcpvz160R22ejO5sKPp
	0b6b2DqIgsAfIz1uqnXFaD7mHvIhzDXsDxQKdqlWi+fxAySHV6v89MxPrp6HyEr9gqcwHlkcQ7P
	A1ooCp0ZAhRyb/0ibo4H9B8e0FLWDAri7YWcDIxFrCBXbt+lwoUf2xkmudZiKiU7Mv0ubPsAhft
	mc7kp92vdPZaFcQtEu4zMsklFcghX+AYN6FO1ICqT1+p6UUVQAv9vh8AWWKIHdgnseY59X76VJv
	88qLZquJomQgWaKDzubEmU3wpN93PCLoGxErKcrebn9uXSwKp
X-Received: by 2002:a05:6214:411e:b0:91e:9295:a94c with SMTP id 6a1803df08f44-924699956d0mr12343946d6.24.1797617029693;
        Fri, 18 Dec 2026 10:03:49 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm60332476d6.19.2026.12.18.10.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 04/14] cxl/cram: use credits for private-node
 demotion admission
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
 jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
 arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
 Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <20261217175353.3734845-5-arun.george@samsung.com>
References: <20261217175353.3734845-1-arun.george@samsung.com>
 <CGME20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595@epcas5p4.samsung.com>
 <20261217175353.3734845-5-arun.george@samsung.com>
Date: Fri, 18 Dec 2026 13:03:48 -0500
Message-Id: <179761702874.3888756.14979319184732783872.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 7r16bd6kn4qq83dyhmt9bqeijxdw3wmg
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A2C4940021
X-HE-Tag: 1797617030-430703
X-HE-Meta: U2FsdGVkX1/a7pa5BUKOX95OnMYFzc10WUtUTY/U8jkdxtKEBDJrSAgjh8FIy7kIYFy0jn2nTxLH1zHD+qdE+CktnZoaFNJSS5I1k4eTmH0UDu0RpqTGVtsb6CYUuUS0X/8/ZePExY/icoDAcjnafWsV9XjygB+pcoD5UqYcpHwmx+ddDZIcNWm2ahxnDT1XQg8N2C9kCrRGJtgfBz8ChYApYBuX+bnK8FN2uVxlM4KwRHjr9DsW/Ru5Te3A0wFHgPvkzv6tHVzE1kB6DbycOzjINxGfbfJbUyUi5mTuX5q9Afe0Qd+S5xzlFQrI/yXp/NyN4lK6K1dBWO8X+FtCxeE/mSAKPjkqvFeusrlWxd2gjHqHThTcJCtn98vtg+k8MbnbSdzXA+fv7j07+09srBQnOSKzHZMIu4gsiXXnFrRcQn/KkVSqs2/uAMRJBQXcJE1Ma7d1jxHId3Dy9GRQus2zD0Pl0BNunu0A50NxqDy88fijp1PiNpO9MrBJ7eLijNv7BvoUYQ1bbmN/X6bl+js2oFqjxqapcccNuJhAD+boT+n03SsYJcb8acuV9UX0nHmJrkYGypWhbYt0RfxJ14rOvWjeCkQNwHhwe3k+KkQlpUPHja9Crk+wmYPphWvekv2NrvEOQh/dmWGysrWurBZGI5DE5J0fJhtrgJDO2QAekrbLoqiExkjD+a84PaUuj4zvA59Y+uJRl1YRqsbWQxvNDKW1l86K/Fv+5mGGkrZLN+yC3oFUbujUnxVKez+VV5mMFnSfHI1leDiNnNhgmx0ylJpmzOc+2IJuAEKukZyg9gPFL12OeThUTVGPtGlVv9gny4J7e5msD6RbvXNdsJbbdcaAtTTmm/cetJMNQ/wFWi3xxsH8FTH8p1cwxBGxhnpGsJVNN61Y1ENndKYUXHuacHwZmDum9QIhJBLGpx1VoqomMUvjuPDw6XFWThjwZd4NjsHcnLwks6C/rXU
 YqGHxVl8
 MoVEKnL7D2ncgOHiGWxmUs9OW5NynKnAvB6AVm2+8dxPvshw4WVoQEjjVSh5qdTqLpZsDMlRsDxSR6xN/HoLPX6ZDUZuVVmGfUWBT9eg+XBe/JreL6PCpThA2Adv+B9KB1oZpdb4539k/94DHjLW/+hTkeT41VOVMLdUjGjH82rEF+pIE/Hqta3cT1yETfgm8+uR/MWdLVxCk8rGGSIdG5QpL88rwUKgnsC3RggKZzPNSc8aRP8HhxaFX/e+jHTfeJhuHK4Zt7/YdYdoYXvCuAWpNAmqoZqjSmXvvroUa95RSODW9y0RQ7BcV8VC/sn784WzE4l2ym0ueCbUra/D2pnL1eA3cC+MLszAOsssLMnIDLZqLvoSslPEKBKwFT6S8FNQl2hRlthVZWMoAtrHyAjVqr9fjGudpL7aIK5SbKWW//n+83NeUHwqUOo5p+066m/C47fYgRmwsz4kMHBLQQiQDVqjIthVTo9tuaezTEaneVhMyhQz96WevcfautYjgtP79PPVMPra3La5rtmGAH88co040UHFNuNuPH0FmLWmCbux41NsBpmy9CRc6qlDUHJmd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 57b6b1766dca..a3109f82fc17 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -43,6 +43,7 @@
>  #include <linux/delayacct.h>
>  #include <linux/sysctl.h>
>  #include <linux/memory-tiers.h>
> +#include <linux/node_private.h>
>  #include <linux/oom.h>
>  #include <linux/folio_batch.h>
>  #include <linux/prefetch.h>
> @@ -996,6 +997,99 @@ static struct folio *alloc_demote_folio(struct folio *src,
>  	return alloc_migration_target(src, (unsigned long)mtc);
>  }
>  
> +/*
> + * Demote to an owner-managed private target, based on what the owner
> + * admits.  allow_placement() grants the pages one attempt may place;
> + * a refusing owner falls back to another allowed target, the same way
> + * target selection skips nodes the caller does not allow.
> + * placement_done() retires the grant even when every migration failed;
> + * the owner reconciles unconsumed backing with its own capacity telemetry.
> + */
> +static unsigned int demote_folio_list_private(struct list_head *demote_folios,
> +					      struct pglist_data *pgdat,
> +					      int target_nid,
> +					      nodemask_t *allowed_mask)
> +{
> +	struct migration_target_control mtc = {
> +		/*
> +		 * Allocate from 'node', or fail quickly and quietly.
> +		 * When this happens, 'page' will likely just be discarded
> +		 * instead of migrated.
> +		 */
> +		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
> +			__GFP_NOMEMALLOC | GFP_NOWAIT,
> +		.nmask = allowed_mask,
> +		.reason = MR_DEMOTION,
> +	};
> +	unsigned int nr_succeeded = 0;
> +	unsigned long nr_pages = 0, nr_granted = 0, nr_batch = 0;
> +	nodemask_t tried = NODE_MASK_NONE;
> +	struct folio *folio, *next;
> +
> +	list_for_each_entry(folio, demote_folios, lru)
> +		nr_pages += folio_nr_pages(folio);
> +	if (!nr_pages)
> +		return 0;
> +
> +	rcu_read_lock();
> +	for (;;) {
> +		if (node_private_admit_demotion(target_nid, nr_pages,
> +						&nr_granted))
> +			break;
> +		/* The owner refused; try another allowed target. */
> +		node_set(target_nid, tried);
> +		node_clear(target_nid, *allowed_mask);
> +		target_nid = next_demotion_node(pgdat->node_id,
> +						allowed_mask);
> +		if (target_nid == NUMA_NO_NODE ||
> +		    node_isset(target_nid, tried)) {
> +			rcu_read_unlock();
> +			return 0;
> +		}
> +	}
> +	rcu_read_unlock();
> +
> +	if (WARN_ON_ONCE(nr_granted > nr_pages))
> +		nr_granted = nr_pages;
> +	if (!nr_granted)
> +		return 0;
> +
> +	mtc.nid = target_nid;
> +
> +	/* Demotion ignores all cpuset and mempolicy settings */
> +	if (nr_granted < nr_pages) {
> +		LIST_HEAD(batch);
> +
> +		list_for_each_entry_safe(folio, next, demote_folios, lru) {
> +			unsigned long pages = folio_nr_pages(folio);
> +
> +			if (pages > nr_granted - nr_batch)
> +				continue;
> +			list_move_tail(&folio->lru, &batch);
> +			nr_batch += pages;
> +			if (nr_batch == nr_granted)
> +				break;
> +		}
> +
> +		migrate_pages(&batch, alloc_demote_folio, NULL,
> +			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
> +			      &nr_succeeded);
> +
> +		/* Failures stay on @batch; restore them before the
> +		 * unattempted tail.
> +		 */
> +		list_splice_init(&batch, demote_folios);
> +	} else {
> +		migrate_pages(demote_folios, alloc_demote_folio, NULL,
> +			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
> +			      &nr_succeeded);
> +	}
> +
> +	node_private_placement_done(target_nid, nr_granted, nr_succeeded);
> +
> +	return nr_succeeded;
> +}
> +
>  /*
>   * Take folios on @demote_folios and attempt to demote them to another node.
>   * Folios which are not demoted are left on @demote_folios.
> @@ -1033,6 +1127,10 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
>  		/* No lower-tier nodes or nodes were hot-unplugged. */
>  		return 0;
>  
> +	if (node_is_private(target_nid))
> +		return demote_folio_list_private(demote_folios, pgdat,
> +						 target_nid, &allowed_mask);
> +
>  	mtc.nid = target_nid;
>  
>  	/* Demotion ignores all cpuset and mempolicy settings */
> 

I explored a general demotion interaction for cram for a bit, the
interactions between the fallback zonelist and this code are not great.

I eventually came to the conclusion that we likely need to just have an
additional tier of memory between normal demotion and swap (literally
something like migrate_to_cram provided by mm/cram.c) so that vmscan.c
doesn't need to know about private nodes specifically.

Another this we can discuss in the new year.

-- 
Gregory Price (Meta) <gourry@gourry.net>

