Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4A14606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FpeCxA8Y
Received: by kanga.kvack.org (Postfix)
	id 055836B05B8; Wed,  9 Dec 2026 04:49:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02C156B05D2; Wed,  9 Dec 2026 04:49:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E83D46B05D3; Wed,  9 Dec 2026 04:49:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C164C6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:49:31 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6547916032F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:49:31 +0000 (UTC)
X-FDA: 85523972142.10.F7F3446
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf19.hostedemail.com (Postfix) with ESMTP id D84C61A0014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:49:28 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=FpeCxA8Y;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809769;
	b=1OmTZhDe2aLBHrSQp7F9Bwx/gdsjzIUN+2/Y/kEqPCr+q3S5hMtuzzOaZzaww2wl359bCr
	cg0YGsx8b5gkNmHJiSi1qRbeAlQ7X4QDZCy/+pHgTHEe4eQiWFXymwCL3BEEcRJ2CwAT4a
	lG8MX5aXSBYMzE69ENcsEyRtfiKC+uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
	b=HrKQn1EColvo3hSRUY/hYBlNEPo1+H2Xuyj55ovO4L7kw0lppF4af7kmIeln9G25zZbDeL
	orCQw3mM4snkWNZaV/iRmkv/D161OwvIxK8HQAE6eDRlppfoAaz5GDVcAlxkQRq88oZ7hj
	5wmuQgUY4sDKUYfuxEvVS1SXFH626Gc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=FpeCxA8Y;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
	b=FpeCxA8YoMLRvgf6DCNa3o/6H6FKVg9Nz+tNLw5tQbJ7wP6N51a4jHjvBp4bi3NvFabKQj
	skSA/41J8c+IuY0iTU96x/LO7fTnWGMK8bMjFp9h+Gj5XF3EkUAOJtZzu4MKuJGucKN1yN
	OuGfLHCawFYkdUqisqyotqWiigOFOXU=
X-MC-Rep: binary re single
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-260-jJBzZUFvPLC4_6Sh1Bpdzg-1; Wed, 9 Dec 2026 09:49:26 +0000
X-MC-Unique: jJBzZUFvPLC4_6Sh1Bpdzg-1
X-Mimecast-MFC-AGG-ID: jJBzZUFvPLC4_6Sh1Bpdzg_1796809766
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so4644925ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:49:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809765; x=1797414565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
        b=QxymrqZwZGjS0rzATxHyDfaiwCp00YvTbMfjZRiy6QfNkhHetuBZtzUYb22SMpu6UN
         YMQ6m5BlMMrjeU4ZmmkBhDKZ+ohBPBLQBQ3GcRp8uNsdr1NwQMLPqL37c1W3lyFkRyi8
         LIYc5HkqOcHzp6istQL/uDJqIJdcFI6NkWyhN4DLePfGonpwU2uEULmlNDVbmWkrR5Zl
         29xUdqK9QTDzVb5Qk2o3Q7Ks3x7+L7LGksnALk2Ncn5wxGoB7IdpHEGGF2PBJiKtfOZ+
         5pVYMLRcU5Q8ZFHBuxQ208CUxMTNb00VWOBRLzUCRvIb3OFy5PA/B0ERAgc7X0MXDCS/
         GLTA==
X-Forwarded-Encrypted: i=1; AL+hErHIJA7ecY8M5NadjjXpPNeN5Xzpd7ySXTtCuE+SI+EGnJckrDoms+V8uRbC1luZbqC4gDqf2E7AQQ==@kvack.org
X-Gm-Message-State: AB4q+uHBZy7D2G3O1h1voNZEcKI/evr1B4j83fVcIT8LihU7it3Cd/r0
	8JIQj2l4L5Peh0lgIGv8+xB73VdwkGPHTp/UHUAgqsC3bgV0tPbJCzEQvwZMqyMn1V+9VFx5vdm
	wFbLURv/wyQ47lGM0ZloMxeFtBRBuXz0CHko0WJr90AlSX0qgP57/
X-Gm-Gg: AZFdTZcrq2d/UR7Zg+PFPmyvRFrz0oM8FlswwwSYthdlRY/WJUQqD5VU8MByhfEkx8y
	cBkinbOUwQ4n1sDEYjWdu0hoIpdQsqZWou8wp5pSH01UJFMP17WymypQLLoF8RNk+RPEqBC30uN
	hVrydwsgZ6dHOVpXQpm7WWY/A6Xu+A4GfWaeR9XoTws3o9XsOOGfCcTa+82RvT0dM5HkFQ+SiSH
	u4pVzO+MW0hLvDzVW13xJ/S/jExKR7B4GFkpQMfy+LJ4xKxxK3IUrvWODtsOUijIvzQJOy98nQh
	nanZwAh9UR4gPM+OeeT3fMcKEjOUybSTqWoIHZF3MVREoIuX4Eu99CXFxstvse5xuWTYctC2l7t
	03Gv0DdWVF6X4pp3d3IQX0Hw7dBqA5IHaMH0yhRXzqvaCUZfAGN1kqTVjZ/rgtimNKRRPr1svrp
	9i93Tv1zmcBFq7KMJRLExFYUI7Zbqw3HvsETjhKhP3Z3k=
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20252955ad.44.1796809765503;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20252775ad.44.1796809765011;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0? ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm12630885ad.74.2026.12.09.01.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:49:24 -0800 (PST)
Message-ID: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Date: Wed, 9 Dec 2026 15:19:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8Iz9BxmtZPsR2jjX64U6D2cDibBIuOFA0LaFU3_-ATY_1796809766
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D84C61A0014
X-Stat-Signature: iwem3s93b9obyruurhqbu9w6g5wc7jh4
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796809768-726202
X-HE-Meta: U2FsdGVkX1/nC8/0TEGlIzBKqB456hEsb9b7lJXedsBbXwZIRzGYXotmFIpJXSjU6agWzrW6Jsa06NW5xZ+gC5dKm/rgG9l9XjG5UG7PJ6X7flZyV9ENexdPlm48DkDRMWPgLXfrpK5JUmpAybXog/fy5r6TnSr3B5t6ur0rfV2CKFU1O4u4p5S0o5UuA6ZZSfWMSh7GngHEyHXT94kgfE0asb3Abtk6Vu/ma/1/w78Wqstq4QmSfpD9UhtPKXg0vton7hqesns50qt98TS7SgSLFh4c3h4hx4Y3DLcRF9E75GCZ2n3uG4AJuIRim7U25TPu0CJokceLSOxYJstT1Hm7pJFp56f3jJNZR4lHX/d1cZvNQHYyVc0f9PdryJMaRovIdhznCnH5l3wap6x41y35RytYO+e/p38z3b7kPEC3RPhQrGURnJipU/9YfY/dteQq/Chdj34OBfKXaOJaLBFuMsP1QCuXND3vgyKxkCbxvaVJ3ysJsjkioQo6/wy75Suto4CG+vtjoT2m+9ed2fq1uWZWAQxOfUkGH5MoML9LCm+fn2nbbSKp2cH852D9+uF/+3zMX0xWzDJ2sP7K8p8ObNLMuLQ7AJB+9ba0DQD7/Fz+myEaKhtWSr/CSLt+EL7C0K5U7OsZzKlDdAIS9RiSypzvbN2v6tSlvlwbdmLO26kGthaNIUDkV+yxvrjWts/XNbAes3RruQ996sMPv47M5Na5m0vE6tUIqPlLtX1y1jVba5jMZk+az3BS/2gvxmkQDjJ9dpOOuOYNKAtt+j9HNvPZZIUKdFlkuJOni5QYN6XKSD1uw0U91LmT6PQeHpO1J17ewMA4TpjNW/c+mQrjcWLENm2dt2OAyKl4y36wfy8ua+ZnsjmbNcxPlgp4mQfrx4fQ7AqvnJShK1zDpCquQhOiuoUlN0nSy11VMF1wKxkJ9ho/ee0Nd4icTNcM6yAMyzgbqfbIL/UK61u
 LVRCyz1B
 isvWzpDjI20ynRZcbFs/t4GYj2SzH1mwjOhyWzFMuxhNz2waMb487ijHOy5loOVsLO3pMsB+nVG3KBKTuf581Y1G5w4HoSt3Sv3WwPrV5IhU+MhT0NYSOoI6cmsALWg5EIl7CRptrWiPBgNOZCw8ScjRw10llmvAeSVSAGS+RAzBneKW0AQaItOilhQzzIkdvWdFJOYwzcuco5JUfD29tDcZ5I2O02hzMydos1RoLB5RkBKSvEqa+h8LBthhLG0I2Hui3XV4L5Qy2+O0jaec7x69G1eqFS8FDmBzGjtO7Kh/OoqgxYEk/o/U9BtulsaS79uFIOQ68dNV5w5nijPUyyCQw81ouYyhTHpN3f8MbCodIpOsYF+04IA4jjosST1sf9e7slFJGZw2owwuf0x7vwPFN/I8oqLwGGAGOxv5mSsEEfj1WMMwVt30Rb9ZklwsI8WPFsl73e1UkgzrYXFolAZ0X4lZ7k50Ng2RdE/lRsXNkj+FQnQsDEUTcPKEOHiDrtj8CJALyJWS5p5Czt3/zqA2MdRUeFZJY5Ximjot+ocX/klx+iWL/Mbq/snmc9bPMAw7Rf51OH4zHQuFKz5BPpcggKQH6/FSrDOFMZvK3MPpZdPA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09/12/26 8:29 am, Chris Down wrote:
> early_memtest() writes its patterns over the free ranges in memblock.
> After a KHO kexec that isn't safe, because the memory that the previous
> kernel preserved is not reserved in memblock until kho_memory_init(),
> and the architectures that support KHO call early_memtest() from
> setup_arch(), long before that. So with memtest= on the command line,
> the preserved memory is overwritten before KHO has read any of it.
> 
> For example, on a 4G x86-64 guest, preserving a memfd through LUO and
> then kexecing with memtest=1 gives:
> 
>     KHO: found kexec handover data.
>     early_memtest: # of tests: 1
>       0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
>       [...]
>       0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
>     KHO: failed to get preserved memory map
>     WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
>     BUG: kernel NULL pointer dereference, address: 0000000000000000
The panic quoted in the changelog is a latent NULL deref in KHO's
error path, not a direct memtest fault. kho_memory_init_early() leaves
kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
free_area_init() then calls kho_bootmem_overlap(), which dereferences
kho_bootmem[i].

So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
NULL check in kho_bootmem_overlap() alone is not enough because it
leaves a stale count behind.


>     RIP: 0010:kho_bootmem_overlap+0x27/0x60
>     Kernel panic - not syncing: Attempted to kill the idle task!
> 
> One doesn't have to ask for a memory test across a live update to get
> here, since kexec --reuse-cmdline carries memtest= over from the running
> kernel.
> 
> To fix this, let's skip the test on a KHO boot.
> 
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  3 +++
>  mm/memtest.c                                    | 10 ++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..7159a96b81ed 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4054,6 +4054,9 @@ Kernel parameters
>  			fills the memory with this pattern, validates
>  			memory contents and reserves bad memory
>  			regions that are detected.
> +			Memtest is skipped after a KHO kexec, because
> +			it would overwrite the memory that the previous
> +			kernel preserved.
>  
>  	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
>  			Valid arguments: on, off
> diff --git a/mm/memtest.c b/mm/memtest.c
> index 520d41534cfa..1bdee49451bb 100644
> --- a/mm/memtest.c
> +++ b/mm/memtest.c
> @@ -2,6 +2,7 @@
>  #include <linux/kernel.h>
>  #include <linux/types.h>
>  #include <linux/init.h>
> +#include <linux/kexec_handover.h>
>  #include <linux/memblock.h>
>  #include <linux/seq_file.h>
>  
> @@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
>  	if (!memtest_pattern)
>  		return;
>  
> +	/*
> +	 * Memory that the previous kernel preserved is not reserved in memblock
> +	 * until kho_memory_init(), so it is still in the free ranges here.
> +	 */
> +	if (is_kho_boot()) {
> +		pr_warn("early_memtest: skipped on a KHO boot\n");
> +		return;
> +	}
> +
>  	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
>  	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
>  		idx = i % ARRAY_SIZE(patterns);
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2

-- 
Regards,
Mukesh Pilaniya


