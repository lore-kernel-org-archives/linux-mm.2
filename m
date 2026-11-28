Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39127606A326
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u9+dIkKL
Received: by kanga.kvack.org (Postfix)
	id 359F16B05B0; Sat, 28 Nov 2026 13:51:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30C196B05B1; Sat, 28 Nov 2026 13:51:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FA5C6B05B2; Sat, 28 Nov 2026 13:51:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB5226B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:51:42 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 48F981606F3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:51:42 +0000 (UTC)
X-FDA: 85485421644.27.CD4BF8D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 86A424000B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:51:40 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=u9+dIkKL;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795891900;
	b=cZccxXXOjx9wp8TrW8vS9EneK9Xo+2bRya8ASaQAuZdPik6sQ1yHzpdOiWgx7LPJPq6PvX
	5h2mlbI0b9A9w7nS5n88Nyr02loOth/H4u4uLUXj6CfdbAPmfPhE6R/0ghbI9y++0X8Ch8
	Jd/M8oMtW2Nfo0bu15zp2brRhjqY6hE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795891900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KwzcBGqFWH2/a4gFLMNLRtkYwV7+ussapyh0PyYiT1k=;
	b=UNIKfRhvS5PCEylYaGy1qWaCVFYSztNqvV3WI1vMNYEuT2OyfObYU9Z0vrolP3Mto8ZHf7
	dsKg+PIDF258lyCdPOKtxA7K1ABoORvxTswLtDQ23ZeLeF6xnE6RkY9qtM42Pu9JJhA4o+
	c9G26YWCKvd2yiU/o52c0KrlJvwH4sM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=u9+dIkKL;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE94760DF3;
	Sat, 28 Nov 2026 18:51:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7141C1F000C1;
	Sat, 28 Nov 2026 18:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795891899;
	bh=KwzcBGqFWH2/a4gFLMNLRtkYwV7+ussapyh0PyYiT1k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=u9+dIkKLDDkgMiwHFQBPEwr8Ya0UCsY8D4w5/MXELHGGa9q/Fc0T7TZHNWg/tJElc
	 Ba7NHs30Lkq6Y9jTOoZUQ2I4BSMTLrbVX2650y2WBANyEure6njiU5B9mxDXjo/WZv
	 JGhY0BmEtK0NqDXqIn60X8A9r79TFeQxDuDBMxDg=
Date: Sat, 28 Nov 2026 10:51:38 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: SJ Park <sj@kernel.org>
Cc: stable@vger.kernel.org, damon@lists.linux.dev, linux-mm@kvack.org, Lin
 Ruifeng <linruifeng4@huawei.com>
Subject: Re: [PATCH] mm/damon/core: let kdamond freezable
Message-Id: <20261128105138.568d35b02dbc712d486a6676@linux-foundation.org>
In-Reply-To: <20261128184311.161492-1-sj@kernel.org>
References: <20261128184311.161492-1-sj@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 86A424000B
X-Stat-Signature: 6thgfqi7e76hywgmdoniq5iba5q9quxw
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795891900-817684
X-HE-Meta: U2FsdGVkX1/+1A9rU2vyNHRhQN/x67EOkA7r9/IMyfXKeQMTQtzRsKbLmE0hc6wmMgY6THIulVEjxd070yYge+5BkiUzvDIYNDBiIeQAwYlZRRIvHeZMXaxxbsEViJBgkMRTpPne1zzmiNSTkBcxUAapqq7244qhMcDxfT/Fpe2tYsJRqxD4fQahXvzD1IxdB42GMbQJaAgJ0Am+8h+Wu9Fr7wF//twh8vMRJt7iJXylTW1C4UAUlyYyLaIC/95O/CPozMa+va0IXLC/hWXznm6ng9UO/M/wICK1un9Kzh3Ii0op2kZp5ROjkAHS9aVxcL3lcRn+PhlkDn9tHGyxBm7gKo4Kd7KRczKkMslZoGmdTLwiPi//dK6/fUNyfTg9+uG0nimCayufhk71eaSI2+sefOeESjpKndzENJtBanwQ2+tu8c2fSUP/ijlFWC8BEqv6ydjbRv6Bs/ABqg2JdLnz4By65kLdYY6Z/LCD6TJdQboICLpZvHbDzO+LaWSod5nHS6E+uvvO4++P16cfF99NfxaL6MwThiseCjUAwXtuEiaf8YcNf4+k6RRL4A8cOIkXjFjl18sY1MyyoWDoIJJ1gsL71fcfBh5RZGxHxBIxiZxsDW7c+9XwlwP1/ckIIQktR4VDLlUxLJ9ChPSZlfXRrSALMgtdoAY5afcEBoFXnfOseizNqcuJWXyfcuF/cPYuc4H+QtQKqfgslMp0Ij0vbnOFCEi82zvw3UoZwX2b18U7DmhUGiabxPIMK18Rqut8fg4LmVDToWvUMKEvV5JN08xTCtBL7G2S9uZzPUCcPy+jj3oiYYLbfPVqlIof9fZ6n28aGS737eANyx+KVUD/VvfiBfEvWtC1vtc+r4yyDXOcZNwMUiiKePxaBtgT+EjQV7ANhJFcGT/9SS8Bk0SbiqNfHao0hiMy0yJVev7F4IyciXoY6LOq85kaE6I5oQnq8LEe/i6OE15+6pX
 MMnrgBdr
 CWr/yvoWHdunuOPvMH7QlfP+5Jfhwd3AG/G4kw9VDkTTMNuu/dKXsuL753vEpi2PmEo9r5UYb95yXjH7uV4fvhNVHeNeszr78PVkLCBWjfITzr8s2hNf42jYI9zBYKgT+dbZJ9Izi5dfNI/tX8KBQc737zQZbxzC+lmXi7BaF8AeP7+9mIlXmaosBjMCA2oOs/5vah4+A1o59CFBFwTtzqF1dNWzKI1+5mHSOAOqBpbmH8CtvvGcADNARZwsHvpc36NEXtpKC2ytf1x77oFhoDkxo5yefLZhz92KN3HvMIKXIlZSk1aHGMGhCF9hAVDji156lSWiTGQYvhsKN/rQcC+89hQtUkeADqTgr6sl/8W0zjEbNGMgddtvNJ9w4DBfS7paYR2JtNWIMphLlikEWxzWNZ7FIce1O0CRMFo5etQk0l/X+8iQj8w1J5UeuktijP+ZtGp7UDwd5VJjipNfDPR/heYuYvVA7a4Wqp0WrvmgsJDw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 10:43:10 -0800 SJ Park <sj@kernel.org> wrote:

> Subject: [PATCH] mm/damon/core: let kdamond freezable

Let's use "make kdamond freezable".

> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -7,6 +7,7 @@
>  
>  #include <linux/damon.h>
>  #include <linux/delay.h>
> +#include <linux/freezer.h>
>  #include <linux/kthread.h>
>  #include <linux/memcontrol.h>
>  #include <linux/mm.h>
> @@ -3845,7 +3846,7 @@ static bool kdamond_need_stop(struct damon_ctx *ctx)
>  {
>  	struct damon_target *t;
>  
> -	if (kthread_should_stop())
> +	if (kthread_freezable_should_stop(NULL))
>  		return true;
>  
>  	if (!ctx->ops.target_valid)
> @@ -4056,6 +4057,7 @@ static int kdamond_fn(void *data)
>  
>  	sz_limit = damon_apply_min_nr_regions(ctx);
>  
> +	set_freezable();
>  	while (!kdamond_need_stop(ctx)) {
>  		/*
>  		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could

Nice.

