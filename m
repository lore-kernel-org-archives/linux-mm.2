Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE04B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDI1SrMP
Received: by kanga.kvack.org (Postfix)
	id B73856B00EF; Thu,  3 Dec 2026 20:53:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23866B05B1; Thu,  3 Dec 2026 20:53:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3B5E6B05B2; Thu,  3 Dec 2026 20:53:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65DEF6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:53:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A5E92C0222
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:53:39 +0000 (UTC)
X-FDA: 85504628958.22.F138636
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id EFC9D140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:53:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HDI1SrMP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349218;
	b=B13pXsCxfXXk7Rx9ZPHAWvhIbcNs5MUeymuAlm9Qh3j7i0TqDaDeAcegGreNyo+p01TDeT
	ROvona33SgkaD2s7qAG37OgoT/mtmc02J31qGx5/eD+NC336Sf7dTQmXGnJY/pcUL+FxkM
	rHXWyQUpwOFQP4j9237LLbNZf8OCuWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q3VwhxBUgzGevDOrlRH6Ed2RbVncyXFlhrsZ/t1vK6Q=;
	b=SsLp4Ccz8+8ds9zKXz+PAU0RcxT0RoUenGbNfFHkUf43k9lRoZC0piX1PzBYgzERKkrrGg
	rHMM/Hy3NBVApZwjPH9qHZpwuVZhZUyYnYq5TLiF3Ty3WjGwgInh5d6DD2Eyy8utQQlQda
	6D94aGlWP+F3s8Uxuo3WC3m1IBxQDsE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HDI1SrMP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57D0C44373;
	Fri,  4 Dec 2026 01:53:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDD31F000C2;
	Fri,  4 Dec 2026 01:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349216;
	bh=Q3VwhxBUgzGevDOrlRH6Ed2RbVncyXFlhrsZ/t1vK6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HDI1SrMPtNysLfpJyr0hFB6mQ3z4LOyoUI4RqZWCzMd12wzY4EQHEn1nJ5O7j01VA
	 g9JCFOIKuDxG14Eoa6LJyKku9X9EhieqWrSUrR/lAjGLcrUSRnCsLvflO5vTFdIgl6
	 0rsTQ+i+RHUmC/FGZaECku8+SAhbsAFDSemf9i/S7fAqok1tr8Jygy40tlwjbTFTAT
	 Jg4iL55hq5mrLXMvjEAmfCVXI0RSCYDeuRDqHVLdasPOFkdf0UZgoNDOu0AdxyegD7
	 19y6EWWweyHL6RMvi02LK4xfP4FRVbi0WsWCEatdfEcfBQ6IL+SD0yafmLiu1JXHPn
	 6NQZ6ma8i/IBw==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Thu,  3 Dec 2026 17:53:23 -0800
Message-ID: <20261204015323.739742-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179614474316.1073623.13833808548597202010@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j4diaoujt1hw8rut3p78nbemkyz6bisx
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EFC9D140002
X-Rspamd-Server: rspam07
X-HE-Tag: 1796349217-155500
X-HE-Meta: U2FsdGVkX184mnfyM/sxNvq/IiYSglcptgk2G8SOL7U9Wm7VIKSiOy21eyfn/xQU4o47UsGK5S/438PaP15QMGR9LB1XcS2Nhr6Qn504823lmZQdEEeZsYDhRHeFnVCnMHbR672JUELbIkZlTzPV/0J2lDlgUQcwgyOeIh9YWF76/fBMuoVCxzCGycd9/Sx9AUFqdXSX6WrZNmo37oqjiZkLbVg7VXN0bJ2R1/MVoUSzg7PrZVMSzvZF6/fRWUHbDJy7emlIdwrF1rS8246NU7msrzeZUuM1nuO8UPbBjWbppOPT4GgTqDb027OQ/R/dc0cF+7nDPdsvRLdZo9fxroX5zhRJGWQKqbgK1Lo1NjXsO2EgxxMaIRb6HubLEdhxkCva5fuvJk11jr41otSqICuze5kC/66sQhksg2rM9mNDMq4bDuCB3SxhYL6KV0dYsOAhRv8WrtuggEVBhHchcsB507rumYOdFM9w6DE/kOPhWIS0yJtMaOGguRCkJLjxSF3uKBW4LMM9PZqSHw/bap4KM+klnJElNpUQ81sHsifd9zyCgfjli5OK1Ed3G4qWJkimR/epHO4Q93RK0qqyUOVts/TgptJm3LPNr41070419jYYulN2cLOu+ORDRNcIQGZcmUPl30xv2XNe//N4v+J0YdDb6JeDerznom6Xc6Mzx7wEtL6MAd/JtPhI78zhjfLwB9bAI9TNtyXrlEVf2rkakmWEck/zFMK8jCZR0wf33Qr3KetLccbQSuCd2xrMApCLQ5uYMiqwms2JDt0vSzcdANoBk7wyFvoAUOEV+sPqaQ4MfrlANdw59nW/wN9qrVhP5SBJJmzyr0BJhuLu2wcKRlwZkGH2DVyT39udxtH6/3eUVnKjHJ3CHXX/Q5QZ7pMatW2s181zCpacOhIBAxQNlPrQPs9YYH1TqDtQTY9T7m7csOV4GuSFRPZP3q7aN7prg+aohG3QktxY32H
 r8YInyYs
 aPk+hObM1dAJphazOKfjnrGUw+0F2ZJ50/i6/QN/5L6XFpTc7Ts7/Y9WMhlIbar+pnq8ycxWPGpQfkcBNEv6Rd9lNmr3+MRIb3lk2/E5wT1nkRbHZYO8LXjpl7//oa6UVa531nMX0U6U+9iseq4QXSaH8UoWEFmWcV/FcQViao8gO5SgFYM0RF3fAS4hAmTI7SWDGqOdeLeoZf3UnTz8iRfyPP4NwlWTI5DVhtg59AwkmyTRTPE6n4pO5I1L3WiPDaSKxV4m3oRnU/rnI9OhseotpPinKgUFvt2TJ9hWPUp+9c6pNVlLP/bMBELROQFvvi41HgEM7tY59Ys+cXFup2z5QFAF7YeJacsYLT8ycgsLBDN8HjOaU+xY8GAPeAgS9lG3rHnOZMiTiT02UB/hSi66PwCGwhF4DBMTHNrYzsNkAkxopY7jJ4m/6Dg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Kyuwon,

On Fri,  4 Dec 2026 01:43:55 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The physical-address DAMOS action loops advance their cursor by PAGE_SIZE
> or folio_size().  A region whose converted end is near the maximum
> physical address can make that addition wrap to zero.  The loop condition
> remains true and the DAMON worker scans almost the entire physical address
> domain.  Control operations such as damon_stop() then cannot complete:
> 
>   INFO: task test:117 blocked for more than 10 seconds.
>   Call Trace:
>    __schedule (kernel/sched/core.c:7437)
>    schedule (kernel/sched/core.c:7529)
>    schedule_timeout (kernel/time/sleep_timeout.c:75)
>    wait_for_completion (kernel/sched/completion.c:153)
>    kthread_stop (kernel/kthread.c:760)
>    kthread_stop_put (kernel/kthread.c:781)
>    damon_stop (mm/damon/core.c:2207)
>    kernfs_fop_write_iter (fs/kernfs/file.c:345)

Thank you for finding and sharing this problem!

> 
> Calculate each converted end once

I agree this is a good optimization.  But not related to the abovely explained
problem.  Hence shouldn't be a part of this patch, in my opinion.  Please split
the change out to another patch, and post separately.

> and saturate every page or folio advance
> at that end.

Makes sense to me.

> Apply the same cursor handling to pageout, LRU deactivation,
> migration, and stat actions because all four use the same open-ended
> addition.

Doing these all in a single patch could make it difficult to backport on
certain stable kernels.  Could you please find 'Fixes:' for each of the four
uses, and make patches for the each fix?

> 
> Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")

I think the fix patches would deserve Cc: stable@.

> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.  The reproducer configures one paddr
> region whose addr_unit conversion ends at PHYS_ADDR_MAX, starts a DAMOS
> action, and requests that DAMON stop.  With the patch the cursor reaches
> the region end without wrapping and the stop request returns.
> 
> Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
> against the DAMON next tree at 88b4c437ff4c.
> 
>  mm/damon/paddr.c | 46 ++++++++++++++++++++++++++++++----------------
>  1 file changed, 30 insertions(+), 16 deletions(-)
> 
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index 2292f0d1aca9..cb67e0cd657d 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -36,6 +36,12 @@ static unsigned long damon_pa_core_addr(
>  	return pa / addr_unit;
>  }
>  
> +static phys_addr_t damon_pa_next_addr(phys_addr_t addr, phys_addr_t end,
> +				      unsigned long size)
> +{
> +	return end - addr <= size ? end : addr + size;

I'd prefer having safe case first.  E.g.,

    return addr < end - size ? addr + size : end;

Could you please use that?

Also, as the code looks intuitive, I don't really feel like this helper
function is needed.  What do you think?


Thanks,
SJ

[...]

