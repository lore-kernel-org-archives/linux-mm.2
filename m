Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1DE4606A686
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ingeniumdigital.com header.i=@ingeniumdigital.com header.a=rsa-sha256 header.s=google header.b=DSB/aFIY
Received: by kanga.kvack.org (Postfix)
	id CA51A6B05B0; Sun, 29 Nov 2026 04:14:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C55856B05B1; Sun, 29 Nov 2026 04:14:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6E8A6B05B3; Sun, 29 Nov 2026 04:14:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 901A16B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:14:50 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1A27A140565
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:14:50 +0000 (UTC)
X-FDA: 85487596740.19.D2D1BB3
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf02.hostedemail.com (Postfix) with ESMTP id 05E8F80004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:14:47 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=ingeniumdigital.com header.s=google header.b="DSB/aFIY";
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of david@ingeniumdigital.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=david@ingeniumdigital.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795943688;
	b=H+w7uV1+/CuROgHte2CeIiDZ5CI1NNsm8q5P2AdpG2Fmp+t8Q/qsA5xHH4fCyPUi3vbgVZ
	oPooMR7/Bdj9XbKjdREawJi6H1fcxVaYk5jD9AnI2BzW93rQVVkBzDW4QxLCFaGSfBP+8f
	SIOjAWa2FhmmyihoypN6n8p2VJ+QDLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795943688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
	b=dhHoGDQxr547P+40Rv5mR0gkcokvYCYDb5cTH7Zvi9TcbFfhlJi5xXNJNuvt1JPZ7Et8YN
	RhaXLU/H3Nh4HOfSBHWVTJFG1+dm5nhrz1GndPdF6nIIDgKB0Wg92tBs5j0pkYNYCbhkwJ
	YE0bStk83Y9f4O2DN0gYjx9z8HUKbtQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=ingeniumdigital.com header.s=google header.b="DSB/aFIY";
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of david@ingeniumdigital.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=david@ingeniumdigital.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so5706439b3a.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ingeniumdigital.com; s=google; t=1795943687; x=1796548487; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=DSB/aFIYYdzeuG/xxUxutXpiHkyp3qPqsSMEwu7b6y7X5jAyZT1pNoXEdNc14lBmuD
         wFfXI0gdTvSUyRPjx20nabtLrlzAx0NGMD/IbLSXvn2PsIFAXwI9gyuZM9+tBeVdmm/8
         gSyTP/gykA6kkh4Wgdh3HghW6l/y7ag3lmFnfgFFfrxqMYT08Tdy4pDvc26Z692xImy9
         dwWoq05wWX6CYc1g9KWznHDJT+E3SPKuLLERAosKl7V9R5h6hf31yl7K+IB5UwGqCXBv
         w1WCY7mIOrx+Cg1N/tJ2Z4dVSvqrLSzdG/4vccgcnCJxPKwZFunfq/+jDiyYoo0lnF2Z
         u3DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943687; x=1796548487;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=NoWAoh1hC882GEVDm/4FoYJjvrOy+K3tyxiVm0sV+kgptdk+MykUc8BpEbNjYnbmuS
         vbbyKMPzLbjj+RxM0S0q1dRylbdsARJENn5BRI1ArnDLYXjqVwAb0oWKntyr3QDDgPIH
         3itg/8+mfp2ywClFf2qlCLaD4J2NyVzqxBd4WE0uD4cd25ddtTaemr/58J1CL87bKo3s
         0xG5rV0nxeZ7voheIQy5oozsLwVnoY4sA+SLrMMitW6PE90cAKqa/W4vbXUlexGHJLJI
         s/9I2mVRULAS9A1ybuROfSR/Xg9nYPb31gY6MHcPyvZoSLoJyXXvZurGoXvEaaxiSr5w
         UicQ==
X-Forwarded-Encrypted: i=1; AL+hErG+B4YipI+4tUvKrWbiokfEVCIcdZPoYJ6FyC334Bc6r2x1W4Utdw/Xsk+l1lFRsGTgdRwRjfxFMQ==@kvack.org
X-Gm-Message-State: APuU4Z+RLEGb5p1AOGwEB59IdcaFS7UU8LWPRKjeHlLLxpj1ZxnxHsVX
	gpzl7IOq3Lnz23uj6PZZ0m7RLkIhBdcB5YXO8ZOZkdybiT0zeon/QfPy+uWYZOyzpw==
X-Gm-Gg: AZFdTZcVn6FRJDkssOKwK/QO4zFTZyBHJq43LIRnOhN8FbJOHDhUbyRVuqjSob+L3Eg
	h7SdVw2z1fgflYhTEZxPZ5flVSoVdZL39dei1Pz88NixULMNsz+fBmeRZR30+sOCvKe9tCrDsen
	Eh4oU1/pRhGSJpzsncDgI6cKphRzt3t9PkzdkehA8AnDzveFbCJ4nvgpBvcFnRnzZQpwYBeQLSE
	DI+Cobh2I9yn3yh5Xb8GkOip82H10WwQPuqgpr7InS4OOpSgbvOtpSasp1W/56LGWZ+wvC9GCXO
	edXqtLLzwzdXJt9o7JGXYnf3Eh+Czr8E8UjkDlbYnUd3aWAZ0hmVqctjeTia/pMM8xLsrqtgH9O
	3JdNTUjmIPVHs3hZ5d+0Xa4YtJ9UKZRWmvrNL83YJ2rPsPrh7cuEVMbCruGpQKEESZuJ6/eljgZ
	IG3k2QjVEjtJpCstMIGJmzm/NrCR514KvuMQKVSOgK7rnSIQz5APwDNTvWdy1xq3I6fxjUIudAN
	18//LT7TGFdumFsL8RZwn9SqWge8xO5JW/8a0bdOhT6FwrPB/v6EMPSuACoRvgOiB1A6wZdmt78
	nJMmgiBrg7/qUuC+mou14iMfxIOaNEbBohNHBDSF6Ku8+BsG
X-Received: by 2002:a05:6a00:2e11:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8c87d51d38amr30257363b3a.60.1795943686573;
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Received: from ?IPV6:2001:8003:8802:7000::9c4? ([2001:8003:8802:7000::9c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm15054348b3a.55.2026.11.29.01.14.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Message-ID: <ea921655-5095-4be3-a734-5e18fb085466@ingeniumdigital.com>
Date: Sun, 29 Nov 2026 17:14:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit
 configs
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Brendan Higgins <brendan.higgins@linux.dev>,
 David Gow <davidgow@davidgow.net>, damon@lists.linux.dev,
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-3-sj@kernel.org>
From: David Gow <david@ingeniumdigital.com>
Content-Language: fr
X-Clacks-Overhead: GNU Terry Pratchett
In-Reply-To: <20261128230153.590355-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 05E8F80004
X-Stat-Signature: 6nn6bosgheu7pwd34duuopzoroyx6wgb
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795943687-748011
X-HE-Meta: U2FsdGVkX18WOYg6/YtkCRiPf7EZQLwzX3WH+3TuUOopPcB/4QFzWQ+QLsoj7Z2n6UNEaHvd5Jesjc8JtBn1LvlQMFqbLmQZsmEa8Fsf5jU3tzzBPMI4SJsDFQ2aPYmW6ihEUAYJZGt6tol9oR2VIU61/y508Un+7uQoqLCODyHwYT8mhw5ZwX3mpSbidfsx4CEy8kmIzzCaL4RrxpGi2xLxKK787HsEuarvqPYI4b4gXfnE93OpSHMefDooD4aCD4Eb33QybtCFcBYzASwYuz9ZpytEMAFPSOek3jN0xyb7pnb+s+XUroQ81m2uPOh1LCd5+Pwpn1YiASwSqnVDDgrc7zbiHEaMnXzYcn7+157BxzsCEbytaNUtpRBsa7tg5rHJAON0M8dMpTwLsQjiyzIwZIMNZL6m+Zgq3GUh7zE1IoN7ox5q+S2aL07uXn7aPD3uCEPBc1ytyVsHbUrJSub2utb0yJvXkEb2msXA7h+6m6G6ncCScnjPwbSmtPvniEVH554eQeWJwAivvfr+ftRxj+5FCtl7+NCmIupy8mz8oc+VRn83W2l8MnFZH3jHlkSPKoei/KuZ4806WFKBMCNPQvdvr9KGnObKk2A1eXRiNmIN9cNhZSbkHg+MlOOUvPrzXjHY14YDTMJSFI2FsVCGznyL4ImzHHMdO4ywfc+zbZ6JS3JOpdI1plft80PQu18klFewkelB5CvlcsaE1ODksN3ITS+Rqldrg4tHtV591tMyzRonjVXLBvIjDZhF/uC9VY5K31reL/AIAZUmZyWgn1RsEldhRmc4vJ1yN71ZfZhBBrb+ReuHEJlibNvtiBdFrycTstODYa1q6xV2ksEdRqUygqHRgLLRI1B27RtSBSzHDiQl1Cf3oCAflQown++1iV7RbEicq7NMBpgdvAb2hmdCzfSYHSfehkR4DFtPY8bZooF2lkZO51i/gb/Zj3CneFGYgTmJ4Kfbp0s
 zde71WUV
 fNO64DxHQUkIG7BPBW/shm1i5yxEP1RdDX0Cv1C1Vd6kUc+yL2jHdbUEU4uN3fLEI3FgYvqa7hyPa+pHsoIwhmeL+A0LJMysiF2+EeOiI1WNtEM5c6Ba3Djwkx+IarTuJwUVeDvxSmxURW7IPwxXjOE8yCJ1+apxt3RtwVBYPPdZdDxh9G+Q8QsOXJ/2ynMfsnTK57EeYA+jmAwdtkEUaEES1Mu1U5miR/8P35kWJWyPiy1/PJMS3ASsHrNbCQWD+56Wyut7z8Jp2g1DSxQyo6m+KYkSyOAtFUIEqTEZrXgK7693dNxJPMpdrueM3PirTtBRYYnnc6LhyfeXW9jVhOBvcj+CECrL6/nvF6q+KqnUk+36XRdMVoRuvcvbBLphH2lq/GIYhOm9cjCZfQQP1FHX5J5Yoyf92I1cW2rFsaFa1aUjWtBHzlJOMPzR2m/1ZtfGhDreekbiXTIcUcxAifwypQbzAO21YzZ1kX25JOAvoTHlsR0D3GW1VEvggaONF+6h9ELYuY/9wd6v/hO8cYaie91pfFTVD2oZUMdVRFhcbExYjoRLwONeIB27VuDGlo6Lu1vewOQrM9FZeRlGvZ62ihqaEGB6mk+W8yN4MY2NHPJNWWSuq5z+1VX16ctbKArzpw2o2/l3kg15el+MZlZWWNiEGKVmaOKbi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 29/11/2026 à 7:01 AM, 'SJ Park' via KUnit Development a écrit :
> The prompts for DAMON kunit configs are not clearly saying it is for
> kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
> message is not clarifying that.  Clarify those.
> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---

Acked-by: David Gow <david@davidgow.net>

Cheers,
-- David

>  mm/damon/Kconfig | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
> index 651b4fd1a844..7054fc8f3196 100644
> --- a/mm/damon/Kconfig
> +++ b/mm/damon/Kconfig
> @@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
>  	  If unsure, say N.
>  
>  config DAMON_KUNIT_TEST
> -	bool "Test for damon" if !KUNIT_ALL_TESTS
> +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
>  	depends on DAMON && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> -	  This builds the DAMON Kunit test suite.
> +	  This builds the DAMON Kunit test suite for DAMON core.
>  
>  	  For more information on KUnit and unit tests in general, please refer
>  	  to the KUnit documentation.
> @@ -53,7 +53,7 @@ config DAMON_PADDR
>  	  physical address space.
>  
>  config DAMON_VADDR_KUNIT_TEST
> -	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_VADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
>  	  If unsure, say N.
>  
>  config DAMON_PADDR_KUNIT_TEST
> -	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_PADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -85,7 +85,7 @@ config DAMON_SYSFS
>  	  the interface for data access/attribute monitoring and operations.
>  
>  config DAMON_SYSFS_KUNIT_TEST
> -	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
>  	depends on DAMON_SYSFS && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help


