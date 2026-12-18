Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6E0C606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fjyc/2O+
Received: by kanga.kvack.org (Postfix)
	id 769446B0657; Thu, 17 Dec 2026 21:31:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71A4C6B065A; Thu, 17 Dec 2026 21:31:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 657516B065B; Thu, 17 Dec 2026 21:31:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 43A186B0657
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:31:31 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B01D91405CB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:31:26 +0000 (UTC)
X-FDA: 85555527372.05.3935304
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	by imf26.hostedemail.com (Postfix) with ESMTP id 80675140011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:31:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Fjyc/2O+";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797561084;
	b=xC6bootK1s+4sjbIQCW9RQ6sVA2h+z5UVWK6uV8kux29jAVKz2Tj7ZH6HliXjE3wts2iFo
	bM7SbTgAy6bsMKvoeap1Dxddg1QkSXxSO2ncb1jdYRrYsXgb75hLlwl9/QDj5Ey0/NVMvZ
	VwO5/wJTyd9OrTCjvopBDR1lNlkiQu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797561084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w3NAg8oRIv79t0CU4PQNbfjj14SXsdAkRc5Cd6NSG3A=;
	b=DH3cH26530cv0K7Cdl5C9MTJqmKi56XqRWVL9n50sfkv56teXvTMZ2hn/rzPlUJOZojTsF
	RtHiTPmo8pOMnl9YJP/WMwkEOVR4CdVWga0SiOveu1iUSRoiIAzvb+Pm7zHPKsFUk+B7Zo
	SCr6yOl0EsdDsP+nLNFE6PYDXIR0XyI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Fjyc/2O+";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fYrj/4Rrnsuhi+xqKSx/74k0jKsP57VXKXZgbOI6Y8I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797561083; v=1; x=1798165883;
 b=Fjyc/2O+WrobwTive+ZG7k/lb9Kf2U6EwlJWK+TSls8KAWZZko0f7ZRjf920eITKCTuhhk+S
 KR5g+mpdc9JQM8zAxPmRkvrLKGpe+USB7SOSqREaSJlidOUQ+J+w45YDfC+zsRv0CeRc1HRCC0T
 yBzggEdZpmuxEguyk20TKP9A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f33f2ec763d50b80;
	Fri, 18 Dec 2026 02:31:22 +0000
X-Mizu-Trace-ID: f33f2ec763d50b80
X-Migadu-Flow: FLOW_OUT
Message-ID: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Date: Fri, 18 Dec 2026 10:31:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: zqrkogjkigaugdf8m8irdkbcn7cbn348
X-Rspamd-Queue-Id: 80675140011
X-HE-Tag: 1797561084-186646
X-HE-Meta: U2FsdGVkX18LDJLIwWhJuA8yC83AwFvBv7ZOlVnVeD75V6EcQsediTJ/8d5riKQQOBZSTFIcj51boFGnecaIilturN8rcHIOq5C49gKY9EOvaApH9uvh43ebofq5WFjCjf9b4VhGG+pNSlX//7+4339rd2rVR1/IbjKqdEJc45DKCaPKlWzhE+Z87pcr8s2qDQMfb522RTRpTiARcGOqF4k4fYniqMIQgrc5XOVbe4PlYPPXGC62ECOcxDR7RX8Yxl/Pp18ke8hX9S+Ntzn7Avoy7X2azKLXiqtc96MzGT2qU3jQUfD5/9jzHqiBO7/cqKBc8l8sQvPz0gg/uZ2hBqbCUsS3F1c7vbaaWQ0b2bdt+uZVYbJl9OxDAE1a+gcxAO7FY0280g3e4ykIJsLqxnJafGk2MZRepyNpBtCAeTLJ8ioTgYokWIzJgVanAB96BH6OpcQvbMxwn/BgPQk3tJK9qWGsyd2q4rdUiu2kGSY7+v2M7aVPump931v/QgZI6K5cs5FOX8SJHUNcpbizGYGrQ6XGFwftLYMZIg4n41x5gksPPt90ucKFthtrmK7aETYgIze5HnIr0brDoX7kHUq3JJ1ypK80TnT5W3relbkpMI6hqAkhePj5t2KLNILVTeEvp+FHN43oQ5IKctp+M3bIKZrcC//6PN8QSLumSOR23XsNv/WeyMhwBEOq+EBqJztOmpcHlnSPAc0JpMbXF3qBstz4nnDuR3lWImPa9qD8mNPDo2xVdXNSMeb+/CVhdnXVpammNEuv56IIzHK/z8bIX8z++efAT4mDVg/Z60OP6HrKaxsuKFFMpU3dMRxEbF9hXjRACsxPycMKTwxDCLKTmNqcJTSPJULaW5yubRdY6VPBHrM7LX+lXWofsBLc61miL8Z03jGESr5nLGf1LdR/pqSmdhrcEvSs+TRJUk786x49ODnX8LPDor4yXeY6/IRbz+kQfi+WbsWV0Fq
 Yv6bSW4T
 x0hKzC73Yb/d4gW0WirXi4dEditRIZvdoa1h4+VXLR0zxbewOmG85SZWn0amxRsTk5mnIn7Q2PLpSmFz8D2xjRCTwcP2pU9sNQaeDRLhGbX5WP+8w4uXoapHW83AIWKzF1UDxN2wLpx7Atldl98NWUNEu8B+gaQoeaprNBqRkNif1HvmHAlfoE0PSteDZ0hst1eb/6x3T6gsbdW2HuOeJRNcCc+ygwsIRk1LC73J8bK3BzJN0dV54oT8Kwx1jyS+xV/2UwXdfxxViA9XWddFBKq5edt2h/MDBImiZPjSraa1AT0ApJlxmDM5k8AjKjHlz+s726NAiGTMYI4TDErm4OgACpc2hLYqQKCL8FNJwln29fNs43uY7bMlTrRhyB0P3RJ4F5XrWioW545X/q6Rd+jN7EWGOuIPwlq869iYNTqmHybDAUCd3MWyD1+8RRuheh8XOwsa2P9vKQsF1Ibrd948sTyNPQICehNYTl8EcIaIMFTV5r8JlJoecQiuqiUGjmY8i+CgmXKNysdKdsm+COdrrZQDbHclpjY428df3GIltwLUjQzlIdam3+lHHZV1DHuxztTptjPiGlFXOyaR7ABJVWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=never;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
> 
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
> 
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/percpu.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 3a42265a79bf..60439d34040a 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -68,6 +68,7 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> +#include <linux/alloc_tag.h>
>  #include <linux/bitmap.h>
>  #include <linux/cpumask.h>
>  #include <linux/memblock.h>
> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  #ifdef NEED_PCPUOBJ_EXT
>  static inline bool need_pcpuobj_ext(void)
>  {
> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +	if (!mem_alloc_profiling_permanently_disabled())
>  		return true;
>  	if (!mem_cgroup_kmem_disabled())
>  		return true;

Maybe we can push this a bit further. That way when profiling is shut down,
we don't allocate the codetag_ref memory at all.

That said, this is a separate topic.

For this patch:
Reviewed-by: Hao Ge <hao.ge@linux.dev>

Thanks
Best Regards
Hao


