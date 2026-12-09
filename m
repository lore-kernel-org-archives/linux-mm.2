Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E799606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ekhRS+aA
Received: by kanga.kvack.org (Postfix)
	id B2FCF6B05B6; Wed,  9 Dec 2026 05:09:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE0136B05B7; Wed,  9 Dec 2026 05:09:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D4A36B05B8; Wed,  9 Dec 2026 05:09:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 32D4C6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:09:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BF7AF40361
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:09:28 +0000 (UTC)
X-FDA: 85524022416.03.AA51BE4
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf24.hostedemail.com (Postfix) with ESMTP id 955FF180012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:09:26 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ekhRS+aA;
	spf=pass (imf24.hostedemail.com: domain of pmladek@suse.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=pmladek@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796810967;
	b=cI/5nEAkidZtfZwFl9ba2QTUqY9c7KKWN87PYDwRQSS0u/Reey9osrufSQJZHGfbMaIyvW
	j6Xiq9XHxXjj0vvxgaNIP7DDomCbYAdrFGNi0TIFpRrvABuJx6SQgB78mNyofs0AtRoGwn
	bZ/AQzWe8KSm0OkT2ZWTHd4loso6fRk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796810967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
	b=uFfAMitnhW9m0RWJFFtn0sVoF0dUmHdqoguyucXDz09J0Fw9I6CJ2g+EWe++ygrWyJ4LBC
	CKPgQ8vlR1DYw2+V7d1zAu2v5tAHZvDdzzvv8ylQVHpIonzatYoHzrUeJQzw52p19kr58M
	gPkBGlFLTIHT7ikvFq+zZy2458HU3X4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ekhRS+aA;
	spf=pass (imf24.hostedemail.com: domain of pmladek@suse.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=pmladek@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4726405e9.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796810965; x=1797415765; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=ekhRS+aAgc3fFSAdaZ79zqTBZJ++4TciYV33TbBP1Dbilz52jf6yBs0KR1XuQ5zcjT
         dluiL029vXAjsd1vOPQDKeCVfuDxICkRRzG+jFqv7Ako4m15ruPHBW+LnK1XxX8nTCHv
         Fidwz1bjom4EGVeW7pMN90sPFG4Z/weeZzVtRcKeH/a1IdZkFJJmTwocnj/dw2tFHEEb
         Kpxsf/zzdrW8zLWxNXedkNQwBz3mDIwdSnj3jPZ1zunqzS8y5wmGNpFYWKd8kE5MGWp/
         aVEO3sGGWq4DaYbiforRSkqWzkN59A987DjRVwsFQTe3DdzwrkTEtwN6QiJPYCUCqIv3
         Vv/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810965; x=1797415765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=hmllVePxOe5GWtNDL1WLFwcQn1PT3X7d7IgsI/Cm1HWnBMf0mV9+ObWjLEf+HKDOOh
         OFLk8lcwFMwxS1NMSv5rlz66yIhvZSGPUP13nUWfY6kGwdhsfUPpwDEJfwN00z7fooeT
         fyBFmhgjrl9Sb6rS5txnJTAlYqxh1uS+HkFe8G6hukEDsNicjAfZAVMzx+TZO8DYQGDU
         iYD4Cm1i0dEAIP3Jb5ZZbinQBEmuRp9aQwWiherp/Xfy7z09P/TIinXTo0Wzl9quY+tl
         hhh3RYDYV6WW/pttDUB98xEXBYlSJEtJzLcdyscri6UphDf0TJq1h120G7Sn1bZe8ukl
         vhsA==
X-Forwarded-Encrypted: i=1; AL+hErHpfXX2RvkpC+vTXiexG1HVekWgtZDpMtADCoBhknj7Ix0U1+fFqxYhKqRWpJwqJx/GXrKWxg30Tg==@kvack.org
X-Gm-Message-State: APuU4Z/yXz8JCdVX/oumEpRKSfxtwlOdOUR+0TjeYkrVaQ/nWCpmwFlu
	qIyOZ7LthFt4RfrimvaGNvD3W3vWcTuySEBW4yw4dX2iujacNx1OAm+I4zjEYGWisA4=
X-Gm-Gg: AZFdTZf6fJnrBBix4Gd1qB+45zKi8fEvkXRTichNBBgKXouP4DxsC4kxDCN2/bbMkXg
	bLkfsdy+Df/9BUmeccAo7k+Y5B5y3RH9rwBe7nEiw5Q0IbkQsPhPfqYUYrRBYpEa7nwFd304gvA
	+QfzLO5uXa3F1JIi9EP3eUvjGWI64gTVUvnYS2eC5j4GFojw3vl+CxXI9HcfIdjD8QOtEfesjsp
	4qCWxS92FSWSDHowHCxD4r0OE1fulr73WxrlaqcomGBBa5m0dfjBkN//UY3Nw8gs3vW0YEsBari
	8dBYIgwMdZazkcEhJz9nmv+5imB+ACJvohqCijGDd4U2LNSFAJSmg3cewgyBf8jf2HRFUQ7M7ja
	7eWg+zOe6AUMI66fsTSiHNSui066A7m3TduzKBTNKH0SAyOUggO7Gp2cQfJyQcXo3+PrZeFqT0q
	fgpKjYaF5xVoRKbLmwJbQJtorLNORjC4XUm359gHmRSmI720mJzLUm+6wFl5RbcopRsxmMkL/B0
	6oOdLK/Ner0ISUVEHT6IxIwQwtqWTskgBf7fEymn6uktLKoTsuSEDYbTwP6IlHOKc83VLCzNZNc
	XmuJYypfuQEO80aEut5L
X-Received: by 2002:a05:600c:3b04:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc0ed410f9mr42454135e9.15.1796810964906;
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm5684853f8f.1.2026.12.09.02.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:09:22 +0100
From: Petr Mladek <pmladek@suse.com>
To: Joel Granados <joel.granados@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Jianlin Shi <shijianlin11@foxmail.com>, akpm@linux-foundation.org,
	vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
	mhocko@suse.com, jackmanb@google.com, ziy@nvidia.com,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v2 3/4] sysctl: Disallow partial updates for erroneous
 sysctl vectors
Message-ID: <axko0hhhbIgjnLfa@pathway>
References: <20260814-lklm-partial_ctlvec-v2-0-9df50d26e477@kernel.org>
 <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>
X-Stat-Signature: si8u147hpa3k4ifauk5nfq1zai984w5n
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 955FF180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796810966-64507
X-HE-Meta: U2FsdGVkX1+XxtbNkvuE99vIN6P8y8Qvi9dtxiStx+XfTIzm1AFhDzuOOonkxxOp2gLbLvAvuS2A+ZP6j44YY3SAQkF0xVEatM10e2p2eONcsnDoFelY1de84Zv9W90vtpEVYAzYet08jstUdj8O/RooKv6QT2D/frlmN7ZXWjYNMS6SjmbtHbYoOkCQ5IpyKNrH0MPpq12nbvHSTIQE5PMG9qGBaCXHJllltJsoF9U8KRPQy5hKSrsahe2WpzVYKi5YZ1/B1JaLfYQ9MO5TFNBpndXm/OR31W4ELzOYCoQwqOdYgi158SycXN8l2+rNLjgJmbO4/5VXebrpR7l3js+xhVAmKH1aD2O2tIIbSs8BUaKt2BjIz29oCc6nN6CtxE/MKrgAICNd4FQvTajNzzi/JCXlL1sVLckpKYw1OZ6lWE5KUUbWDFgOJSPtxKWvZwTY6jT5iKTE3FyTCsrJrtNsun6iq3vpDE2jqzd5QM+/X+qQwkBJco6Ro7CX0Lb28GoP6Q58By38UwJRyNuiGgZlbkVYfJZSBY15mgQfbnMbQFm+WYIaGv/PJrfgNyy4EPIODbKu8qWbxaOrkU6FAjPjG+DOyHTcbRt4LOiyrp89BSiU1yMMeuMD8CDtGyqUpIGG4YMsr/SLO/MmDnmyZWudqBMBOxkjkIt1brb6IstWskPCDD1wqwreNnyVsJbsGhKhkd5aULzIJim0fl3qLsAMOrR2FDufKwI4gCAa1fptLq2fnhRuQrUyAuOCzlwUhsjU6Rxq/88xis3tDVxvs5PIsDL/At8HgmyWfwvvUjo9VNTuEtwhVDMOc5rEi36blQoRhhMwztLKAps4qJ4U9izpRYaSVXWXoxrn2OHXcUUxucF1d7uSoBOlj0Frw6YD+xCFeDZif7fkqnVybE2AXzYMJAYtaT+ZCUZfoIpKIgZ4f25nhmMac2kiz2uvgakfaLg7SLGS1DkI62ilvE2
 rNn3JCSj
 lEwfgtmFYbdyz8QKcYS+UsIbpeGPPNxfwGMBoc0HYNmB4f+eHMVLJPdEi5/YJ1MpEIc60gMgwelHdaRBu/qWdQ8SiB+xIUQ8P5ofip12J8yNxTH1Ap99Fu7NETVSOLQDLsPlQj7izXB8XEAgDSENjhsnBhWpZiqZkF+SfCdW7Vd65ssnq1/I1R/3gzEYNPBzmimN5Qu8E49XoiP4zzPkU9xrVDJUnABcQN/3DV0Isib87pzdvS+QidhpDzsJOnWSITsLXfAK70eW/kQExnWrZRxDWOt/PawiyYJDMtHCBBQsBPS/I5ZgXGCsF4hp7yVSwoqdYydQrS3I5ozHF/SRQCd8u9HfiAqjsVtrleh/aOFfXkCMFnRHm3LsNd/r0RM8pSnUtoHUYep7KbTVSv0242Mn68mAumc2qwQS576ZBU45aqzvts3T2l5XUPZ2uvnx3Lxg3Sfq1q3J5MG1FPLMcqSg/0P2iJTOWdahmYmpd8fmF581vW4KibF9SwImtLORTrEVFdxoMFu7BE9btRCNeYCRn8DrEW3p426YscwXg0vjpk/A20PG7zYe2yA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 2026-08-14 12:41:14, Joel Granados wrote:
> When updating the kernel sysctl vectors there is a chance that not all
> vector elements are updated due to erroneous input. Use a staging
> variable that holds a copy of the vector and commits to the actual
> table->data only when all input is successfully updated.
> 
> The staging is only for vectors; cases where table->data points to a
> variable should not be staged as they will not be updated on input
> error. PROC_VEC_UINT is not included because UINT arrays are not
> allowed.
> 
> Replace first with nr_conv, incremented where first was cleared. first
> is exactly nr_conv == 0, and the counter doubles as the number of
> elements to publish.
> 
> Example of behavior that is being prevented:
> 
>   # echo "4 4 1 7" > /proc/sys/kernel/printk
>   # echo "1 x" > /proc/sys/kernel/printk
>   -bash: echo: write error: Invalid argument
>   # cat /proc/sys/kernel/printk
>   1 4 1 7 <- incorrect
> 
> It should be unchanged ("4 4 1 7") on error.
> 
> --- a/kernel/sysctl.c
> +++ b/kernel/sysctl.c
> @@ -663,22 +683,31 @@ static int apply_conv_on_vec(const union proc_vec_conv conv,
>  			     const size_t buf_nbyte, void *buf,
>  			     size_t *buf_left_final)
>  {
> -	int vec_left, first = 1, err = 0;
> -	size_t buf_left;
> -	char *data, *p;
> +	int vec_left, err = 0;
> +	size_t buf_left, nr_conv = 0;
> +	char *data, *data_stage = NULL, *p;
>  	bool is_unsigned = data_type == PROC_VEC_UINT || data_type == PROC_VEC_ULONG;
>  
> -	data = table->data;
> -	vec_left = table->maxlen / data_size;
>  	buf_left = buf_nbyte;
>  
> +	data = table->data;
>  	if (SYSCTL_USER_TO_KERN(conv_dir)) {
>  		if (buf_left > PAGE_SIZE - 1)
>  			buf_left = PAGE_SIZE - 1;
>  		p = buf;
> +
> +		if (table->maxlen > data_size) {
> +			data_stage = kmemdup(table->data, table->maxlen, GFP_KERNEL);

This prevents serializing the update by a spin_lock.
Have you checked all callers, please?

Honestly, I think that it is a ticking bomb even when all current
callers are safe.


Background:

I am reviewing a patch which wanted to call this code under a mutex,
see https://lore.kernel.org/r/20261127071548.333115-1-xuanqiang.luo@linux.dev

I was curious why a sleeping lock (mutex) was used to serialize update
of two integers, e.g.

		mutex_lock(&console_loglevel_lock);
		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
			saved_console_loglevel = console_loglevel;
		console_loglevel = minimum_console_loglevel;
		mutex_unlock(&console_loglevel_lock);

Xuanqiang Luo explained that it used the lock also when updating
console_loglevel via sysctl and that it might use "kmemdup()".

It suprised me because I was not aware of allocations in the sysctl
interface. IMHO, they are not a good idea.

The sysctl interface is asynchronous by default. I believe that it
creates several problems here and there. And adding a synchronization
is an obvious solution. And limiting the synchronization to a sleeping
lock does not look like a good idea.

Alternative:

An alternative solution might be to process the input in two stages.
1st just try to process the input without updating the give buffer.
2nd process the input once again and update the kernel buffer.


That said:

1. /proc/sys/kernel/printk is used as a motivation for this patch.
   It is a horrible interface. We are going to get rid of it, see
   https://lore.kernel.org/r/7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name

2. We will likely remove "saved_console_loglevel" and won't need
   a synchronization for the /proc/sys/kernel/printk interface
   in the end, see
   https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz

Best Regards,
Petr

