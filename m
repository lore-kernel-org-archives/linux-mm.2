Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 168B0606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=UEpnMXG2
Received: by kanga.kvack.org (Postfix)
	id CA8C46B0600; Fri, 18 Dec 2026 13:16:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C80656B0602; Fri, 18 Dec 2026 13:16:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6FA66B0619; Fri, 18 Dec 2026 13:16:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8EC5F6B0600
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:16:29 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 91A3014093B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:16:27 +0000 (UTC)
X-FDA: 85557908814.28.1270767
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id A0C6340005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:16:25 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UEpnMXG2;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617785;
	b=KVO+VHa32vsPYMMECTohdoRrvyU71HC2j0lsv7J1faMT9uLwofSAkr6BFcpILjltoCRv77
	Wmsa1ffyQEb/FRCLp2qA6svnLEL6H1xtgQ1fLGmkJHjamZcw3HZivWzYo2gbSBI7h49Zij
	ehsnK4WyV+0YOeRpwUiFL1+Nfao/fWE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617785;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
	b=ILTPXFRjCGCog59Zb0ghJVIp/rYCB2jRjHWsMJfDN81/ZfDM/rNdd1m3Wv06qGhGmZrpN8
	iryAWOcp5pLlh3vYvsvSN5G2SPnzykr72xD0BzMJCxgaR3LCWZiwyD2hZgo/At6W+xKVB9
	NhM7/ajvupJ1bBBSeJsSu33SLt9tOEE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UEpnMXG2;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so19990286d6.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797617785; x=1798222585; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
        b=UEpnMXG2B8Kc8GY91y9+sS1u5JB0LYxn1DbvsBsB0XeXWwNBkE7Kr6KAjrXHg3xuvU
         m3ZXpMdNEgEifZRUtlc2uhjJM+cUpzM1naKgoZRotyF4+uQScIP2VB4ZYWq9VbDR0EO/
         ZpdvPgnsYRj1VNBopUkE0XndzNeKC9smOtPTxj6LPN2VafvQ16axEKo8AF6jMCmxdHHw
         VJX1/25mdJVp5cu/HQoCXkzCy1E5sJZzxFSvjGzuhKbB9FWqpbAoPK2ofzWBA6OQPcss
         TOEIr7La+YMCqPjY0T5dzNqDhyE/Y6z4lvpyl5Vf8j6hTlV/aGGOGQ1nVS1leNTjrr2M
         +S1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617785; x=1798222585;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
        b=CdW8581zx+QyoSVWc8bWRQWiUFVKWGCi+lHUEFT19iUZyYAq2flfxA5NS17qmuRHT8
         MQXC2n2ikQTkFkN1GUWyJ6DEvkVteTmxKvUl+9BjWMREOpu0y0AgGjnTQ1PXDNYkARge
         pULQv4k8gQDZRspUUy9afEM5LMFcCoNDkq7hST1tmLiNuXhrxHU3LTAmLaTP3hK6j9rU
         FimJP6Tsyh2kaCuGlZ3gtGTQ2gEUCFVV5k8Lhv1LrV8QeqxeXXOIhwiraF8zlX433PaJ
         BBpKp+BXF0PLguypai9ZYR1kGeAN9KM0DKkThQlDA6kpvnlVMQMaM/mKlgdEZPYAVQdN
         mC1A==
X-Forwarded-Encrypted: i=1; AL+hErGkvsD6WVEVI/HjasmCawhDtjBEqtcdQLJssSG2BfFVwrNwA2vwIskoEwkd332FS5YbG7yBDmZDNw==@kvack.org
X-Gm-Message-State: AB4q+uEH1j/DHt90MYvC3bzcZKnJkS8igNhFKaMR+Bo9Y0NVmPBq5Xxr
	v3bjPURqDcOkh233cgTsqz89BrdjCROe31GnUJ996AQOTG1vDVFTuoag1PRRmNyvUew=
X-Gm-Gg: AZFdTZdQTPhzrUzsf4RAehsfZASuISN1aKt1GOsDKQZwcPuoXiGDXvs2JGsIGYg/Yyc
	IT26F5jfAMdxuFleBbo6kSE1MJ71oRmKy0n/f/OJYGqJ32GAppz2Xpm0Je/PTY7k8MeFE6SnN21
	nez89JxwEqy3wzj10g1bdFgajJgIN8tYuD7/d1NHcRV9QRyATClxyWYiJyOoN9Tst2JZwK6J+ox
	glxRndtWuyG8vvDl5sliETxJOVDbX8Pof9A/naViGjgctPgwEoQKUfcrCkW2btXZBGAZVw43GcH
	qJuDvejCUkXhPOuupqjW93VrZHNKrvkFprqf0uGmF+A+aKfjCVyRMV85zZiGQur9dGIqaQoeivY
	qit+dG1JCp542ovqIqADVqPtXD/J0Bk44dnIjf2s4AjjoxTO7AjojLTi+H7IYV7vfDcnorQ31a3
	lQrKyV4nV17+3XDwQqN10IS0xB3eunLmg4jQj0nsbPNDYwq3UoYVufPkUuxEfbTMaK82FM+vuj3
	q4JwNm5dOrivKX3+ZFfEuYCaaxnS71qGbrGHw5WY1fyZ2zBK2P0qbDHz8A/CvvOiKcz6kYF9b4s
	S8c+5s6qh6CEnBvUVMTqgO1Hhf/2HJEvTYzDyanXAgB/zMZCqGuEsGWsHHIrX9t9phqstGxiYxm
	DO34+NOPRQ+1y42bNln303gAVEw4=
X-Received: by 2002:ad4:5d46:0:b0:91e:8160:55b3 with SMTP id 6a1803df08f44-924533a7687mr122732976d6.53.1797617784622;
        Fri, 18 Dec 2026 10:16:24 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm75950126d6.13.2026.12.18.10.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:16:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 04/14] cxl/cram: use credits for private-node
 demotion admission
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
 jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
 arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
 Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <20261217175353.3734845-5-arun.george@samsung.com>
References: <20261217175353.3734845-1-arun.george@samsung.com>
 <CGME20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595@epcas5p4.samsung.com>
 <20261217175353.3734845-5-arun.george@samsung.com>
Date: Fri, 18 Dec 2026 13:16:23 -0500
Message-Id: <179761778368.3888756.9272634709427174252.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ymxuapnsccnbb1g9atphc4zdx8cad3ur
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A0C6340005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797617785-291762
X-HE-Meta: U2FsdGVkX19Bou9SC59EWLXNl9GYoGEk8LuyLv9uzBjVv1fLWALQONu8Cxz9oyqppNZL3/7WmA0mN+76Q7gpVoSBPlKEzER1GkF+VQBajxfdRPCZjfO2Gl+nDcoVyNuyeW71KRlt91Idx7+itPc/FRpYfMNaQvX48XYZzM2i6ahu0u8fJlppK/rSRYWVeFYxss+ijA34B0JvrsNmwc4/TSvhWtwoHebE4iRiBp9DCKJ/GGIBjpp+YiVFPnD/cByFYXk9X5PFH6lGU+3JE6KGg0xpEo90NNLzjIw+y8+68fIUSUfSB8wrZDlPqbjOzZCQb8YGmayjFD28MKr4dlo5HN3p6rwuNoqDWtVioFMjaf89bYTHTzg8WeI8ceFH+GB21X9HUHoDXqoS144AHbTK3sMkBF325w6beHO36lHkpD/nOU3Zx3+D2vTIK7FVDiWu2b/Vgm6zHRbS5wAJGEruOIcd0wBs+MGMfq85tWptGavRUcSBOwUOvAqRJXsOyDSCTXR8WRWIY5oUp18974KgzUkWlmO7jm4WFXgiDa3wYqBScBTlVnRz0jvj8Bf2qAX+F1FIBCmtf7i8stsgv13Jrp/LsEB+lYr65uq6X/7GXrkkYp2ZXfqOXjEsSzN2c2RaUvRAqiqct9gohmQFB3NeVZ3jEdx5ZwyJoK/DwEsCe1hzg51phL2VZuQ4bQh4x3j3OTNGaKVl9FikJ0FPcx+jbrXqhqDfWfLtR521P80DKbbCq75DRzsTVetsRKEDhkEFybpLX44zDK3QO3sED8LO/kP240S+Gq9YTqvFJHWb1k6ysM3Bg428PMUrVXNZMmUpRMBjJcgLpUFJSAGMnkbt1yFi7+ldthvs7u+L4H6uJN3Hv/qRm4zOway9SRNJh/THxgYEAkVT0fGi+ZjZNLv7Lhp2bH/tuGWtPBgWL5G5qvOl2oheedmGpBW8RtNqXOLjqFV5RzM9cEWyhkJWifl
 in2petMS
 cUwUw2Rb0TiGIUTYm3IlaIXKG5sV+9B0t3igpGq9p/lo7nTPEFhhUIQzoSjwjXijnEW3167Uw/bJDdeHP9OkUcdE5oQzto6Ypia59gNgez/IZZ+t/+NUScI92VLGrmzraCRnSTWT5pnPuwgxqfnxYAQ91Mps70lgBmRxqAEm7gpUNGRTBdS2yexuVI5rUBnGjTr21CNi+fCOPjVKJDBroPlOGVaEO2IQxC7b8raasmrka4evkJ/i5845Tcc0IzoUUmzd/EBHVfy2UMICE330Qxq4yzJ3HlLwsZKr/oxlmCHwj5vKRKzrL1eqVFcfuBa8SWO1dDiQKuiz24NlnAGOAW1A/44vqZXhCLCcdx7GPnzjr8R6xCGDG2/QMocC8/mOgj9v3GCXE7Qewh2+robTlcfV94gKh88D4Ygd5ykiPEeI0drvRMvHaNYPG/lvd2xh3uq/Rzbo0d3fez/8Sc1EoHGwpOIS5nbIQrCkuBSklKy9bx9Wke73Pue5r6ynTtiy+WPjnNmCqeHZPeq106iFA7ZZNJOnrqufxTrmGPcp0+Ny4CbdUOn7zWsqiAysdrhnlvXFMAfoobrmQLWERSlnzOwFcDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/include/linux/node_private.h b/include/linux/node_private.h
> index 6f568bc0d46c..3b7b127fb27f 100644
> --- a/include/linux/node_private.h
> +++ b/include/linux/node_private.h
> @@ -6,6 +6,8 @@
>  #include <linux/nodemask.h>
>  
>  struct page;
> +struct list_head;
> +struct pglist_data;
>  
>  /*
>   * Per-node service opt-ins (node_private.caps).  A private node is isolated
> @@ -29,10 +31,17 @@ struct page;
>   * @owner: Opaque driver identifier
>   * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
>   *	  individual capabilities are defined and consumed by later changes)
> + * @allow_placement: optional batch admission for demotion
> + * @placement_done: optional completion hook for @allow_placement
>   */
>  struct node_private {
>  	void *owner;
>  	unsigned long caps;
> +	unsigned long (*allow_placement)(struct node_private *np,
> +					 unsigned long nr_pages);
> +	void (*placement_done)(struct node_private *np,
> +			       unsigned long nr_granted,
> +			       unsigned long nr_succeeded);
>  };

This hasn't been talked about more openly because feedback on the main
private nodes series has been limited to conceptual feedback rather
than specific feedback - callbacks on the pgdat / node_private struct
are not viable.

They create a massive driver lifetime issue for the entire system since
anything can touch pgdat.  They are potentially viable inside mm/cram.c
node-local context because it keeps what can access the callbacks
hyper-localized to just the compressed ram service.

One of the goals with the private node series in general has been to
aggressively limit the sprawl of warts like we've seen with ZONE_DEVICE
and these kinds of callbacks do not help.

Again something more to discuss in the new year.

If you want a more explicit example - see `struct cram_ops` in 
include/linux/cram.h here:

https://github.com/gourryinverse/linux/commit/caa42061601a1b867acfeb2aaa83f5f33bf90810#diff-972903af917c3adf2994ebe1f661504de6c8be852bccc2d1f4d98cb2b7962614R22

-- 
Gregory Price (Meta) <gourry@gourry.net>

