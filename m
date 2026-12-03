Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F59E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rR/Zjhsr
Received: by kanga.kvack.org (Postfix)
	id BB4896B05B2; Thu,  3 Dec 2026 00:29:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B62F86B05B3; Thu,  3 Dec 2026 00:29:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9F2B6B05B6; Thu,  3 Dec 2026 00:29:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 88CF46B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0BF69A05D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:29:14 +0000 (UTC)
X-FDA: 85501543428.07.5F32D89
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id AF362140003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:29:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="rR/Zjhsr";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796275752;
	b=a/Oh0h/QFhNpaPu8axLGY8MRulOHLUIuSP60hI1KlKI7xCZKtl53Uusto/ueVhAmGA+Rsw
	0rthelhq9J5wj5OsdAs+at7gAiBxkHH/dNlHg85GHf8oobh/1Hf5XoTuhCm4YMMxssyL66
	OFf8DenYHIodOcoC+HPyFqrnzAhX+PM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796275752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=34hfzCVr7DRLl8DFdl1iTSUp3CPhOcq70j39lDAdx8E=;
	b=QStCEMfUMPZm2pfgQaBCRwzkmiL8M/GpBsG44mFDQKZ1DsI4AqQeCCNjs8TZVsuCa/PKFr
	906iy8sXJURyxk/VSG38NYLFAxOoJbi/jGa4oUFlgbg7XTcT5yB4RPSN16Rbe7eU12sLGW
	xTVuEhvHA/EbtoZ9HeVW+AFD67FDmts=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="rR/Zjhsr";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A5C121516;
	Wed,  2 Dec 2026 21:29:07 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 089EA3F632;
	Wed,  2 Dec 2026 21:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796275750; bh=fMMN443de4qilvmOLYvstDFboyqNtVbEXDv+Uiioujo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rR/ZjhsrxzFo68x4LhGISlKphmsQrOfPW6DT33mlZ5LRbR0DutJoVSYBNYHZw2OUZ
	 9BC/+iCw/WlJjukvATXm45px7uxPwqi3aArXEjyfF6WJ835ko+xDzItgZnlb0/VC1M
	 MdKDiqx61eueL0+T73ww8h7NnxJLgNnclXeyqEZk=
Message-ID: <3906ecb0-f548-4695-b024-23a235ee3ce9@arm.com>
Date: Thu, 3 Dec 2026 10:59:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
To: Ye Liu <ye.liu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <liuye@kylinos.cn>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-1-6ebde19040f4@linux.dev>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-1-6ebde19040f4@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gresrpe71kk4nkx6de69kkw5mx7sscui
X-Rspamd-Queue-Id: AF362140003
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796275751-217403
X-HE-Meta: U2FsdGVkX18c8oMtAldh90gfXBH6fW7Ih7NlZ0yRUcgP8boCkGJhlybX5dXQU9LfLeYh4Qk9wJ/LGiJeSiiD92InrSJrAlB/1sy2m+mXGvk7m4uR7uhZVrBAOama95+84YpMrGLhB8dsl87lAkkxzlmk/YxR/OXH3aYMGzK9N6hpnBJ4dyxwwYoTFX3Y1IwtQQC+qAMdijhgd61BX32XFMBREws8gSvFuihXIB3tpuTZ4AI2tOAVA+6KsT9qx2/WZmyPCkPcdcUb/fhVXBvTUgpM5PnDAB8yCjnqi3xOBzEz8rNb2JS6r79bPMpYe7xzXSHZVrGUfQdazCvmg38LSm1TbNAWdaxWuBN9jY7FZR+k4XGV7+SSQz5TYcb0l7CturxeaBc7uHbgBzdAkYf10tnD1vjeIIBpgaT3FE3adWJFHbWRzftDt72tn/JWetP6OSlUv3jFysShoV3DT6Dc4mfdkPGPxpfBPidxPVXHMOeOl4TM4l3VFhkxEndwfqhy/+L9P/y8xtgIyFvLSNKP8G944xGRacPrAB/EAP1h1iOU9CtCLK9uXkM1RSbgEKHjnPtkHupra/CUcfNmsOUYGc07O6LgnsKNIcTzQH+PPW4l1ey/iORiwllQI8/mNdZi2wKZ188KpmAWGhalQTmN/oT/You1EP63c79M6cxAZNi2MNLVp9bnY3+K/Ip6bJiQVvNaE/GVyWrRy9NOs0LogUjxxSdYD19UaYf+zepGpS5Fifl0Jzf9zoADZftAmtFYWYzHdBeP7ymdb4SdMNvOtptHLJeKk7GyGwWyPLwt+Ui+HBCtc6LI9jXeVaMvdx06R9+fA6ny5ZhhpTyNjqqikpL3Jo0f7sDp/bL4frw+RVBvlrVS9B1BLS2S9V7cg/n62MJCMLWawbDCu0OQxIwc0duRLQbvL9Z8o52i87ch+0x3LDfS58NTU3DCk1XJRN+xwYMlLEgJpjMTK61nWME
 VCWi/ccQ
 PbRJZ5uHJnTpjwuGBJpxHJA6tlsXSsNo1f50Q7ZJ/jZWK7PPVwEQapcTt4WLVd5FOiHWt6oi6nrtvrF0mglNwN95JR8Fr2ghvHKG68tHpt1TvaNq1C07pUAAl8dZMhn1h+kcC6y0oxEHbSCLtCad5QUSEYBMEd6zlP1CdOsJp4qHrp+cs9IE8UhXBoMbR7GS3bKFWdMVH9SI0jp8i3FkZ+kDYrhIZ+FADEzAWP1pfUD7SZmI5XPmakzUJBDsN0fse95O0wZgXXWIvK5eAMDwkf2qtcidZja5GxsV/kn27ZdSrAlohSgpMMirxWNJsu8tKf8SeoulY0WzdVunRKuZ5iCHQBlOey9imDDLCTwEofSNuiwjdmomgBSmS5LoGCGlsnu8DldyQmAle/Uj+RwUfYrHjXxmWuUsoSPjfAwTKu6AJdGx2xlYHojyeWXWeZbdVaYqzqPeY+LHwbI/+a6GmdV0sn0xXEOuPc5GHzvNR1LSsO1478F/lCgxCkrBvwK4vNIwUvHcOun2UP0tUZ5bOlBDxwPYmKBitrsbHDGC0w8kIVL5N0ITLb/7XcA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03/12/26 6:52 am, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> Replace open-coded & ~(align - 1) with the standard ALIGN_DOWN()
> macro, matching the existing ALIGN() usage on the adjacent
> vmalloc_start line. No functional change.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>

Might as well do for addr_to_vb_idx()? Also could you confirm whether
VMAP_BLOCK_SIZE is always a power of 2?


>  mm/vmalloc.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index ee722162da7c..56f0bfc3147c 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -5166,13 +5166,13 @@ pvm_find_va_enclose_addr(unsigned long addr)
>  static unsigned long
>  pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
>  {
> -	unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
> +	unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
>  	unsigned long addr;
>  
>  	if (likely(*va)) {
>  		list_for_each_entry_from_reverse((*va),
>  				&free_vmap_area_list, list) {
> -			addr = min((*va)->va_end & ~(align - 1), vmalloc_end);
> +			addr = min(ALIGN_DOWN((*va)->va_end, align), vmalloc_end);
>  			if ((*va)->va_start < addr)
>  				return addr;
>  		}
> @@ -5211,7 +5211,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
>  				     size_t align, gfp_t gfp)
>  {
>  	const unsigned long vmalloc_start = ALIGN(VMALLOC_START, align);
> -	const unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
> +	const unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
>  	struct vmap_area **vas, *va;
>  	struct vm_struct **vms;
>  	int area, area2, last_area, term_area;
> 


