Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 903D9606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZwf/Uoe
Received: by kanga.kvack.org (Postfix)
	id 8F1196B05C1; Tue,  1 Dec 2026 10:17:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C7B56B05CF; Tue,  1 Dec 2026 10:17:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DDD06B05DF; Tue,  1 Dec 2026 10:17:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 183406B05C1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:17:48 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AEFC81A0E04
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:17:47 +0000 (UTC)
X-FDA: 85495768974.19.DF36336
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8828E100011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:17:44 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="fZwf/Uoe";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf14.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796138265;
	b=dEqcSKJSMYr5txINScGKLRwOG9q3XSVJ7FpipgN/sOOQ0N/okm/kBD/nz+2KfbZK9UF41/
	XjDCOW4XwN6+Y1QkW8B64gMz6iMatvJsPQu3oyG69xyG3WIAOdD5gRLe1TeCLxZ4BXcsdZ
	0j+EelZ4MotCuJ1GF/HWg1Uw/5A/XKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796138265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZdFlGDxApN0liUNs5DvJ+qXP9tud51+KhWy7uRa83JY=;
	b=ahj9o5IfzXB8R9O96mkMNVNK9vkKJpHljHnv5hI5lHmzIXL7KzxthzLmCxbo0O3lBw8aow
	SpuxYFqOhuLRCUrqF67mxEgKsRwHLky3WId1zk9yKEcGk9qv2SfPyqsTATDhGhrdcHV88g
	EYikCqX9qL2ExIkeYg+enrmU86xTGhg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="fZwf/Uoe";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf14.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796138264; x=1827674264;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZdFlGDxApN0liUNs5DvJ+qXP9tud51+KhWy7uRa83JY=;
  b=fZwf/UoehILRpAZvPh2c4SLH1RQQ+UcC7rAoKbgfZCOA499HAMUuFPi9
   mBEK6u1UczC81ZSmeR3KcaFd6ifBeo8Ne5jOHcWAAb4NjVsXFk8CYuVzQ
   Wwkd7mxXqVfCFg3+nLn79R4y2mWXDbA1BwXG0nwMiJId4naz1IDmII2ZY
   abYsts2gkFKuFcyzr9e0WUuQlTCu03VtHrbR4bPApHorrvSLVhSRUIEhy
   AbZjW2u+N+qkOt7tv2Izbn1KYzEnLk8f0sbt0PQbzrZJFVDowDMwJ/XLY
   JFrsRfg26De0tiL111Gnj4Ryt5V/2ZSF/4jcXh6f5ArCoQx3mLwAYGNTU
   w==;
X-CSE-ConnectionGUID: eIyuFna+Q9CYHoDYnvM6BQ==
X-CSE-MsgGUID: ExVVFNI+QUeC43t5kbOPGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4924358"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4924358"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:16:51 -0800
X-CSE-ConnectionGUID: hzDyYv0mSf2UVhNfP1KMng==
X-CSE-MsgGUID: jGyTf23CReC0DfzjTaSdvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13048305"
Received: from jjgreens-desk24.amr.corp.intel.com (HELO [10.125.111.28]) ([10.125.111.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:16:49 -0800
Message-ID: <f38d7a0c-0d74-47c8-bdd3-cf5d86030f2e@intel.com>
Date: Tue, 1 Dec 2026 07:16:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Mike Rapoport <rppt@kernel.org>, Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Marco Elver <elver@google.com>,
 "H . Peter Anvin" <hpa@zytor.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261125120301.223907-1-pankaj.gupta@amd.com>
 <aw6cebqic5fw57Uv@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <aw6cebqic5fw57Uv@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: a6qx7qapyuc7igqe6o8u8jm6wkzciux8
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8828E100011
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796138264-841930
X-HE-Meta: U2FsdGVkX1+WaTvdWx+NKN3HNNtuRK1q2N7+rhufYMdrTgN61CQXNmFfRksTSmYnLiD7WHevFw6/ygFYEwv7AaOHMFyCoblSZZg8Tg051EA2vDpRvWEZF0MsNi9sqy4RGen+mWeSt7//tmVYC2YjrvZ54AHry1bH/hUoZY1ZdycycPIOGtyAVSnQEE6tahZh3/eMCUVPDeNo2RHwmwPUw2MJ9sJJYx7ypuv1r023Vfn1s1qWoMWGAAjZ74zpTX1c/7Aahhkoy9jMZq4l5DOmfQa9gyqVKwqmy9pQvfcZpiUBSZDerIJzaBIpgc8ZKAF83NaBxIH0pKWAi3+/RjC1HxPdff3IMNPLWG7Oy1Gjy+DoqyauEu3dpmiSylz76T+SsQxVRhc4ocwoFLqKHJRBNk8aXYV07LNlYSsh1n8QkU7d6H3NDViYr8kF36yQ7sFS4cGGUgreFQiEPJL+eAQzu2Lc13bUKMxaI7ayPRC20NCraq6GleqmUR3TCafyCHPtltoXdad4tcmN5s/AMGBx5cGU9hgFC3XEir2IfZAdJnve0wpLAhyVfrsltZOsyS6lKJNTAz8rz6CAStIpAw9LLW/hOhkNddIv92NUx0oU0/FxrVVZi6R3ygVOTTNZjAtmGGs619j/P5zPK7BpXUkCYsCvnyLtffuRlRYobvbKQ6rPg7g3AbkMVMlZGDtJhrWeqWn0JnAc+0rlp2KJXI3oZZz0hcj2iWJyq+xRD38wJbfbxgGY9dPYSRjAXiFGm2p5thyrZeE0G+H+ji6RtayJrA0D9CYnPDO8boxfMm34K1iEXvmAuBryI+o0mGORTw5jmCZYI2PBBIv//nX3hbtqcR9FcvVUi50X7w529KGQfvWw3osJW0Xhdzqb/++4HxrivSgP54B74CBc1vEQUsLtf1g4UzZnyx1l+sE0HX/R2fhLeNp6F8DfLLTgSIT4e33rXT+0rBXLYyZcq2/x9sH
 OV2iaYrG
 OuiSpvEzvgB7bZ84Rqxo7M3tSsb+zRvf4iUNztZOmFK7H45PrumUQ4tZJ5RN1rPSk8CcLztX8YiE6MnQ3eT8uQ5g/Q8bKtS8sL2QAGr1pDGhQ/0as3UAkrEV1LOScEHJJFo+vqjI0Hw4flApz+kVAUUomjOXjfsynz7mLRXoL/yXXb/ZAeKqg54ViIssSXMK5fFmaC/dSVHc3OYD1usYcRpo6K+a84iMxG5yvVwDJmOyCxELbgWxabZZ+dSMMJaeDE361y2ygv1EWMYZWazVnhDGjsft6izj5xLkxjo6SVUGhqR8ZIdtyQueY+kUK+/qYedxp2l9RRZtgUNsl8cnMu4a8hfCTgs76BV6Y3hp8BBqeRpK3Mct0xJrGuq2oIyb5BfgjEx5iK+u4/4nH8N/g6ZEV0FuTPIlVpxw2OGFi3zj39GUnOmYk4fFwezIWnbP1/9GhSPttwv08zWst1V/mHs4nEpgxYAwRhg5gw9IJY47BnxcE+q6LTMvpNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 02:07, Mike Rapoport wrote:
>> +			[X86] Not supported in confidential guests (SEV-SNP,
>> +			TDX) that use unaccepted memory. The unaccepted memory
> Pardon my ignorance, are there confidential guests that don't use
> unaccepted memory?

It's a policy decision, at least on TDX.

