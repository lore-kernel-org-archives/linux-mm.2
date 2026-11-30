Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1B44606A680
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQ63mTxv
Received: by kanga.kvack.org (Postfix)
	id E023F6B05B9; Mon, 30 Nov 2026 12:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB26B6B05BA; Mon, 30 Nov 2026 12:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7CB36B05BB; Mon, 30 Nov 2026 12:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 581F36B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:06:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E783D120B89
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:06:03 +0000 (UTC)
X-FDA: 85492413006.12.B1C210B
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	by imf01.hostedemail.com (Postfix) with ESMTP id E495040004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:06:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GQ63mTxv;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796058361;
	b=PzvQc+55zQrSFY+RY/TjjLokV7OWqzk0/KKpV9rSFbjKucM8r8wijf3iEyCq0uUo/WKqX4
	D4EBF+1az4Cpsus9gEEr94uZhOQ1BtsgZNqc5E+85JviCo6ozJpVW9fq4F7T7cm5sh6DEi
	lSjMkGlEyxw5dwiag54089zmfG9jUOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796058361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FEVb0o3fFPlentqiW9VNAVQUlaqBxFONTr2jgOaGxkc=;
	b=2xxa8Q2oCX/rxuR/y24hYori8Ugii2XbX85Po3GNSBM4w8f7Zqf0wztd9+/jWcJleLZdgI
	l4pSfc3ukozim7NYlYKKRYjd5nikmQRl4SLwlWB1eT4EpqxUdvwDWsk/8qzzIVJ055BXAw
	rrOqTulAFXCXfFA9x+6yy6yZvscXQCE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GQ63mTxv;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058361; x=1827594361;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=FEVb0o3fFPlentqiW9VNAVQUlaqBxFONTr2jgOaGxkc=;
  b=GQ63mTxvvRZSXzfdlPIElYXuXYrzmoynzvpu0/zQ5N4iCBws5NT4+A8h
   jjpYPztEAGzO9MuJmAJDPNToYKNjQuwadKgp+VXiANCENHzlkuJfrIGXM
   zKyGTnj/ZoQrU7g6w/jsTUycY21gclrthoS8RimEnfc7VO0HTfKImVnJk
   71W34nAsp3feAXn0HASPUXwFlw8Y2B6DakEajYCn1qepgER9qPTFfNIdv
   jpCQyQvLV2/pO6pxWmnXXzb5qNyZzndqntfrbc3sjh8acDIXaHXItoqMs
   oCGI+51gAkwF7M4azJltsalCttBgqFj+06QieMufbyl5Fbz6gHujqxoai
   A==;
X-CSE-ConnectionGUID: lWxM6Zz9QOyujTMtuZKtvQ==
X-CSE-MsgGUID: EFlIQSbtTOqn+78HlDtjGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4897888"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4897888"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:05:59 -0800
X-CSE-ConnectionGUID: xT5IpbSdT5+EQz+XB0O4/g==
X-CSE-MsgGUID: YBexRSMkQo6LmRcL/8IvSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13227809"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:05:53 -0800
Message-ID: <ce9dec8d-add9-497e-b5fb-047937fe1af8@intel.com>
Date: Mon, 30 Nov 2026 09:05:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 13/21] x86/mm: Introduce helper for checking
 direct map 1G page support
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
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
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261102-dummy_ptxp3-v2-13-78840b2ec73c@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E495040004
X-Stat-Signature: zu9auz7uq56qgyoi1w5ya8k4daq3f6ku
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796058360-500099
X-HE-Meta: U2FsdGVkX19/LJoXvpHQm/GONdm9ZNwYNmvjZ2gVvYgvSxWn1Ai1l3xsIkYc3Z8fcc6+N4mJfHt2SJCWWO0YTeuZ3/vJ0VsIIIPlG39Wq/zyt8/sk3NS8Bm5I/+PxS4w2GeaZX26Gbm5uyvP61SagEuw8POMSDXp4VHBMRR3fbrWSsuVAYFcIzYGGRo8mqOdC/n7y56H1sidZQyDEo5ZIhSwsX4ug3FTuw6OBWAGApSRiU80UAO+N2Z3DpvnvNE1fd6gVjJteMbaH7ylc1wG2xMvcB8fUU6aLXjBoLpjBtcuKUcYggiyYzO0orAPcVInIrH5LDkqPhJrSPtjmfbk3ThlLp8gNUd3GyEyrrjTuIYUGzr1NRsfPl2y+nRhXZlkA/bP4T67eqdcqS/p/IzxKAOdVw2EiBumiPyQ5hoxXNN68Wd9DnKy+H8HyQeAruncC6WmLy0/JtwFtljveIMvxUiITa6+J+oWMEBSTX853oGHVPluSd0BXw6zzXrmGRgQul3fYkVU7W09HdokZ6NIyZV6+bzhfmM45jqMOo8UP4jU3w7Yu9o46Y3IJJ5cBkOKWl2TkzpiA+2mPmSUuKGP/6C4QVkPYfRsbOX19QVpeUVv1N9/Mv0MNcf17BtHFnbEegL+RDwQ+uuih/v2P5eh++DRS/ZppW+LiZaZGwQLk4pkLnNNSmNdPIxLtAbYOWeldtkc47JM8w2leanRt2XhNkvx9+5EdRl0/+4PfsS4IvOXFdKccdBP/YeVR9hA2XgHAPjv8zANwQ0vLNOHhu1hbA1zJ1EBcE8FineQZIEUlLtbBRhKz6tK8UR9GjcJc+kIw4IwZsCodMbMBwCbDhwpdwCgUBoyGspJmjRTKK7LOtUrWiTfeFqynyGBCpi2jQTsdvTrH/HQuKKGjRRc5WKowv7UxZMpvo2Jgg/1vpVopReIa3UNZiRwSijkH+uVz8QuDumJk2ZMDvuEkKioW3L
 HIjjr02I
 biwx7DgfY3hVhY9xmQlx0+tsRsbOcD2uhqlihg4jimyKM8gneYboUIi+f72QK5Ql7mW4yFOgvVvm2RjAY2tsa2zrVkrqf153K+rsVmcfRAYymcaMTR6Mmh+Ewmzdj4yTMAtisb2rlhYLCC/A0N6S14faiJAgkLo5WZuS4dTI+9Krbn+VV5gMBWlOIjaJ7lPZCiLIliGXOplN9YLh24eQpNvE/w6T/QI0JupvIR3fHIsdSFBlEiSt27qMcJCT+xHrNddbsgQyCCFQTRFK7svW4L1Z7z6AIgNg44LlrIqR2ot/tSIyE3tJlw3hTmBZMKoGDWNue8wJUGk22quDqBXn+dVQxEVZ2lbmCFvkeUPPy716EocVELUFNcabGDzi72xbS4GcS8wci+b7/llJkz9hS3pDicEBEVObV5T0gArnDQiH8SWo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/2/26 03:21, Yeoreum Yun wrote:
> Add a helper to replace 'direct_gbpages' checks. Check the Kconfig
> option and base CPU support before looking at the variable.
> 
> This lets the compiler optimize things better, especially
> collapse_pud_page() where most of the function can now be optimized
> out when the PUD level is folded.

BTW... Looking at this, I think I'd be happy to just apply it to
tip/x86/mm and merge it by itself. Probably patch 14 too.

Holler if that would be useful to you.

