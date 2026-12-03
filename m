Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF9DC606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DLwjzRlp
Received: by kanga.kvack.org (Postfix)
	id 820D76B05C1; Thu,  3 Dec 2026 05:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D1696B05C2; Thu,  3 Dec 2026 05:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C0C66B05C3; Thu,  3 Dec 2026 05:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 41A4A6B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:17:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 952521C3E42
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:33 +0000 (UTC)
X-FDA: 85502269986.03.0866B01
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf07.hostedemail.com (Postfix) with ESMTP id D4BBF40006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DLwjzRlp;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.173 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796293051;
	b=B/m0OBDaPiN6cn0kVAz/Nn6nHHq2mXKOAh+sfis7bmZWtjvyXf7CvwZmw5yb0HPeBsL9TF
	wDvCJ8YrR0eaZIFIGuoAiXe0zqessuhRINH4Le8jhgJvR8t3PBTjIr5Gio2/ouT4vdKP4c
	3OIeAsTs9iqqpdTk8ZT4wSn1Rjb5X+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796293051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
	b=FIQvXyycl/Zjq1ACOxCs4rhJ/MJ204T67CdSvW9JKbtILbAxgrqRi20agoE1KUICz/AApN
	yckVdWSTq+ctSNWIYoA5ylJr0tRvSe5A0IWkYvafB+HvL9kPhdVg41r3ZJj2+MxkBBYPb5
	Xxg4IMuHS9cvho2r7GoReAkhSqC29cc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DLwjzRlp;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.173 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so452243eec.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796293051; x=1796897851; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
        b=DLwjzRlpxDW25VjUG19Df5SyiLN2CYQYqmd1zcFLh5jSyW+/EEzRPDnVPAPyb4NNQ9
         4igYH3wgDwY6SEKVvavbUOIpq27K3ax1XFFg3b4QIqobEvT3cp/JTkqfg/8Wofc4c5SF
         T/ibYgEDB/oa+Iw7Jte0yOuqEyI2eo1eehY4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293051; x=1796897851;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
        b=R7VwdPGd0S6atqhVOFH8Ka5C3+TNxLvRO23eF2LTiKOG8hiK4YCiVd/YBxYZk4CR9x
         hKPyJAe9Y+vmkR55lKDY84sxtKaAqTXZVGk4V52m5zrVicdZO2h4hu61sEck587S/7Ue
         8PSU1/RfYSify/OvHh54p/N9YW8bxBhfdi48Oj3XgMWWAGclYrRxlG7DBM6c1zIgXQJc
         yrjZNFYE3IIl5KL4X3LaH0nGOstswVCD9rNfFkwF8POcZCBthu0wrLgZSRsIAousDMhb
         fMo4Y13iuQNP7PXxnDMOaRkWJtcxUjbTIUWFXneFXJoaU6qZDePCGljLsGeYRgMLczOg
         TvPw==
X-Forwarded-Encrypted: i=1; AL+hErEktONBiBu4RtWM7hVm9JCb1drtl2/OiojDHzEt63zVfk9Zs0X7tHF8xsrRvGOwr2+WZhC52YcZOQ==@kvack.org
X-Gm-Message-State: APuU4Z8WWSKR8ENOA+zSY2ZZf2Hsqsw6C6Vi25ZeJL/+LlO0sQCJ5OCJ
	le5DRu68GMQd1TcPA5/YVJAR1ul6hFJWwEbUsVAUqagduJljQFliaSuxzdMxEjvM/gaVS33oohX
	xsKA=
X-Gm-Gg: AZFdTZeLvAdIsaSH2yR6xjiyjGCa0TuEowmE/Rp/HVfeIXB7z6Y6lT1/lrUyg35eNxu
	hjYbE4EYArinY4H8utbBw43dJZXJLNsI9mxIZKWI6xRd8Mu4QWd1BIzdS8s2I4RfiWD7QHkfjId
	E1qyTtnXQ5UDEB1SmubSL7bnp6hfX/yJEdg1qnrD7r49x28+YZCDhJHbfHdRqnZqcwIExRbT/q3
	menTxnt/1GQKgI2E+gRQRnyF1TBcifFUYCAg7kPp8VjqHtoDnPsdwi8d6Y1TWkNxFP6F+3hp+vI
	wbr+bXObI1Y+yVYm+XdQs/rkcLX/m6DMn2bFVa63h/ekfhHK9/edEuYnf7M55iE+CmsoAavyQW2
	xFSsGg81btt6nJHz+RJN/Dv0Jhk9RZWskf+Ye0/FoafGUQ11P23KaL6l6nfNlcYwYXQU77Z+gUx
	+plxqaP84myZAtX5O7LUehs1tnKEAe6vmpNzuH61XewlVpGxYlNlljl+aDL0L76PTTUgBld85uJ
	E2mKR17RXRcZs+RHOTmBUW6U0m6byVwwvWutOJTJ7mqwwDDAkTl7mkK1dldVvLsB5fLNtV8MH2l
	0xEVi1A2UJ/RoqHYxxL15RqKeQ1NxVrPTwYw2lGu1hB0RNC/96uqWY65RY1cfITjXUlMQA==
X-Received: by 2002:a05:7300:3a94:b0:387:44af:35ba with SMTP id 5a478bee46e88-38744af3881mr1275566eec.42.1796293050573;
        Thu, 03 Dec 2026 02:17:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm94366079eec.9.2026.12.03.02.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:17:30 -0800 (PST)
Date: Thu, 3 Dec 2026 19:17:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>, 
	Barry Song <baohua@kernel.org>
Cc: Nanzhe Zhao <nzzhao@126.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axFBO2PYHbKo83Vq@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
 <axD1mD2liCtT5rfN@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axD1mD2liCtT5rfN@google.com>
X-Rspamd-Queue-Id: D4BBF40006
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: a8nde83qdgrpmhqfeerc64q47wrodhbd
X-HE-Tag: 1796293051-496543
X-HE-Meta: U2FsdGVkX18bJjPcVRJF4FPn3v46lOP8gqwsRK+D01/4Em8Y8F8JhIOrGHn7W4N8HQ+srAtGbh9iVJ1AyoV2o6yDQExfoUoHS8eTarL6o23bGmFgLIj1XMaAeRRImrwcYxQ2RLRQZm1GM4q0LhN/n/qDToIJMXGLIsfxdmCU3x0Pwn+BjOmlqV0PlzFZg3BHITaLRvzOlU7f0p8pA7KA13QMyDIfkJkpHD1ps0dp6lW3JUlDql/CQ9X5IcVovkpaQBldgPOCUmHzVOTSiYQDHHmRqV/nnn271AOOXb0Wfq7IfYCZWr2o8C72i+yVFy0MOXsNUG0/3bGKF7SjvAqjQJun78dqly+5IqCc0jlX90c9aoIQve2Asb9KVLsJRP3CXfvtM5h+43bzp+Jv5EKGt5mMvasGn8aOggZZ6cLCjoDbgwa+dVPHCO1ad+LGQ03EQk2gLUtHxpMJ4bl/n7wvGlPBhcm+iIpQiZ+hXGSwdOX38aNXHi/NldEDNxMBkNxkLKs0iouY55bBHX8YtecdbFrIuiln5WRHFfx4YBPlzJ42rSSsar+/WDXOktwcDi8eEmXX8QAJjCGBzycxfH3eYRc60hGRhvJoDxdf8jtRb2BW0sfE9ERxYIsS/GwN3V9f11wzQeFhpI6JXudjewYDrd7nHnQZCbjpiYslBNdlczwCwDS1noYZ5oHHGgRFgcatWjH2xSL+d6yRrQ4RZHtbrk97bSiBM3knxvQFQX4XltDFl11V1KO4Y4qS07A3mgSlpAFS2edXT77LwlB9zOFBpaJNt+Hqluo1quQ/d5qAGxhHVJS2q9eGSPJ4lK1eHR/+eNpEQxzAOMSeKQC6JveIIrxJz9ndack7TFq7wdlwR7cTRy5HAWwToc3pBoBFq3XM47nLshFC5zcedYpC3kT3UcYhoTXp8jvfDEkIupoWrf0ppuue1U1xqtcdndhShThxTgHwwqP3chW1oexQn4r
 XLgoRw5I
 628uKhnSI8WiamfHZMS78dWmGXDGuXhEV+l+CGpm1Xu/BFI7V1BMB5TMlny8/ev1H1MmxQ27mAjyTy/XKx9txl/EKWUowLUazrLUU4B/tKBVT230ZdAbMxfkcqWKb6Vc3Ds3D6cehkTyOmKM4pXbIAryNUujXAKIw7a140tqFyZBiS5al20wjCQ1VeOJVtrXSx/Fd3iLz4mC0CZRPOf2g80VJMsYbDeebWTRYoc0wb5V5T3LITCAFVcNSplimmowDSTi4IpuX1kqYf5Lg52tjMGNtcB5OaGPOOfc3ktp8ola+n4PcaLgyuo4Q830oyL8Z3hI/9drSjbUkqV0Ir703EKpyLRLULtqVtJEd7Yo9JxbiTk5wfpuAKOa/JKC1EnUv7wFqzHT3iqbqu4XS+lg2cvvtObceVwawbgO5hHyZ6aXb/E1kYO3JfrmneZeKb33oSqiQrT4wjk4rCiPzJb/y2j3P1dUG4SKROFpocBTkCHYF18rQB2ryzARGJt6x7E14zd7+n9a7OaRFfLzwnF0kgjuxTStpJXNqXQnis8GprVyNhWy3CtiNaaZRGPFdgKbNp/LhTn9ibpUXdkeWIEAqxJmEZgrWLvsjjQ79FTY174OSkHnshhEzUm7gxpaRmVKQpoQK3o8a+RgqY7kisNfLQTrSroAqm/Hgfxcxi8CkIvObn/HXCU5Qq/ewKZyP0reGVzPG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 13:58), Sergey Senozhatsky wrote:
[..]
> I think your patch will go in as is, no need to rebase, the remaining
> work will stack on top of it.  I guess we want shrinker replacement,
> just need to figure out what do we replace it with.

An updated RFC series is at https://lore.kernel.org/linux-kernel/20261203101411.3609533-1-senozhatsky@chromium.org

Not to fork a parallel discussion, just posted it early so that folks
can start testing it.

