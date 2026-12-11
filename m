Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8491A606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDX+N7Ty
Received: by kanga.kvack.org (Postfix)
	id 7FB026B05B1; Fri, 11 Dec 2026 14:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D25C6B05B3; Fri, 11 Dec 2026 14:08:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E8356B05B5; Fri, 11 Dec 2026 14:08:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EDA4A6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:14 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7ECD81C45D2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:14 +0000 (UTC)
X-FDA: 85532637708.14.5E92D8F
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	by imf26.hostedemail.com (Postfix) with ESMTP id A770514000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=fDX+N7Ty;
	spf=pass (imf26.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016092;
	b=03fyJH/vnGAoWohH/My8fNYU/UgiQ3kEld13idzcnYfcgAAXDCBuXevtDSjWXSoxb/Mn5z
	1f0lyYYlS1dwD2f051O0WMbS2qI32ND/SU6K2YDW55rzW3bv4tkbOC/96JcnPnxyC+szQH
	RevWIKUVLK+dYCEKya+TQPiQnT5biwU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016092;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P9g5235i1Ao+sjGE2fKXNocUYN1TT2JO9dNRpQnq4Is=;
	b=pWujjyVWJZVkx6MJLFNUJMx7M9UqAz79twFaemMIMwewsHsIXWjAuUums6zpJ1w4hT841Y
	8JoNHQbgmdUv35TD/mX2GPlLMd55Cm3urCMJtLCx7F2lPG7sL7UEbvAhmWDTzXn46G+Obv
	HVDX58KCJyIt9nB/wqFboLm8hrEqJvs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=fDX+N7Ty;
	spf=pass (imf26.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797016092; x=1828552092;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=P9g5235i1Ao+sjGE2fKXNocUYN1TT2JO9dNRpQnq4Is=;
  b=fDX+N7TyTU706TDJqeSdbeYHP/3QP6wDzY+H5k9zmiQH7J8dI+WDFHMP
   eCn5cJPC5QBkulJV8JNUIQEYWfUML+tw8Fs/ekcLUfd4v6r5vLpceKGtq
   4iDn0t2aPTJAuTCYU5jtgdaSZdnFfaIe/hCxOvqdSVa1y5E9g6wbHD6Mq
   ztyd1JW+w3FKsaNH4MXl+qtJ7IPoe9/HYg/WYMCG1DTuqenMYoXC+FR77
   0wrFo3Wbps3x7+3uNwPMvVOH5eDw4lOptVmzETDxUggymG8Epq47DK+Nm
   hR2DRgEFZ/Hr4Gx1VarlTHu7yv8EQv7hRYRvVXsW7jS3MY3xq/slOKpe3
   A==;
X-CSE-ConnectionGUID: Fkt/zvmXS6CKsu+6hvQPBA==
X-CSE-MsgGUID: rMffW9aoSz+4d8YIW1Z1yQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6051528"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6051528"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:08:10 -0800
X-CSE-ConnectionGUID: 1l+eZ66STwybyA78k3aPbA==
X-CSE-MsgGUID: amDbnLPMR2SMrZCycE74Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16137812"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.120]) ([10.125.109.120])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:08:09 -0800
Message-ID: <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
Date: Fri, 11 Dec 2026 11:08:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Arnd Bergmann <arnd@arndb.de>, Michael Kelley <mhkelley58@gmail.com>,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Radek_Marci=C5=88a?=
 <github.unusual340@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <2026-12-11-1-daily-reply-0022@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7e7h1mraggm9ix88mnookytntm1mkcxh
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A770514000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797016091-940125
X-HE-Meta: U2FsdGVkX19h8qd9iB+TfdFwZ/QsygIcC5frkRAo/9SFufyJanboMX2dI80R7WFVxb8T9OTp4hnh96oowEQfdLrZEGJjDy16L2re2L01PzAUM4pC/+ndYt1pxG4sFrz2PhX+bIRUFWK68NruU5KW3895c9BllkTTfuUtIhpNdsPacYPL8zVX+xm68lqwTwcuBClOFuNqpUDDTEmFOg3wLt87GyfyGQCz1rS2Ic3ViSClhL6MJ/5tY6zb9ReZP4+x9J6+NDJNtbtFk/X5bjXojSqx8qnxELz5Qiy6ZWp7kyRl8ZIRWeprgV5WJcXoHkzyOj4OV0sCoKFmKiBGvCuhUJ1x6qrbxLwYo1tcg4oeGpOSxODY/f4IW53fe/qphtDwcEkRqbt3JxSAtb9vbZcL4V/Ly7oQ/ISJfZzqGQgXnXaULwXwOWb5qA6EGxuxmarIDoKwrwImqnjryy+J+GPKGRoDyImW6qpkGvriH+QhQHZOkQasc7/+ySFt7rQy0ygpN5rdU61cLGqx2v4tqRCLmcIFGP7gHgbq3+zjjG9xPCsT/XopWsGD8txPC6nb0hDNEy73vP0kyyqIAyPiLy0d+PUEMhxcTk6qSpsK9zGv0bhFjY2hiTP0FdVSWLvw+EUBI4Oda6MjXp5HRGW3C/lfoseXKBQZhuZ77OSr2pTGKdNm3jBFdKEAnmv4p3vVjz61n3Pxtrgr5e8qyzeFKu7GfnF5S4Oi7p3S+LfJtARn4zIIyknRp6/KByEYlLd+oBw8YgAK1bEPnZ3xY1FHw6AWCiUcVOsWqqoFDjIuo49BUisG1oC6nx7rduVbKwy8y8jxswcVOYpd0vwQ1PsgNZxckD2n2KqXcBsexyBbgkcPLUsCStYoy0qwdTEoYMKfZIrZqhkFqDv3jLMxvPUTyyDD63hxeYEZRWvrVXAENCd4ziucckoMWnuZcNCJPnyvFMG18TEvk5sB3dj2iJ5puAs
 3KDYGznD
 nMa8b2hkYaLz1EzndYgIWm5BdC11NoZ/VN6phA7qqb49YWIljBnhyihULK4abqo4JWsylxyfQNjZgFsX4bivTQF3ahn8aysf1uEIJ7cA7rrJ4eTYBkco8L7Nlp1Ap7HFVeXD9sG2JqYaV4kGvHvxQ/URWDaEKb9TP0GcTYaTpD+KGjfA+zOQsnP1ZLD2jAkeY/nVN3w67zP+NxH8gq8VSfxCP5C0rL5oVpO6G9R7yWftfMm6TCrk/B1fwkZGCndVJTofPreh8zoVQum9Fq3rDl5tBUyJYCt0Q5xG/z+kJV6+46AgzB9crRGMjKpc+579Eb2fj9/3bj7K1yVzDK/DTNJytDB9RnSezcqKFthJzHinShVOFujqNyYzsp26HzOS0vDdRv4lhqqOz4eGW1WDepaoZug4c/W423iw2tnGxjNVjJy8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 10:56, Sasha Levin wrote:
> The series also still needs an Acked-by from an x86 maintainer before it can be
> queued.

It's a NAK from me.

This looks like a purely theoretical problem that can only be triggered
in _highly_ contrived environments. I don't want to ack it because then
I'm on the hook if it regresses something _real_.

