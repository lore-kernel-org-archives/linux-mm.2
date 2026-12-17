Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65948606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHKrbePj
Received: by kanga.kvack.org (Postfix)
	id 57F056B00EF; Thu, 17 Dec 2026 07:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52F416B05B1; Thu, 17 Dec 2026 07:43:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41D6B6B05B2; Thu, 17 Dec 2026 07:43:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D6206B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:43:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B2205A7944
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:43:33 +0000 (UTC)
X-FDA: 85553441106.16.389B970
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf07.hostedemail.com (Postfix) with ESMTP id E4B2040015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:43:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BHKrbePj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511412;
	b=NI6Nim9HpDKeVDEiP8n65jvghvaFsoIxDDVzsj0G23V5zNgEcJIQQhHxNFsCKjYKemmDTM
	yUOxTyGdu/3DVQygkL7b7ZjOLcQki7RqiivqyGVY8hdNnbmvgAXzNYuuUdGQFzLvUGwiQ+
	fFvfTmm/QPCNx5Ov1sZCChJs8kreej8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511412;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
	b=HUUa8WuZgRn0M54aOxqcNJ6XwQuApmnfF3BcDEJT2izG3OJ8LTONfplfljk+IW/tWrAL70
	xEyjX0hzI+g1uM6JLfgKrQaDm2vthDhPlF5IGUwUY4iRST8WXMdrOaVWMN7I/+VnSbVXdV
	Yjh7T1jSC0/qbTgLXJCoguuBIDnFk0w=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BHKrbePj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92446832f5cso5468456d6.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511411; x=1798116211; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=BHKrbePjkgjoMXbmbXWUgd60YbkYx9TtkBN1rCFv/sw+D9mCf7WWKcyNaLPyeJrZCr
         aTrfBmLmkOYMkzbOXwPtrcDC2aMRQLRMzbXCl8yr6BdMkPzpvdeCYhGdrb7QB5CASDgc
         RiesI0DQs9/coRZ0/bjnwprme7jv1XWRlEJXQP8ryCi+lENrTcEVWPjfyURgMrKHvYL+
         0dftREj2WWs4vqUAQRpBwcV6ZakJM7msCTdCwXdNCEfR0ZcYVePjKxNsjz8VWaqbQ+hB
         OurNFKgR4xIdjfiC9ti94gfm4nvrFtPZVjlFUu60XNueC/OJEiW4os6L7hswXcZx5W3X
         4IfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511411; x=1798116211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=h4D5TJltq/rhQI+LF1I6leZFbQmantvTkREVwt5yCt6mtXYhuymAvR9boiJGe5XQF4
         RxLnAh0Zk7MVK946S9dGNmiVD65kpAdhy6XaMwQEnShjrtRbkfKXW8ye4etfw8VRo9oM
         zd790d6yx7piUxgvTSmgMRYegTS9sGPXCKTq92H8lJH4dKg4thIjECCvIUol0fGwQpnb
         Um2/r2aFMpQ+GIzRFkFvvLbGdqzBUJ26J5lR1sS9wPn54av6r6YR50/BAF/+cegXM6mq
         Yi8B7bSH6N5BtBhD+uu5ghvP9n9n2U25usTGJbzO3zb/nrUOA6so0Sg6aaHjlK8CM+1c
         XK6A==
X-Forwarded-Encrypted: i=1; AL+hErHNipVHZngjrMGS/cHrsFEwG7AIfwLNE3/A8rmO7wiTuq/2UK2p2eVz0zox/0NT90sX9wN80IWGSA==@kvack.org
X-Gm-Message-State: AB4q+uEWzqsK9Ol4C6+TvpSwazZFfYBrdF5m2VGFH5uHI9V9PBrJsd8H
	BoOJh6lw4NhFHrI5r0qAiBdR/c+d+kyLYl2EMuPuLiYZvXZCbFdd6S75
X-Gm-Gg: AZFdTZdg/84322Giveyp4YIf1ln2c4AT3iMIRPxzswjiztiVI8LZHYPlYwqTfxqHlu/
	oEKm4URqM1gy/i8xNGmKV/+oLo/S06+JHJ15CGUKAgHA+fk7y4Kpuds3bUPAfo1/FOYFqISQC0/
	ZnwxrUcXAXj/WPjPTRvDK+GVrnj2T5CpiCiWy5WpyetKj5XZSdU0NtjRHcn/dNTPNBXwzT3y4ba
	B57ZDTCwMG0k5sfP+WZBgVM6W7O12nBrkYcIRujgvtPJTWwwh4yL0jLJpCClzMvOtpTyaGXrGjK
	5avNnF+1gE7MpAk4gFz0hAAJYT95KxPsW74J/J6GZCLT2pljoIe5B44o2sEIIkKY4SNbKtd1pA1
	PY3R9KMOHXIk6ZIWSMxvV6DXch8UXegkmgu5DD2e8wxtZmFjY3MIwDocybFa/ml2EYvj5Zc6Et+
	FnQB3X5QYOXtMg8U+COG6o09JYb/0nozdeAhEssPUH/2nGE2kSFFo4s3J/mxe4HK838zHQVSUQa
	iIO+ezayHFhRLmo4vDl4WFW2RrZj2bHCUY4uhDUqdI7laqhzmHjnbp+g9i4t3HmVuXPj8Ed4vCe
	7M0F3SoqGbWwgu0TKgCIY2hREl/qYblqVxi9p3FF5hX3Y14RGgKKvktUfTA0qO+d1nCXYFX3uMT
	3mvM20CyGTb9rVPebD88t2/wzPX8=
X-Received: by 2002:a05:6214:e85:b0:923:c228:f9b5 with SMTP id 6a1803df08f44-9245335e902mr31112156d6.10.1797511410899;
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm43233406d6.26.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Date: Thu, 17 Dec 2026 04:43:29 -0800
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
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
Message-ID: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
X-Rspamd-Queue-Id: E4B2040015
X-Stat-Signature: 1jzhi818dkw8gtdim1bqxhwa94gzextw
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797511411-695295
X-HE-Meta: U2FsdGVkX19XJnIOs1AkOqY1wtjR59FTbl7iomMbwstdw3I474zvzr5eSfA/wRPzS2cavpyAlWDXRuWEariJL6nqLLrC0fQjnJ3OBDb1zjWlOfHluz8FDYXCI8gLRG3/Q5bVELL2Y9l+beTU/qvc4dHr/LTuQ49hxanr9A9s1VB0eb7Hc96y0L8p7d288vmZ/MPYJxkiX6zhRrEnxT94FzvROqJjnBHr4ztzn3Dgp35YqL+JKc8neDKjBA2H2n8bwrR3NrNwdtdGEWo5RGVsetUj/6MqPnkY2RJ85NqTYGg2cJ+9V/ZsNVOh27dQR6YN3P+ijNmSNwz6qBxa2hbYnaoJcxBmbUN59fcG+WxpfGFW5krObThjOGbIURajECaEqVV2+ZIufLleVCFZmBN9AVkVoLFBQOkWNchmtgWg5vWH4Y8v6OwHi8ePkjroOoN0njPoJPDc+aPvbc7FwH8He1BCv/nxBZwSswgZpOv2qeHg+NaooxqcJ5U5ohsiVzv7RHxFSa9TSOJxxZ4d+2jeLJe0QEO4R7JFjfNLJoAc4wFJDiCjSRr0OCzqJHq1piPHcN98d2HkZftcsOfEH6ndaTUbL5N4aSZrvLooPfrYE1SpiuzMz45p414FjuKnQ9a9r0cui4+hmlzprnTsWoH9XloPcSpSV/3KUm5kdg7RQI436U6pi0jgM8kRqZ4fmDZc0Ke6eAm6ysI6lxneY7nR69VAq/q3n/i7pmsFydAjFtPtiVwJvQ7zUKwy8vPSPTe+nLPqKIEX01+03xWPW7qgue/OlbnaPbgNheQUXV0tEdaMHjZxLpyCPOGT8dmDlCeTijqzDelf9v0de88hz8LyMMfOiuRe91kzMIsrTCR8a2f5IW6hD1G6k79BRDAMWQvLvpy5kq4LBcjYvAV64C7kR21boutvq9l32rK3AKywNm+L1lzSc9WB187LwkFBABcpsV8N8Ytyz8rVB8s38Kd
 xERT149D
 34XuIIauItuj+TxN/pmD5HT3TUid33SQYnlIG74u5lPtNhP4bsGPdGep8uMfSs2GwdwHYfLRAYjMZHAiMkFZVaR+7+59/Xh4yf24dQGUwuCtozYDUtsEMGCisJdJCtr6FxH7dcGZne2rAT07tkCDpF7XKA+LwJtZrmLEsSNHD4oPKrkM8GFK5NgutNFeScJeVkysKn2D/FYP9vKgy9qbXFpq1KYdUpfn0qURp65mEJHHrSlh68KMnYV6UC44E6vDaYC71tLX2RWpLqLUR5Px9O4N5F1Vm/PoatniymbcRMw0RWLeMd9wAca6z6aZQ8mMgg60yThEOP0dpPTaxPLqqrZWbNpRmya7F1KdRlWI251DUUREQcUegiTqSLvoOeJoEc8eZcQxulox7//vZqwiEkr1LkWN1ah7m5nXlbswp8Tg+PNR2twEi/egzoit8QrTdXctv2rNEJdryMQI352hN2MZzGK0J+82tpCG1moRSdhUgLGbXS42yFXT6n6d5TboHBy5lqjiJeRpakmlX9LjWYLg9Mb/VWkLeysKoTAX4LoXDqi5YIyX9VHvw4kjBxwxfYG4Svcf82pEPxYMkvNuaZX6B+2HKJSO230UAvcXR3jlRHBORnkNyN+w22AbYP9zU+IbF7wkoJYEEkRHNEyexrf9eh7Iz1v9o5jzVungxlPKiv1ywWPL5Wy4zehIt3o91Z4/DR5Frklfjf6FlPxT8f8pIqDj84Wp/urULWmRlRPvs9fwXsoaB0+U0G6jUmg3ZOvzLOAhsfjaM/K07eAyR76AVvUAKv6FSYUn2U6pg8bwfCZOKHdJINXENp8nvR+d8ys9sFOhRzMyf0yleC1SglNUDfr3YzK/+7LsUxu/hLXuYS0m7VCSTwdev+gM8a4keDUFy6n//OrPNICVBZOhtZbxSaQoJsrd+RnLY0L5y9zyDciZClWSSvkJzOqO9xkWeOCKW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> instead of the application's saved mask for MPOL_PREFERRED and
> MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> Rebinding overwrites the union containing that saved mask.

Wow, compared to the other fixes this ones seems to be pretty easy to
reproduce and also dangerous.

> Update the cpuset snapshot only for policies that store one, preserving
> the user mask and the existing preferred-placement hints.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
> Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

I reproduced this in a VM and verified that the fix works.
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 3e751ebe1337..a126c3292727 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
>  static void mpol_rebind_preferred(struct mempolicy *pol,
>  						const nodemask_t *nodes)
>  {
> -	pol->w.cpuset_mems_allowed = *nodes;
> +	if (!mpol_store_user_nodemask(pol))
> +		pol->w.cpuset_mems_allowed = *nodes;
>  }
>  
>  /*
> 
> -- 
> 2.56.1
> 

