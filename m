Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8801606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W0XygYRy
Received: by kanga.kvack.org (Postfix)
	id 0368C6B05B7; Thu,  3 Dec 2026 11:57:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F28E56B05BA; Thu,  3 Dec 2026 11:57:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF0546B05BE; Thu,  3 Dec 2026 11:57:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC37D6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:57:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 53A92405EC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:57:08 +0000 (UTC)
X-FDA: 85503276936.04.D7BC142
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	by imf07.hostedemail.com (Postfix) with ESMTP id A827D40007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:57:04 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=W0XygYRy;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317026;
	b=Veoyhelabl15Ye5zhD6Ebn4AHgjPbtE8gViLrj4EQoOd86M9JZ+SA/YT7/2uAwDfd03Z9H
	VBkKByaTqaenLZHvskdKugy2tCaTd2BunYm4CjDqytIq8BDV/O1Roby9DKr8FqqpX6ssQ9
	AbK0MXrXsug4IxhA4m7KBosNlnaSqtc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/jZWmag5CMNXfBDNdT02d4wZXqdvSUFQlx/sy3S/VEA=;
	b=nWp5bsWbUsxiqcFUSrj/NcN1BPFMUzEL1SYDpP31/XC+fF5nny0EJXYSSHE4T+7j9Yv1zw
	uiDn8265RohwGoIvPHj37PaaHJ7LjmqSAPAWEJW1Z1u2TvE1Y9w9MTmrHoJvL71QJ60l3o
	Sk3XOZT1P2144hSNeySIJ9ONwYJzpBM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=W0XygYRy;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317025; x=1827853025;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/jZWmag5CMNXfBDNdT02d4wZXqdvSUFQlx/sy3S/VEA=;
  b=W0XygYRy7Ke3HFvqwcOm+x4bKs3Mxb0H1qtJ4Uv6spC6rSc1jOYWKJCs
   dWkaKjEFS6xX3GGQlc+prwxpxah22Ctlv42E4CutWSwiXYuerfkW/Cxk5
   FAU2QDRU2/adl4dnLpNuVsFbArCPYXCtoM7d+G9hxAt1V80I25QDjQ8ZN
   6dMrBa55Ac6H9eb7a6lSaUooEjCSHQcfPd0bd/abXfQp8CTFIPbkbNiV8
   9n9GFfMqTnjvdyhMFjd+pWGDKD7S9xtl3IbIZUvIHw2fd60ertCoNK2Zx
   Fd4ATiq/1qwW42tty8q8DT3YF0Z17OgbBO0u4RfNK4HgiQ15NnDcQQYH3
   A==;
X-CSE-ConnectionGUID: UkfZoy9kS8OOlu4VXQs1fA==
X-CSE-MsgGUID: DipSk651T6efGsBivSUDvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5140706"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5140706"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:57:03 -0800
X-CSE-ConnectionGUID: CFp2JZ+fR9SrO+yS/dIZLQ==
X-CSE-MsgGUID: L4Mzf4WpS5CwMrnIUwxVEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15817991"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.108.39]) ([10.125.108.39])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:57:01 -0800
Message-ID: <97de3320-c9ef-4658-a358-d330ee6909d7@intel.com>
Date: Thu, 3 Dec 2026 08:56:59 -0800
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
References: <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
 <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
 <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
 <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
 <axEzokrHgG-UP5Qi@e129823.arm.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <axEzokrHgG-UP5Qi@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: fybcsk91dye9mtac7yxzsrwbh4y6i46h
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A827D40007
X-Rspam-User:
X-HE-Tag: 1796317024-565839
X-HE-Meta: U2FsdGVkX1+WB7Q9k4jDJPU5M6T76gI6vZvhfPLU4it/Qm80Y9kK4Wp1EOKJGIuhXE4l8L7KjKl/YQhtdJM4GfEiNqp7GlTGqRA1+3XX3YcArPVGOi8USwgCnvicaTQ6C1M3WCBxagheqe7uaiG/AjeZ1muq+TL5ySZd2bUYpur49itJCWiOrYVVTfyZdZoKt3dhxLR56P+pVNTECQ/53dDJztgIVsWCJM2HckZIciL9s0JUt2HOR1BwpupvD6Nxrl9SNWERMquYhlfWM8xiP6ZLWBfNjU3EMSLSNCslxKghoIvlzPouzj8CPvJTsPAMK7P3MiqKz1+NJDTIJbjVoqohjQG+Cn1gv4VvTgerTTXc76Pn2dM+h2SxcDBRtMTAW3nLHZFoI8t6Mpb3oX558uEZgSGS8xRIEycdd46YLPHrJUxKsxN5zl/wtR41w1ubkfr+ojhUSvCkiED8jOHKhZhmTOhDDSQTlQf2n7U6EZS384RYyEKP0FyjB8MBbaJm38D9C+l5mfa97AH+JDvx7dLVyNke2MIQcFeI0L2RNC+efQFrAwHOqThLHrrZAEGOf61k3MsF5TRgfcFuP7KSjtGo4O1hNy7F8g0Q35NhSwOGu+ZilDGR8AntSpso+y2y41K0BWktBhj40P/boIORmQJq24KkKXyM4C+Oc6zz7Xoaxa7nW9YBvJnUeDplgPpq4Gul5O9Sf6sXD2gjX9CTNEQj9P9mZfcvr0xT3xEMN2Z8b4dW0eE8q7FjVx0Zq27WFCzsgH2iROFgJdY6cGttDTlyuQNWyvZzycEXkVJ0gTZEHKEZbWq9B/gBzNQYf5fZoFIGRKAlfPK8nc6PR5cyr3hro9inFnrQ3AJ404Z0ngeUUZ/REsHnG8y7Dp7POrMjFnDYTt1JzDtbNiZ3V4MkDFR5h7wvG585qBQAuCehcCz9XgaQK7md9qmAujO8nhVg1BuEkCG3h2f+PWXeTYJ
 IUaFF8xo
 8LLuuXi+wEtTtMt30dDGPnZEI/o+MmsDObs9c0UBsQtPp0bDUwyL8LxUSPfvet9S57OQYyTAL5b1plXn0QgvMAJoBSBTsEwf7iRk3ucZwJDGuNxg2R1uCKmlmk7gl8RIKdYCEKXdosWporUqmeeiZTrdIDXaxJjqgCYiLOZ4CnIlnJ3Bh//TpoiFYL4QSTrA/uYelcwYkwmqzJdnKHGJLf7ZQhrGbbWXGBNG4qqaez6EZ2wNVYO4mVy9F46UalizEVEhxeXfP6qgfWlITOgHDlxWkalnmkzMlJVoxpIqiyym1YB6OONHvp2NGjilwomyKOqXqPWweIVX54PEip3AV845uNwQVbvT2fXPYTbNY2Pe3NLesDf23uX/TpITcte6aVXDUfUf6//UyqTbMGeBdBPWAGorJt9uNXdYaIaaMFbehH7g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 01:17, Yeoreum Yun wrote:
> So for the Dave's question whether we *need* this fix. I think yes we
> need it since commit d367cef0a7f0, seems only handle for first 1GB not
> later 1GB area.

Hi.

So, Sashiko is good at finding bugs in code that's _around_ the patches
that it is reviewing. I think that's what's going on here. It found a
real x86 bug that we should fix.

But the thing I'm asking is if that bug fix should be a part of *this*
20-patch series. Does the bug that Sashiko found actually stop this
series from working in some way? If so, the fix should be a part of this
series.

If it doesn't actually impair this series, then I was thinking we should
just take the bug, fix it in a separate patch, and send it upstream
separately. Then you can just ignore it.

It's looking to me like you should just ignore it, and let us fix it
over on the x86 side.

What do you think?

