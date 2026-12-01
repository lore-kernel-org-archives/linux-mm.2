Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55383606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbUUldnU
Received: by kanga.kvack.org (Postfix)
	id 524B46B05EB; Mon, 30 Nov 2026 22:15:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D5EB6B05ED; Mon, 30 Nov 2026 22:15:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39E946B05EE; Mon, 30 Nov 2026 22:15:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06A296B05EB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:15:43 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7A5771401D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:15:39 +0000 (UTC)
X-FDA: 85493949198.14.C2307D8
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7C98E40010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:15:37 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XbUUldnU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094937;
	b=VwxwZkGLEbjtIrfkPFkph/H+8qDLQv8MFazZ4E2Y5FlxjUd0nk1T1ldUan58SJWTc7LCpg
	WSa+mU809ykPZWuuf63JzR1NoCJ+4ZHtze2yOPmAMfpr+BWdTtM//7jaiIRvtzBKOsbxRM
	VbYZw4wF/YojTdIPQyDiaVeoyjQYu70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
	b=277fhbWlX8Q3ajdiUcwABzdtCPI/q2KNIQ/9fAmGuD+C0loYy8hjQnJn/3TVnmBR2WcQe6
	6eQKgJBsCNMci5FdcYwJL/8KVRyimSZjGhau20Nbu5a3wT0kLfCokJDlQi3HzH+QsiGGvP
	DUmwItglcW2WpHZEmudwPKLz9CyoBNQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XbUUldnU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso1906127a91.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094936; x=1796699736; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=XbUUldnUHuQml3PAZk8cbbcv0EfZ8hq8Lr50SFnB6D4D19VFCt/ErxRd9maRLjR+X8
         id5O6ZDRkZPNWWhU/8z0lrKa17UWqetBIzlkrQ2Hg4Cg8PVgywZ4mMXBjY0MFm1oXLcw
         V6Ba7yTb08gddH4VsBeADtTuDC0PSIvzQezTeLDPndqc0xspADRIa7pxheGLrqXUbS+c
         MwCnX9/dWHUEmq+TrviiztODOhEKXJAQ6xdDSTxjyuxbFOcaE34uZK0yZkxcUBxTR9mn
         2frCwUSALoG/tBTaPnHm1Eei8oJG6wVTGyOiOq6A2ryh3mNLVrRPSJ+hYapXln1lFvms
         fM/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094936; x=1796699736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=OdO6g7fah/Gv50DBcHUtwU/DGGzAKypmvQ58W/7kXobGJmtkecHlD08PCTtOchz2D1
         8NPPs3UvqiWktUoZZegqvW6rTKgU2r55gIFEtt7ops/wDwLn2RujCeHNLF9rELMdUtvx
         OpMlOgurpmEBRQ8fGHHtJNoYKC6n6bJeqxg4CHorPsLKraBhx5GXu4wotuEMYrCcO2MX
         RIyJzjL8unM1o6VW4h/9vOTWcynRrGUsO9vYLIoX9MyePKKag7/yUqSSPDvPbmPS/GTV
         8NsTaKvuPCQBSJCudwG1xNFUAjDC3P7d1OsIRUxLnr2t6q5P+fUzcoA14sAWQfX0+5qZ
         55vg==
X-Forwarded-Encrypted: i=1; AL+hErFklFgU2f8JEfZ1yo/aHfLF3Ww/W3k3VGXjXl425ViWGGVJ6j2VrwHrYeJRucxKVQO7KMyzbLzPyA==@kvack.org
X-Gm-Message-State: APuU4Z8qLqgHz1yKYxXzmOdyu65sj1nyAy5zUgI2ZLzWe18yd8Z2ni3g
	kh65OTjR6KxvKncKFnfFKBg0jMXGg7PJhJRbWcuPLt6u5sFE8Auz/JTh
X-Gm-Gg: AZFdTZdPlG7HEolXnYQh3EtbWzYe7px02Fg8ukhA0dmjgxVsA3JxCJjY6HKEAYnZBk6
	GCKH6RM+ocJ0P/UR7JFf9VNedSPCQ/AihaVIzojIIDxKh8DsAE2WLN7uGQJ0l8/FsUb7AtAtL4B
	vato7paF6vgolkqlBJZS3/EGoURARPxu251jtJRILHfvNvIOmjtn9oW8Uvr2TAcZIwrB35xPNg4
	7IbsHn/c+xYUka9rb5EkjwfBXhj1opl+jXqKmmvJbNSNrUcmPXweL5OOJQyOIRN3RBiiG6BTeG1
	mealayVTusTlchaQGvepiSQbYAvMpsK2oFwit1BrVvesCv8ogBDY0aS4bYWeTGUm03FEp560zBO
	cyGhs9Em9o2hQrTZViRzrTENn6bdpddFwmEElMawUaTe2HFSzYVd5fvMJ1hFM+n2Zmn7GMHHhF6
	9r4wKysWXGT0MMAKveIS4EmCqxaJtijtdbzUfvWjI/YqFzce5D8SkwCbA3KkNCAZ6ygkvgt5J71
	ba76cIuZYepAtwZ77hSGXlOcSVGPJ3EmkxlQCwp9+5+5zXhqtBRCMf6xXUnccpsvK94y9/H4LkY
	yGiaXUbnVz/kIei0L5CLGbaeXEBfElndbqEaCnERZJXlcRl5ltrGu5lU
X-Received: by 2002:a17:90b:2688:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b41c92a209mr33874208a91.36.1796094935870;
        Mon, 30 Nov 2026 19:15:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm39559765a91.5.2026.11.30.19.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:34 -0800 (PST)
Message-ID: <982984d2-11ab-44a1-a91c-09bed3ac2b83@gmail.com>
Date: Tue, 1 Dec 2026 11:15:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 3/8] crash_core: serialize crash header preparation
 against hotplug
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
 <20261127090723.741253-4-chenwandun1@gmail.com>
 <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ufhk8fqk4uc4x4pneqnt314aj7q4u6zy
X-Rspam-User:
X-Rspamd-Queue-Id: 7C98E40010
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094937-878868
X-HE-Meta: U2FsdGVkX1/GZ2nEhXgddYlCyvcNq32CiYELBdAk4EUcGdiAwTN+Bb9pNgph9tqteIWce/dsAYr+olknCECisJ1bsyXZnhZzik/RpBt7NPZcCzwA/qG36JbqkPTc8KRkBNUIsD6GYTOSSRCnI0N3gUJg+gWqsCPtUo4lHRIw2h+yp1LDomHju5djKLf8y3ZCVAow/SeKRtvDn6eWpdcqL4Tv61qf/dE0bki9PJ5paJfTOm900ADEQnvD3VSGrA1Q/fUoynl6HhFOdP3xMgNd8KWzbh9bT4VIcKbHGurVEpVPLIrICoujSUJRQycRFVkaSTSnlKmTb+1ZYzSAicqi0Boe/kK6Jee9qGw2pfbwrjNqYqMN5u09LA6THW4MYauJlFkaBhc0aNoLNPV+0XiTU6es0dFp+ed9363QvvJEdvtYq0nvqGPE1ZlXYZGNqV3bAhnjUO41AMNzcCVTj7bN7/kORwokbWgdp0L+aN/LNM6vyp+2V88mD6qLLnjE34KuykSx321JadXJNbp+t1KF1hYQ7KPVW+hapcqWrnt0bQcP1EnawvE/kJHRV1GA9ytz/H+TN8RPNB/debJ1DVrKsGa1SzOAgc5YWyJLkW01bXfrBhzsTbyXJ46lt2EDqhV7YWE/7dgCpIzXuD+yfvUapnEer9gtGEvUA84xykrDvDaUAisMQX/bQ7QZnFPgO+7xnSdjYeYagpYQdQ0+yOBYWk34A7WqsvE6H3kHiVDeDKCzTWDpS6NHZnXFZZcT28sPYSEG+3F8jq1eJdLAuq8kB66jT7xVzMsMoRIAVYk/wasYKggkZJHuoVHBN9eUPAvsDBgogqNL/BQVBQRxcoIirHtkKhQIW3SkiEDvLivroIUi28tqBAq8F4ZqCSKMEBg3aV9a2eLIdNhYCgxLH5n1f+HWVWHO842P0Ej8ne/ca1voOzi9Pwt7pYryhgpPjdHPd+iRclhJ330uW6CmGCp
 ninC6t7/
 YwgFaXpzwA6zAP0tworsEXR19hsXxW1MUBjI0Y804pdJQCSuPs+4B8yjRxQDTdQkJj0CpUBoFmDNrmkrhsogVPEhGhctmPSMBfY9Ii+0rmnoRZ0n2KGmUQmdACIcEFgdJrFCYoH3tGzG0levW0BPfeKlFyizOT6ryBij6cy5qtX0wNYIaHZLDKHCeV6wMdoGkDPj27HaKRuFcO8BCF8HC4uJEzzy+zQ+ou3UhkXUVd/plzNjNmtNIRDPAXmG/F3UG7mluRkhiEqENVlJRsWlj3UPeXjDI3SFBE/q8GZd+mF06P/aU+rInMKHWUBZzEg+mtena4IvH+1PP5Hl8jSrZA9YGyYAOSitI6tEBOZ7IKAQyEpecOJ1SlSp1IjJuLw2NHwL4zwMgv4RzcAlP/kYWX5tKMovoH39OBTn03dbAutL3i7QiO18LCNCLag6mYc4wdeajGIEs07/S3Kqq+rfRKRH3kNqlNA94gpUe1a7acI9NLk2XGak2HDtqGdUdt/ZPza5eCntlINEfc/LoFAjACxcfap/40li7zmXrGkI8TVlrs9zlQxZ/d6l4kRyYX7qmRDTDWl99vbkSYR7QV8BOvQswkWJkmDGdLLe5dV3icIAoBMqugOHYLXjP1Q40v+RYidwUyM3YVHc+EI5f0q0VsT20/UY1POxG2DZIEB2YLHSdi1McKMUgoX2s9VpjFJnmgG1Vf8DdhLKw+rOHLed0LvPuWu1uS6/bfKn0cJ5ZO69KK5+3jwm8uAVoKCxjLFzRtfPAUkhrtjIl4r/gnbw/q2ze0vBtTJF2MGbwY6t+UUUiFl0Ig9Y/+psrBvUpQ5+WgxEdDXeorZt+sJ24+0pUAXpD3y2XUcIQX0yw9IznK+VIcFJJhkU3SMjSKQI/pwQP0vwpZ8McX61VvNs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 10:03, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> crash_prepare_headers() counts memory ranges before populating the
>> allocated crash_mem array. The weak implementation used by ARM64,
>> RISC-V and LoongArch walks memblock.memory, while x86 performs the
>> same two-pass operation over system RAM resources. Concurrent memory
>> hotplug can change range source between the two walks and make the
>> populate pass overflow cmem->ranges.
>>
>> Take device_hotplug_lock when preparing crash headers during
>> kexec_file_load(). The x86/riscv memory hotplug path already takes
>> device_hotplug_lock, so call __crash_prepare_headers() directly
>> to avoid recursive locking.
>>
>> Sashiko reported this issue in [1].
>>
>> Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
>> Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
>> Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
>> Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/riscv/kernel/crash.c  |  2 +-
>>  arch/x86/kernel/crash.c    |  2 +-
>>  include/linux/crash_core.h |  2 ++
>>  kernel/crash_core.c        | 17 +++++++++++++++--
>>  4 files changed, 19 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
>> index fe5a4b306aae..ac8df2edf2a7 100644
>> --- a/arch/riscv/kernel/crash.c
>> +++ b/arch/riscv/kernel/crash.c
>> @@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
>> index e6f23933a6df..bef008a0cb22 100644
>> --- a/arch/x86/kernel/crash.c
>> +++ b/arch/x86/kernel/crash.c
>> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
>> index bc087124cd78..28e7a81cf263 100644
>> --- a/include/linux/crash_core.h
>> +++ b/include/linux/crash_core.h
>> @@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
>>  				       void **addr, unsigned long *sz);
>>  extern int crash_prepare_headers(int need_kernel_map, void **addr,
>>  				 unsigned long *sz, unsigned long *nr_mem_ranges);
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges);
>>  extern int crash_exclude_core_ranges(struct crash_mem **cmem);
>>  
>>  struct kimage;
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index faa0f22dbb41..8a861a946e26 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -16,6 +16,7 @@
>>  #include <linux/mm.h>
>>  #include <linux/cpuhotplug.h>
>>  #include <linux/memblock.h>
>> +#include <linux/device.h>
>>  #include <linux/kmemleak.h>
>>  #include <linux/crash_core.h>
>>  #include <linux/reboot.h>
> 
> The order of the header files is completely messed up now.

The include block was already unordered before this patch. To keep the
fix focused, in v11 I will only place the new <linux/device.h> include
in a proper position.

Thanks,
Wandun

> 
>> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>>  	return 0;
>>  }
>>  
>> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> -			  unsigned long *nr_mem_ranges)
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges)
>>  {
>>  	unsigned int max_nr_ranges;
>>  	struct crash_mem *cmem;
>> @@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>>  	return ret;
>>  }
>>  
>> +int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			  unsigned long *nr_mem_ranges)
>> +{
>> +	int ret;
>> +
>> +	lock_device_hotplug();
>> +	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
>> +	unlock_device_hotplug();
>> +
>> +	return ret;
> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
>> +}
>> +
>>  /**
>>   * crash_exclude_mem_range - exclude a mem range for existing ranges
>>   * @mem: mem->range contains an array of ranges sorted in ascending order
> 


