Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74270606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdoMvUF9
Received: by kanga.kvack.org (Postfix)
	id 974C36B05FB; Wed,  2 Dec 2026 14:47:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9252E6B062A; Wed,  2 Dec 2026 14:47:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ED9B6B062B; Wed,  2 Dec 2026 14:47:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C37EC6B05FB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:47:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4B2641C3C35
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:47:04 +0000 (UTC)
X-FDA: 85500076368.12.32501BA
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf20.hostedemail.com (Postfix) with ESMTP id 527631C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:47:01 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=fdoMvUF9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240822;
	b=Otz5n7gYJ6IuJFjBtX8XNI53fddSul5EuPK4sx2EqmElsXnmIKGoTzVbtCNkeoskx00//S
	f1YgTfImjOHcFJgoxrVjzAGGJ2SFsG+APgqLgiOXdDQJhJb0IOGdyrm/Dxb4lklc56uC04
	1VFBaF6FQ55LIHVKWYdpsK7Dq+r68LM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240822;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bDlgUZ6pYmsqCM4bwIuyrvOreU99pttKPoIy2MimqkA=;
	b=q5o8cHWWFYDPYtXMrGQpH5FvFDAuEM5SJNPg4DS7wfBkNpMJuzjYKDp01iD+kM3qPUveIv
	Xk7rrYVmai94T7CvbulmTFrnZjcpI0+83+UaQumoydTQd6BxgclmhTsusHh5sC881Y8a8L
	nHsoG1tkGq2RpQlVddk0sFgP0RIw/T4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=fdoMvUF9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240821; x=1827776821;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=bDlgUZ6pYmsqCM4bwIuyrvOreU99pttKPoIy2MimqkA=;
  b=fdoMvUF9UbkUeXXIWnd2MOEzWJGHZxWPInz55i7MMgo2x5C/7EVY4Pd6
   tYFL7pusSAJv0lXOLasx3SWiGaXs+GTv6CD8NZjXbPDLn5p8E5Awe6+Fi
   wTixWE6UcTNTdeemAvhr0M6TI5dfHCEwW7urQoCggnt8q8O2/X8r0YkNw
   RKGhYjomX9siw8iUwANA9KlLQLQ/rWrvabMOpBScSjFk6Az6sYYLupD9N
   UGj4CHke+61g4eMCgq92gvwF8vO3MTNxsKZy8CorVd/+U238J1Oyb5DJz
   uLLai7HNNUUOf1GT/TAMDkFJcL6hkJUZ94Xo/MGSLUyadRwQisLcqGsAr
   Q==;
X-CSE-ConnectionGUID: /To9v1hxRoCHFbV0NJtBnw==
X-CSE-MsgGUID: iVdry1SfS22OAbr1e6AR0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5062092"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5062092"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:18:16 -0800
X-CSE-ConnectionGUID: LUQKmfeITDWkf3h7fS7c/Q==
X-CSE-MsgGUID: D18IzS6CTXmjE1ZusOBCaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13545111"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:18:14 -0800
Message-ID: <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
Date: Wed, 2 Dec 2026 11:18:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: Yeoreum Yun <yeoreum.yun@arm.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org, kvm@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <aw9DMRzXjaJmTGQQ@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: xhr3ojq3c67t3pu5k364jydu9df8sggn
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 527631C0004
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796240821-454922
X-HE-Meta: U2FsdGVkX19Fzbsk0snfctaUYd2j/iuj6NxofSvxVDPNMeClME16EAuKMQDV7LzUqIy61rXdR8xjEADEkW157Jf6No5MwO91jqUj8kbdxkIiCZa1dCPyHC/dP5U11nQglIRj4fMQNtS6BzzUOX8RkMPzCv6Uq4M4cK0cPqV6AwHm7X0Ubyv89OVP2gOm7ikWDZ6Ex0OBlYByJEGOhOCTi+yYR4QbNUBK1EQrE6mck6dJPWjQ2a0Tn80WsI2rvrkGulJjqwbYtTSeisVzL79q+W9F2nKS4laYdv5qhLAw4LH9ivq1wG5K7jByGqWQ9iClzB6YsgBgszju5LwsuXpvBK5jjsOLttJig/E7Bkwn+jK0JkdJo66eNzQKEeHVZb1QMgthIO+NymtTpgfp3xQjdnFBbDY4PH70Ui11xpGGUW1oKNf2zDQwt0y4Bhd2M+2yKE6mYpXHM1xGie3OgTkwcbRJBs707v7upLDUObdCpioETSa3P7zD3Os0exbPsQhatLyKJtYG6w/rj5QU7g8YhmKuoVTJuAQ+tMtpTU4YEHJfcKFqMVXD993Ahe1c+Lb2FaXkohzdlZEtKFI4hqRhoQVxTlqf3DN3QxeVxWl4oLD4j9HlCRcX/LSJ+d37lOiGkZsZmKjxI7hqizB9tsZj2AwsNgVVw3yjPLfO9M4LQdShBkHCWsywOvD4w8jZJwFR0cIOAiy5lcAR5oAz9Jg/meBPn6jhwFvB5aUbEDioIufJKcQsY458W/d8xPmAhV6F+qHtY83kN3WUdW4aWupuBbAiIBkNnmQREWsGUmwQEecPLmIkx7R2nxdOzBftrBZbs8t9mi1fVIGvV9FbH/okny1ZG5GqB1oOWBTTGWAndwwoGdrrW8UqOFhNlg0NDa/WD1iASpwrPb5Y6gqaPakXqW4CS6eMKIALVMf4CZaGKRJTqiu0bo9j64qk3S9RqfUJifpRpAX1lj62K3GgkXE
 3w5Wpie8
 Jxm12mTk/b6QSB0qIN2bzDoTMIU8CO8xLigRkoueCLeNWFvhA5XvNd8QR/WVCRdwukseZi4gUdggSd0OLZCCGSH0kbWNTZQRZYtfbPoSmpG6WZwKmrDoSKX2lgXYCYGzwoToY60XY1MY7aGOCDnS2va4uoh3wQVKTBRKsEWMvs30ZgMAs1GbBk6RMi8nvebhDBPHET73ny5KgbEn0X1ppQJghBoNncXkZeE1EV4UMNJ6CYlFIcHyoSq2HAzWZtyQlEk1tSRUXxJicw4mSyB5ZmmLhuRlYIFEf+jFjIIkAB8BJA9unHq3RM+w0MFDaeTsEmv6EzwBHe+0jVAkrNJRC2kNUcCzl/giKFHYM8uAKsec06/h6QP0V+SI/tnQ8KhfjIR824shvt10dHzW3VvPjZJn4cpMyp1un2+CbqHBJSwPd/ho=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 13:59, Yeoreum Yun wrote:
> Might below fix above issue?
> 
> @@ -1750,14 +1750,19 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
>         /* Map trailing leftover */
>         if (start < end) {
>                 long tmp;
> +               unsigned long tail_end;
> +               unsigned long nr_pages;
> 
>                 pud = pud_offset(p4d, start);
>                 if (pud_none(*pud))
>                         if (alloc_pmd_page(pud))
>                                 return -1;
> 
> -               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
> -                                  pud, pgprot);
> +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> +                                  cpa->numpages - cur_pages);
> +
> +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
>                 if (tmp < 0)
>                         return cur_pages;

I don't think that's the right fix.

This will stop populate_pmd() from crashing. But it still leaves a chunk
of the mapping empty. The logical error here is that this if() assumes a
<1GB area needs to be mapped. With no 1GB pages, it can be >1GB and
needs to be a loop, not an if().

I think populate_pmd() probably also needs some better sanity checking.

