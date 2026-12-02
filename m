Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF9EB606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BiR4v31/
Received: by kanga.kvack.org (Postfix)
	id F015B6B0617; Tue,  1 Dec 2026 19:10:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED8CA6B061F; Tue,  1 Dec 2026 19:10:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC85C6B0623; Tue,  1 Dec 2026 19:10:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BD5AA6B0617
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:10:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5FD681C0C42
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:10:19 +0000 (UTC)
X-FDA: 85497110958.11.A6A6457
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by imf07.hostedemail.com (Postfix) with ESMTP id AB5A94000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:10:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="BiR4v31/";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170217;
	b=uJETuRJMDYEfq9l1nIeSfQmeN0MIiuZhwRX3eIxby+vYAVMmj1+HgJHUscwmYSaqxQfp5g
	IcCJeukAgfQseCGAuHNTNtreLrYNGPn9FG4PXMd1DU7bWVsAJti5vQsHgA5IHtK7FN26DE
	tBYlkpYVP+23mxzeOc/oVsiIv07s8Kw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qDeX6A96/xPMKd23sxI6z2c95SqQ580LfIiOLpXStl0=;
	b=NXhoIuzF3GXXcvxvzn81xO0u0YOhgd+GeAiqA1h1vNr9rVprN5B/8XFswyGaxOkzWQlSav
	oGVhcwnUnQP//enzqsPhr7IuLYQt+rg60V56ppO8PC0eaiHSfw0ho6QnKAD4F+3Jj7+4M3
	0uNPi397nYg2NoqEB2Aztm4T8jvxZJU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="BiR4v31/";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796170216; x=1827706216;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qDeX6A96/xPMKd23sxI6z2c95SqQ580LfIiOLpXStl0=;
  b=BiR4v31//A//BK3Ez4hM4gEUqvmVpvpg5FMl9i+BcY7x6ccC4U27GICr
   BomGopoxDbh5FeQjDIv/3Ib0Vr9mcoBF5jkd3tgls+C5p275wsJBCRKbm
   J2gopBk9qPAqLWzZ0hcYTcRX4FxUYH7TKaff+UuqUAHc+gNJNYs59nBOq
   Nr6FNXBZIgACIqG5twQo42Xv0fLTspx2TYs9KhVsOWfkSVsBeALCjCvm0
   /4v5sqV7i+bYt7qLqoGM/980qBqqyrhueEUeiIqGhoLB71GOMUgU3j1EU
   Rg6LV4R7Jh+W5GX31XkekX1hQ/+u9PAtkIbJjz++Cf2EntzK3Yvh4HcVT
   g==;
X-CSE-ConnectionGUID: 4EEXAXZ4QG6PUR5Gq9cC1A==
X-CSE-MsgGUID: rwnKZz5FQOWg3Tk6p36fWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4967863"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4967863"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:10:15 -0800
X-CSE-ConnectionGUID: G+x98cReTQ2wmn6AN5r7zw==
X-CSE-MsgGUID: rHsjCZVATiG1DrJo6lzSyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13247506"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.12]) ([10.125.108.12])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:09:58 -0800
Message-ID: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
Date: Tue, 1 Dec 2026 16:09:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, linux-mm@kvack.org
Cc: =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>,
 Ingo Molnar <mingo@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8qp451kidbdr3f8zg8adfjz8iwahare6
X-Rspamd-Queue-Id: AB5A94000C
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796170216-490577
X-HE-Meta: U2FsdGVkX188sunLVhqGivUjqKYz3mN2a3SUto5qZR8a4Lgcf2phYtUz5/QgDSRKYohsqi/QvzAhhYAaTrr4B/ic42LRSWRmltXoaoP6iLaCVpqumQuvcxeHK3esR5fHDU+bkDwLlo0e9ggEjMRKD8baUKOQMrTex2Dkj7a9JD1p2QF0ye6O8TVYLa32IsDyF8Al4a21Epk4Q0RuATSOPjP108eluljux8MIWqxyvUeRmiIa2Q2z6YuxGDQOFWRlQ1p38GSlXvbgoyNS8xFqRSp8fWi5CxLYrH648x+p1LglCMG1zyIQk9JUDGFTJS0V1Q3VnOGRI4zt8CPSaFBfsqwvNcyCMxgIzzPe0yNcaO58v60Fw13jGQNLBPFnyxMhwqk3RzUFdwJzmVwhF4yicF3glhigjkG3jbNxxLo0bEaUUHisD0tLYi1yvhC6wQYqEKoNgxpmfQAhb+w2f6iHEZmSEdGpnXBRzyrDWVzqP00CNkkVO+TrAgGnrBfyz/SJTQCvaIBWf3GyT5yTm6T6Y8uZm43YJ3g3TB6LdjrX9K6NiJCRKpxtRFlAknFhyBs74yF7LeGx+yWJHLVDrlocsQ3/izv8AO1L7HIALaKDEJIMCfhKUo6hIa1jFwBhUFdNNVemTY4CC53DBLQ2BBx1OSQyb5KdxQOuWmmIv4F+WD/10m2cY0ri4wST6MZpV+0nGJIMkWzpN1y4fLRaxQPXBtshtjPG/U/K5yU9gG+JHIwavyYOoUxGQjIx4ZjxOYQwhkvZyKAjeFDyqa55+/jyke6So9HYEFa7IDwdor94GSiHgfv7/89LEgCwZEHrHHmejLO8e18C/qwqPYD+KI4BBdlxEksHgPQJKM+gUZFADouSRQIV/G8xAsXTOxpstsVLJx58pgZgpMZWMazDNOhc5nxZ2VoSH0kZDJGC9FZNK6b/JW85shYeGtsOsVl4o/QPaTxmKCzzOFIc1LKN9l1
 X9kGy6a8
 OsFh6j8RyGi6HclCOFPMIFk39QGlnR+QCS85Ti+yKCYQc3ur05S0i2S3B9I6ieDN09Fvv9zoPiaZJinkFtO3mHlsCXwIwheRIs+yMZL6k9o/eBiqY37QD65pr4IOy+9TV7az0EdZSjFUhNOxGd4o10WlguLarHdXhwZPT5/OUG6zUVwnRdTFtIDzKU1xgDDNvDVN+9zbc0/EU9Kdrnl9oPUBrAbKRe+ArUXmBUVbiCjBBBNcmVpVCPpMoN8qzXU5OjNOj5CaOa3wTQtAPOn675W10uh62adNIDzmqM77P09yV1cT65KCmyJMCuL2OMW53oCv5wDDNzwVjMKwMs63q5cvNc/iXYov0ijBlVKP2XDU/X5h/8T0euJwSHFQnuP9Gm6o9lNPCNvqDlDkhZ+pYV5zPBaDXvkKaii/DW8+8A/kWQRLl+bqbNjF7GumKWAIB+9ZR3rcAec9BuScTsrUe2zBoqAd26SwOgvfJ6pHNWCbfmw3Y15Ob+1OpwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 03:14, Mike Rapoport (Microsoft) wrote:
> x86's implementation is the most versatile and most battle tested and as
> such it is the best base for the generic implementation: it preserves large
> mappings when it can, it splits when it must, it handles the direct map
> alias, it serializes against itself and it sanity checks the result. The
> others are catching up one bug at a time 😉

This is so sad. It's such a mess. :)

To be honest, I wonder if we should just start fresh. Use the x86
implementation to build a nice set of comprehensive tests and then try
to build a new, generic set_memory from scratch.



