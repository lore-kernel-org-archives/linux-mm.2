Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2275D606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iw8pBJOm
Received: by kanga.kvack.org (Postfix)
	id F15DD6B05B2; Thu,  3 Dec 2026 10:21:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EED136B05B4; Thu,  3 Dec 2026 10:21:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E02B46B05B5; Thu,  3 Dec 2026 10:21:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E6666B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:21:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B740C12056B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:21:03 +0000 (UTC)
X-FDA: 85503034806.10.7B69E02
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1323A20016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:21:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=iw8pBJOm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311261;
	b=7QS8Irmwo58Dz8VKS2er4ynq9nm9bKsF1FXteS97JaNqnK51Zif0ScgJD/isbEPBXdJnhJ
	NmrhMll0kSECS4AmUX0Wjt74Oev5a9B7Q5aOBabY5WMO2fDwGsgwrEsT+2T4tHUxwUx/LE
	5FA61tTQTlJBGV1WRVYFdZ8TKljWydM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P7Pr5S2tqb0MC1fYVDhtEiXHz8BCXPAmkaPMgi+EmI8=;
	b=1J9uyPUveGM5YEIZR0NRdYtNuTkyGRX4MK7GB4pcy+3blvCcvaUiBLDiHliBP44RvsCkod
	ua1hg9QxeTvfLa6NnnkyFy9F1Pff5j293INx3LHYmv8x4z6TZYeM2OPti1UjvOz0rw7L7w
	YF0KJbGv+Y426OWm+obvMktBG3HC9OA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=iw8pBJOm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796311262; x=1827847262;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=P7Pr5S2tqb0MC1fYVDhtEiXHz8BCXPAmkaPMgi+EmI8=;
  b=iw8pBJOmWBeD1wL6MfpnK832qNx/tdgz130QNPmXGdnyss+E+6op4wun
   R0wl8sMi3dEFUQ2dkOAuh/Meud0ep5WAxQ79JINSkaYnkaBcYXPE/m8vt
   hcYOEAtc0tmZZ6K7cJXUWGPqoAUcU8o0VHjK2PBUBKfzdLh9CEPOhKL58
   i9t1/yRB+pXkKBFflw7ZWK9Qh/kc14RAKXBtgWv78KEglPjLQE4+9n0xu
   3WL3Y+G8C2xLQyrSnQiJnTLTAkrrZpoRUENST7QWbrTRQOGg3OMcwt6NH
   0yJ6+X187vX6guVZN9rAGHfEOK4xZlPaR5KXg7xJ7EMNuBVYJ2hhDHJAV
   w==;
X-CSE-ConnectionGUID: UlfCHNL2R8KvCDm8mw9BGw==
X-CSE-MsgGUID: vb9NgFxuQ9aVDPm6gxoLnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5162703"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5162703"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:21:00 -0800
X-CSE-ConnectionGUID: Vmma8xySQUyPAnnW1TGVOw==
X-CSE-MsgGUID: +hXYG4xjQ4eAk10jCEzxaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15802355"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.108.39]) ([10.125.108.39])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:20:58 -0800
Message-ID: <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Date: Thu, 3 Dec 2026 07:20:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Pankaj Gupta <pankaj.gupta@amd.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 rdunlap@infradead.org, linux-doc@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261203113547.250526-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zaonisdbjym1kwb3hc63bg3n57ebse8y
X-Rspamd-Queue-Id: 1323A20016
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796311260-781445
X-HE-Meta: U2FsdGVkX1/5YH/06kNAj2MHouq0dy8NMnd97pB8DbCs5FVhkOJA+NexyUMPB0KOkD6PCbzcs3OwbPKeOdy9OVqg4qlU8UeGNQCATnnSFD4OOuNuXJkcMoAuoaWvj4WE5LABMHvhrJzhnvPJF4zeazUP+9LVGNUD/cosCOWI8wnmMeltBcq3jeYiR5qI6ZEC7PB1LaV2n1HWufkd9d+uKURaiKRA9jMGIHXWZ+a44KY3hpRjvrcCD9gQP4SlUujCmtgah2xCaaVj2P/0AwqSMdufDiqO4Q8IEQokGcKS5Z4ggomJM4F4XYNn/aAQ4xpv6FeD1N7IEbKmpW/fqFheig3jTD8V38pzdzgXhjQfSUkXXY374LTY4E0Af624dcHQGFzppcr2MCvZBgq52BU0C179aoc9d2RtgtVq1JCr7sHMyQfpW8PEBpaR69yKZtgIQLhNhgLWlz3lqCwiXs2KLWMYMf+Mmb/trUTzAzAhhWOFkxHNA7jn81DTqyd0oMsxwVbh5VfQ4cK1LdZk2XyknTs8h8/GFEyWTn9rtAl4j8zrKkCGxsThV6bhVzgwWewm52WX90vnDiycn8Dg1J3RxxqewbZiLLjjiqwuuIe7M1XniDNiG7Q41WPBVy6wnCyPWSuXVafP+DZ3xfmMxAhr4n76tml7WOdAjAy+Di3uEv5bk6cUCCPr7tlqlx7O1LlwBVthPXNNEDCnyw1LuMJ37ROIXCzzmV9QjUcz1toYX98gcn2gtHJ+dzRtHknG96slHvQDsecbL1IImqHCG9Yb24BorU8q6PG5Q39bOtOc15i5BTKIi91MGy30mP+363/h6E2JQXSiJ1RQDy6JTxZ+WwC/2LTf6C1EwLkm91SHkEkEasIM3ogUfxkqeVgn3ev1zxFhIqY2IwMftvGWrHreZ9mFGi7Op9XjbeID76ONZhvKMbTb8D3Yo0ARNTEjyZcrBT13kc+5197LgZ61l2h
 NwUbrD+O
 weAxH/YnXFbTSBT9TQaWU00mRvdFWaCM7e/04r/pp3Pp/ESbEzGE3kEoWuWQ/5be3TYWDn+5Ot7eDwMUuHmOyzDhm35e+OSfOQ4IZiUjKS5E/2/TSfz2HYOyyeZwAankiH+JxNchjUohBUI9hzbYQIx5iqBahvtDmhECwX/3QJko+A7X7CzY5GoKQtyMwizI2m2R/t5dQB2MVjJFxDduMNn+rDfAJ1InB5KE8kgWpZ8ov/WjiIpmXRB5auEZhFQUHu3susNCJtBZddK3LeWtVyeaox1ekpYGlBvCJ1tEdGbdULZz56VY1NTR3s3JsCWim8afOC1uE9R/RzQCXFwL3ztuNGF09Kqbb1C1mAPGQtKOw7lKHEGhQMbkUpMFzNYwh6gyOtnU5I5o7RUDvex/njTpMiQmJYfo3BGlV6kukgH2pw4EnZm1xCrtZjXA3rDPoZCHyo8R/vZv5qQnhmYhEs7Fgxp+mk+WNV883tNoOoIkNRkGV8hKNzQ7xOpU21Izar50U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:35, Pankaj Gupta wrote:
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.

I'm not sure folks are going to know what "mutual consistency" means.
*I'm* not sure what it means.

Why don't we just say it can and will break things and stop there? If
folks want to know more details, they have git blame and the changelog.

