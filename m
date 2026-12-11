Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58342606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTyCmR3w
Received: by kanga.kvack.org (Postfix)
	id 6DE5E6B05B2; Sat, 12 Dec 2026 02:31:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B5F46B05B3; Sat, 12 Dec 2026 02:31:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CAC86B05B6; Sat, 12 Dec 2026 02:31:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 39FB86B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:31:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AA44440B25
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:31:11 +0000 (UTC)
X-FDA: 85534509942.26.3C019F0
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	by imf11.hostedemail.com (Postfix) with ESMTP id 046364000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:31:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=TTyCmR3w;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.5 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060669;
	b=rz3EjDm85LLeW0yWI83LwyUtUKgpswtWQ02pcmbKzvweuq2apCvbBlx9VWNejPxjhgjgVV
	5/HYLBFSNI8kmG7SnDbE2m3bpu3eFaOK6zUktmVwhdWwMDaTltu8rTVcLGoeuwOBp3gr6H
	V1H5ne8n/mLvuCPI/BSp7LEzVQ/fukE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/e2C0Xqc3SMIN+MMA0PISqkplFmL8nshJ+Z3j70sYZc=;
	b=gKIePSlgcO8/kfB86izj9Jx55nNuLIcfUVtWJOgHoeFQS+JeNQHqpdnNU6YXz34WybPxGw
	Nb4HNLYVg1icOf4xd/avcmYPyYDw+2fTkyrqvSWjAu5e+ueAORpSoZWDolL23snlHlF6Vp
	2P/CNqsn2ko+Xl4F8rFML6YDihYkxd0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=TTyCmR3w;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.5 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797060670; x=1828596670;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/e2C0Xqc3SMIN+MMA0PISqkplFmL8nshJ+Z3j70sYZc=;
  b=TTyCmR3w88g7bibO0rsU/l54FlJtQSZdzwLcC06/3X3U1CuyGb+RJey+
   7cusUOa3e5pLJLGavGQD4MOq2tuMkIjxX28yH7ZSX8N7WjLJlyles6NhW
   58Uu2P2CTae39n2x6jQVVB2ArlYAN5tGP4MuthJfxnUtfWCd68iUOFOET
   qcFkz8Kq7+0HdUEpiRPyFHDKTWJARGVnUWGXRKdbK5Uq9GtC7lkXIDTrn
   HfMX5it6vsWb9inK8u6qiGOuKflCtQepV8s9NTS7wIVKVHSp2Yz1C8rxz
   uG2tw+TSukm+QsWDR4r1MhcjztdnxAXiHFbTAWAgfvS0ctNwvOUNHFkhd
   g==;
X-CSE-ConnectionGUID: fsbROm4qTq6OeAs7mLbWXw==
X-CSE-MsgGUID: TOEv/BySTxiNHdo10OUMyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="456817"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="456817"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:45:12 -0800
X-CSE-ConnectionGUID: HiJEPB6kR8yslXQS29PNmg==
X-CSE-MsgGUID: hNfpVI0RQdaeizb3QPKcjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15731914"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.120]) ([10.125.109.120])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:45:11 -0800
Message-ID: <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
Date: Fri, 11 Dec 2026 11:45:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
To: =?UTF-8?Q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>,
 Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Arnd Bergmann <arnd@arndb.de>, Michael Kelley <mhkelley58@gmail.com>,
 linux-kernel@vger.kernel.org
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <179701735704.6.3040549551865701971.1853860078@8alias.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 046364000C
X-Stat-Signature: adkxqkpf61o5hfihb4n6ufcdorf18pz8
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797060668-52129
X-HE-Meta: U2FsdGVkX1+dy0zP1Br6l88gWatUi4EnpPQVgUH8YrweL6G3O4ak4iaFZ2IHvUG7SuaF5/t6C+d0s+yA4dTuXyTvtaAzAON5zlddPpOkrzpT6MXRgWRJauF3V+RH1p5cSXYipJpPv/SoCT3wl2uns2Rfb77iZL8jDT5a+I+2fTTsU0X5q1yR7GJMh0jsaEozB9ZQNaRBFyAvfdQPJVblF5+1u1L4XiQbIcY/4c9MpfBJaf393h9tbpevovsoFMckQQ2+ZXT9CVnI2NcSEPpmShuBoYSVGibKHWOQiBU8diszGvpcB+rVae1ys5ejEElU8NvJAkxPiGHcjiFZ/9JgBQ3d/F0fJpCWug3HlEhxJQF9P5wowuH3SxBhCHAqSQbxq1U31oeq4fGQwP/49ZYscdmgU/PGnyiCvpjUPu9f7HxUCFmTrE15wXolgXVjJwndrQ7IPqpjkmvdbTXvkr6Yz2FCsOds20Azuix2+58r9l3DBsqu9shTalLuK8ehaJyxUNm9aU9hwf4f3s8hlryFWkYCn4vjvcrI7q93QAduCO5h3MWgyfDCzcCnOoxv9yrEaO9LErnaReuhyUiSJhhIGvwLln/3ykCVWi9exQCkoGoNsVmj+W1dPH95ULyAOKrzQPGDHxKagScY8OdJV5cqKlUGvcqJbs816uNARdkzs/19MqkTFFyWJk7h4qiw0IkmBZpVmhRHkPJZJPv3nB92KM0Z/4pRkXPHLOlLAR5WAFt0lkiFSDH1RyCBRQbwu/IsTKcBhCGGXhgV+Ja4WdtwZ9mu1kKccr8JBs4P0viBPZ8NtQXWHox0MGrsnvFAsgt9F7fg1PpB4g5Q8SgUoK0/VlDggWdhDXVCiLayYPTy2kLz+DWf6Qoh7mxdw72kgODuX1j6VjqqNPfXSuIokZ2h7QBxbMjdWqt0u9xmLKB3VuoGFFiuqgmabliLzRY3c1V/Ho6flVGnbgQve2klX1Q
 wkIUNKFo
 3QzyrhDQldykBKTrrcMDTrxQlzPyVqvNt+mMPjcaBZxX8G7FDT6RxQHCIjwT3G15XryT7bXDWYD36Djo4yo3KbUeP5t5m5G7MCr25yiOKLYGwsWtw5BL9dwfk1UEfJz+rj11/yjJ+YhqzCcoPLpFDCog1CwB0oYpfjh4R9/92NXwIlPVVyGLFFa+EDMqlAwHQ2YpdWPqRljuxnSJqJYsb98IVE/ad95TrQfzPlOzXimhUsEloKcfCXer2HtU3GV63WN/gGHRLM8xYv1pPsbioBwntqomrUKgOlTFS4XvYVYI/kaQNd2vp65AIvyec4O4i6fxVPeH5PVStX0S5xX8wTa9TH/K8wEejeDrfteaaaclXOkRWw8CxrBA460ArLdSacbm7l/G7caTG0muXkfYk6hxuOCtr6rVfkQLC0C2YE7ngi5yV8NnQCjbWrcnglthSNr8U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:29, Radek Marciňa wrote:
>> This looks like a purely theoretical problem that can only be
>> triggered in _highly_ contrived environments. I don't want to ack it
>> because then I'm on the hook if it regresses something _real_.
> Incus VMs hit this and won't boot correctly with a standard 32-bit
> Debian image and 4GB of RAM. That's how I found the problem in the
> first place.

Why on earth would you be running a 32-bit kernel with 4GB on RAM on
64-bit hardware? Is this even consistent with the current Debian advice
for running their remaining 32-bit builds?



