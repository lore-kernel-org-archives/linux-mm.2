Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BF3B606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nJSN/BI3
Received: by kanga.kvack.org (Postfix)
	id 136FA6B05B3; Mon, 21 Dec 2026 01:59:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E87C6B05B5; Mon, 21 Dec 2026 01:59:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3F9A6B05B6; Mon, 21 Dec 2026 01:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D2CD26B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:59:02 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 589531A03F0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:59:02 +0000 (UTC)
X-FDA: 85567088124.11.EE2DF3E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2E76D80003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:59:00 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="nJSN/BI3";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797836340;
	b=sY09LkhX24wQDGplVearQyjY+OT11KRx7+U6wURwNn8In/BnjHY4HixhjoSdiltMfttO+m
	/t99+ayGa9ySF2Pem9gKthgvXwC8lSJxA/FRYuTHCOY/+/q42hJA2o16DbhbbxFSU0ZTPj
	Tgp4yQzmnf/rP7++WWJT4KBSGu1rNfo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797836340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7wxvZ1uV5rHmlOFN4pHW/oBed24A64YMfrozgWbCXGE=;
	b=lcoDKD3erfTTmCuHPoHFzAYpNA0ddSrXH/NVOzM5N2Hb60C88NJ6B1HLZHvKoHdy9Gz36r
	OBvViRhuF3lWMwOGfoEv2aW0UHyy3CYCLnUBeeUpjnqTw+FzoN+RJgvQrlpOAe4DXI3Xi+
	agPm9eOvqlA0Cd4Ri+VZ58Y3GWj62qs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="nJSN/BI3";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 73CB01576;
	Sun, 20 Dec 2026 22:58:56 -0800 (PST)
Received: from [10.164.19.51] (unknown [10.164.19.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6AD113F86F;
	Sun, 20 Dec 2026 22:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797836339; bh=3zuGJDgOjXq6I9lE2Er/z3e67FmEqxDza82Mt2N6IyY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nJSN/BI3zlxyD+LCsgpBPM3PYr5I9QchgBuA+xt2EySqmlHTVmz7NkcVy3Iw7AI0d
	 2Efp01rXURkhkjtVpUPa0fxjVrVpcgWyYLArEPcoQskk5EUVaAB85FUoc+sC2WXTXL
	 HaOhM6P6DfH55gZUKGD4XJfDrw0rALscR+w3wDb4=
Message-ID: <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com>
Date: Mon, 21 Dec 2026 12:28:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
To: Xavier Xia <xavier.qyxia@gmail.com>, vbabka@kernel.org, hannes@cmpxchg.org
Cc: linux-mm@kvack.org, surenb@google.com, mhocko@suse.com,
 brendan.jackman@linux.dev, ziy@nvidia.com, akpm@linux-foundation.org,
 huang.ying.caritas@gmail.com
References: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: k4mdfiqqks5yd59u8b7mtoa1tws6j1gs
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2E76D80003
X-HE-Tag: 1797836340-92818
X-HE-Meta: U2FsdGVkX18BM+2knP+m3URjXDWre+hyGH+rUT7elkPkWj4PwXjBjAZmGJuvvAdvGhBZ+k/erWXulyTkS/TVtO0ZQv6qLcSNOYwlt9InEuxLWx2GuBNScKi+18rDqmp/nP8Qmvht3Ahg8qpPCqWeUo88wTFhdUt4KznVVLrAaReHszdj7j2CU0rj20l1tykEtwYeWw2eBask4WKwizSBOhnXspNlN8tTKZkelO57eP3TCNmUAGeSpbXM43vT4FW0wfVpnF8jB8kJVAWRv0TBSHTXdFexd6Jncmg0lFrkmFsZ9odQxt8BTUzkjY7V/Jp0RP+P2NVSwAcwbKZviol4C0hBjpy+kmixvtVbKOkEl6ZvA3vCzFfjM8j5ViCEWKPq1fp4AUPQ6KLA/Uloz0kEG1OcD7sZOqNx1FeD0tdfwoFAUMyA4WSMrOgEj9a2GYgZSNpaCg8b9M+K+877Xevz8KIundYsG8Dk4tT/+nRDUTI0nJwY9q69szU0rhKW2Ug484O7M7N4AoqUrYuLGRVPuVcye6ZzwISTyaIDBxsqC70hGNODFZpjK+duR8NM0XjDTMzQLh73fCahQdlWc0f+suh3FKQVYpxcdDPg6/wYbRqsnD/hIMRKh2RcwVqO9yxLqIKQXy33CRUv3ALguq+t99IPIdgn4FQCgDpCNAm7miL1DelJh51zOjuDpVCIR/6cKizuRkl9+TjCvoOmwFhL/ITSmqimjGsifOOypCIUNpz2Q0DG/vpbQ1SgWJBPbfhIsmgGeGfLcs+5vDEzuJ203Apjb8UcM1K6cNFGrFEaNadLNeQbZORqeLqI0Fcghv8DaYGB8iAhPTT7nV4n6gpRoQexAEH4UfQo/OMl5Oav7UWBb8kh1ANA2apeM60y6HB5B4awIXxXkd0Kug/uLdCuUcFk6ffY59b4pa8QlikTmEsjmuA1sMtyYzDcf7TM8HFiAvAzvKhFkHzrv4TD+wT
 IYteUDB1
 PzpixEqvkC/Vfycy2mHDKRGGio2xKhEtLLfbnuhCGaVYAur988a7msBdr7AckXFLPqud0d9KOCCd+Hv86jc9xQu2dVrvsFrJd9ZSUkn7tnPneXZiaegxgwc27K6kE/gwVf4zaUlYuB8ZEd9xll2seHp8azf2Liw1U0crBCk/6bwb372Ba7lFTWc3Ixv/9Ft9d4tlhxtbp0YriW8lqvVR1ZpV7nv6cHB+/utrTKNNSGDDGifu1tnTzq75GrKc5fH7r5PD01Bu1bbivKOHAi1NfaVHJsG+40y4gGm3NruKlR1GmZmJavL5+FkD4VAlo7iDrM5pn8+u7GstzW2mVv/ivAnfQb3uVHKQpuVZyqTIyn+MpSlu6zq3Hso5BuO/oHkjXy6syZSJH25VILPDZruTJDPON8gIXjxlTFJS8lccpzW8o0U3i7HKduqF7Xiv69Y+3nKTzt4H85lB1P2wQXweHnSs6gUujjbVpxlxi7Yo3srjl4mL69FI7jldD3L8pT+wPCeYbMMM0LvllxTbF5NxVWk9RzayEe7cUoMIE4Pkjt5k3rok9Hb9XpfpXx0pUu1f1chbU4q/7iOJNmroezV6y31qWcrlOqs4ftK71
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 5:49 pm, Xavier Xia wrote:
> decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
> it takes the maximum of is pcp->high minus an eighth of pcp->high, and
> with integer division that step is zero once pcp->high is below 8.  The
> limit then stays above high_min, for example at 7 with high_min 4, and
> decay_pcp_high() reports work left to do on every call.  The vmstat
> worker keeps re-arming itself once per stat interval instead of
> stopping while the CPU is idle.
> 
> Make the step at least one page.
> 
> This needs high_min below 7, which requires batch 1, so it is limited
> to zones with less than 48 MiB of managed pages.  In a guest with a
> 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
> vmstat worker kept running once a second for the rest of a 40 s idle
> window on an unmodified kernel.  With this change pcp->high reaches 6
> and the worker stops (6 boots each).  On a zone with batch 63 the
> sequence of pcp->high values is the same with and without the change.
> 
> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
> Assisted-by: Codex:GPT-6.3 Astra
> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
> 
> ---

The idea makes sense to me.

But you could also have a case in which pcp->count - (batch << ...)
is >= pcp->high: pcp->count can be greater pcp->high for
FPI_NOLOCK so maybe this is possible.

So what we want to check is that after this tuning, did pcp->high
decrease, if not, decrement by 1.

So something like

new_high = max3(....)
if (new_high >= pcp->high)
	pcp->high--;
else
   pcp->high = new_high;



> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..06c79da5536c 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>  	 */
>  	if (pcp->high > high_min) {
>  		pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
> -				 pcp->high - (pcp->high >> 3), high_min);
> +				 pcp->high - max(pcp->high >> 3, 1), high_min);
>  		if (pcp->high > high_min)
>  			todo = true;
>  	}


