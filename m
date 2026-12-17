Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10907606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWrJDp6l
Received: by kanga.kvack.org (Postfix)
	id 8DE036B05B4; Thu, 17 Dec 2026 10:02:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AED56B05B5; Thu, 17 Dec 2026 10:02:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C50F6B05B6; Thu, 17 Dec 2026 10:02:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1EE016B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:02:29 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BA83240316
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:02:28 +0000 (UTC)
X-FDA: 85553791176.17.517A637
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	by imf18.hostedemail.com (Postfix) with ESMTP id 233E01C0023
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:02:25 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QWrJDp6l;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797519746;
	b=46QE6J+EwAm/BxvNJHRIQ8oWvwTFDgC25XmIf7eyLpsD7rY+Q6gUIGMqKQ+qr7GY6VetLh
	CEn6YBHnf/4rQVeW7/pFjoOgOvl8CHUPzNSoJ7AeiDFP4t1XDTReUdyp2yGNlum2xaZvYV
	GGWk4cATDAQTik2bzmdb7mnEq3gPv98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797519746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8JCc5UfZAjLgwriJMAdM6VTY6nJDb/JOzjnE4Ctw8bA=;
	b=UyAFbO7FIx7cZVjxerC+BVkrVID54p2E/0HVK0S+q2bojYPkWnUbHf3go5jZJ7xBjKBPIe
	wXlNa+htufNYkIRMIIb+njXjo4z8DHoCVdAEfqQeRmr5GZD72e03L5+BVXAmTUCP9hB3BU
	22oFaCUPPqSNbfRAnM2Q2IkyKFy2qBk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QWrJDp6l;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797519747; x=1829055747;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8JCc5UfZAjLgwriJMAdM6VTY6nJDb/JOzjnE4Ctw8bA=;
  b=QWrJDp6l5vdEyDVXUJg05fyNudcmTs5sw64UC2BYOaQCQt1or1Rxi6tU
   byz28ympe27+p5s8wL0FhUzbAknSHcLTBPr1mTGVXRdCP6J2YsuvBclCF
   dDWlRqWwRIzIBAcXHKd2dSqasfVGYJBQML001GBKY71H3mZ+UD+OvNPtN
   /hoMiVX8HbvQi3+RI1IJPxt7ByccxIU5BWYOH1SeLW6NXCR4vlZwxsysP
   uaVF2+Yoz/hmHSCjMgkoGC60cZPFD/vjJaAsy3jS5pFwP0Qvnqb/YPMVm
   1cs4e1Vof0HQstdy0GNHpEGd14YumrladMZBxci5hGGGGrFrogpGBr6p0
   A==;
X-CSE-ConnectionGUID: pJ8tt21lTHqaqcov9McJVw==
X-CSE-MsgGUID: 048MbdF3RpmrNi93OflcBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6652259"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6652259"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:02:25 -0800
X-CSE-ConnectionGUID: sdmw4XRARfS9qCIh36f8TQ==
X-CSE-MsgGUID: XtLZENp4SlCW4CTyLSEvlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17464906"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.110.135]) ([10.125.110.135])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:02:12 -0800
Message-ID: <ee8e937d-67da-412b-be70-36fe6913d205@intel.com>
Date: Thu, 17 Dec 2026 07:02:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 1/5] mm: thp: add PARTIAL_THP base operation and
 configuration
To: Olice Zou <zoucaox@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, David Hildenbrand <david@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dmuccpm4h8ajon7fkchug3fhm4nhsmmh
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 233E01C0023
X-Rspamd-Server: rspam07
X-HE-Tag: 1797519745-33273
X-HE-Meta: U2FsdGVkX1+V/ygPH3ZOi4jjFZ5Cqb+gLKmpM+oM45nMtghUvwN3GR70XJSWNs11vTrSPlKa3je1wn55NO0VAq9IJUpM87V6snUTZVeldn3GhyEJx2MpDI6uDyWKVlNmGQC8WGTe+4M9Q4uLnSnkx/v5TXuYeAcAPCDgdiR9CndjKlM/RKXf1B9Nz6cfH3CQMY5kYrg5EzC1VyfCTxe7HsVkI9V1u7nZKGJYbUxXV81kGYCL8Wh1VMaPagGOYDwxq2G43p24sG7185yR3CxK984yVySN9hHWMfy1x3kW/rcY8EDugnYnM53lyto2H5NQRpmWT0C6J6Hg0jFbbgyR/h+zkzzVKN0Kw8s6ZsoQaw3p07saKPqJUOHGIigYudmaQ5k1mGN2FfFH/odUQCzDLS/l3EtIVxrX4JeX/UeXGnyNBRxAOLptASwJecuYLwOYDsUdpU8wbg4RGqEfVuebrsK9ap/l/hjbgVuHaVcmiLPguC9wtKPkI9OK6g+FsnCJjMuxggk7akcbRM/RkVeK9Gi0Jr5Sj+nGXCscpiodj5HMmabldunP8Nn5t8CCUjUSMd2dhk95RX0Ii8sM30G3/CGgkV4Wn1s+ZZyKOgXYuNj9zuQYLEgzKEW7rpzvsdTjsEPKM/U2gkHJZWXyZvlh7LYLdnmh+euzDw/0qzq8jvtodaVyLMgsqkm0UGpWaFB4BztKmJo8qNaXVLPa2QCEZddsx0Vx90bXUldJ0xNKntnt1VWTYQogjxHlfpHMxrgIPbAiomfE+AJLwlJpaU0gRAY8Ogj2Zgd/0EB2hC4AP3wmTeV/4JXhTtJdrEwUoYXetFVlVYpEX3KWTP1GszIxdgX4NMuo1Jd9mbX3Ci9/7Fj5kpNgMUYz921q+boU4yeUhimx7KHP38ipwEzJ8ZmtAY47AwU4yFdzCRDK3wMwqPVJWVqlqX/DCbA/yqXSzoQqdmmeBKcXChvF7rBJSxz
 k98IToWb
 Ji2q8000f4tt63//lPHRtX05CnyeaHe7frDShSDmHLozKZejDYDBwJaoJQp6bNtsGL+add2B/Mj2/diaU1wwU/T8HnbkOkAE0VgxCyrh13+kxZQTJoLcYju/rCdJGGnMXd9lGokBk+B+5QJ029+OYAwjQ3hLAosh3e8kITLgILXE8tfHn4096xDtwGm3wLEeP1xZU9gmVyiRQsl8lZXQ1X/debFjKbZkx2qr946/2k6n5Yv1/g4aJc/XaG8eEUfdLFFdMBnIMWGEfxN1uIZcUplzUuTB72unlgXUCpsb5H52XosQqPRfuvABslWGVqD83nRhbNOTsFHUtb+Yc0SizjR+sB8gBU+I94TALhu6DLSQTrh9FvVoZqKhlyeomxlLqPME5taDyPnZr8VSNZrblJHOrO2TIHKf8aPKKAZo4K/ikfc6gV7Gu4XidTp5jGuDcTA9Ml/Jn5GEs/y28vlcRpeKBouMVgymArDxi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 04:17, Olice Zou wrote:
>  static inline int pmd_bad(pmd_t pmd)
>  {
> +#ifdef CONFIG_PARTIAL_THP
> +	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED |  _PAGE_PARTIAL_THP)) !=
> +#else
>  	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED)) !=
> +#endif
>  	       (_KERNPG_TABLE & ~_PAGE_ACCESSED);
>  }

No thanks. It's a NAK from me on the x86 side here.

