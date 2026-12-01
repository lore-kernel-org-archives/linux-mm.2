Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A228F606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN9eoFH+
Received: by kanga.kvack.org (Postfix)
	id B04716B05B7; Tue,  1 Dec 2026 05:16:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB3AC6B05BC; Tue,  1 Dec 2026 05:16:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97BAE6B05BD; Tue,  1 Dec 2026 05:16:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5EC406B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:16:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AA8F440E07
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:16:06 +0000 (UTC)
X-FDA: 85495008732.13.9086302
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id EB38118000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:16:03 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IN9eoFH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796120164;
	b=dg0XapniqiMe5JtfHl6ZleQPbF1wMQKA0ZkT++bd/rAGzLB3/PgoaDSeWG6cMyfMwtS83a
	zMVlgb+b/2aOp0gTbRl/gRF7K96v8DVmoO7mOZM/q7vhAWZtkjO8SByhLPpZZm/cl6anac
	5rqECs7JiYUXHofcMJkTEhDNsf1OkMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796120164;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vONvuugebVp7X6rPcM92fcO62eROntGcyZ05xEDe2Fk=;
	b=D7qGMgpuSM0eFCbafxjuhpgc5x5Q02Ull/K1xJ7r5gDnmCyHw9XbhlSspf3+bRGieqAjZ0
	268th+9hABgk+tbHLeCjvmRB0kq6vvXBnp1tJCewdji4WYunyTL+ki9okrKP2zQzO6DO8H
	dU5/gFWoaEenFsM8YQMCtsJHeg4TZ9o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IN9eoFH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28EB061126;
	Tue,  1 Dec 2026 10:16:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDBCF1F00897;
	Tue,  1 Dec 2026 10:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120162;
	bh=vONvuugebVp7X6rPcM92fcO62eROntGcyZ05xEDe2Fk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IN9eoFH+ssnnGDuaz2tLGEUFpqgWLmrRwvTTmmHpIv9usWtI6Y5YWnsriA74GBXbX
	 jDAplb0NeOGn+E1xTL5jA659pe7YkR+XYXSGM3j1Jd3esKWZmMTCtv8Hfpa8aMNeZx
	 lNEayFOC7vhGekL2HmnEkd09QtqcGU3qW5QLswM16BWJqfB+rTH/jrrDrDFzyCK6JC
	 EGvWwR79eZS7KmAFKezRDTj2aG+g1UMLboKdzZZGPOOZ8Xnb5ovHzo23L6Jiq1QYwt
	 HoQMqbXIYqT5Nx+KBGrA1gH/47OtvXnZMT2K3CZ5xxD8WjIgCX/bFtXHs88pxP9aVb
	 4uvLGF7pZolig==
Message-ID: <acea09c3-2f31-44d6-bd42-5a5acdce255a@kernel.org>
Date: Tue, 1 Dec 2026 11:15:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 13/21] x86/mm: Introduce helper for checking
 direct map 1G page support
To: Dave Hansen <dave.hansen@intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>,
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
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-13-78840b2ec73c@arm.com>
 <ce9dec8d-add9-497e-b5fb-047937fe1af8@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ce9dec8d-add9-497e-b5fb-047937fe1af8@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: EB38118000F
X-Stat-Signature: durcujd5joi8jzo8rq1rqgorhtyjeyj7
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796120163-34433
X-HE-Meta: U2FsdGVkX18ZA9dHQ8BK1MhM37G5+DTBP7LsXP47PBeNgLtqAgqIpP/EfQIDx52s4vAhTpaaO5yTftrFu1FL2/nte0v5y2K3clOYCRw8PX5ChmsPvBxSny/wteLwTlGdhptHVvxZxblS7BfdhWTMDJFnvRuCV/xZFc/FF10iqBhq3CC5w1uq17c4UaLb6m5D3OcG/ZU4T9Owk5SE1Dz00EToL4eLOsOJTIN6NHd0mG/o67WtPST3eyM3evXtt4JTOJYK3BgSwY9jYIFOg8qgXWLfioP0Pb/nkmh3GWM9kKdvtv/ziyrcN3dRvqvIxuPXh398vEN70gAs2rodT0kdHSECzF7YHko9ht7txj9NCSKfXEgoUg2jRVM7Dzz6LeClinuwU/A75kf2tyPASZ6fNKYQXDt3vuy+51a7LWa70352+z77TNpRT29Iwk98pgpaJaWzXyGY0pk1mgG5bS47bvXb1kfe9P5ICGjv0pSvbTUS8H71Rzo1QuPdIXg4+iFT9G9O+X7E0eCBApHOfMGscdO5ByfKk/+RFkMtv95ZS/3hbTeHOeUWYY1i5OKMJfxaA3u6NV7oB/fzqvgMnmLsrCRNi22V2j27QRmuDlHg1yJXDp9Dfr/xt/uobiOGekivt/Ojc003R7hvbHazB91Ut1JpUrLhiAQuj10zXeE3+dC3ZdNiDqsqVv5ZrVXLJmuGmXUEiiUgVjrbPo946iNsVrYNEAwNGufro1IYWBvJrFclXtqXD96k93dUehK4QpRVBODi+ReoghKnqnir28YMEhUPoD+KsbRJDLP0JGmRENJozEy73eoREoKgFYHbP4+sjPE+uLbTzCAg2hBC9kQKwSRcO2O8Fo61jTpEd4RB8tcfOMfml3Y3T2ot93eFPmt8b3zd1c3W673ppgrp9h11f8aBv/HEDldtNnK+2dhU2ZKjrcK4lgMV8icvCWhiNdaesM12tIMRwbNyTUd2E0o
 iUHOnrKn
 47+PEFzSOgUiVd7Ps4sIZRUgv5Q9B10rouyrUuo0S10uXkYT7IV0lMu+dFcya3aqG1GopcZs2R9vapukgPoWIQFFCSESuMBDtK961RuFELXuKwvm79TnSKV2pOO3uqDhkR8yIlilFfn/VBxqIlTg0YIC9wc3bFrH5FCsCYl7N3QBRtrR5bn63Oe2KFtdNQ9WzXSHK81boIjHljB2xV+HsJ8c/EEtDal1qhTsodgXyT1V1qe46nmkah/iFvx5eCzT5sUFZeDq6azlCZVJtE7pkamKKra9/vXCBSSWcn65hDSCgbQEuGBkPa43ZlDWQV6B37eVNGe6oGKFDpMClPQBPOHEOrxU98W/la+HWl26IHKyh/RM/r77Qiw4YBUjPUxpgdW+r4GMrvgePMg5XJeGmK55hkoAqbKosBLqk0UPRTeI2rKV2tkIt2t/nTC5ZBD5W2LE0WVaesFvBh6t2te7IA3ljPzZ7dqq0XJwAFjO7HrSfXKc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:05, Dave Hansen wrote:
> On 11/2/26 03:21, Yeoreum Yun wrote:
>> Add a helper to replace 'direct_gbpages' checks. Check the Kconfig
>> option and base CPU support before looking at the variable.
>>
>> This lets the compiler optimize things better, especially
>> collapse_pud_page() where most of the function can now be optimized
>> out when the PUD level is folded.
> 
> BTW... Looking at this, I think I'd be happy to just apply it to
> tip/x86/mm and merge it by itself. Probably patch 14 too.
> 
> Holler if that would be useful to you.

I'll throw in v3 into -next today and see what falls out. Apparently so far no
conflicts :)

-- 
Cheers,

David

