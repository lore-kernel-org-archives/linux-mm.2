Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02FA5606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJtQ0DTG
Received: by kanga.kvack.org (Postfix)
	id E73966B093D; Thu, 10 Dec 2026 14:47:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4A406B093F; Thu, 10 Dec 2026 14:47:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D61766B0940; Thu, 10 Dec 2026 14:47:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B93246B093D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:47:46 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4C7B01A0764
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:47:46 +0000 (UTC)
X-FDA: 85529108532.19.6F2C83D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9A3CC40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:47:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FJtQ0DTG;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932064;
	b=W8SNi/CvcL7jAPdrsJHDURI0LLF03h50Mfzg1sLEJJZKV4tbWLBprOgxsnAReYsVIu0bx+
	llv8wdNM+dI5PjFA0yJFw28TLBc6po3Vo1nElVkkxr+WwrzMVVAgpv9OopzwHXwQybGe9l
	MiEVUCVmymR+a3zlCEs1g0s75toG/Fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932064;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+hZcwdHS5ViRJTncCU+zlky2Tm+OV63gPGNWlx4c11I=;
	b=AchKMKDdfTMgmf+8i97HDsyACDnfZBpazwPnrRVv70eoBAi+ritIF0Dc7at015RpbtYjAZ
	tVI5yfSdD87VbPUa5d6fXS4846CFuuTFm8bhTDm/74vTjpezHfsGAhoMB6LLCuKdSjhjfL
	LrVeNiEKMqFZ2+HWukPJWmw6nOY/4Qc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FJtQ0DTG;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C372A459BA;
	Thu, 10 Dec 2026 19:47:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A5F1F00A04;
	Thu, 10 Dec 2026 19:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932063;
	bh=+hZcwdHS5ViRJTncCU+zlky2Tm+OV63gPGNWlx4c11I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FJtQ0DTGeVI+yuxGKj5ZKEGmCqQM1qLoV8sbzDpQ2NspOKI18ZjrNf3Ef9t4dwuJG
	 8WTMHO8qxbCR7F0kWK9mm95l0MMxLcLX04DKLxhqf3hioU+eZT7scV6H1BgbMlL+S5
	 e2Q4SgHIhu+ihD79f+GIqFXPRxHcInr518icjVO3sTJUd6aYgJL8xKQf9Ijs7OInPr
	 RX9zQv3SfTvsH/cO1gCf0prR+65mpAzHaupzbwM5RS/ZYSBrxKACrJGB/4NaqwaDrv
	 1iIFj62P0xOCLD7/dlBmLtGFTk1LWeZCXYtaudFnL232F9ti1p6gA1Oi03btGDUe1Z
	 BSOW1oxvoxFPA==
Message-ID: <sashiko-outbox-261954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Nhat Pham" <nphamcs@gmail.com>, "David
 Hildenbrand" <david@kernel.org>, linux-mm@kvack.org, "Chris Mason" <mason@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
References: <20261209194716.661271-1-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:47:43 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9A3CC40007
X-Rspam-User:
X-Stat-Signature: 4dupwmkeehqimci9qm1dch4jp5iyzi7f
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796932064-295407
X-HE-Meta: U2FsdGVkX1+6nIk9cKfU9V30Oo6KHvkBa3JoQJCkTx0oN2ONUvcHIjO42EflT3R3Bo9mGwOM91BU+V/i4nB8zLG64047FYhRvovQEd6zMSIc894JeccKTOYbn/8KIc4RlZnjqyMAoyXkLzStSf97Fc7qtRcl4JXYgK3XhGvb/PD/e7K081I344yYWT062ofyYOqlEKI3bGSx07zjGiI4pKWUJf38YmRqQn1JCSJqAKe/+aW+roaZ38fv0kQHyqNN4Dlsf0qI63yH/h/R4EprjPBcfvcap8QWiIcgL8xfLPfkI2BDmQDDO/hEx8dGlzAqqvgcx9Y6RGgxLDQoA3teITYingtqek5RnRYrJZ0VUEkHwpRYjOmpUSVBqNpyF/HykS2lVfSsKhWUGSjFzQdffqz/g8xSN1zGoA07UdoN01pTb8KdFKS5KqA5ZMT0DTf9AwvJG9Ns+KkpTn37o0wIdWnBujSpFXym49ggoy3t5pMKvtsrC+Jy8i43YPnqiQiLmREFW4F6KLx82sOkbE5n4o5ykF5W0HKpT3Bga+PcWq7SV1JIBSr0cVReQsdF9oPEKdhb82r1RtkHW7rWyVNF7IBGX9vY8nSJ7/IGf99ocnzOOAc/TaQO88ey+To0QxG2Kw0/BHhaCMzo0jDVZFBZ0t4m5YUqxGdcKiCmCNiUscfRmRnzmvn6UU5UglO/Nhd/u1Rm/AcCwldb8KdfSqr/cGu6xwcVutTC+1XY/BPpRrmJl8aO2DRbpfzaCQosXQtM0IDDHa8un3+PjunoJYuNOkv89P9gfermcCLY1zXzOZBDVPCPWOSsvZ1C0Rx/APwviEjFhdcssEEW/P7yOVlzIN5dwmvO7CfKtr+wyOnihyCzWc07hIW+pXJBqBwnC+qGJCcxMcI1wdO+2txg46am1BpQO/EbyGj0cGlwT3FPPnpeTIb3g5RM1cAvFTEFA0dCmGg4kLH5BLFBjVgJdPP
 6Y1Jx3cd
 kjrgobMHyRMsUdHajmTpe9r+mriMRO7WmAWghM15eVbB5O9mg6xwu87hiPfwHJ/mqYtE8j0z8Irkul8xxuESaB62HB+rN9XKjHWm6dns2P5OD3k8uN+59Vlsbx4qsa/Eb2unl/4aAzsB2sc8z2i6b+qi/jBFMI7jQJZ3CfxRB9o9Z4J2JvEe0qD7LaeNJefMTj+rA3J+VV4kJYPNnLPUBsYJwN9SDxevpoA7Km+p63IK9PTAZ8ELNA71Vz0Vo5y0/nNDa144OpaWJ8MwOfmp/Jm62CFIpr9jBSHwqAInlL3wXHLuv+H5KW/I3T8krWs/BWQ2UkKHSD1knp5b9J+0t8xaqCp69acLZ4DCV4svtOciyLQnfPk3oZ16b6GkPyieqcr6LmDLz9QDUoGLZEPTzA6ePnkOCpvxSsJ0zrR1K+tbMkrPNZck9jFPK4jfNr1tvC1OGaW2zemoFwZP6NtDzcGxh5ISXMX2I2C/YbiopeKU+zwLGRf03reI9miVAjtfLqxulOIB076uYRUjpixj2mBtamTBUR4/Hz9oswzNeC5P++CVNTAhn3jm2A3liVWqO+XqIftOoj+DOw/LFAL+gjh+MTDLodJJu2pVzXmt01DACQcfRBNIzg0CbduxnGwaTUR56JtWmY5CU0HvCa66/2VoEaIolx1lkEEOXgROg54iOnLj/J/8Q6wbQh+7TaPj7PE/KVP8x/KG/RpoyatvUCGUvFyu9owXBwdGRduGYoMGT4xlM2HXquSwYHohJdD6HJXtqvZitfcI/xhQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: shrink_memcg_cb() does not propagate -ENOMEM stop
  to callers
--

commit 142d2aca96a5ae0208a82d278bf53fadeec49d8d
Author: Yosry Ahmed <yosry@kernel.org>

mm: zswap: avoid OOM kills during zswap writeback

This commit adds __GFP_NORETRY | __GFP_NOWARN to swap cache folio
allocations during zswap writeback and returns LRU_STOP from
shrink_memcg_cb() on -ENOMEM to avoid OOM kills and hammering memory
cgroups at their limits.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 7e580cd9c812d..cbaf928f869af 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
[ ... ]
> @@ -1259,10 +1265,15 @@ static enum lru_status shrink_memcg_cb(struct lis=
t_head *item, struct list_lru_o
>  		 * Encountering a page already in swap cache is a sign that we are shr=
inking
>  		 * into the warmer region. We should terminate shrinking (if we're in =
the dynamic
>  		 * shrinker context).
> +		 *
> +		 * Also stop hammering if the allocation is failing (e.g. hit
> +		 * memcg limit).
>  		 */
>  		if (writeback_result =3D=3D -EEXIST && ctl->encountered_page_in_swapca=
che) {
>  			ret =3D LRU_STOP;
>  			*ctl->encountered_page_in_swapcache =3D true;
> +		} else if (writeback_result =3D=3D -ENOMEM) {
> +			ret =3D LRU_STOP;
>  		}
>  	} else {
>  		zswap_written_back_pages++;

[Severity: Medium]
Does returning LRU_STOP here stop shrink_memcg() and zswap_shrinker_scan()
from continuing to hammer an at-limit memcg?

LRU_STOP only ends the current single-node list_lru walk, and unlike
-EEXIST nothing is recorded in struct zswap_shrink_ctl.  In shrink_memcg(),
the for_each_node_state(nid, N_NORMAL_MEMORY) loop keeps walking every
remaining NUMA node of the same memcg before swap_write_submit() runs.

Because memory.max is cgroup-wide, each subsequent node with unreferenced
entries immediately hits the same -ENOMEM in try_charge_memcg(), repeating
two direct-reclaim passes and a drain_all_stock() scan per node.

In zswap_shrinker_scan(), if -ENOMEM occurs mid-batch after at least one
entry succeeded, shrink_ret is returned instead of SHRINK_STOP, so
do_shrink_slab() immediately invokes another batch on the same full memcg.

Recording an enomem flag in struct zswap_shrink_ctl would let
shrink_memcg() break out of its node loop and zswap_shrinker_scan() return
SHRINK_STOP consistently with encountered_page_in_swapcache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209194716.6612=
71-1-yosry@kernel.org?part=3D1

