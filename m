Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85344606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDZC6RcK
Received: by kanga.kvack.org (Postfix)
	id 988B46B05B9; Thu,  3 Dec 2026 09:58:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 960476B05BE; Thu,  3 Dec 2026 09:58:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8769F6B05C0; Thu,  3 Dec 2026 09:58:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61C566B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:58:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D5DC1C0795
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:58:11 +0000 (UTC)
X-FDA: 85502977182.29.AD87596
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf07.hostedemail.com (Postfix) with ESMTP id C2D3740007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UDZC6RcK;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309889;
	b=2e4KxFnR8BpSNkwkCC/SER1CWjA4KqvRhhclB6nK44d8rmY5QV4tY4SIUrygzJ/qOLLyBa
	TRLhOkhgMYNWFCIymJO+Mk4Ug59W1ZeNXYwY0R6Nb9tUERARG+6btcuKFDVg2jk8PCVQPE
	+UIb3wFjrXfb8nJVbKl6WxjsLhxcyAM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JH9749cpHAS8Bnr4HWDXJbRn5hzSeCJJ8KYKCtp3n4U=;
	b=yfkuaXYN1oDHQXQXC4FBF35hKhBjF9vBBKflHJhPdyOo+MnM35amxbst/jWslGv9rG38x4
	sRUsf1gWEU1ZlEbFcFvGvZ1rKwvwoa9BLKZ4KXKkRvE+0M7k1VHvxKZAAlDJCYRozerIdD
	/RSybulit+zpBtKJT/RE3000MwoTomM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UDZC6RcK;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309890; x=1827845890;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JH9749cpHAS8Bnr4HWDXJbRn5hzSeCJJ8KYKCtp3n4U=;
  b=UDZC6RcKpTs6QaUUQqKj1hKjs4sW4Ezs9tasq922Dus+XxLDLUE/BhN/
   zidtwOdxsPEBsc9WJ61OTP635A9B1coEDqnC6gtNfe0wOob7qMy+AeE/9
   dUsx4GSNx56/lIVmMvHw0DZPCwsNJPp/kx2ljh6aq9aG0BXZy6+t1LqfT
   TMTHQdzlp+d6Baky4tqk+4avh8O2dH+rWpkAkZmyPyrPVO86Jk5YwUF+n
   oHAhCpwoLy6rvdZuLVOtZDzYnfSK31ybxwg98K/XWPQjjm2iw2EVJpDoL
   5tDZEhFNrRPo6szHwaDpGRKPz8Hn64vnJVeOdSuuj8sh8ZhShGHjzIywg
   w==;
X-CSE-ConnectionGUID: 3WJ+Pa5hThi1oKkEF09Asg==
X-CSE-MsgGUID: Hm1IMgdFRw6qY0DpACtErA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183820"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5183820"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:58:08 -0800
X-CSE-ConnectionGUID: eNuzMy//T0u/FWVDcDuBnA==
X-CSE-MsgGUID: els48+0WQJu8AhemXSuIIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13662914"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.108.39]) ([10.125.108.39])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:58:06 -0800
Message-ID: <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
Date: Thu, 3 Dec 2026 06:58:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
To: Mike Rapoport <rppt@kernel.org>, Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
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
 <20261203111354.77590C3c-hca@linux.ibm.com> <axF6cBIo90Xpdbqr@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <axF6cBIo90Xpdbqr@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: C2D3740007
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: g34abc51ydgqxaz7zk14gd4tr55jcnmh
X-HE-Tag: 1796309888-524001
X-HE-Meta: U2FsdGVkX1+MCgVZ4fk5cCM2BqKZnWEVrs98AhYkLjBFPw+VziYJxC/qbreRMSgLj0nYJlH7bkvxKXwuyVtgbtMuDlQyTHhXiZ5T2diVNHxWRfdVE4i2ekr28eWAXt7jpRhGL19YW3ILmK7QG5qkwd8ymINq+eLUUyXEf97mtXh0beeoJHssA9JJCvN2AFi1S6w3qIc23X7hBvvZ4RS+jS9gh1P4MfOAI4bzyVYfQa9TMBZ54wBZvDHHdTyjk87q9uhogzfsAn6MwGXQf2V5HJlirbr5GFDLwhOwIYAgNDLmjiUv4YivmnOPyoIUCi/gR/2w21lZ6+yVEDSkCBr1BRKV6QMZBAv//poqozoBvzWKYWf2eHeTz2fLJe4ze6m7e1TT4670fxKgrl6Apj96nKGW5wyCXiY9G3VHm4SSMDODwbbkft6kYb+1yT/9/fUbYacEIc8xiVR+pITAyLFRJH2aQaAA8b+U+vOld/uHT3IdFljO1VGVHUx5oRuQUcPs1svItC6qRQHT3fCskOaXKkj7o2tMA08lyIHybpnrLyuq1j1KU4wnZ1trfx6N/cNIGVoqUgk5/m+ZMJwT8sqvd6/+uxxll5WdPqwL286pYwPFAgd/xghmUyk6c4kYdeNkZYTIOO3arXCW0PJb1VGf6+kiYpxkLAJ6RjzG20RfsFi+BKwEgYM+a71oc0Dfm85fPgk8Xezmo368p/iy3TDNrksfV+Sp7kTx9PLLkFTidgvH3I9EJZqH+Uz+u+dyzscl/T7QEcJvwiFIjEursOf4b0i65TfES0ZoVPvaSmpED0a69QTlDtVucJVJziDjtkcU7nRp+msuWyoAmzehgmT9uQ1fPEM6aXy3hjRPEU5jNl7GxO57dngGFK65tHToBoBjuUJp2d+DACpq/eJNYPtPYNU/B9KGHlgmFHIDhVm2PxnURr58MpPUENeeeS/AZOHNVv8kYK1bUwxw+76k8/Y
 cGLw63Om
 mp3lo2cbItmt/15JsWuv9QmEFVT02yqmRKwMW3NxKgBnBPDWNFu9k/qHcJa5rqq2qywKzUzN4CYLIrs7ExvBnZHBsyIPpbnuAlHT/9DQWRIjEFhe+FKI/9zh7c/plXiWtggqw2PJeu8Fy9Tt2v6rDj3Lj99MbMiRc6vXsNqQsz2CMcAokHVUVfx1klPrNRVAt2I9EZtjujHiIlR51SL+GTN7sD7t9FqW+v5yOy8wuSiOYwzAdpdyQQ5tDJZGeV7O8OxRT59npDL8qJsl7NtRkG9Ke/zOUeoE2JxI7vu10cVMLYXAXJMREJXglkNOoJn3awvIZPWQO2eJqFDvYMNCCBtqPnFJFK/qka/Lib9prTxF973GMHhRdBEWnIZryrB012qlSNSpyvY7porASa3DFongkOlzid8GEeKEV/U2TyyV1kPj0QtPR70d3UDWN4v11545Hc9bwaKB+eYrNaU04hhLtEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 06:19, Mike Rapoport wrote:
> I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
> towards starting with a fresh core and moving architectures to it one by
> one. 

I know people <cough>Linus<cough> hate flag days where everything gets
moved over at once. That's my main hesitation about doing something fresh.

But, maybe a nice set of unit tests *and* the x86 code as a reference
implementation will make that viable.

