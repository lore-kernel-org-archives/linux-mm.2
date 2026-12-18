Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4CBF606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vk4dP+p5
Received: by kanga.kvack.org (Postfix)
	id C2FF26B05CA; Fri, 18 Dec 2026 05:22:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE0596B05CD; Fri, 18 Dec 2026 05:22:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF6F26B05CF; Fri, 18 Dec 2026 05:22:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 82DF66B05CA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:22:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B9B7312068C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:22:28 +0000 (UTC)
X-FDA: 85556714376.19.714C73A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id D5EB7180008
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:22:26 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vk4dP+p5;
	spf=pass (imf16.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797589347;
	b=PJ5/rPVCRMI+ls3vIQh/1Bgy9TvBWHq9Sxlwh+9IrnY7dQ+SDgxNyuv//bJ+4MzTNASQQ/
	XRS6o+OwQQWdaxTIiiGP5reUKE0vCJIgI93abMglwcjlBFLQ0yAphiWE/P2RVAmPfUvDvD
	YbWZFyD2Q23EHon8gGLzshh5gNXs7HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797589347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+wBNe37XrsUkgQk+1yqXOnsE82wSXsSroL/qTGXPy6I=;
	b=VV2LEr3Lcu9miBGPEiZzdtmK+UvvL0q2KC1a2l7kPK9afh8XWp1hMwlPSktPNjvpxlkZn+
	J8EI34aQSvLq0AUhrfTZFZIddsiYjVjJMC2JB1GuoWFB8hkbAfvfwxbcGXm0NVOrsEPhY5
	y7GvXVwvyOdBrNMZLVWj3eJW/WEDexo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vk4dP+p5;
	spf=pass (imf16.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E821F1476;
	Fri, 18 Dec 2026 02:22:22 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFA403F86F;
	Fri, 18 Dec 2026 02:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797589345; bh=X0MuSs6nymVK14KxxGVi/qQQAJMAGFxhoPaJ2r5/TCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vk4dP+p53paBcnJBbJZ0rUPdbzUXrUJG1uwPuEJjo+NmqhXdvrQMdeKtEqLRV9Lsf
	 2NJjJatZtvC/p7nzjaoruPd29IjW/MYWlHnYW+yZSNKB1nEYa+noBgrT0ES9K7wBBr
	 2KgkmtO3gUpYnAUs/ohllrGhEsXT5+tg4My2tvi8=
Date: Fri, 18 Dec 2026 10:22:21 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH v3] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
Message-ID: <ayUJXbIo9K1NdKKM@arm.com>
References: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
 <ayF3HfucgDDSo5sX@arm.com>
 <61feebe7-6442-4b19-b291-94cd43e1d899@nokia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <61feebe7-6442-4b19-b291-94cd43e1d899@nokia.com>
X-Stat-Signature: gj8pqzomuume8xf8htnjwu6ntzxpm9fk
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D5EB7180008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797589346-979341
X-HE-Meta: U2FsdGVkX1/Kw0deER0Obq++mpbOYrTWkRzw9i8PXQj3R/I8v2Nmj2KY0v4IMfwlOhzWF3FdqsOTwWq23B5h0+U49Ua7HDaDcZ6Oi6q3X3+Qv5WdzScEdGISlfESwN4jd5fKoch8UESDis3n5ZitLBHDo3wUuKS6aO2LMkoxC4jAiUjk4d+gPz+2LsEUcsiOXnbofJnrfYmTk7cgleRqp5nOVv29TQ/WNpeD+cFnkt7HfED3bwzn+RUcCnDg+J7fesu9/1aVVt7u131uZnBS81nTWImgs7Fb9xmfK3dUPAP/TByeg7EqjFYKxsVrqqBTX3QVzyEURdniz1qbocykFY3ugCF5p6o/V6Y7cxb/38EbmhFxNJiQGpipGmnAebV3ZbO+MZeunsR8zQlmHBc3xJcXk6q40LSCWzsM46oieDiRFTRizBSfjRqW+fYrCz4WcMVu9qUScseedMCd94sPjeTO95wlXlYTsk0kekfOZduPdWVcciuMuaWmakuDpXzsgAxpWiXJcvfCeTGKXVt8dMOgrFplnn3Nq/lXLlrRIaB2IhCjfwaQJ0F6vbCvceUnqIZ6w29UNYdyfEM7ITYbh3o5+fxx+doHJ8JBoQ4i+akW/KaNV6Ltrzc5zZu2cEgs7mGFb8/MJBkVdQW4ce2EiLwaGyqo1VG0Y2NxzF+BQ8HntWa3jpK5W/l2REHWP9opyUoTYQcITl1IOi6LGR8SwHNgEmA1IUeDgAd6CKNBHg0xynHQS08hTd+m6SpZCQbhVKJdfZ5YmE5AIHzXXZ+/Lq6EDXdaATG7DuiVpcB4S+u4dTt9s/Pu3DA8d41+6zJvQylJyNAwUsCwdtMpQtSP65UBW2Tia5TSF7R5UYPfjSj/P8QMp1IUf6TYv1UR784hbsNPChGs4nnyOf4k7UTwXCg+BOo3cV8r5FsXfyT+dpTHeebzs4zGHFyQXUfA2NWNb2HOzdcLuF5NlWVvMCQ
 lAHGreTF
 HijDayiaLhp7e9aM9WS2oiyjDI79HSsHhxOV5pKSvsGTRxTUdSrgFhQ6gPwNCNA8MLXyL/DceDGuhgVcJHj1ugCtEn6Hltpht6EgFYbkDE4iUUd8p+VuuDlzqyGNnBnC8RZfgCWuUUcLwJTAK8pSep9nbrJHB23obEMAETdkCCxr6keymjk3NBfTIH9oEP1RFYj7RQYwmEepsbpqKYIE9sb0XevbWfiqt8CYq3qg+F4T2ZISPrfzMkS5PSd6IbHxLq8i2hGmuu8YJXuGC7asIySFXe5cKnoap9YNJxcj+Q+vvzXIsppN1uYx0Hdpb1udcXHe6izqvCl0ul1w02TmO2RsdWZYkYf2rUtA3+hiM1lP4wqKujk6pJupcTlb+ybUiXA3Q4mkfFzTA3nNPyuVkrpbkF9iykyZpB4uiT7aHSRy5PMw7XIybtEC63PhS3qThgcGnrf2bro0d5zV+kWOcQKu/8qsZg1QYTii+jjgw+2V/qI7Wk99ICi2HmH9YLqF8EfynsVRQpK3vTqhRRju0dVHI5G6YwqDrCJnIAfcbg+mloeAgzlKc4YqPri3JtBPv+ckG/F4xf0cPoqMjU5ahy5WiGYQFkurDurpz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:23:11PM +0100, Stefan Wiehler wrote:
> > commit 254b87418dad64d0160963e76071c8676c00de00
> > Author: Stefan Wiehler <stefan.wiehler@nokia.com>
> > 
> > mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
> > 
> > This commit stores kmemleak object addresses in a phys_addr_t-backed
> > kmemleak_addr_t so physical addresses above 4GB are not truncated on
> > 32-bit kernels with 64-bit phys_addr_t.
> > 
> > > Virtual addresses are still untagged and cast to
> > > unsigned long where they are dereferenced or printed.
> > 
> > [Severity: Low]
> > Is the "or printed" part accurate?  In __print_unreferenced(),
> > dump_object_info(), and the other updated print sites, addresses are cast
> > to unsigned long long and formatted with %llx without untagging or
> > casting to unsigned long.
> 
> Sashiko is right, that is a residual, it should say: Virtual addresses
> are still untagged for tree lookups and cast to unsigned long where they
> are dereferenced.

I don't think it's worth respinning for the commit message. At least we
have the record on the list.

> > smatch warnings:
> > mm/kmemleak.c:2430 dump_str_object_info() warn: always true condition '(addr <= (~0)) => (0-u64max <= u64max)'
> > 
> > vim +2430 mm/kmemleak.c
> > 
> >   2421
> >   2422  static int dump_str_object_info(const char *str)
> >   2423  {
> >   2424          bool found = false;
> >   2425          u64 addr;
> >   2426
> >   2427          if (kstrtou64(str, 0, &addr))
> >   2428                  return -EINVAL;
> >   2429
> > > 2430          if (addr <= ULONG_MAX) {
> >   2431                  found |= __dump_str_object_info(addr, 0);
> >   2432                  found |= __dump_str_object_info(addr, OBJECT_PERCPU);
> >   2433          }
> >   2434          if (addr <= PHYS_ADDR_MAX)
> >   2435                  found |= __dump_str_object_info(addr, OBJECT_PHYS);
> >   2436
> >   2437          if (!found) {
> >   2438                  pr_info("Unknown object at 0x%08llx\n",
> >   2439                          (unsigned long long)addr);
> >   2440                  return -EINVAL;
> >   2441          }
> >   2442
> >   2443          return 0;
> >   2444  }
> >   2445
> 
> We could avoid this warning with the following idiom:
> 
> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 589b18656f2f..b80867f53f43 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c
> @@ -468,7 +468,7 @@ static struct kmemleak_object *__lookup_object(kmemleak_addr_t ptr, int alias,
>         struct rb_node *rb = object_tree(objflags)->rb_node;
>         kmemleak_addr_t untagged_ptr;
> 
> -       if (!(objflags & OBJECT_PHYS) && ptr > ULONG_MAX)
> +       if (!(objflags & OBJECT_PHYS) && (unsigned long)ptr != ptr)
>                 return NULL;

That's another always-false (or always-true for the other ones)
condition that a future smatch may complain about. The check is valid on
32-bit architectures, so I'd rather leave it as is and ignore smatch.

Thanks.

-- 
Catalin

