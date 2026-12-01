Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDE9B606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3Ihkjmj
Received: by kanga.kvack.org (Postfix)
	id 1ED646B05C4; Tue,  1 Dec 2026 11:44:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C5226B0600; Tue,  1 Dec 2026 11:44:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DBAB6B0603; Tue,  1 Dec 2026 11:44:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D1A26B05C4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:44:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 26B8D1A0CBB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:44:54 +0000 (UTC)
X-FDA: 85495988508.25.A9C7C3E
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5AE9D4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=a3Ihkjmj;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143492;
	b=UOO75sfKHwqNzfwQRje/xlgv9rE1Ye9kLrUEdTrW+GqfAIOGoz6uDAcfuC72b5Ykfatw0v
	ma2ZAaWPnFB9IUfxyYfcZHxWujXf747n5+eFKgXKeeiW0uyFZFwyPP9Ukn6aS2g2aYt8oK
	FO2Z1EaEOKPHh8g62M+BEydSrcTeV2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4CgN+1PS2E72LKb//AsdVPdP6r6gzYdHSaVVzO+CYBQ=;
	b=ikYoAQ+wlWJN8oSyNvruCEQ+J3IT1/+NFjpoCxOyd4oN/j5XJ2jfqfPTCtcmoLDbUqqn+4
	1UVmwWzVGlIu58V8pOWJ2EEDQBFoRbeFeAA/Si6zNdOG79ZDwqRlGfJfI+ICKaDUI29VXc
	4tbkxfjZCJKAhDJDX4IZFPmuwGyseFk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=a3Ihkjmj;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796143491; x=1827679491;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4CgN+1PS2E72LKb//AsdVPdP6r6gzYdHSaVVzO+CYBQ=;
  b=a3Ihkjmjv0a0IWQh/STvfOUlhdePzq0QuwSRu5/ihs1Ouj/hb/tvcUcl
   qhRwyVki/7smY8RuM9zP6OO8wsPyWz5nQOX3B/p2NJKT6RJBhysYlCh8R
   3rx5P20KW0r+YmMQ1Dyw01yFyIqE2IDnq60UHxGV6m5vdUktGoiUHnEo4
   FKVXxP1wM57dlpUQrGAxNwuJWRbMfR3qjONb0cSB05U6OwrxsJaBDRlvJ
   wAIlAyfENi6LIKny0yz+/p+/GZjKuoyu/cvXhHTnxt5sFLMpSLd7MQtcA
   8YO68heh6ycTLXPYQ93pg3R2Vc425pPFSdesFU03SekAwnkdvq2lsZoVH
   g==;
X-CSE-ConnectionGUID: u6VQCtKIQY6EUGruVJmj2Q==
X-CSE-MsgGUID: fjwMwy+2TGKhjGupKzvK8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5131752"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5131752"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:44:50 -0800
X-CSE-ConnectionGUID: mJkPBpRtSiCIuKRZDqAWZw==
X-CSE-MsgGUID: v1yNCFgbQvieDfRmd0KqFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13406271"
Received: from jjgreens-desk24.amr.corp.intel.com (HELO [10.125.111.28]) ([10.125.111.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:44:45 -0800
Message-ID: <324af31e-b9fa-47fc-92e6-d2085775c845@intel.com>
Date: Tue, 1 Dec 2026 08:44:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory
 transitions
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Thomas Gleixner
 <tglx@kernel.org>, Will Deacon <will@kernel.org>,
 Russell King <linux@armlinux.org.uk>,
 Benjamin Gaignard <benjamin.gaignard@collabora.com>,
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>,
 Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, "K . Y . Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
 <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
 <yq5apkvl3qjx.fsf@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <yq5apkvl3qjx.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: p77samm1cubw8t1digmcbrxwsu1fteqz
X-Rspamd-Queue-Id: 5AE9D4000A
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796143491-152311
X-HE-Meta: U2FsdGVkX1/S28zigAexN/n0FHepNrt2xb2xtH362fcNINiiv2+laV64Xho/Vg/gSwDptQmBOVdBKkpmQVF6MG6rO/Mj5yARVfTZy8Exubg6rflhZ/6oeoiWIzZXlErcvGlSJAnEy5yI/UZP4E3U6qmKLMbmLtNNHkRa7xobKXcF1Ad/L4RJ4K1H52nTegqvadkiT6Aenmm4hU5dA315EtdBAYYyZYNkAN0hq+xFelFCSatAcZjHTOi/XxluHrQzOtHwVloq3MeN2/8pcfl7tJb7Wr8Bl+BSYZWpvvhoh3S36wzGivE+dE72KTjz4y6ytSXt4SnOpD1pIYeGbpYvNpaGBfsn18fqfhT4fqp4gB7ZmY8H2znaOJDCPx4a8bXkJRLcRe2UvfLsg2wthmGeAnubOVgv6Np8uQ8N2Aj/u0P9+I2WdXMXl0GF3glrecDlfBjLw7ZCGqcy/40bt0IX9+S9fEZPf4DQfpgNazJ9QxC+qeA9iec/VO5j+XoA1dVUX5f0baI14hBnOCHAbGoc6w8fQc424NYKnvM1DxQ3/DPTJKCM23Z2ueSYDLBnt02e4PEeR5eKr8DZYteALRo7e+k0dVlF9rArtWRLfRBH8SQ/ydbh4t8V9Zf6vWUJan417UFEj7emoYayQKcyiPVhWj/rNlVWvkgx12wiVpllQBckuHX9svOZv+sHVgKTprVNgEo2dM88iHMJNup3EzT1yz3O/BUFq5V8looynXe1+rTH8HReEK965E3Oto2thZTb5Y2WAcS2ERmRQljeqYgKywbhk4JTNiDSrGM4xMNJHWEAdEBDq8lgjPP3f+6DDX+Q1wVPS6SiGxkvz9FDbB93kSDvR5vW5k2raEF2hrpbUTScbBsP0VgwHwANWAt6KEwDbhTHPmKw5fLHAoNoSHuEhfpJwbHImKmfJUqE/CLmvdJ8Fyj+fYv8WP+zW5oOy0BCPqNE2C+oi+CjuDkXJdm
 pyWWh39E
 8KkhwB85iWDCslNeum4sgyZybyg6GCPE2nRMAwCnhlbP4xok6HqYjG2tBHed6J/lXYWXcdDWfBiCXd01JhLhVdJAXjSQAid81D1yZkbG3KiXUfbtNBMxKL3w3UKvKtzDWUEhI0nYOZhM72Xg1Kky2ySpG/sv9BTjCCoG0D6ZBU3nROJv3jK695GAKqZwWh17FoCDO8lBQ7bmQ6COcE1tAxwQkl1tgElJkwUow+CledQxlakp1/Nvfc2iVRI6txyh75J6SvWm00+a48Sn5kd/qlHfY+999w1zmhdyNA3FWz69KRbejgu2XRW4o8LvNu44pruLIR7Hx5ULQM/zmMYjdarp73xca/B2gDkL17I0sKBeIv55Bhnnu69UtpNyye1+n5aTgniiM8+goqYOTGlkqnAzlUtsoyy/gHq12OpgRNViS8uyf6ssHDz9G+XKDk38owJpizxkDbQK+IJy+GcXyj4R349aGky0xjPvdVr/hFqB7DAmtZW/SauJUCJSi30XFVen6N5hv7w7lAks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 08:37, Aneesh Kumar K.V wrote:
> Dave Hansen <dave.hansen@intel.com> writes:
>> On 11/16/26 01:11, Aneesh Kumar K.V (Arm) wrote:
>>>  	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
>>> -		r = set_memory_decrypted((unsigned long) hvclock_mem,
>>> +		r = set_memory_decrypted((unsigned long)hvclock_mem,
>>>  					 1UL << order);
>> NAK on this specific patch.
>>
>> Good idea, but this needs to be broken out to do fewer things at once.
>>
> Are you suggesting that this be split into per-architecture patches?

Not necessarily. Just smaller, more reviewable pieces.

