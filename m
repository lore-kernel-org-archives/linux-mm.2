Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F13CF606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gLtREP2U
Received: by kanga.kvack.org (Postfix)
	id 028B26B05B0; Wed, 30 Dec 2026 05:22:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F420C6B05B1; Wed, 30 Dec 2026 05:22:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E57F86B05B2; Wed, 30 Dec 2026 05:22:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C5DBD6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:22:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3297B120A32
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:22:34 +0000 (UTC)
X-FDA: 85600260228.02.426B323
Received: from out-109.mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	by imf26.hostedemail.com (Postfix) with ESMTP id 12C0714000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:22:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gLtREP2U;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.109 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798626152;
	b=dNbcNiCwPchcbFt4fEUT+UkOnOUGlWixygxu0vflJ5ttPuvfhKihh1JPcNKhViBKD2gTzn
	kC0tslImxRjfZ/cszc6OMIe+g28hoCMiisoAiNNcfYD4Hyv9+y0lDOxsq6b1mXq96s+u7j
	NubIkEMcXGFHzh7Pp6JA4TEjyrhbAHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798626152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cX0Xyh6aPCgsGJv99gK/89Phq8fm+lMVx6ccpg5jlVo=;
	b=GBjavjfyv1vuqy/zg36UncVhMl7giXjulzWR4OawKhwsITmCCmkGXU9jY1x/Di7MUU8aIn
	FApx8IMLl9RjRhGkfwBJevvClwXoEhBencpYyEBQiLcGMAJRwnbDTXX+qjWy9MNEfVmsVX
	fHNpkuhm8RoP6KaLoOyHCv04GJVvkFg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gLtREP2U;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.109 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IszUMY/cjOrZpZ6Bn2VZk0ulEn3NSVMCI2scp0QbKCw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626148; v=1; x=1799230948;
 b=gLtREP2U64YBoLr7tSyqK+HCA0+IRsN7y0hp77HDANcahX2qzp9Y6qyKmzUawlWPL3UIlUT+
 oCWLRF2DK6uZmZvRQrYLvUgzd9vWAH7bSTudibTi8CxqME/iUIjO6l8Pvu6M+4QnV1PZUB48EWR
 4d+81aPZUarGAtx9bTWc3Pb4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e18a379305643930;
	Wed, 30 Dec 2026 10:22:28 +0000
X-Mizu-Trace-ID: e18a379305643930
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: liushuai <770722922@qq.com>
Cc: vbabka@kernel.org,
	harry@kernel.org,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev
Subject: Re: [PATCH] tools/mm: slabinfo: use qsort for alias reports
Date: Wed, 30 Dec 2026 02:22:21 -0800
Message-ID: <fa97a6ea-7d8f-4f7b-82cb-a7a41465ddc0@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_E874F7A75D5041984657770DD2E8D7B27A07@qq.com>
References: <tencent_E874F7A75D5041984657770DD2E8D7B27A07@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 12C0714000B
X-Stat-Signature: epquwpwzu4txu7ymn5hofyydrkx1p1gi
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798626151-108771
X-HE-Meta: U2FsdGVkX1+H06G8N43NYWQR21EVjnSTbtZk0Fjxn2o0zsJb/k8CiFg4aLO3LNUcWTuCCWSwspto2fJkG2Z0iF3uLSPNFyVnt+f65kGLzED1NrYYht6WIS4w4HT0y0Zs6JUkfJZ+XPovSziissJ5ekK/xHymskz3vP6svvWt6qVy0b4JH6aPCmlqamMEl3WslDBvDpABpTj2llWM/uu+pG0ZqkA+rQA0xZ6RrWZCZropFjcMg0TFyrnN0BaZVX10euqgVz1joIOMGoRQTLMeGV7U3Ks9A3O6M9wBtILMxceLBx/aKyQCEHK1aDTSvrwSnB4vCfwzpKbXFXJq8LBz2+gCeS+rJCvcnU2E9ltgAJUCqTwvT04kGEssuv/wvY8LKjKZycWeV8P5WBjQjIwhKGn+20XQa0PRN1r8qL36KTqAgzJ+8iqIEroIm1lbl9/tJcaR7CB0iniSLnrHRliOJKxxbsvfF+DKYiZlWSTmvNOQsqYIU9V1/qD4VAfftQoe5QVsEJVg3Z2RIh+0lh/J/2IgyC8dl87wxVHB3sSES0kb/sRg4chVBEzCBIVWO2HtQW57kHKc4MzEOmZhVavajs/YYpnlV9kr+mVSYSw/MF57rfiV8cUYMBhPzw64r3jDQ71DiayOPyv/kY+JyncGBGYDoXB6FNeBnMOvJqvAwYxDHn2okx2qyjlDyh7zyp8PnkecbGXASYKzQcsxu1730ZGPm1x7GifhhwNKTVYVGA4gdwoCSsLPFt+72UfbeSv/SIpcbRAxHckBms+0sL+2fy4+FicV7pTdodK8Vvl7HGUGrHpyPZ0GvhZhYiJR9ZsmZnDdMKi3iEZr+OEblLZFwApQqi4mkN8WsVxUH5603w/9AaHx0Yq4wXkb7QLDv2O/QELDzwnb7vX+AMfsPP/saCWbU8AM39PYxAjrQQOyPNQUIzH7RbyL+FBi8RtsgP+Wr0Y1OmUj0uu4PQlwecB
 rh2UtOz0
 KkkcZx0WIWIUBqjs6nuRNWSg6CBkJaEdJhrPezf73SLJHjhvQyO/PYnjdV4oTMMfH5uYV6ePSiG186Rs8FQSEIadPHYDuAUsmgmY2C32Wu32rJHZ5+/FH5ZKoRHnsoPI0xD9egvWaExcSu1axoTrgOiGEDjn9Iute31WTS4Sapg8SJHxF94jDwa4wfHYQrPBknTsMQ7PJDzG3uXdOMCpPSAxgs+EoI+l50kdoOdZanHjDoFL85zk5eOxDNLjCCLxsXDR5ajpuq1HESFG9sJcszZ5bL1n7UrpXUjXJh8vxUZ8cpS3ypwFsOxUgpk76zD43NiTBf4z/65zX0Legcy9H4cmqj0Tpyd9/t51VYDx2bDPgTZgirCqSt20Ds4gsTYrmhS1fyPA1b0gtk2HNy93qW5HvSzATOHaCdrMZf467l5tMnTvzTYvOP6ZYaepWazMkoem7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 08:33:43PM +0800, liushuai wrote:
> The nested loops in sort_aliases() compare every pair of aliases,
> including when the input is already sorted. Use qsort() on the
> alias array before linking the entries to their slabs.
> 
> Keep the case-insensitive primary sort. Break ties between target
> names by exact spelling so alias() can group each distinct target

Good, this can reduce output lines because strcmp can distinguish :a-xxx and
:A-xxx and sort them (e.g. from :A :a :A :a to :A :A :a :a), so alias() won't
spread :A over two different lines. Could you mention this behavior change in
commit message?

> on one line. Order aliases of the same target by name. Inverted
> reports continue to sort by alias name alone.
> 
> Compared alias mappings and single-reference filtering with the
> original for 0 through 500 entries at selected sizes, including
> targets that differ only by case. A synthetic benchmark sorting
> 500 shuffled aliases 150 times used 9 ms of CPU time versus 49 ms
> in the normal view, excluding sysfs reads and output.
> 
> OpenAI Codex assisted with identifying the issue, preparing the patch
> and testing it.
> 
> Signed-off-by: liushuai <770722922@qq.com>
> ---
>  tools/mm/slabinfo.c | 38 ++++++++++++++++----------------------
>  1 file changed, 16 insertions(+), 22 deletions(-)
> 
> diff --git a/tools/mm/slabinfo.c b/tools/mm/slabinfo.c
> index 48d1ee8b0..9407601c2 100644
> --- a/tools/mm/slabinfo.c
> +++ b/tools/mm/slabinfo.c
> @@ -1108,29 +1108,23 @@ static void sort_slabs(void)
>  	}
>  }
>  
> -static void sort_aliases(void)
> +static int compare_aliases(const void *left, const void *right)
>  {
> -	struct aliasinfo *a1,*a2;
> -
> -	for (a1 = aliasinfo; a1 < aliasinfo + aliases; a1++) {
> -		for (a2 = a1 + 1; a2 < aliasinfo + aliases; a2++) {
> -			char *n1, *n2;
> -
> -			n1 = a1->name;
> -			n2 = a2->name;
> -			if (show_alias && !show_inverted) {

Dropping the show_alias check is fine, since it is always 1 when main() calls
alias(). Could you mention this in the commit message too?

Otherwise, it looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

> -				n1 = a1->ref;
> -				n2 = a2->ref;
> -			}
> -			if (strcasecmp(n1, n2) > 0) {
> -				struct aliasinfo t;
> -
> -				memcpy(&t, a1, sizeof(struct aliasinfo));
> -				memcpy(a1, a2, sizeof(struct aliasinfo));
> -				memcpy(a2, &t, sizeof(struct aliasinfo));
> -			}
> -		}
> +	const struct aliasinfo *a = left, *b = right;
> +	int cmp;
> +
> +	if (!show_inverted) {
> +		cmp = strcasecmp(a->ref, b->ref);
> +		if (cmp)
> +			return cmp;
> +
> +		/* alias() groups targets by exact name. */
> +		cmp = strcmp(a->ref, b->ref);
> +		if (cmp)
> +			return cmp;
>  	}
> +
> +	return strcasecmp(a->name, b->name);
>  }
>  
>  static void link_slabs(void)
> @@ -1156,7 +1150,7 @@ static void alias(void)
>  	struct aliasinfo *a;
>  	char *active = NULL;
>  
> -	sort_aliases();
> +	qsort(aliasinfo, aliases, sizeof(*aliasinfo), compare_aliases);
>  	link_slabs();
>  
>  	for(a = aliasinfo; a < aliasinfo + aliases; a++) {
> 

-- 
Thanks,
Hao

