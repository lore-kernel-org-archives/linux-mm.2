Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6790A606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D9m4mhtS
Received: by kanga.kvack.org (Postfix)
	id 74A296B05B2; Wed,  2 Dec 2026 17:01:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FAB76B05B3; Wed,  2 Dec 2026 17:01:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C2216B05B4; Wed,  2 Dec 2026 17:01:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9051D6B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:01:41 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2471FA803D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:01:41 +0000 (UTC)
X-FDA: 85500415602.03.D32154D
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4ACD2180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:01:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D9m4mhtS;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf06.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248899;
	b=Mmhiuf3JWch2tZYAEIExC5DUl39x7PFcp+PA/vg6ERU3d7kdp1hFfKUfThISo/t8FH1seV
	XR+IaL3IzDOAKqoQzwOqrpeTEbFWnq1MX6X5/PPxpxD1V7g3LkEdPdLw4G9MeTYZsX7fkd
	8RfB/zVPAh+DTiKr2g1LXoWBoRVqtVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mlv0hHUb5y7s2cCtkP375Jh1VdPJpyjLS4KmTtw6GNc=;
	b=l1FXHqFUmvhAAMGEL59adi7Ymqv2MycTMbxMBN5Y2BB1sh6d4Rir7SQqKCd7qD1h6lQmoW
	ClvHtlqyvhBcLT2CwDok0DWwIQdIHqTzrQYjOjvpZSvYEHiUEFCaJBE5ZEnfaoqP0kKn5t
	wFgcjfZK6iKbrZw5zTM5a0ga1uk0b90=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D9m4mhtS;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf06.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248898; x=1827784898;
  h=message-id:date:mime-version:from:subject:to:cc:
   references:in-reply-to:content-transfer-encoding;
  bh=mlv0hHUb5y7s2cCtkP375Jh1VdPJpyjLS4KmTtw6GNc=;
  b=D9m4mhtSHnG1crJnBBe3zgw1CL2ti4eVA1KFGD6VSfp9Q3X3n5QzqAEC
   1sZgtvs+yu2TvMC2RE9fBsyRWY6hHg7yo9aBdqKxnDAQY+44nRB82SzJX
   7CqBvfp+dMnXXc1v/D7362Ke1LodPqRHzeuO0mJHGI+V1nn3cUP9tzJUH
   SW4J50/Zsjgo4KKy0L+oq4RTX0L172AxyGczjdQWo/j0OqqzGcr8pEIdT
   1rv+Cdq8hf1cAFHs/B1iaDgCgFwfo94BBXeY7gfju1PLoO437d/dj0U5X
   Of/FbOEKDrVgHK8DCVE0DY/P3Wb71DNTwupTEXVXUXh2fCmmivQiI38uI
   A==;
X-CSE-ConnectionGUID: sdrVY8+XR8SoaRlJAQ/gkw==
X-CSE-MsgGUID: cIUXCWCiS9q0z23B6+EF9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193415"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5193415"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:01:36 -0800
X-CSE-ConnectionGUID: JRvqLgTPSlyNyhtHTx+3mQ==
X-CSE-MsgGUID: K1YYIC4GRci9PSmbmGoyEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15284709"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:01:34 -0800
Message-ID: <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
Date: Wed, 2 Dec 2026 14:01:33 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Dave Hansen <dave.hansen@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 sashiko-reviews@lists.linux.dev, Russell King <linux@armlinux.org.uk>,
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
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <axB5fhoV2W9lZmZy@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: s7hfium4tyoj5djp8gmjienabuw78pro
X-Rspamd-Queue-Id: 4ACD2180005
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796248898-680765
X-HE-Meta: U2FsdGVkX19o36ClfxjdJFgaJ9aqsd8xfT5/5TxbjeZKhVSZ0BmhztTWdmhpPDQR5xTQVIJB3cRXDO5zSJfg9+EFGl2onTwOCgk9H8iIK0VpcrxnOphvbTXeaQkbTrje67p8/P1LXqO/iOZCfgCfbD6luj2oxrScIMjmMdgUZ6j5JbzX2CBuKGQvdUelCaByXtyAeNcuSemFzM7Jh3qhkjeZAQ6C8Z5JFROgLn+wgqs7Lq48qGYE+oEf+VjBKEboaULtrCfdWf1IOrlt56LbXldmdL40PdVaj4PN4hSjqysJvyKKmdHN0TdycBl7mAXjB70mWTt9PenCIOhmUvSGjAXXG7dA4uUX4vjWAmhwzM8DUm1iwDzkPtnylk/3/86LBgxl0ZdWkH0Bn/kgd9DrU813YFTRjubW9IrOK4PwRgr8LwGAfuQJdzt7tVAGPyH/VuvAfKsajGAwX3++aQgwCzM8C+XyyftVcvxlfaY2fpFtBjOq01veDq5qR3/rv15Kdhzp8+P32Vivq6mydssxL7Rj6TGkIyksmfqj1mFLS/awHXevXdZSPmR0vu5dcgJ8eAFJKbkEmgHeNn4tEohMtw3hyu++iR8rIEIAoNerX4tWUu1lXGqQ7ONXDa7Yn6QGxSJNkOopoFnapFLdiVLNHEiN2vqZTaxSfL98z8j7Krzz6tHfZqSxtn9V7bSLIWsf9HeB8ATZX5tjPHg2rdf2/CM+2PJu8oW/RZiQU+Tspkt9Q9vo/jQLMYCfGmgbyGqdt7l4iX4Ne7fQNYAfFm5U9eOgUTHVkGyefcpuXHDzULE5lyHeD6jL98f92XhzZGSGEsfs+UGRo6e2YmpD7xYnx3FSl4HqDTQJJDHUny31f/ZWKffGCqipBPucRPu4Emthh2ol7aBldYsMiTQ8EE6vRlJBkHTy363O7w32Io52fyx4ItmR+UyUwaCCVrx67gTlS/kCc/zMAA952yJpRNN
 7kzVunm9
 /688FSNnTo8fnAOaegsP3ZfBsFSJoZauSDKj1/sssGP1DV1+/8ZDLl3BckZZ4xGmdqsR0m1CPkKIWJfXqQ+LvpvVR4gkUA5388TpQNwb0tIWm4mXhF2bbSDUVxMg424jjR6ZhqbNNdQgMqZlYf7mLDJWKMsNCZaSYz9n6FCOti8vp80GGQF0dA99vEDQkwydcKCI73Yp7NCZyRTOg2Z4irxc6fGKK0BhNnBt+4ijurPS90sc6dExT2vDyY8hn3RGEz9DTRNVEXE0s8n75biLmWMZKQw+jVeT8KZKFUGx0if3m6euRriWtnwAzQOj0t5KVz8f/9v3OkEYTdLYd3r0gl1JDB0zckM2koUukxQIPgWwi/4GrqaARbXybo9RZV31Yqfyeb4LgUwXoHG41rMjyx88EU+xtLMLdSWEVP25IJ+QiFcM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:03, Yeoreum Yun wrote:
> +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> +                               cpa->numpages - cur_pages);
> +
> +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);

My LLM generated that too. It's a bit overly complicated for my taste
and doesn't use pud_addr_end(). I'm also not sure about the double
min_t()'s. Once the tail_end is calculated, can't the nr_pages just be
derived from _that_?

Does anyone *need* a fix for this? Can't it just be ignored for the
purposes of this set?

Aside: It's insane that this is only used by efi. <grumble> <grumble>



