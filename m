Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22788606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUwtIvYv
Received: by kanga.kvack.org (Postfix)
	id 364316B05B9; Mon, 30 Nov 2026 17:44:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ED8A6B05BA; Mon, 30 Nov 2026 17:44:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B63E6B05BB; Mon, 30 Nov 2026 17:44:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC6056B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:44:49 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6A4ED140C17
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:44:49 +0000 (UTC)
X-FDA: 85493266698.16.00A340E
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf24.hostedemail.com (Postfix) with ESMTP id 816FF180011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:44:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUwtIvYv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796078687;
	b=GiX6EhbYYA2LtT4NIwZ8N1t9bOawWANaZJVETSWffkcWbXKtnvzt4aKSMfUENwPvoBB3lz
	q/IPNqkaazR0dd2Ri7tFC4N0smp9NxIGvwHlX8Qn7SHaU3Hu89eYJmNXX+BUwKwPy65058
	DalcyyfJmujKmV66atjgsK+ixYoxpBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796078687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hBlKtXtVNioGQqia8/G6CfkjiZQnINkS1FwfgDdIJeM=;
	b=w/nk0OPaX+Y6v4wmCLHZymoqdpt9ax2vD3YX7P6bUQuWi+New+uDXWgP50KwHrZt4bfvSZ
	9IYhgwD0njermNC1/bL/FWeoP7lLBfucD131EbuQa3gjbwn/g7LeRtpt06DvB2Q5jD29ZI
	1jZ1I+UEy2REyY21Gq2ZOp7t3sCCfm0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUwtIvYv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso111144775e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078686; x=1796683486; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBlKtXtVNioGQqia8/G6CfkjiZQnINkS1FwfgDdIJeM=;
        b=lUwtIvYvjZYhFG9InJ/Sr0ji/3CHRa+qvhj8n5YeUuk0fFUYKjtlFh8ySxTiCqMPwR
         n216w9A+G/povAJ0fa2DkG9LSlRQwDwkAKleLxu+YXkYf3GlGtDjo9hvOdtnCcLoL+wo
         fYtULAeINjXxAs2QCwkqpukac++lTFDMjT2qjWLtUv7Gdtn+AUP8dTakNmgt75yXOXNO
         ZJwcMhn0/NTvzPHUOOPNLiHjSdsm+UfnsLaA5wDGl888R+Rd5xe7eRTr8ed/dOEBtSs7
         Vkq4ZvNWGgei0hbvrWm2C8ZWqrAOe6YNM7INSYczz55GrHesZD5phVI8gJ8NeV/qSDBq
         yIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078686; x=1796683486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBlKtXtVNioGQqia8/G6CfkjiZQnINkS1FwfgDdIJeM=;
        b=KM/XWUjRrnofaFVM+LJKGzgyxlsJoEnVDIlwIoOdxKoo4bMuxnWQYkvdj2bveHQiuN
         unT2TZgHKSEmpqCvS1Ec6U3dmbIjNi8cMm79Ogg5z0sFf9ehaUOwKfZFQDUUoDFpBe9r
         Ul9NLUr+OHPcI1iZ3gk3N8C36afvI03wvPFjVbT3h03H6ltyG3Fz02Q5ZuLmhv8AKQJD
         YbFoBodXbwmzZ0pBjP6KdA8qfoX4SnY3lnsUIoQYokKtNursxO5vXzd29DsKwKHrj8KF
         ulD/3Yf2TxTBQZO4+Ep9JjS0hKoPmOsJPO5a4qc04Q7J/otp2HvbaBqee2AgnaMyE8T0
         y4Qg==
X-Forwarded-Encrypted: i=1; AL+hErEl5AmBPayaWn6tWoKSiYtEvryHWK+JByJmBxoPIQKDZf7Kg7ue6kF1bOAojSTU+u7lrj5qECf+aQ==@kvack.org
X-Gm-Message-State: APuU4Z/qsyHSezansmUpB1V+nMas5it/1Srbou59u2ncUNK0ip4nj7rz
	Vwn4CKdeqS6P/0tc5YeCUn7fD/ZmZQSTO+Pngl0hvjdciSqzN194jyif
X-Gm-Gg: AZFdTZegHrVaApwnfyeOmHZe7aZdUFb+tcA6cqEx1AL5dhHqelorUIJOdUklfHyil06
	kpbHqXt2qPW9M7OPYu7VWJtHCJzDi/e1nRZgsNFXE2lsqJvvWOkZnw9tKdrU4B/hMNa4qYkIBNY
	ykxPx9/oasVfBed7wnxNZESUBH7nIsv/zxZogawePYkh561k4HcIF9y32TOVfNScujlkv4lufKN
	RsdiA2HN+TKlW+3e87o5mdO1Dp1mQwxkeHgNO1LX1yh86RAodETbMUMcHeGOjY5IERQ7yXgVU9b
	GgPaV7ed14n0bnhdY2z4hyDoqxn/pWL/dB/zPpHntiZDq8rASxeP0FIaXhcBgjqkX0kxlCSC6ui
	fpzfA4L5HmCqMkLBSYgUwujfP5vFRj5mpEqYVHaRUTlVNFbn13NdIfjJjftLy1pggaUnhJjqUea
	vGojhNAu0OBzgqCsDLG3h+JtntkNm0qrwUGjOISYhwDR9HDed/M9thf2Zzvjrrn0lM1WWNIA8RY
	cuWAskt+l2aB4S1cSGu16oNi6+fIy+33DJfsf3Az3HMg9XNRiUOOXfKrDmR66AtRUOosYy60CUK
	U24vSXY0vEystFd0zQ0AJTHt1MoOtGnFSQZ3MhVAUjTDtV+xf6rTH+yT
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr703040675e9.20.1796078686231;
        Mon, 30 Nov 2026 14:44:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1314065295e9.11.2026.11.30.14.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:44:44 -0800 (PST)
Message-ID: <72fd1e92-5380-46f2-b758-05c6ea57ce22@gmail.com>
Date: Mon, 30 Nov 2026 23:44:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: cap shared mmap reservation at i_size under
 F_SEAL_GROW
To: Dominik Maier <dmnk@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org,
 dmnk+artist@google.com
References: <20261130160417.2643255-1-dmnk@google.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261130160417.2643255-1-dmnk@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fgpoyj6jdk7a3dmxdpinrcpkd1tebo46
X-Rspamd-Queue-Id: 816FF180011
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796078687-292571
X-HE-Meta: U2FsdGVkX19BgXlFz8WsXKiTWEv/UjK/1Yqq2whDRjD53cUtKv4tlLE58euQWOoQQ83goAgKEuw/I8+nEyLGnvwQpm4P+1givbHXbHoZ1sRj+SX77U3PJyye1dDwQ10Fc3RtJQ3ptSwPAI//a6ohlyGOgqoip8IA6g6okaQ5PkWCclWiMjzutzXpFTtZdkB9Ff9E7dARAOhp2lp7xnrE5+sapm1ueQvXb+0Ds2uyUEACr6AwR2yEDVUze6SrmhkzdzRZScLfAbGkYAZTPn1L1n7uFdlWmmxEUp1yy6xqwT6JYTtn2xC4BK6uEMr4G9FM0+SK3MHbacX8cIV71sTZyrB1hv72l4hRfc8QMzjDeItl6A7LrCdyH6QrvHMyfTMHhuX8Chq6HXS7xx517k36yJHNUEHcbkSpfWmLZ4GnqAlvsA55Vv/t2jgIFKSqrGYaDWXWZnOCG5EuZcDjQF3/4wKzQkb3CRq7FuJg/dl0ggUK13iEZBEXyBUkCAVppj7YjaeIl3LibmYIraurQIy6c/ZW2c0J3aZzfru9PA6f3vrqFKiHKNZ37YD0frcxfyn5gWuFrrn5tSNe8PJNVJK6BYlB/tYZ2rRGDBj2TwZty9qNXIhF01iSyok0EV5fkdlQ59kFskjr6Dh3PU2aEcAouMBdpGX2hiYQCaLBvSQ0Y/MteKjOTN0kCo/UtOfJgDFJ0APCaO7eCpjoCY6Z8xriGwFXJ6FsoMl5lIK0gn6HxIsB7WjeKIUvQ3nFcU8HXOIaUzepQbEcGLv2DesLorQ6mAG8E+EUVx/9Toq7CT90qPqYCTgVbl9jRSwg83WhxfFl4iVn/K2Y4kPlsEOZ18jqxAzVwTeuLZWSLqFK5Z0bqmWopgVH/l2il3SLOXuzXx/r7amQLwlnKQJX4Rdz+mWNLpkwz9XN9zrAtyIq647mLWaQvd+iBL9Ymhkdxnl6NvDjwqcKJgASpI4lRFa/0a3
 ZrSGL8xS
 k5p6EKCj51MLd+Ypi/gKtk2qgj1UAn5r2M/58Akk3egbHvSTM/EIJas8qx70CKXCCDGS6IzN5vstkgNU9/L+XERvDKoV7VJlpxot9ydegltgs2jlIFX0hOkOVSFw/x1TZGAJEreDv87zS8EY6qUPfsncYHOH9CU5xY+Me7Q5Q36Fq+WfY6+8cX7hmjLlbNQAwGOnQdGBiKJ9S+bELnebiXl5mTva+5V4w2IYJ11KgLtWDBxZKaZMewnJUVKVG3Z05uke9xMcUBIN1liMWTFHxrlzq/fU+SVp/iYy0TmVgQoqB+WCjgiRbexj3aW5eMXwtmzRXYp5nKmJd9DhuThrUUSNenkOr7ozmdMzQ8J+FOATeLZEc5stXo14mHzXl7BoZRWUlRqpkAwb89bGib/dmIpLd71Iyr1wBERPDSHJR4TmDNVaCuB/YTVpzrQHryr+qUCCgISQvQpHCRKFrjKZV/82GbiHwbv4zqwf6llcwnp4E52aQtIg4j5DcosptTkQXE+NUfN8toJFd4QxpooxWjS7ne/pLRw9R2Ee+rEnvgSqE9FzVVJAaACpEZntQNkcidz9mTjvhPQy1rX5U+v/MuKFppO9HwVmnEGETkvpjtYCZenfqFA6N/4mnE64cDJBbnrQWh6VJsUNsS/hKmFw831fCbbYaqtggLXSFZVPdWXwth3thUnE7laaiAD5b/YlWnr+VRWv5uCcwZdj+bGqYOddOdmqZO4k4aoUVcUOvQAEZ1N2HCm7bXqmQMpGaFRO1Go5zbcuHi9aP51L5u3/pW/zYC7mBAXB20roPUlO+/cmb2TyzPYzupaawyh9nb3HAZrR/KnUWVvI01P5Qfio9cwC48whrROCVw8VZcCPVsXmSZl+FX+GjyJPbdQx5y1frZOFB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 5:04 PM, Dominik Maier wrote:
> Shared mmap() on a growth-sealed hugetlbfs file still reserves huge
> pages past EOF, pinning pages that can never be faulted in.
> 
> With F_SEAL_GROW set, mmap() no longer extends the file size, but it
> still reserves pages up to the end of the mapping. On shared mappings,
> those reservations beyond EOF stay recorded on the inode across munmap()
> and remain charged against huge page pools and cgroups until the file is
> truncated or closed.
> 
> Cap the shared reservation end offset at the sealed file size so mmap()
> succeeds without reserving unreachable huge pages.
> 
> Fixes: ff62a3421044 ("hugetlb: implement memfd sealing")
> Cc: stable@vger.kernel.org
> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Dominik Maier <dmnk@google.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

