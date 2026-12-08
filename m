Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7DFD606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWjNBg9c
Received: by kanga.kvack.org (Postfix)
	id DEDFB6B05BF; Mon,  7 Dec 2026 21:59:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC4B26B05C0; Mon,  7 Dec 2026 21:59:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDE1D6B05C1; Mon,  7 Dec 2026 21:59:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A41DE6B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:59:27 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3F1F2160B56
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:59:27 +0000 (UTC)
X-FDA: 85519309974.26.F1272E6
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	by imf24.hostedemail.com (Postfix) with ESMTP id 59A86180005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:59:25 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uWjNBg9c;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698765;
	b=e/Ckfxcnn6dhFajnbSM0imGYrOkwhf2VOYutiFcjPOYxvBDKbSTt3n0A9cG0sXAgQcgnPl
	LUlqaW5l9dVKQP7D38OfW1IVq/e6kYQ8hWPw08dqBYXspFfnp26cH7ZAW7j5HCvrRWDzrm
	TNFRoi+PFtAs2OLrHu3lMQKhGbRbXAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698765;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
	b=2dG09OoyNzGRtXLks7K8SDuY1vSpGcuQMg9kRnEDMbQpC2oPd/1gK1oqylGumI1FK95C2R
	0R4CLU7L75UeJWn6TpcQEdm8ddxpvHpEwKvkefSfh0jwBay/GNURiWQeXeA+R7CYisESUo
	U8B6mU2PjpAMGHdRHGnnOAdffVhzJSM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uWjNBg9c;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so1138205a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698764; x=1797303564; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=uWjNBg9cCkv9vTUK1HMPhgFwaRmU8rE7SBTfN/iRszW8u0nde8qZCFrSVjhLldNPA0
         vxDKg/4HMS27QXHJfpDJPWlfXcrLeBcl8LKIH6Wea9TfZMQMVtxa4lgJ/RwusD9shepV
         HsKeP+45sxckaq5zDpmbiJEMCkVLPbs3oRvAFGVNN3k8PysFAiM1sEqWT9wlhbUQquh5
         xzCZUo0qmKDw0NqVz5Z5ip90okXZ0D7s58uXpKcL2LXhZ2D0VjylaHE8uWJMDeUfaJj2
         +mJoZV0FH7KDgzFyebKWHmmfn1JyaMf5mzJf8kUb0tKphC43cW4pA1zTVWISnqwgKRSv
         skPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698764; x=1797303564;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=Z6Pok9v/b2MB3JdGl10o9YKUQ+bR5oWzcpIcSvyf4F4lXGQN97/6tY4Y/hK+n+SloN
         kyy/tKt7N/e+y/99SXyV+faSR6o0uhYNGYQdkAig0oyNt9CppXLAE2T1d6MzvKrfuZpL
         0gpm2dvxNi93/bqlWSUfhX950Puypv9V86uWOVTLdt4+dcXwFxMUAEffdS3KJIftlbys
         /rWjNqMgnr3E8aPMlmEiIsZ2f2GL4TcUJat1FUgKKenBCsSabSRe9LSSVvl7U3Yf64sE
         pkHPUD9D0VTnpAhxl6SuvOZjg9uQ0E3Hx0+cHYNXgxIjaTydX1zpS2UWKlYW+/zsA+dj
         Kl/A==
X-Forwarded-Encrypted: i=1; AL+hErE9dpSRHxRhGZGHhy00fK36jLO1+wTkihEDE0jwLqX48VITX1iVutR1rqQgIS7hG5yiJhNo/TshiA==@kvack.org
X-Gm-Message-State: AB4q+uFE6WgvN3UaK/Po1RYwqzUFNHc8eoDGAXq39OHD0HIvuDZ9Cwxo
	xo0bATaScHWaCRDWm0tZCDbt/oVALdY26P37kwtID3cJid14QRAvvsZi
X-Gm-Gg: AZFdTZfL+Op7GjMWHSvKm4bCeLbdMKzfHPjnpK6yy87QuQd4HTZLdMGHHw0DMWyaqgr
	Gnsi3m2PEvjekdNAvDZPu55K0O/LAb5X2xlFcf4g1iTrfdtLHe7x2vLUPlNzFKBheUQcoBryRds
	AldAts8DBf4YtDx76jLHliOnqZW1k1BfLdU41fDn8QprHLc7xc5AgZrYnIexVs4PEwgkFRQg0/s
	5RPsLECvOBcWYT3lc1c0QqKTpNwNiJvZJIfArle5H6HqD+gHdFCEQgZlq6p9FL+Fs+USa2wzIMj
	3WRhfbBAbIPZp6neIIaB58vYdHS7eEUyOJicQeIgbjvS3rOgoNHhAweVmQ4nziv1Hr65L7DVsfX
	gK87RX992EF4tCQOlNOLamZxwAQCZ6J6qI1nbXwslt4F8UGlRQ17f5pIAuEdEYlBYI3pGPh7Bpc
	6i/TY/Bc7p4eTKlINXEHGcVhFyMp4eZCpj9FX1VyZQUcNp0Ic40LmXx6pk9ftbY3WDJXbzMhtUW
	wNOrtf1mXGNj0WWVi6xjjkwL7eQGZweUQeL2z1AQkUbqdHaI1xQF1GbJTHgHjlG9zbRhAeKshlD
	6/jMXzn0lUxb3xoQnmrfhQtxRjl8VwsApvE=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11578076a91.60.1796698764040;
        Mon, 07 Dec 2026 18:59:24 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm1760609a91.4.2026.12.07.18.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:23 -0800 (PST)
Message-ID: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Date: Tue, 8 Dec 2026 10:59:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
From: Wandun <chenwandun1@gmail.com>
To: robh@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 baoquan.he@linux.dev, rppt@kernel.org
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: chp46xsf66zo6yenxbtam7y6g61c5od8
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 59A86180005
X-HE-Tag: 1796698765-616063
X-HE-Meta: U2FsdGVkX19pkbmhzxv16Adh6lwkqYUBm77uoEtLDV9tmxqWWoD+7IhXZg+b4NDK7FZi7hmAzkBP07IESPzyOHskkcOFQvYXQzUOPTuhd19egzcqzWIxfO02Y58NGADJ36SAeBIlLUW5XJqaBaSxEw4lc8i1CT8JLlg2ncEu3JHXo8iZAwXr/BnRvpCsuu6h7P9HYW31xFgSmWKApCJlOUnVYdq0XJHmSBsdO5hrQvALN13M4Fu8XdNtKg/+F6vTPfdRvhDbkOur8Y6F/fqdtSxS4CAE3RQgs9PlZ/e9kIKUjHqRbpwK51vs+sceRBVNBmVNw9+fC1WzHNaMFIcV2Ao8xde6jG28MSmpY4vtXfx6+OM17ji/SDXy3B2ZjcFCTubbqYD+dW4qnGEWT5FStH0rfWpy/JvR/702MBGB8gZJvN8l89rhz6adrKPCFpcHvL/l+CMbFjR1Rk98KQmGnOPxgGlZ+D9HzfUPGDQ70AyxDX/jrV1biZtbA/K+711BbYApOjbHR1iAPGXraW6ZNNIzcqWUAG3AZKbUy75f7SmQlEB+1q3q+6wLRzdYiF6WdGe3iwygwq04xPVyiqBnJgzrpCdFLw4yUEUqvlHx/1i7HQSjxoOwbzp92PDnTrLSERsgmkUSsBgz3/tAprXjSR2CoMVg4tHvZFKAZ7fNcxHDkHQqN5JG88B45nlW8SozFyz1As7GoodgpUHHWq9plTARhFHkXE/i5a8dOOL7CteufhXOCs923bPsEDElcYZCy/YINhF1xPZseYv+quCPvLty5QzrmHhHVQukfcLqhGjXzzaEEAWxWMo9eJkZHspHkQ1Bj006OjeAc6JYghynrU68Y+naGT74q89Qu5xGWpVcHs+xFd2zeCCJlag7IPpzvmxOr94YLv8be5h6/sLnv263mp6fxKhmaB5Mu5WATAUVApkKBE9JU0yGv6HpoeGhXFNhpSES1qfh3AlhKRM
 tcgXkQxg
 whVSVbnMN5EqlQ/YIGcILtdOjvNmvdgkURMFD7KSlqeLYMdMI1wiRcLcpbXaft9vJ2tqzdY0c3d8JjPEwa8GswrY1phhL1ypCLk2yyQXrhyXXfOtU6TqHy4ERkMCFoQsTmWNN8OHIpr+5pUCNjueNrYwfOnro88r2ixx/dU9aH3Hga9dHZlbzC3+SOMufp7LTA2q0ys4IBzBfKnOiemakWifwdoDxTHVgtQP/NW7tI0tOHsqXTO2MtvB/d6mZ9FGhxxzGfPVPpEzH3Lm5QFdMUz4ZTHEJv3InbXQpnaeuOXLh7AZeCdJByO9BkY24WjKkFtHZBKoSi9ikh3tAUFI6RhhyG2YzN2E6u4gzIp9ThDsoc2/c6P7BggJQAtircDZfrwEtYkWDPWz1/TFcXtniKvLj2X5lMlkV/wxhT2CSMXBy+Z75s5a16QzwpusjhDU6A08hjMlGThw/kq0i57rp+oBxbyDQjDVoQauXf0Ofl9yvqwbKTTspggTSpZpjYYwwMTP9erE/CmuiDe/x0jA1fTS6z3zb8vqCYNnuVsRRjirUPXqUUtGr/IU4QnZtbQKi36qB9aEzsJdtjz6veFWTkyK0+Dje+UJi0izwHp26BTOyfnjnAYkEhJmikqEwQyLqARuFuRbSjoq6dVmLngtRk7OqpoQJqd8rOUaElLX4BEikzr4JJGaaZ1L4y4ANwpFP4+yqQrPTyqHVw2KGq8GgdCJI+ynI7NOCtcyF3tb5ZfWnjhk1y+8X0fAZQHEeyD0SMJqzgxOX1MpcxJ9NNlJvppQKHRTc1zzJ5j9TBGNFrdsevwR9bsoH1VPyz5ZnzmQu2CS1ohMJ1EQFTwx5V5D3lRBB9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 10:49, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.

Hi Rob, Marek,

This patch was reworked since the version you reviewed: the marking
now runs from an early_initcall instead of unflatten_device_tree().
I dropped your Reviewed-by and Acked-by accordingly, could you take
another look when you get a chance?


Thanks,
Wandun

> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..4c1ae270814e 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>  	reserved_mem_count++;
>  }
>  
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;
> +
> +	for (i = 0; i < reserved_mem_count; i++) {
> +		rmem = &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
> +			continue;
> +
> +		memblock_mark_nodump(rmem->base, rmem->size);
> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);
> +
>  struct rmem_assigned_device {
>  	struct device *dev;
>  	struct reserved_mem *rmem;


