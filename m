Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C842606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 12:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXgj472J
Received: by kanga.kvack.org (Postfix)
	id 5E53C6B05B0; Fri,  1 Jan 2027 07:37:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 595956B05B1; Fri,  1 Jan 2027 07:37:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 483F56B05B2; Fri,  1 Jan 2027 07:37:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1A00C6B05B0
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 07:37:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8D313160458
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 12:37:10 +0000 (UTC)
X-FDA: 85607857020.10.3F6B52A
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf16.hostedemail.com (Postfix) with ESMTP id B7FF518000A
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 12:37:08 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yXgj472J;
	spf=pass (imf16.hostedemail.com: domain of aethernet65535@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=aethernet65535@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798807028;
	b=divpvwBbZyPsriKadsZUI6PloCCuNn6Yws2Ss/vJePkxZ8h2477apHktuowenrGBH4VvR4
	yt0WoDhJPvF17alB8yhTGae4K4CyiwIAU4ghsddhM+vndmrFvrmg0hctXisfOw6ZIDfHoE
	BN9o67ttOIhnidf+GMFRWHrxHAn48II=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798807028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
	b=ZD3QH3rpwjL5EEVOfH9y0dU8WHCMXHpxp13QZQ4hnagX7WndE5LiKJHREoYR+4kg/JfMwT
	ILN+8GXKpTxuRyiuMi+vhPlKLiw8HOclekPeJcf4T1Y3ny1IgLWQaasUZw0cLzcksVE3/q
	gtxMlj1qNlc+1MLxisrcs4pIIw/lX88=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yXgj472J;
	spf=pass (imf16.hostedemail.com: domain of aethernet65535@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=aethernet65535@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3692103a91.3
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 04:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807027; x=1799411827; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
        b=yXgj472J2Dbxvv2TaTlDS8lsGKm81MX6fm5RBCU0qHxZrpK174/3Jpx7Bu/cPjNXgZ
         6jEssrjQob9vUrz/78zVez9C2E+3DIKaDl/ScfwUXa/iNWh/WhTem2+Lf3eW0MOQtLZd
         AqvkkegHpSm22BxfIBrE6IGMDAs/9fuVZCSgMZQyt6mdjKMvzgtt7jVLcCAYq/TSeSVk
         0x1P74/mDTQ8qS1qcNeXXioFi12qsT0iahGlt1rax8YjEZvGh6cfZhp4e7HKYL96uSRu
         2Gc668yKtjguW208yDR1VD+HmPxNfr0q2yffaLECdXXoTKepl1fCZ9YQvck/IGvn1SNI
         DVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807027; x=1799411827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
        b=jdIyR+erj4XIASSP9CNG9hdV2y0p99RWwUTLvWOumlQwOa3tvepga+M0Of8H3KOTFm
         IyAJkdBN1p8PqSosVbIuSUawkpywTJp7AowIBLejFczSgIaK8+b5O1oyDZK2HX7O308/
         9sEtzls76O1zvUEo8WtgMDcu1OOfo/d/S1zJG++dF8hrq5QRo9vTNjtL3MFzisIcx/n1
         lxbmjklc0uR5XSuuq8E7lWKt6STx4T2wLB9njT+4p9VoSJGBjtXk5HqEkQe/qlTTfhI9
         CZYHrt1rTNxyXfLmAZgf8cnSezPqjMmcGhMKFHpTFwuqyfvumZeG7mG7VCXNFcFbOq1T
         O+RQ==
X-Forwarded-Encrypted: i=1; AL+hErHLgRxZOCVT/wDGB7U0s/6jhnQebimP1lw7MwoY9N6rnMkU1hPqgyc5GbOh9Aqn8OZETHTwJyoViA==@kvack.org
X-Gm-Message-State: AB4q+uEwTEVDmtChfNpGhZUyIUirS4S0hxFQxhXmj8a+N4TLrvUrp/g3
	bBzYRGqsuMXM3CUU8IKMmG6KkF16/wAS3GxNOy/Xpa+VmyIX4SgahMXi
X-Gm-Gg: AZFdTZfnFgfGYmTsIfNKNfWUgNdpb9kOiJ/me4+cbpWnn0E6LGqdA8dLWS/7rHZVTC8
	8jZj/XXQhDeE0jU+5h8PoVXhqLbsaWvfdmvifqKd/oTr9Q18omtRviT7u6yx1JVC1r/tjFdBNgB
	7j9pPbJ8OhzHp7aUiVt6cP/bG0RT5qqUBN+eeQxd53TKrZlf/vM7UfTJxJDgWolvoc1FuMr1BOo
	pUAulB4q1fUHverT0+xcjJKsxptroVv8ZXrqT0OsyE+VmMn6Qu7xkTsnVkq1fNujxic9anM93Z3
	ZvVRPxaUIXx4GiIgyJDtOPqvrXTDQkpxClUxYh4wZbkiB09QOMf8U+jMJZ4HvPZXl5JF8fpEzDG
	xpv5sMeTGoOqztwz/qNcK/PPMYMrh6oX2zTJUQDIOG20/ozh368yUTIb4di72PCFIHY9CHe+xLR
	7oNhM30hvSOzZujyFj9DHLFeO1HzRP4AIkWoo9qnd7XPvAdeYFKwxWTGnt2LHha0Eb8/8siXTrk
	FKsOOXZidlGwggSbiDtVRdGJdsKHlHukzEujnaFSqf47Q2LJSqe7sSIQt1UBkln0pFLnLb0u64u
	zCKQj+IZOdBsUeLEeFAEXT90zBBzzcUVQdTycfJTpF8UxJ3IDwW02Syh77zuVDE78GHgqRtvbP8
	BPyCBJUCwVaCjVdu+vZP35no=
X-Received: by 2002:a17:90b:4cc4:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3bbbbbc8b13mr24896350a91.60.1798807027359;
        Fri, 01 Jan 2027 04:37:07 -0800 (PST)
Received: from celestia.taila51cc2.ts.net ([2402:1980:846:e5c8:7b96:8583:f824:fb9e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm31949680a91.4.2027.01.01.04.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:37:06 -0800 (PST)
From: Liew Rui Yan <aethernet65535@gmail.com>
To: sashiko-bot@kernel.org
Cc: Liew Rui Yan <aethernet65535@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	david@kernel.org,
	liam@infradead.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	minchan@kernel.org,
	rdunlap@infradead.org,
	rppt@kernel.org,
	sashiko-reviews@lists.linux.dev,
	senozhatsky@chromium.org,
	skhan@linuxfoundation.org,
	vbabka@kernel.org
Subject: Re: [RFC PATCH] mm/zsmalloc: show objs_per_zspage in class stats
Date: Fri,  1 Jan 2027 20:36:58 +0800
Message-ID: <20270101123712.16274-1-aethernet65535@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-293513@kernel.org>
References: <sashiko-outbox-293513@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B7FF518000A
X-Rspam-User:
X-Stat-Signature: hxr6fq6m8b5xyeduspyqdpoyeahi1g7b
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798807028-28755
X-HE-Meta: U2FsdGVkX1+kTEgrJGjfWHWu5fboFFX8IqCKSudVsOoV31VW94gq6VMacDDETKUyLwTbQc02UT2BofUSObPGQUwhAD6d/0zs454GH5ifG4RTO9VrztM5Z2h/ZsoAOGE4awu9b3+v67DH+QsWYkJXDDwWPc7y2bAvVFNAd4wFp156LtrgE30iuuC/EJlcUsxM6NuRp3bN1PfJHHQ4ZW8OCr8Z+4GsGZ3kwUPjWK8flGvAxFQOsgrWgbLBbCU7gmo/0/3Eley/HHHwWl3+JmVnxOQl4f5rGOVLJcrH4//t50m6QYCaeeU/Z4GMBoc3DHYPaK93B6CtKK91KawWjsLTRcjYICmWJjKj8FH0utg0mQ8LyIPxs2zYsTUz+lOPPwdvsNpqHoyL7GDPeKONl/E1x5NTv5kMByuskd3BaCXzJVMy+FOVZIbOsqAVXeSSGSCHTjieo/zjc9Uts8YNbE7nD29WIoPOJxdBixSkAdNdipToXeY36Eh5ZHbs7ewDMGXCHWCZVAG9T6+GhPTMJHaxHev7LHGa++7iYsJfX7t//3GLW8qcLmcCfj7m/nzZ0qRP35uh0WtRod/ozArY0vOXZvI4IaXMhZ2l0jbQa6YQ1KU5F12frMlrHLYr+mEqvqZPpHoiGT4Rb+bQHJho2TSMBAn8NP8uC6cTsyN3KcGTLiC8SdKPuE9t9iGgLl/uEW44OhvQZWXLW2jri8yEIGZ15Y1ldJ3kWKIRkiWMKuon9rh4FEowRTrnckK5YjU2aLQWLNT1GJ20h32rwD5YB47NNqxZDXWiQ8TBoEWfSWea5kuIyKXBG2zce+x+9uxt5URtdH+eyw8pq74tYRpZJyyIZGrnU1R6HSjCLkZ7dQTnML1YUcSQwbTAIoTLHyOmFEJ5AIboQh8sy6MjhGXS5nxUAAz2Lv32Gz7lHAsa6aK+69Q16FCimkBCETz56gHcRrdXHyMC9XwV+fItEkf4dU8
 73IT2+hg
 p4ZH5ReincdjOOwfcgRfFYtJQebEr39T1o4A1M0oggJhvfpa6tSzEH2ImzTzQUxp7BzmwM6relkRSfbnQ+y6TY88hOaIU8kJUin3kNtLNGVsa67JRHrnxy7zbY2l+ohM0XoUKGfGq10Am/+1azO4HUkfUfPdm/1NeFPKe/JnA2N5QwaYb2BNQbS81XyUx7UxTRchlRDNx8koR7j+xVDBdudTEvKkVchsVXsM/MYVjpKCdIVQoKlZJobY7Kd/+cSeTl7XPa5jZ0lK4YA4PR4CGECxKpoPRX5iB92SovQgYrSjYSzQ2XY7D3UDvTOjnCmWS/3o8Aj1ff64wo4QKa4UqpZFDHmanJIrbe+4XUqvXSLwd1gBl0+q2Pyz7FlNkkiecPFn1+1wZ7n8Z36ycrugt3NSW9QHM3dgG+aY99im1q++UI7NeUraPsz5aTVQOAlD2B8hkxpv87V6kg6mlrF2q6mjzq4/CCuJ/Us/bsDP6mmYkLn8kREYlZkOiM1jAh+AFHU1sJGQLEoixvFaSUaEE8/GSj0mQoFLoGdPiMMwl6d4XqEiANb/YAu6DUfVptpSWDMbGCB9hDZyCN+VxYP/oK59uoZYsSz//NGannk6iuvrGsgjY9nqhwXmq2snpFyEOqsNo4L5W5nIyN6RedGbfAFfcn/LNQTMzsMUQa74rRVOmzki84R1onP/8QXrjPFfEiZje07ODtYULSfy9gXrHrxt6FOAFbZe0BodDwRWeHddkM2/i/zbKTVYGY/EOQcjYLN7yB0tiSsVJPwZkL5h1WZgoIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko,

On Thu, 31 Dec 2026 03:03:32 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/zsmalloc: Total row in zs_stats_size_show() missing
>   objs_per_zspage column
> - [Low] Documentation/mm/zsmalloc.rst: remaining sample tables omit
>   objs_per_zspage
> --
> 
> commit f10de636917372c7a274c8246312727208bc0be3
> Author: Liew Rui Yan <aethernet65535@gmail.com>
> 
> mm/zsmalloc: show objs_per_zspage in class stats
> 
> This commit adds the objs_per_zspage column to the zsmalloc debugfs
> classes output and updates the sample output and field list in
> Documentation/mm/zsmalloc.rst.
> 
> > diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
> > index 8132cd70a61f2..178cd8b74c02f 100644
> > --- a/Documentation/mm/zsmalloc.rst
> > +++ b/Documentation/mm/zsmalloc.rst
> > @@ -42,12 +42,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
> >  
> >   # cat /sys/kernel/debug/zsmalloc/zram0/classes
> >  
> > - class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage freeable
> > + class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used  objs_per_zspage pages_used pages_per_zspage freeable
> >      ...
> >      ...
> > -    30   512         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1       14
> > -    31   528         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4       44
> > -    32   544         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2       26
> > +    30   512         0         0         0         0         0         0         0         0         0         0         0             0          0                8          0                1        0
> > +    31   528         0         0         0         0         0         0         0         0         0         0         0             0          0               31          0                4        0
> > +    32   544         0         0         0         0         0         0         0         0         0         0         0             0          0               15          0                2        0
> >      ...
> >      ...
> 
> [Severity: Low]
> Should the remaining six sample classes tables later in
> Documentation/mm/zsmalloc.rst also include the new objs_per_zspage
> column?  The Internals and A synthetic test sections still show the old
> column layout without it.

Yes, thank you for your reminder.

I will fix this in the next revision.

> 
> [ ... ]
> 
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index a1b6161fd2378..10da186cecc13 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> > @@ -581,11 +581,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
> >  	unsigned long total_freeable = 0;
> >  	unsigned long inuse_totals[NR_FULLNESS_GROUPS] = {0, };
> >  
> > -	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %8s\n",
> > +	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %16s %10s %16s %8s\n",
> >  			"class", "size", "10%", "20%", "30%", "40%",
> >  			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
> > -			"obj_allocated", "obj_used", "pages_used",
> > -			"pages_per_zspage", "freeable");
> > +			"obj_allocated", "obj_used", "objs_per_zspage",
> > +			"pages_used", "pages_per_zspage", "freeable");
> >  
> >  	for (i = 0; i < ZS_SIZE_CLASSES; i++) {
> >  
> > @@ -611,9 +611,9 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
> >  		pages_used = obj_allocated / objs_per_zspage *
> >  				class->pages_per_zspage;
> >  
> > -		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
> > -			   obj_allocated, obj_used, pages_used,
> > -			   class->pages_per_zspage, freeable);
> > +		seq_printf(s, "%13lu %10lu %16d %10lu %16d %8lu\n",
> > +			   obj_allocated, obj_used, class->objs_per_zspage,
> > +			   pages_used, class->pages_per_zspage, freeable);
> >  
> >  		total_objs += obj_allocated;
> >  		total_used_objs += obj_used;
> 
> [Severity: Medium]
> Does the Total summary row at the end of zs_stats_size_show() also need
> an empty %16s placeholder for the new objs_per_zspage column?
> 
> Right now it still prints only five trailing fields:
> 
> mm/zsmalloc.c:zs_stats_size_show() {
> 	...
> 	seq_printf(s, "%13lu %10lu %10lu %16s %8lu\n",
> 		   total_objs, total_used_objs, total_pages, "",
> 		   total_freeable);
> }
> 
> Without the extra %16s blank between total_used_objs and total_pages,
> total_pages lands under objs_per_zspage and total_freeable shifts left
> under pages_per_zspage.

Yes, thank you for your reminder.

I will fix this in the next revision.

Best regards,
Rui Yan

