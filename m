Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1661F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X6pwMq5c
Received: by kanga.kvack.org (Postfix)
	id DC2476B00EF; Fri, 11 Dec 2026 16:25:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D739F6B05B1; Fri, 11 Dec 2026 16:25:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C61CE6B05B2; Fri, 11 Dec 2026 16:25:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9FA906B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:25:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8379CA8915
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:25:14 +0000 (UTC)
X-FDA: 85532982948.14.548010D
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4E20BC0017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:25:11 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=X6pwMq5c;
	spf=pass (imf28.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797024312;
	b=G04EdFQbulDhoK4jb5V0UlR5u8hxD4XIks6wNKNFt46TX10xkywIzMB/7cwRUOL9iRUmpP
	e5GXGLrn4HdnXFiVaNUJ3HsVAvpjKe6Jyf9Zdn7grwV5wULeYuxAvfsRGVGHnvgcGC3nPL
	8I5jVhGSJcS5GHv23oaO+QZ48HsHlw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797024312;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i7ijjvFbiQMkhJfzdPrvwpcX0Or7fyzAdQD8C+8x5GA=;
	b=tSwqQGy8cmvvRfSEXAqRb+JfM1Es3P5CmrIfmaOIbTiOHXsZinQyzu5UylHcoiwztMgUQc
	oHuHdeD/RpBaBaaMOe9YdNcMhLnTCRaUCqKljGGq1QGDYa1tL2U/GBE9KkkIAHNTBeC5bZ
	aS6q1Vy6ZDims/FSvRRdPVr4+8cy2vg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=X6pwMq5c;
	spf=pass (imf28.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024312; x=1828560312;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=i7ijjvFbiQMkhJfzdPrvwpcX0Or7fyzAdQD8C+8x5GA=;
  b=X6pwMq5cVOlxo5eIzzq+PoTLwPXrQ3Z9a7XpoK7CFjU+ZOrZPOcHSwsC
   I0IZxxvt/8uuZlPnIZGvKcHukvP2Ro/C/1lnJTcAA31PIR92UV4o2NLj7
   4NQfbAQ55uR4CRbZ7KM0UA1JHT9v150Zb1jupOR5vbGvpNWuuLXS++3+c
   nTatOEcKip/KH7ImiavIRkIJKb+X+layrQTA20i9Noc+ord0T5U5V2a1c
   1AUf8cgvZpmb03bVxwGD5Cx5zgpzK5Qwjc7ALKAPH+w83KySXJSnpYLVy
   YJWmPWWXxBJigH4KjYSoL+JikMwMtpEZp3qr5to1i7VrWhlJy7FYKxfRI
   A==;
X-CSE-ConnectionGUID: IILOQMPaSBiuKiQ4q1qQZg==
X-CSE-MsgGUID: J7MfEfRhRg2FMP4B35l1xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066799"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066799"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:25:09 -0800
X-CSE-ConnectionGUID: 0FiT8p7GStO4qRxZcHunPw==
X-CSE-MsgGUID: LtmsA4yeQEups395H/DeHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16521583"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.120]) ([10.125.109.120])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:25:08 -0800
Message-ID: <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
Date: Fri, 11 Dec 2026 13:25:07 -0800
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
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <179701966063.7.4608772741601792994.1853951449@8alias.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E20BC0017
X-Rspam-User:
X-Stat-Signature: 1t7s5q8htds6tgbokbxaxhmz6gb87wdc
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797024311-771837
X-HE-Meta: U2FsdGVkX19wp3ixUM4nFAjDZcTgA58GPGKX/xbUhgBaV8aU7yIii6FK7xZBO2Oh9yBe9mvo116n7xfwUqGA5X0YxekFDb91GrZYtncH0dENUuKBwyVXot432vytngVQi3pTnUTLsZo5ChUu94nZqg74tfk3rPbX0jENmAoOgHyf2RY9/xahiqwQlZxe6xh83cWMjyFNei+yrpnXiR/a/D3qMSqwqDQK7sj0YcC4Sqqc8CKBSeE32BUxQ4CmTySRR1X/kDFAn+Q5A5EdDKAUwtz1FNISLBZi+PoKbRSErcgYvHOP3WqHLpufWnh0ioixJf+3+IwIG9zhJPrXTd7v8j3naPTaaEraxNMi9HROXAUYPsej1XlbBhlxhjQFGAbLswbKut/XJl6qtxYERgIKtfG22NitV6J1A/FpgQHqCfH5atM8SJ6tPK3BRGPrBiucbEryDkSAlbvLQ7i+1b1gUZ+Tx+0TzRNbwmosOZnHU3gX8Jn/dgs5orxQDEg/2iDlPfme6cBOk+Tj3obr65kV6yTT5R1rA+YqZMSYKtkDaIyUtZxQnX8xQA9MQ91FvWzViyqbqLUtW18Qt4IuZo+XG8U3179LrwqlxqLF69/Lz9LRwhB/fvgy7m1ATuoznrSVj4qGtJQS7xkrNcIhUnHzc4h5HKKjDEgqU7X+CvJ36pmjtggVdvYH0HSyeVUHY1NlefRFdhKzz+SOI5Z2bTsTHCNURhNqkL8RVNfN0Gq6bAZdvMutwF/Q+sZOLFRn58ewaxtH42du9sKyBPh52BOwgRLzo86Bgho+afUJbLBicLYGTSeT9xGhK6biT/WC7A6b3TE2Yzdf+ehJI759JwGNaaciQXTWAX8g6RSdZmjdoY/4wt1unZGMy7jVmKPhUZTbYNaiWRoR/XflUjanONK4j6lW6tV/vjMkJPwZ+Gyztg+Q6BhgeOBBE/RDPRBslB905+G2hhg55yuZbRVi4jA
 J2hh5hNz
 PaNSBnod5wic0xUmfkhu4WXKBnHBkyio9Pyb5CUDqqDorIqkIeAbVVUuUvIsUq4DaFO0sKGD717ksd/2fSm56LBM5plBGLct5GebDktDYPBwU1vs0J0mJdxf/oaUGMdQ7FyTB47i0M6StfWy3bo8uSAEzs+JMJIi1Ya26dA6872ldIxEdHk0HruqYhe5iD9CFgOQaDbN+WKclwg5hahx/PpOz0pEik7xFoZGz6e6mx/8TAmR35G2knKOwu8WOQjFQ4aj7pEqmZyj1FDtTb/2WivsS4Df/8CLvUfxy87i2EW9dEm+Zt/CAQOOiTDanPvvm1s7LYnJaGmbWNDlWa0OX+2Rqx4OOnBpLiKPEEwvGBW3d7by1zJJQdfNCp4MuA2hvjCOVzhvwMjU88q3ns9HPntn7gxchyWw9Ng2ba9vsBMi0G1s8ylgDkw2Hm5of3lpCcSj/I3UUqhtl7nYL2ZbsxqgkHsHJJjnmvl7uX3K8CisyiIsgLXR33vOClTKIj8MTbmp8pGP6zt14HuY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 12:07, Radek Marciňa wrote:
>> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
>> 64-bit hardware? Is this even consistent with the current Debian
>> advice for running their remaining 32-bit builds?
> I needed to compile something in a 32-bit environment for testing.
> Incus was handy for VM setup, but always uses qemu-system-x86_64 to
> launch it, which explains the 64-bit part. And I bumped the memory to
> 4GB since I knew x86 supports it, an I wasn't sure how much the
> compiler needs.

There's _something_ else in that setup causing this whole mess. I have
run 32-bit kernels under qemu with >=4GB of RAM all the time without issues.

> Presumably Debian should support that since they ship linux-image-686-
> pae kernel "for modern PCs", but I didn't immediately find something
> more explicit.

We can nitpick what they mean, but "i386 (32bit) is no longer supported
as a regular architecture" is a bit telling:

	https://www.debian.org/ports/i386/index.en.html

There should be nothing stopping you from running 32-bit userspace on a
64-bit kernel, btw.

