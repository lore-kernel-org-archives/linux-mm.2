Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE661606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBqokx5a
Received: by kanga.kvack.org (Postfix)
	id 8CB7C6B05B1; Mon, 30 Nov 2026 21:57:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87C916B05B2; Mon, 30 Nov 2026 21:57:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76BBB6B05B3; Mon, 30 Nov 2026 21:57:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E85626B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:57:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1EB68120D48
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:57:26 +0000 (UTC)
X-FDA: 85493903292.07.260A203
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf19.hostedemail.com (Postfix) with ESMTP id 357D81A000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:57:24 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LBqokx5a;
	spf=pass (imf19.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796093844;
	b=KFjncxEDgYVnCOF+JzjUV7d1jzsue/gPBaqjBjLUP1ldSF2unWtc96NxXp3BVwYX41H3Gr
	8ZdR8PeuEmHtm/gr+GrL7s+7r0eC+43KRyz9OZ+sQ4fRAxkA9apV5rBYg/e2GIZ+/vSaRM
	OC9XSwyoCleblk+pTRFFkfN7RF1INQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796093844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
	b=3XPK6ERAessN4aDwwcp9SAMehf+lYYH4GWqfYisf5cYi/BrJfemXN6zQnkurwF6BpAmlVw
	485W7MNp6+X04KHAWjKt6gXV4CZJWnuAbPd+hBp26d8HFix5ZstQrz8SHkp70Af1pGpN0j
	dHCUOb9zp8CMz91XA0oZp9NBQTkPnbs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LBqokx5a;
	spf=pass (imf19.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso37854455ad.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093843; x=1796698643; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=LBqokx5a8YXVLfctbxc3Ek8vVqtACZXAnccCQ/JuC8XPhM7zg3TAk0bRXgMuXWyUsx
         yUHzjVqo+K6dWUOsEVoNGWyHLy64qzpgxfYHveWwsq/sZU86iTy8LaMVyl/y01fy0ZU6
         d+c3TxqAiCZJ3UA5h3sjc+Z0iHzNLDC5VnfX6CAjKMtUtPvXTCmHrH9FzLzYUoEnSVjj
         HSajy4o+cULSIKfLWxgP99ay2kqW8Os39DwmFSrtEIrskKtkGSgkpeLimgcsF8Oy5QEu
         FH8fmxXk+GxvEEIH4AK9q6paoNvsoB5acKU09a6jkXGwhGRJ8vvFSa2YoP4kH2a1YsFk
         SR0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093843; x=1796698643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=lPU5e5NOOagP7GPeSeQMfxXse+zgwpoYIc98ZV6SpmP1hcHnFoYzLo/HyfIAUWSMi1
         fdN1KavSrXDVaHsG9Fz+OX79rlnsxYkot9Xv160SshcXB5fHR8rNxQMaQZvq5QbZaMjN
         kbYWnCaCZ1ZKqgxntiA0T9AIFHwsPOkdPiNnOmYIVZNFkDHIb1qq/i2IeW1EFODBana5
         ggD/+nzVuUlzwU1jTeTEdwcT5fN7t2IaqIxGNfApMH3xJgY4HGJNGbCFd29MU5I4go/2
         o11UijIJLgYICqmdnpFVjSZeJKprntJBwx/nE+ZdTcF5V9fLgEin5dMY8raw1udBti19
         8Xxw==
X-Forwarded-Encrypted: i=1; AL+hErEOMos6GGfOE0FOem8yr9xgwkeYlx5sxjmJNi/UVCW2+aQLNewdAfehuSZqGplSKXW3U5U6T1QohA==@kvack.org
X-Gm-Message-State: APuU4Z87UkEjQ0S1oPTxpCWsrZpbuTu7zj5YgW6QZKDhljU9ASpvqOAz
	aaexIq6Wr5x5x3S37c8sD3bJq/qD2VARfWnhIHQX0w7KtN0HDGR1Y6Ew
X-Gm-Gg: AZFdTZcbUmhGp+TxxobnC6I4v87NzNyeHrthTKi4TVHCUupewrtq231F5P/Sj4Do78s
	862KXm8sv6J6CvV1hGJF3DQCr+QVfkwZGz35c/7AqmXS2G8m7kpnZJmt1foO1tAgH4jnUj2X0Mo
	NJFllyerAk/NEoDJVY0uqe5iC+pGKGMGJ3UYuTsZJkJXPpsmpe19R60AH4Fkyj+CBU6JMonxPYW
	BtYk9gA4EfcFLE9z/K9j3W8od1N0KBdIhvQkymEq41CP77tLVSHeawZ208Y0cIKRGAzCI/CcKty
	zrFOPpCPqjEvdxmh8Wv08jKvEe3CGTo4XoYn9luRo1UUEl1cwytAZixYwJZZmp6ISDF8pcmAqLa
	K/paiKZBoNBEPgVAk46ZrwvGI4TRMtrKKgL4Q5MX4/roegaH3DeK/2lRvJ8ebTQ6qalb5LFSiaz
	x69eYhiVgUqmR9GegIp/MZrKy5V6fEcbKuy4SbXdpL8cKPeTEvkDGaQTe0p5wLr2l2sAOeP776v
	0YPWJWfZFlKuqFRqwvd44mGEVnlfnoLfjFGoz/qdipRi+ncJTegAmdG5S5JdpkZ/wHh16CrYoa5
	lNi8h8RxE3eBixoG8bGXt1vKV8Gf34yOwFU=
X-Received: by 2002:a05:6a20:ef1b:b0:3e1:482c:77ca with SMTP id adf61e73a8af0-4014a2765a6mr35016241637.5.1796093842785;
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm18819966a12.5.2026.11.30.18.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Message-ID: <a7eb5b67-1e32-4b34-852b-11bdbbade550@gmail.com>
Date: Tue, 1 Dec 2026 10:57:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-3-chenwandun1@gmail.com>
 <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 357D81A000B
X-Stat-Signature: 5wa4wur4c3kkjaercffs5kcadzy1qdst
X-Rspam-User:
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796093844-648155
X-HE-Meta: U2FsdGVkX182aHjSD/FZLKebsHByID8WCQlYxZMLZEWD3ieRpD+7yK5v0zjM+42oFq6y2o4b6AlrIRkPfVqIXAQ9cajUPyQ1B/CD3uvmq6P17FuBvITjafDTPpEtUL7IjevXxyJF0zo3YaC93S/rRHqmJwvtlbOSEcrOkIlI7MFuINdeDuNbTAUQ3aZznpfrYJVPvkHy3kSlG9pU0WOF2LhTkOdtRaXBjKljVJOna5LNdjtPd7LACGB5ib5T1yAaQ7GaXie0lK0yqqr+WQga3KSv8SCG1ZQvAyKtZaR7VFKYhpuiHH7RLNgqNdkLEDNq/qgG1GAytmP3tOqVOlUKa8ob3xu4lot8jCF2vYuqHTRHiSv6k9QCzlT4xtnufL4NbN2YStQ6amk+lI7ofU1tSpY8ZGoxIswr+8EJk4VAvhv3lQds8FQdbLYihuI0xSdkj9i79v16Jk6k1PMxG6wYiSioQUClqk6B6yUwTav8Vkj4m9QqcxUnJ8+K9HLBMHSv7oxoB48Go83ImNJWrauKPXNaltGbyd97K0UJCwjxASSpx84Nh9TgjNyrPDhNNp3qa9jbzFb287ts0Kbd/KOnQQq3WxpVbwchggTMEoH94r3+asJeMV6+XnK0giz8/UDCCuzgGoanw6lHHPv+t7Cz33YhxsSbZuJxK3jvQEohmfF38tj59Fs6HPb/h1VGZN/0fFKhkedQKYvuGt/EuCEFUO8/NT5pDZCDsOEgQYXNN/IiWWmOIlYeGNb4vvuQoQHxE/vwwqdLMb2h2Ga1cwruHTSh92k1zrGxeFywkL24iKr3M7yBU4fRDMXPRtthL3+AdVRxShPKd17US2JsmSpKGiYJxQ1FmGf37M6YFdTACQCcgZXhZl39B70pJ7KKWDklqtOeIVg4QcFP6JnpChrVaxL9MDwYc3SLr0TxeUd+a9JIX0afFFpUKAwPvLli5KGfZwxEq20hV2c8SHbWcOr
 3zemSBDZ
 irqaO6WRv+MIKu+98pdiJ5m1Hdxk5d/74fuah6pp0q6oJq6T7bpyA3/ivFsgOclTRJgLOvl9FmjKc5uzo7ie0TR4Aqm09Iskl2Lh/D/QJrAhndSAsMtd5mQ8Y94MRf3x6PFDGXtTvjnR4DozyhTZe5BdPs61Blz8zql0Aqc2f+oR2ju2bY9DlVgmmeU2GmAf2o7Q2kbKZuKCQoO4Pnnjx7jvVMsKvr1L39egvRB2TD/tEgxTM4panlNW3K9ns4OvBhItn4m43VNqwq2pYsTI7yDJFf7kXXR/g6/aBMu96fXxZvIhCH3wb3IUq7cS5eyz5HGPONIbFJJuDHVkMLg3hqyM+XQh6d2bG/OM7BJ/nVUpMu+00FOfqy7VaE/kPl7V8mDFKESyeaYykHeZrBl5LJKbUgIKOshPf3YRDcyOfMgJPhzMCc4RgFhdy+e/u1Mbu9XI4c3TVuRwA8Hkse1xQya25Ag+xyOF3fEx3dpfoWy0sa4TVAsRbq1in/9l/kbOkWEHDj9n6TXpYmC0dCo9e94jm7aV2ixH2mWslYyM1Fr6lTfAFpSVKgrdITejxFkOPEfPiscwa0iD9rLbAmF1w0w7xjXNrCc8P2uF4x2/XlSQTBYSqeS74mAUdBJQK388tfKAzkR1W9igQQeTdmhtBINCWrXDCIPAYLPJi5SgSO+xijkUI4PqV2yjuTtZvD2LqWAvCL/2PGA2/CGaqpFWHJFoEgztJYKeUSUXqW1/cVpwBTTiwozGxn3tnjFnAUZsmtAVw9G42nMbf7yczzDLHE7MqpPsPlc6Hl5OKHKtPwH3wcUfOusUOHYV/Ww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 10:19, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> arm64, loongarch and riscv open-code the same memblock walk in
>> arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
>> the __weak defaults in kernel/crash_core.c and delete the arch copies.
> 
> The code looks good, but shouldn't the commit message also mention x86
> and loongarch? Loongarch does not implement crash CMA reservation, so
> crashk_cma_cnt is 0. x86 has its own arch hook implementation, so the
> __weak implementation will be overridden by the arch implementation.

Will update commit message in next version.

Thanks,
Wandun


> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> Best regards,
> Jinjie
> 
>>
>> No functional change.
>>
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
>>  arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
>>  arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
>>  kernel/crash_core.c                        | 27 ++++++++++++++++++++
>>  4 files changed, 27 insertions(+), 82 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
>> index 14f453dd0946..18695f01043c 100644
>> --- a/arch/arm64/kernel/machine_kexec_file.c
>> +++ b/arch/arm64/kernel/machine_kexec_file.c
>> @@ -14,7 +14,6 @@
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>>  #include <linux/libfdt.h>
>> -#include <linux/memblock.h>
>>  #include <linux/of.h>
>>  #include <linux/of_fdt.h>
>>  #include <linux/slab.h>
>> @@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  	return kexec_image_post_load_cleanup_default(image);
>>  }
>>  
>> -#ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -#endif
>> -
>>  /*
>>   * Tries to add the initrd and DTB to the image. If it is not possible to find
>>   * valid locations, this function will undo changes to the image and return non
>> diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
>> index 0fe60907b97f..bef459287683 100644
>> --- a/arch/loongarch/kernel/machine_kexec_file.c
>> +++ b/arch/loongarch/kernel/machine_kexec_file.c
>> @@ -13,7 +13,6 @@
>>  #include <linux/ioport.h>
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>> -#include <linux/memblock.h>
>>  #include <linux/slab.h>
>>  #include <linux/string.h>
>>  #include <linux/types.h>
>> @@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	int nr_ranges = 2; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  /*
>>   * Add the "mem=size@start" command line parameter to command line, indicating the
>>   * memory region the new kernel can use to boot into.
>> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
>> index dad7f02365d3..fdc6695e8588 100644
>> --- a/arch/riscv/kernel/machine_kexec_file.c
>> +++ b/arch/riscv/kernel/machine_kexec_file.c
>> @@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
>>  				 unsigned long cmdline_len)
>>  {
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index d0bd2d0cf899..faa0f22dbb41 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
>>  	return cmem;
>>  }
>>  
>> +#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
>> +unsigned int __weak arch_get_system_nr_ranges(void)
>> +{
>> +	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end)
>> +		nr_ranges++;
>> +	return nr_ranges;
>> +}
>> +
>> +int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
>> +{
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end) {
>> +		cmem->ranges[cmem->nr_ranges].start = start;
>> +		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> +		cmem->nr_ranges++;
>> +	}
>> +	return 0;
>> +}
>> +#else
>>  unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
>>  int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
>> +#endif
>> +
>>  int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
>>  
>>  int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
> 


