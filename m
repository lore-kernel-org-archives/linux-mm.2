Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 742D0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEFKi0JN
Received: by kanga.kvack.org (Postfix)
	id 6487A6B05B2; Thu, 17 Dec 2026 07:46:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F8A06B05B3; Thu, 17 Dec 2026 07:46:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E7906B05B4; Thu, 17 Dec 2026 07:46:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 13BA76B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:46:05 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7C406401E4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:46:04 +0000 (UTC)
X-FDA: 85553447448.18.8EF5ADB
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	by imf25.hostedemail.com (Postfix) with ESMTP id A47EEA000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:46:02 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yEFKi0JN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511562;
	b=xHexTvOe+00aKBu/clIdcG1vtHZjQ4iXmE1BA6HgnF3/m7qf4+hJ//Da0kGH0+RfD9W36+
	e8XEPbiFBmIBCtH0gbjWGtzyfdipXdqIqkCJmYGkQKAbR4V9SGjqVlpsrgdpnczezH7t6q
	3xil0xMHFGVdauL+n8xwvBo20Kizk90=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511562;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
	b=AM02grwJogPMKHy//nrR14WHkPZ4IKxB1dS2octkfVidNlui2YNevnAGfnA15neO/WOTjx
	FKwyVyABbMXEZAD8en8ab2hiPtmJSGVnls8VNjJ5wDALoIyP0lDD37qxZxViNSyWkSBYHN
	SwaU7w0iY1c0zCvIt0hWUCPv0mMv8w8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yEFKi0JN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9215934a14cso7369896d6.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511562; x=1798116362; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=yEFKi0JNlZrO5B+Bhx6jZoP/Oum/3uAiWJXtv/xDoAqEDySEZ2QoBPM2dSqPHAFTr/
         HnZZiGUavB80TsayK0o2b/ifteqjKW70U2thUw6eY6uCAOgcVCAdYB4xpAOI4oJm2IZ9
         KT83SBnhEH4MjdFscYGrY/2uUc1Ob1Q70nIqF+nKJB1U5b8Ujv604+sGocwHYyAlEeyC
         yw/mZUkhD7EdYj4Ucbd2PQ86BfDqn5qETzu3QZ/B02B8UZXXmRLaarrhZIkyHj9kurTY
         x6G13XlthAE1b8s2hre7E0qKUkfO4+pEbqYPjSzeQQKGkbOkLm2JELLeYELmlRkUvwcg
         3RqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511562; x=1798116362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=Tr1W2fMI4tBDPAFyOeve7xf6dZoEi1KSNSJuCTdHQUrSeEXpX/HoHkPBfsk+iAx6pJ
         nT3Y1fSX2utR7x5bUWt1wDiK81jRjdy5nARgV8YwRWFDLpDzTyPJMfwyjgpKs/h+a7F7
         Pb6+CiWYLP6C03d5FGfQbti45EcQ4BluVqi3sOMNrPmd6TJKEzFWqCtbDTVWcZCLWDc0
         P8o06pZs/aqGENW53l04DvYrrH99EBal/pqE8CHP//mf1lpPzyyquuvFlLLnur8O0jgb
         nyHpfi469jX4a6lFuRu+u54Fxp5L1V4htOWlA6QrghegpPD5ECSvQTJkdOMdHjIoElb6
         b7hw==
X-Forwarded-Encrypted: i=1; AL+hErH7NTbgoTERI1WllQQo+pfC/Y7/4vboigm8Ip9oKXJ9qMAN8MV9JlvUrAf7cGFPHA6RkK175XhUMQ==@kvack.org
X-Gm-Message-State: AB4q+uHwTyXPWFywYzqldBh6eZ59tqumF68dN6e5YpjIKexs01iR0fue
	DV4KbdlpSMWRISw1ZD9tSRLK1XrliLnsB9KjL/bx2PUmUAgHSu2Urtai
X-Gm-Gg: AZFdTZdKihBffMZVoVh04FbZNVcPPGk5sQTPzBRsvIpb88MBmMuqzZGQf8F5VzWjW6S
	ZWdfCPFO/U/ckw4+Jq6pG2KboyxgdVaGauvWHFKHH0ZXfrTBp82acqkkSYKBdjnohoNaE7E9Jdr
	sTJxGl7c9okfzGPF4TvKjC4q6lDAMjmeZf3OU58ll+0JyVsbZGYAOqNF7eoO71tS2j2xFE5/u18
	nts3Qn53m69aauddko6xxDbm16khgDhx0EYSESt7BYPg8voz9ZVJXr2Qb7TRSxvDTD03mNRufYc
	Ov5y6z2LKmuotSieWJBhMpZoRxwxXk9UqVB5tKqWAI+vBFQV5SSp3I6Ya42xmtFavmsEW7SFFOm
	ob4v+glZR/1X9h4wK5PzQhn2APlUzcRUeMs7Nii6YpzFGyJT1ckQwTcPda1e/cRU2pObO4Q7ybW
	oHJ+b4NVscRblX7esF4xEntYdQlwPZDtb4IudskQOhZtG7OE3BaIGHO/4FrK9PkN+XgGCfFnyWN
	BWRV3N7HTgOF7VTpBgQIR243p8CfrmhbgSGJ5Tg8dLLI8+e+iT0rscIoCqN8yq859jtg+85nfwT
	hh9GnVe07X+Yg1zZo6/2tCtdMSP2cTTC9aVRQqRh9e948Uw5+lRQQXl3abQNiUwbZL1SGCaVEgX
	mY+PcsA==
X-Received: by 2002:a05:620a:a705:b0:93e:f97f:f245 with SMTP id af79cd13be357-94f122e60ebmr191072985a.30.1797511561721;
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm406375585a.24.2026.12.17.04.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Date: Thu, 17 Dec 2026 04:46:00 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
Message-ID: <20261217124417.500509-12-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: c98s7ifhr8ydfa9rja7m1kpwd9frfnmo
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A47EEA000B
X-HE-Tag: 1797511562-577505
X-HE-Meta: U2FsdGVkX1/tdRuJYfC/nxrZsXzOs+iKmxn3HpQ4RZzdn4U09uUKqipsgZwtitDF7TqIExBfSyUx0vwEFtUb46BJFY86UHcPKfb8bTKQmI/FOvTIsYg6/D05+cGqcRjaDYjGcJNpsM76kG6OUPyF5TTLaqYWxvVPsH83bYjy3HzLczZjnEk80GRxE9f1XQyObDIfFV3ppZoD8QgEE6gBvoAvCgU6gzg7xE9MgsBPyXEpg28SIHbbsOKPg3zV3lUnh6QcfrYAyCVXZ2ysauepVgr3N7quevfxEGc4yCvSuvJpICJymFzEkxqbbnfDNvK/F5ftRGkrZRn+nZ6u5cWXNCvtSOydkPQEqm2flksldbUyI9hEFEtqB1ggP7YsfzeExIWrahQ1yQ9Zg4Y6F6YvXdWVzwC4c8van9nLW+OQ8E7Vd/iVNF4UNwz+XF/6g1d4FGuLBjtOB9tNLiiBDhZFBppKrTrrzWfPKvlz+AhaJBWA8z1nd8owiXC1pwldJV3Gz5h4B6Lp0plwnhmdR2UAzWS0bJCf8lOOs/JzrrT8JKmrHZ5/9c/1v3jPkM5tuikgmPnWs1KW6cREurDNbArpHDWFaC36yVFqSQkd9TMa2TswfgSB7iXpWFKHFhCdFjJhsLXEXYN12P5rPh3xyVdfz8i+6ToKfwDeBTfSakXsmS6tpj/exaR65Z4C4vRocC1ZCevdanjk21tGprKQg7qAJUVL4TO8gykwlhAHtfTy3bA+jGgji4n4HheNH0X2EH3x6Gcy0U4Ic5DRkQrdgKz4m+wd4t206BVPv6BS44HzcMCNB4rKcEE4rz6MjpxBnmt/fnkBTdWrSWoYRQXu1KbilPb/41/E0/v9dqEtRq8wNHyG0IYVOjrPaZQNMAnJcb6QdslYfewjhgoCTB2+IKm7a2tInYplaGqmXxf05lF5rVsby5GUvNGGwaXGVoe7bLI8hqDnrMXoU8Q7X6nd9MI
 W7jneM2l
 UW7GTAg0P+g9vTFjwOnTAsrns8ZgbFtSnelXNN/YIXwfm+HZh7jOueN4b8dWC5zbBGyVy7H6Rxpu4GoSgNrI+rEwx1ubRXDFKlDEbsKtaGTgsW8OKtgbEYUo/0zDF4Sbx2678OR2qMjMxMFKGVLpd033+933OQueRJ2DvJk0wXTpwq7gDuRTcgET2X6nfTQwj7WUkMLhqLiv6EhDLOlA/8hthOcaHOIfSsHHnHpdt+gJh/H/nrtRK5GvZSsFb5J7Z6/eODDTjVvNj6GA8CFN+BDcYZ+DuM0i78E/dgYAMo7cPEBMO2CJwMv7V3LSaCRdp5nMlnLOkPH/j9TRCRlszNsGBCwjyjb4boHdqE2HXVMojEC7eew7HLk7m8r+/vD6BkO+xDz2poPBymf75XoC2pPYD6IpiABMgalw/sqn/Dqry7P34WNWdCMItezijpOZXWXQ81N3+AV6tLutEq77qFI3QZ9ypg8Ad53K0ajOHDoLjFxQFEzKA67gk09vgF9wj7OF8RSEyay1MC5snZVAXLDMwBeltn537DlP/gK/+eMQy3tJNYHGEjYEFNi/Qk9KwnMQVzADpvE4foY0FSTaXyxbaxA6c2c/4nT3o2zcigs6NrFvrE4NGG8lbN/XJhCxLCpQuzb/Wrwnzsy0uN8I2tPwOZWxAgi7byCPQqExHAGxA70It7zjLZkesJMYFgoYxNLor0WTlYcNSX+8KvnCq6wpR1zrZrYj8e6/xP051oo3lRuMmA5TNOFkyoNa6eKGOg9AyyE5X0eqYguldr51lglAWhmidSA4SJ4TeLbnNvJP+hBAhzpInOxilamBr8oujAaycXBVTqsAJwT7A12iqW9hPGox0elhH9i+nAjCAxJ8EQ8Sk+uNGp3dlj+hJwfzotntL9NZOdP1m7j2vGhTpmQhWGF5lda+lrpcfp/M+aD8vzuWwZkF/lAKQgtJr2rurwnjV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38:39AM -0500, Gregory Price (Meta) wrote:
> If tier creation fails during memory hot-add and that node is offlined,
> a tier created for another node of the same memory type includes the
> failed node in its sysfs nodelist. It remains registered after its last
> online node is offlined.
> 
> This requires a new tier and an allocation or registration failure.
> 
> Set the memory-type node bit only after tier creation succeeds, under
> memory_tier_lock and before publishing pgdat->memtier, so failure leaves
> no stale membership.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
> Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced this in a VM by creating a tier with two memoryless nodes
(but still giving them slower memory type the way dax/kmem does)
and failslab to fail the tier allocation. Without this patch the tier
created remained in the nodelist and the tier remained active when the
other successfully created tier went offline. The tier works as intended
with this fix.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memory-tiers.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf619..72a2e6841ff1 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
>  	__init_node_memory_type(node, memtype);
>  
>  	memtype = node_memory_types[node].memtype;
> -	node_set(node, memtype->nodes);
>  	memtier = find_create_memory_tier(memtype);
> -	if (!IS_ERR(memtier))
> -		rcu_assign_pointer(pgdat->memtier, memtier);
> +	if (IS_ERR(memtier))
> +		return memtier;
> +
> +	node_set(node, memtype->nodes);
> +	rcu_assign_pointer(pgdat->memtier, memtier);
>  	return memtier;
>  }
>  
> 
> -- 
> 2.56.1
> 

