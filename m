Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3631D606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GAtISzYd
Received: by kanga.kvack.org (Postfix)
	id 551CC6B00EF; Wed,  2 Dec 2026 21:39:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5295D6B05B3; Wed,  2 Dec 2026 21:39:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43EAA6B05B4; Wed,  2 Dec 2026 21:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28F7C6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:39:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1353DA80F2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:39:58 +0000 (UTC)
X-FDA: 85501116876.12.048307E
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	by imf17.hostedemail.com (Postfix) with ESMTP id DFE4340008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:39:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GAtISzYd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796265596;
	b=8pJs28s9ikbVADLrf+LZRgd2asP0SIj1UMcb/DZjfef3Mqs84cRDly01pBHLfFzBKuovl+
	8Te1waq4M4+S4Alb4ZKZkDHPbAuPWhwJhqTnO3s2yhQj5xX3RNHbtIrC5W6NNZEGiW4twH
	E+oxJNDRihWz2AX4RDT4CLaCL3Q+a98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796265596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4IOsagJq2LBfWugMgSa6RNVUDC+aSep4S14s7K/8SrY=;
	b=VLnA5JySaxvHGw4iFODuJXlVKaZQAnwgOA061UAeBxW4YWeTI/e93Yzizr65Wqq1rij1uJ
	20RyHQZrX4wpCY0CZDWm5kBFwQf4MScLS81+aF/6DH9v/UutFLyuBV8WZP3DMis6q3qZzG
	mkCJC9BZ3GG1AKXMyTTNUVF2qAhH36Y=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GAtISzYd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JcNSJCK4mILg0jg+bv7g2/BC+fhIUKUUUShXokFLTZ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796265594; v=1; x=1796870394;
 b=GAtISzYdGN5PSiECaBs961zfw0Gx1vDsPOHZ+YRqz/pJljSBmf5ufxdLyR4LG3/2fm15UIdO
 zczwTMhZIwMslbEvopUiEPNUpzMwToHAiD2T15IHdSWGQp17GtDhgjX5TyM0YLnjBGPqK5lMVeW
 RfZRru2QqjYf6iEFQOHJG7q4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 51ea972aea52a0a2;
	Thu, 03 Dec 2026 02:39:54 +0000
X-Mizu-Trace-ID: 51ea972aea52a0a2
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 10:39:40 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: Re: [PATCH v2] mm/mglru: remove the unused scan_control argument of
 isolate_folio()
Message-ID: <axDWbENCQv-h8gSp@fedora>
References: <20261203022545.505520-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203022545.505520-1-hanchuanhua802@gmail.com>
X-Rspam-User:
X-Stat-Signature: 6erejm38wrykp9dak8b17g9kpmpky6ax
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: DFE4340008
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796265595-893268
X-HE-Meta: U2FsdGVkX186YuQdh2J0PPA2jtbUpAdwtgy04FiOlw3efzGRLCNnxyr5lowBFjMGHW8DCFvokdd4w+B7sIS1WffZxPjcDsA8bDkAFFsnSsWEgSEoasg38vmyROMiDblhhAhhFINbS+MAcx0tcCEGzOJe80zteDe4SXsQhPhr5/2HyVq0DtAL2Mbq0oPa5pnsGJQkBXEmInrS3czpoHNXUvJ6AdimUCGf4auz///GgH4iZGCn1a8nJ2FZxmLp45u0VILhjG0YrXIVA33Gw03q527nmx+SmQ2ybic+Kxy09GfZewMl9uNhZQlTGf6Vq5kuyNCyBHXpiwgg4wHQSMk1yXMYacJG/b8JfJoa2VJYnZnfD2CIZLA8PhrDT0RCtXimFzKvuqkz0lMjdmai+1bhvpeyZAXmDFkbbUObaDINX/p7dGp16peMRYj0MPumTM8yHenUHi0t2+7XHCb2CCU/YYXCjN7XpLVKHJcPlU+p9qyc+i6BD2VkWtTvW1+2Yo2/cB/WLmlU/fG+2tKh1llSAfPGHOe88h3Fog4DnTpWCF0X/bdCJ94LXQL9sA0VydO0Ct+6ifXmu/hE6OuPQF9WoZ5Ag4YqOkVOfSZeTU+IU+5ps4AvaEJlAe9oV+1oWynHjB0+d4a6DRl+SIiCg09ux6cWxmQ2JnBp4LAPJdIcL4vtCwULxlyvAbB79Ot9gv5ssDGApwC1akgF15ULLKQI2jf//pvTV3y+8wlNa1SLdrMnuX8QDECThJtGrGLZ/Km782TSB7IoH9ImjO15W6iEHa/E61K3wSdF1y/mDlDly7ZEV7RtNCsso1Eo5LRfQiL9axybnUgtjcMbR5UqDpgY/GZJBI+g0fel3TwzWECXoDQnRmUyHKMkncYBigir4l8r16Y+2/EL3qjWWAZao6atMrtW4toatuZYX8uDArurpUAszV7FiUX4TeXNiY0Z0TQ2sXR5nFQ7nAC1YlXbOm5
 snVsIGvP
 ScYcVFCsV7q1CZblQpDioS53xanVxAOCWgtTVGGIC5YzJITVq7LOq/m0+FjHc3xltllJMMtuZuDBWDpF+2DD5YtI8Jz40CJzGB3csxWl0/7C/D1tDVPc3PRIJc9U7OmhIHu6OWeXUf/jUyuyWpkCW/9eNg7m84hvCd7cvyte+p/hZCLOuLQ4X4rR8nQCKYP+9m9XxqJUyq6C3BFZaULcqoTLNRTnUiJxQ/qOGLIPc5AsodOCqAQn07bf7rPMtEx2J02k9x50LFk/Vw7fqWrwWSeEi3LGIzucREARHJRh32D4L1I+K0mpsNHt8beK4lyaLk7ooit++kkERS2dy5OSliquZ/o1gAvGuRDyG2MJDQwN9UyWAxkYK/YEdU+XXmXuP/lFF0YRgwu2vnfPeh3c5oVIArHdy05aknib6AAFKvo9DnmBGxp1pnawb/w/EvHTe9n9ck01a7ODMSK36lg6d9pGcJyr/Qscioa34WlkZzmsfAGnuLpcjOVt9uGmDmpEU+xS7kzJvl+hnCTY94ZsFxAwGAFf03CqNkCdO4+cwDsapvkgUel5pcohrwUDImUpWqaR/S7/JR8tvkrk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/03/26 at 10:25am, Chuanhua Han wrote:
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
> 
> Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
> check upon isolation") removed the sc->gfp_mask check, isolate_folio()
> no longer uses its scan_control argument. Remove it.
> 
> No functional change.
> 
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> Reviewed-by: Barry Song <baohua@kernel.org>
> ---
> v2:
~~~~~
v1->v2:
>  - Fix the From/Signed-off-by mismatch (Barry, Andrew)
>  - Add Reviewed-by from Barry
> v1: https://lore.kernel.org/linux-mm/20261202135055.5703-1-hanchuanhua@xiaomi.com/
> 
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 99cb209797b4..1bb6bcfb041d 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4798,7 +4798,7 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
>  	return false;
>  }
>  
> -static bool isolate_folio(struct lruvec *lruvec, struct folio *folio, struct scan_control *sc)
> +static bool isolate_folio(struct lruvec *lruvec, struct folio *folio)
>  {
>  	bool success;
>  
> @@ -4894,7 +4894,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
>  			scanned += delta;
>  			if (sort_folio(lruvec, folio, sc, gen, max_gen, tier))
>  				sorted += delta;
> -			else if (isolate_folio(lruvec, folio, sc)) {
> +			else if (isolate_folio(lruvec, folio)) {
>  				list_add(&folio->lru, list);
>  				isolated += delta;
>  			} else {
> -- 
> 2.34.1
> 

