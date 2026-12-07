Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB579606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILlqyowJ
Received: by kanga.kvack.org (Postfix)
	id 009CF6B05B4; Mon,  7 Dec 2026 13:11:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F24B36B05B8; Mon,  7 Dec 2026 13:11:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E12ED6B05B9; Mon,  7 Dec 2026 13:11:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A6AC6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:11:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0AD3880A5D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:11:39 +0000 (UTC)
X-FDA: 85517979918.28.2A7ADE2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 33E2D40006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:11:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ILlqyowJ;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667097;
	b=b4vQXWco54mIlzK8H44qp6DScSoZXG5KAbJNtbfVKtspRbOfbQOaVKus0JKEEiOFGUIeFd
	7aSR7qEftaB9Iud3TTQbJGsM2hG1JJoQOmTyG/8o56ljxVP0FPMhf3eEStWBE9beN52mMm
	IC6X9ltGpEmeSVE4nIO7twHVvVwEYEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pe2tKswntKMFQEGKltWrSewfyNrkKsiZ4kPlg+TN3Yo=;
	b=MgAlrxgqdzGJam0n4z3A6mK4xubQoTZkil4tdl1/khWSsU31IwlbPEc65Ya4ZDSsYX+pJk
	o4Px1EXUC4YHJ31lMyUTzhv1MELRG4EmIFuc44g1IhIC53TCs1K9MsgNNAwFaYcKCT4TX1
	7r6sCuCUpaPhAxRLasW6/8HaehCx0QA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ILlqyowJ;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B936447FE;
	Mon,  7 Dec 2026 18:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5179E1F00936;
	Mon,  7 Dec 2026 18:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667096;
	bh=pe2tKswntKMFQEGKltWrSewfyNrkKsiZ4kPlg+TN3Yo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ILlqyowJ+p9PL1QYTny4W4VkdpLBnGmu7TeE1xuL4OQ3+lufI9BX/YBrLMJYNgf9G
	 pT0yRy/khMsXoND+Z+0Xmmc3y95wPUgCYCljCPQnVulRKzbPMyjpqoH37utVp8bkfX
	 p8rImUsOdy3yuUxELpAoWDq8r6Hf+b3enzIaNJcGpBW2bwYF0jLVvpivuuVWf7/Vvc
	 PKGOhthHyFQhJasJP+PaxZy9Cptj+ZBGw+GbOfo4FKP4UmbzZa1Oa8Id+4i+4T720d
	 R0MFLK5yR3+xrGBgQW8/vRBhTSH4OoPfkf+W6D+hPmbl84oC9M+qVZJAb7448myIgC
	 +Y3/8a4/fFv+w==
Message-ID: <af2e0283-bb7a-43cf-814f-b8d1f3eae247@kernel.org>
Date: Mon, 7 Dec 2026 19:11:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/gup: fault in ranges that start at address 0
To: Hengyu Liang <hengyul@cs.unc.edu>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261207171526.1621748-1-hengyul@cs.unc.edu>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261207171526.1621748-1-hengyul@cs.unc.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 33E2D40006
X-Rspam-User:
X-Stat-Signature: bx6kd5fko75fwjfy8ioxxsukko6jc19b
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796667097-246318
X-HE-Meta: U2FsdGVkX1/H1m2olBLMyD08tlS9l468DM5/soJc5NuLcpcLwQZVTRk/o6eU2D1WKIhPmFV2tqUrcakZQbLxx1/wl1yQU+HlaZOs84+mFOqqVVDK2hNDu6Qjyl8lce3+9cTVH9bjmmiFF6uHIE4Xz72kJlOKwleyIPlapfGrFrcW2AwwBWj/oSbjyualgpSiwQHiosF5EbqER6tVcyv+5lZfxd+kGthdK/BNExT3ic3DCMne4VZyS6XUPmSlPvmkAZBIbXdsnCW99X4jXtJvWjIQJ4ArDjJuJbaSvF2NQ5oaKiyUnR+COdbKo52zp1q0sZ2qgIkjLP9bOebrCj1pLHdB+WhjOoQfVd3T7nQoF4D82TVD/MWIbOr6y7dM8lI8dxcRCVyUOzRYGpNF/shhK6VjK4KggvoMKvO3JYoXv4+a0EpsjcG0zYxvZ/pOtoYVkR59CSHGEIjLv/Yh0pSsgu/AQr4qocDEy4Q2TJR3WFEqvqmecXO/ftPhpWDXeoOQs2QAXhSXd4LkLVJ4/vK5W2WQtpBGOUX2V7LKMzf8BUcA86w1T4Lu0orW8ac43CngGNnxstRSGLQ2R/+uNRLV2XEPxcAVPmuAUfvPzSmiIYgxZPmg2ms4A7z3YWidM5r3k9QQZtTUZ2U7JSFTfYAlw0/faX9AU/HF/bmT/SxeyD26vMBhDNWT1Ppd2jchpLpCOs2HoibH+YUNxCMDQ4xlDhlrnPphkCCHnuCmH4WY2vnG1VrD0Ycwk6zr5gmw2n8WALRw4W6cfLgJ46arKREwGWqJjGMWfbNeXPZSt6ITOWsyNTq0iKF+CrlpOnTEz2qESnfScqlh6XHkhrbJ3iaQcHHDYcL9MF90k/dylo6arNdPGesllWdpgKTfqnm7H82dunq1/UoG3jlqxJ26K7vxVECLoYVD+RBeRpCFFA3RT5tiK0MWVgAzi7V0yov45EmndD8rjgmcnH7zYTjC9Gk
 +g1J5JCA
 BO9Plw3/zXOCL/l4BrcY6yMeu6bn7N/OqiW6vwMtqGszLw/L0jhXGKSjMWAELHpAn6FXHMTM+2hrWMl2QViUoz44m2lhYbOBy9UGMKCWkC8MMqUM3bnH2lFhviN54FDbEbD6CFOOaw66B5e+8DqZ/TJ9Hq1pijdhEXt97GpgKivjv4CYTEfUV/mdVrdRxp3k/l8vEM4elaVR8gaF827GYd3WX2rwokVNTz4mhZmwz0BxSmUgGmyiylSStECaCxLGNi79mPTh3EPlkoki7vvA3ZOBDMPFTony8O3rWeASkmAEBxtMrF0Cq520W2SOd9gZfX7icjt8dat49lT4MWroImWf5CFyMVWB5NBLkArtUf/S57ujD/8gWGTxiMQmP7WvGAyRQyaNG0oKatQtgccPzThLg0x8rq9QUxkYPwo6ySccXQeGeYfgXpOwyd/U9H6F8zKSVrX/WFnhLWleWI7vWoEiYKS/w9wsQVci9k/Df4k8vrzpaLEXGUObFNnFq30AO0DYfa5/qk02kKTZjYV7wdQneOI4ragMX0bL/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 18:15, Hengyu Liang wrote:
> Commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
> functions") made the loops of fault_in_readable(), fault_in_writeable()
> and fault_in_safe_writeable() stop when the current address is 0, to
> detect an overflow.
> 
> However, the loops then do not run at all for a range that starts at
> address 0, and the functions report that nothing was faulted in. As of
> now, a write() from a buffer at address 0 fails with EFAULT when the
> page is mapped but not present yet. Mapping address 0 is uncommon today,
> and usually only root can do it, because of vm.mmap_min_addr.
> 
> The issue can be reproduced with this program, run as root:
> 
>     #include <fcntl.h>
>     #include <stdio.h>
>     #include <sys/mman.h>
>     #include <unistd.h>
> 
>     int main(void)
>     {
>             int fd = open("file", O_WRONLY | O_CREAT, 0644);
> 
>             mmap(NULL, 4096, PROT_READ | PROT_WRITE,
>                  MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
>             printf("%zd\n", write(fd, NULL, 7));
>             return 0;
>     }
> 
> Before commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
> functions"), the result is:
> 
>     7
> 
> After that commit, the result is:
> 
>     -1
> 
> With this patch, the result is the same as before that commit.
> 
> This patch computes the page-aligned end of the range first, 0 if the
> range reaches the top of the address space, and runs the loops until the
> current address reaches it, like before that commit.
> 
> Fixes: a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx() functions")
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---

We could have had a helper to centralize the new handling instead of repeating
it three times, but to me that's still ok.


Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

