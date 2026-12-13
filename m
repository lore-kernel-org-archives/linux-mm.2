Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EFB0606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFN+3sm4
Received: by kanga.kvack.org (Postfix)
	id BBDFE6B05B4; Sun, 13 Dec 2026 18:40:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6D836B05B5; Sun, 13 Dec 2026 18:40:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAA596B05B6; Sun, 13 Dec 2026 18:40:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7ABC06B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:40:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CFF5D1C3E48
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:53 +0000 (UTC)
X-FDA: 85540582386.23.5C7592C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2EC831A000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JFN+3sm4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797205252;
	b=tJ7+Zaj/F49qPSX/HiDsntdK3yjhRLWbgKs3N2BRMwGuOREXZt5r4+edrb8Bfj+6DcVol6
	QzWyrJAceQLoVqW456cLmvFLhFLKgHJTQ1rt5XEiubNywx4+N3j1rXRkoO552QH1XUuwe7
	lzdJ1Hykyb1ql9BgnW163AnLqT9OfHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797205252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=frRVHmS10WbRIzfNgKW4Q0SOUBFPe70Ipo7wkYSbKxc=;
	b=An+8+v+HmQYniZ9jHrXTrkso7+LPcm04WCwZIiJM6Yd0G0mO0y7OzNzm5KuqTMya5W0DIh
	yCKd9z4tHIzDgJ77HjxTbsmizv9F7kbONh09Gro/LeO/hhk0MsEtQ9at842RC+4Gkvbh+u
	P5th5sr1YQNlKkzwWGu4MqcYP0Zr908=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JFN+3sm4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7604F400EB;
	Sun, 13 Dec 2026 23:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1648A1F00936;
	Sun, 13 Dec 2026 23:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205251;
	bh=frRVHmS10WbRIzfNgKW4Q0SOUBFPe70Ipo7wkYSbKxc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=JFN+3sm45zRwqQY80LGuKgzhadh1pXQaJ4BjXUhYqT++HZjpVln+oJUG4mJgOmexm
	 b4JKyIwUxTyzhzFohhjVo34mvDpbT4pRnE8hcuILUxuNRdegj+ILCuu7BcM3y7jkub
	 uRKVp1zKXaadl34sRTm+J9Gdf1paI301KDLdozHZvWNmSEdTAe1unCADj6GP5mNtJZ
	 zClv5Xy3ziZlW8/iXRoplxiAXs9yyAd/Wl8Cs1H/5X9DyyTPr1Bw2QVHa7sJJv79JH
	 tevivdU7lLEln1y+JDUmIJKdwJHQmBuIPVoesGKkNOLqwSEscc8Y2TkvKtHjz+SD5l
	 8oCTAxUYO1vNQ==
Content-Type: multipart/mixed; boundary="===============5999653936722224670=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <353ba4914f38e41d37154dfc248dd13af47dc81a53aae8c43a515584613fe92f@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 1/4] kasan: support shared vmalloc shadow pages
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:48 +0000 (UTC)
X-Stat-Signature: kanpu7c8d9qypa91eejzcnuytitaqz7o
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2EC831A000D
X-HE-Tag: 1797205252-251774
X-HE-Meta: U2FsdGVkX1+DuLErpj4bXQIq06Hgj0A1vmy57UAFsR5W2pa4l3nt5L9JBOJkvEIaVqpSCjW+gM6/DCVOeOf1W/1b383Mr8ScGppbAvY7HnTboGzuXbfHIWzgVOOU6Nk7Wfo1X0y928lMkeT4qlwxirNmRdHMSq2wEviPOwZtq7Uo7gLFEi1kNH4LaJKFqKfxt4D9aT1vZe8fW2GVVWVtxEmB4Uka5mKpC1f+wOIL/JNbIpfI4752Ef0eyeLq60oJmWlPDMdGZrdl2rmJ7yIqeJ/YDyTDIL13gMkIE6WV0BXeIgwfdytL7NY3RWVz7LYQB0SKAGlb3d64wUjmGBflMeoggOD11QWFA36/mF6bh4hCEpbx116hePXq1vonAInBJx+4p5uU+6OaGBxprPllSaaSyZ15v4PwpnSrz7u6le/e6HPt5WSqbK0mkf7JsnoBTcDLLk4mEYWCUqMYSy0qehmi+rBp3EB5o8HOQuWa2RT942o5C4LhF9OcIR+nor05B2ZCB15HHADDf6Qq3I9ny7rFCLifuFA1W02j4ggsFXqPdxVhQWqX/u+yB8tM7p3Zr4QLANyj/JZqgdlH5j7wIPSD2AnEskB6lu5iUaoso4T+PynhsVB6FRIspPTUp80LmU8k/o/1DBtY9OttSeXvBLPdJAVJ2cLN92jO3T0lcJkmaiyiZTykwaxCY8a/5KsxIYbeSebC2ZtAQstevVSAj+GMzvAu2ROASCp6N07TKpvBVdkAZq/gWNBWu+RuAOhxVODVY3oa2QhYpdbKwGrqTrEZoNnvV9TuCE6vEzVbi8e30u4uBkk7OxPvT/ZicnxDQmPr8f2AFJ7vcGveH6Udyz9gStQuYCfsDyS8XSeAadcTYgoWr61tRTFVZYiQgP6QJoqLjrMFmntdtwbSZqe0WhmX3J/X9rtZ1VonwC+yyPAQ/NQ38/Gsr14EjZH6NaMWQ4LMyT2VJdMaXJl02XM
 2L2A+6Q+
 ZckjT1Jiz/5lzaxHNYMDiZImD+qT2p0hA9+wFdHMYdaJN//MxGz03uOqyLoVsvyePQk/aPM3JolPZtzOXuq3xYLyQpoAwEQrin/SBHT/k7RLo8qH0cOJKgqSHELbyvwYWwt/FwXM1jpzSulC84WTJK8Nuc6CHP09ZqH5ThSksDKQ/Lg7M/AFN4mHRqX2QBEV7ZGbPvITNAOFZ3DLFpe6ksGDzB7ufRSXNwyinApsd73Bw//6ujh0fbnXKDAB21xd6ghzsSg2tFDybapVTJKx9ZgSE4EOIe60OLtOE5qNPrm/3WlruCTrTvV47xoeqa0I6f53rppzUpcoT8Ou+qYDq3FxWI62ub5j9urtoJ9lO4WFF6BsQV0zVJUSB5C9vLmfVD5oU1uXsyr4vlixe68CXtZ9bYLHS1kcytrIWEmQ9R/jOiA1lJYtkhsOUH6f6bmRFhluwfAXaP2tXKWczFudqjwObGEtR8Lc62Y5lVmyn+TVYuOSxhue5kfeVTr9uGdW+SouRiZhdXyQKCCizBzeo2N8ejZ+N/AewUz7vWWq4gN9sy3bZL7pjbcbNe9Skce9vcWAwiDGcA14ZUZ6BIFh+j7A7LaUI92Z0HS7bVqju9d7WBHHOeXMVnBUR8IeuCld9SVxduaOfdL4oTgCsqOPGWdkSl6GIDMz0kN/oPCDtiJ7tIkjismZKRn/FgeKHNGDxq+pzTlvkqLrVAvPPu2CI9C6bOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5999653936722224670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> kasan: support shared vmalloc shadow pages

TL;DR: Nit only: the address-wrap checks in kasan_vmalloc_shared_interior()
may be unnecessary for vmalloc/module addresses, along with the unused 'end'
variable; they could possibly be removed.

> diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
> index d286e0a04543..d2781e540591 100644
> --- a/mm/kasan/shadow.c
> +++ b/mm/kasan/shadow.c

[ ... ]

> @@ -480,14 +487,198 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,

[ ... ]

> +static bool kasan_vmalloc_shared_interior(unsigned long addr,
> +					  unsigned long size,
> +					  unsigned long requested_size,
> +					  unsigned long *shared_start,
> +					  unsigned long *shared_end)
> +{
> +	unsigned long end, req_end, start;
> +
> +	if (!requested_size || requested_size > size)
> +		return false;
> +
> +	if (check_add_overflow(addr, size, &end))
> +		return false;
> +
> +	req_end = addr + requested_size;
> +	start = ALIGN(addr, KASAN_MEMORY_PER_SHADOW_PAGE);
> +	if (start < addr)
> +		return false;

This isn't a bug, but can these two wrap checks fail for a vmalloc or
module address?

All three callers run is_vmalloc_or_module_addr() on addr first, and the
sizes come from alloc_vmap_area() or the vm_struct.  The neighbouring
__kasan_populate_vmalloc() and __kasan_release_vmalloc() do the same
addr + size and ALIGN() arithmetic without wrap checks.

If they cannot fail, could they go, along with the 'end' variable that
is never read after check_add_overflow()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============5999653936722224670==--

