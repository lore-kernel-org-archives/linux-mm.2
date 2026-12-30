Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F68A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nJdKdr1f
Received: by kanga.kvack.org (Postfix)
	id 399206B05B1; Wed, 30 Dec 2026 04:05:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3704D6B05B2; Wed, 30 Dec 2026 04:05:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25FA26B05B3; Wed, 30 Dec 2026 04:05:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 012246B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:05:45 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D7B421A0AFE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:05:43 +0000 (UTC)
X-FDA: 85600066566.27.EDDBE31
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 81BB940002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:05:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=nJdKdr1f;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798621542;
	b=fEQvgqHMo15boz/6A0mNnZvydTCnnnPMhBxyrAsz/skR+B8p+L8y8EwFMtLS5IQHyTWkKD
	H0p+kUaBYcnfDZQwCp8D86hxZMr0xMsPLLVz0xGkTmmbXAqVTz3ETixraJndM25ym/NcQ5
	+k+6q1Wc9Wie6OjlwbWkiubtQ+b642M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798621542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CvVdIKuy5QsAJWnDmg+cktU//69XPk/oxOnShnZUfVM=;
	b=V2EVe6UOlWCu1y5jQ85np78eyWdwtkCRlWnj+4vBOxycWtippD88/VHTgQBUWZR0u+jQN4
	gv7xo9+mgP5XLr4umWB41a37Pu9KNkzPA1WC1ROWgKxPKX5jz4Fdeg68QHMbP7Sxc/LeH9
	4cRyeH6nysm7RxSPUeKhGk0zBm2W5HU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=nJdKdr1f;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AEFA1143D;
	Wed, 30 Dec 2026 01:05:34 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AB0B13F673;
	Wed, 30 Dec 2026 01:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798621537; bh=rIdetX+RO1BreyoNqDVl6yyoSepp5sYNmKuCo2e21Ok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nJdKdr1ffQ4tLMTC0TVdYAglYwjhs/gcJcELIpraAS9Iu9ddGlyDYi8cNYAqTp6Wb
	 9IgYcRhpD2aHkxH10l3vLll0+GrpQC6HiewQfjzTxVhc3brkIejxksc9URW/9JErRX
	 4i0hNQR89YxHBLuCSbbdvJ3DUdgQKX6S7PqLrdzE=
Message-ID: <d4bded4e-75ee-4a15-8714-9e6f382ad3c6@arm.com>
Date: Wed, 30 Dec 2026 14:35:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm/page_alloc: rename cond_accept_memory() to
 accept_memory_to_wmark()
To: Pankaj Gupta <pankaj.gupta@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>,
 Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, pankaj.gupta.linux@gmail.com
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
 <20261211131648.280549-2-pankaj.gupta@amd.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261211131648.280549-2-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 81BB940002
X-Rspam-User:
X-Stat-Signature: kk47mun41oby1hs4wnd1pirqebream5p
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798621538-532217
X-HE-Meta: U2FsdGVkX1/cMAWkvzg/ylb9SRDpM2nDGEqhye+3mJ49GKnOnbuog45icweUepW1qPoz2ccO1lTPSvtKs+eDig4TQZfjNUbMRDIv0+P9G+fdXbSMFGdJxYh7VstxoFhgoduS2RX+DBXvUANSOmEkCoLXVbYHbwVTWcWiktNvLIJ4FLnXjaWIi+zG1N2PoI+jfN9Ar8hcRvUc6sTlKGJs22zoT5Us7RR2QUGT1RF/HAlqyI//8bmdZmdLF7rtb+BN9H2mrSEXKH0CnS2Td+Qme9E9PciL3U7Is+sX+DO3lw3tgjFW8ONqFKIhg6VQUwTjs+yeWsOWOgqUDm/opwB3vLaKifGhthIvKNk+MZEPt7JmcWE0Chy8GAVYefs5S+iO/I0pTOG3yF1Wlt3QNfvTJXQqJiHUUrYEevP2hMlMzebv6RQS7kHcdfSkrm4w20sSp83T6V6cpbnywx9cJi17NQ25m1vGIcX2G7zCIM+/iVbw+tw0f5ZUSAVOlR8I42Z3Pf/IQxrivt/vDllIbAfIa/KReevTBBUpJU/vswsgfbRcheu2yPi6Q8VkHOcmAvq9PPAhOJt63N+XHWkoewDXIg6j4YVOSrgJwnchC1dLASIY0KBrwmnz2odEd2EwWCIy9IureBIISo+MyUl4r87sJlmZirRJmMum5KSbx60N/d7Z6yCwRb5Wp7rEtqoKyQwOQXahF5G7bI7otmFektgzN+FLmu0li+tsTSFEyz+RUjBRCGNvkIIgKXbxr4rAF5dd0Kz56GtQRQ1AWiBWOSujjtZm9M2xpfSrIPpq4ebjIpC8tlclNlE33LRBSyid+dNDZf3nq1BdQrHF1vbr8APMsuSg+wJPwxpha9PK3ye5oyF4+Q9xPzGGSYDOCNwEHkyRiQg3pXN6QMW1rewsUujeaoagAblSoXWnjpY7n4w9FPiKZVdMWd78sldQNlPzW+ozH8nk710cW1zn8WsRzbq
 PgRVK+4F
 piTEq7pilY9by0lFgKOdfMQqmLKhfr/4mNh3nhowy70dSqL5y7Xv+143QpiySnP9754wNG95TJSCI1VNhBCdnye07vXbj3v32uJiQpdTYru0pdmGw4vn/82AU6dtY11ptt/Oz7LAQFELJndHVoNYWvnnJ89dwySRC2fHAwZAkI9IjVkMx5uY38b8rf73/cy0no353ofWyUX7npTAGvG6gc3PjknTm3x7Pl+N46ilYMrG85IG3unwedSGSKyx37tJmzziX5+Ie+3+NC+LD2qDYPIm3RN7VBsJyvcRo45XsWGol+fyAVAYy73XRUyZnKh/qQ71ADUkU5BWI5NB4hDgo9jl4dzhjf2FZPSy5frS7ag50v8XxTx0YBVJJhnv4DIl5HygRx9N5hHYav7Z4iplPNw6cFOdLxYvXEFrmo6zMN5hBUXiCCmZMKn1hBJMiiuiBsyFG8qeB9n9+L4jAWrvhRqZ9sQfVsM91mL6klFvw7Rpc/YpJY+w1Lw1aYPbQ/bVejEJcxuYKBmMm4z3yW3+WXB4aaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/26 6:46 pm, Pankaj Gupta wrote:
> cond_accept_memory() accepts memory until the zone is back at its promo
> watermark. Rename it to accept_memory_to_wmark() to say what it does.
> 

You could rename this to accept_memory_to_promo_wmark() to say
*exactly* what it does :)



> No functional change.
> 
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..adba323ba894 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -299,8 +299,8 @@ EXPORT_SYMBOL(nr_online_nodes);
>  static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
>  
>  static bool page_contains_unaccepted(struct page *page, unsigned int order);
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags);
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags);
>  static bool __free_unaccepted(struct page *page);
>  
>  int page_group_by_mobility_disabled __read_mostly;
> @@ -3902,7 +3902,7 @@ retry:
>  			continue;
>  		}
>  
> -		cond_accept_memory(zone, order, alloc_flags);
> +		accept_memory_to_wmark(zone, order, alloc_flags);
>  
>  		/*
>  		 * Detect whether the number of free pages is below high
> @@ -3927,7 +3927,7 @@ check_alloc_wmark:
>  		if (!zone_watermark_fast(zone, order, mark,
>  				       ac->highest_zoneidx, alloc_flags,
>  				       gfp_mask)) {
> -			if (cond_accept_memory(zone, order, alloc_flags))
> +			if (accept_memory_to_wmark(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/*
> @@ -3964,7 +3964,7 @@ try_this_zone:
>  
>  			return page;
>  		} else {
> -			if (cond_accept_memory(zone, order, alloc_flags))
> +			if (accept_memory_to_wmark(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/* Try again if zone has deferred pages */
> @@ -5286,7 +5286,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>  			goto failed;
>  		}
>  
> -		cond_accept_memory(zone, 0, alloc_flags);
> +		accept_memory_to_wmark(zone, 0, alloc_flags);
>  retry_this_zone:
>  		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
>  		if (zone_watermark_fast(zone, 0,  mark,
> @@ -5295,7 +5295,7 @@ retry_this_zone:
>  			break;
>  		}
>  
> -		if (cond_accept_memory(zone, 0, alloc_flags))
> +		if (accept_memory_to_wmark(zone, 0, alloc_flags))
>  			goto retry_this_zone;
>  
>  		/* Try again if zone has deferred pages */
> @@ -8037,8 +8037,8 @@ static bool try_to_accept_memory_one(struct zone *zone)
>  	return true;
>  }
>  
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags)
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags)
>  {
>  	long to_accept, wmark;
>  	bool ret = false;
> @@ -8101,8 +8101,8 @@ static bool page_contains_unaccepted(struct page *page, unsigned int order)
>  	return false;
>  }
>  
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags)
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags)
>  {
>  	return false;
>  }


