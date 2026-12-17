Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D53D606A333
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XAXBJTNw
Received: by kanga.kvack.org (Postfix)
	id 2CC706B00EF; Thu, 17 Dec 2026 09:51:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27C7D6B05B1; Thu, 17 Dec 2026 09:51:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 144E56B05B2; Thu, 17 Dec 2026 09:51:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D0DA66B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:51:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 64851140238
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:51:25 +0000 (UTC)
X-FDA: 85553763330.17.AE06885
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf18.hostedemail.com (Postfix) with ESMTP id 976A31C000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:51:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XAXBJTNw;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797519083;
	b=ujaTbrebsDTDBaBbLQErwJcnlrdR1rzy3heObchV0imgoRhkBNHz9tUym8iYRn76A5P+5T
	3uGl5T/sP0G6kygGwp+DeCRLqPGCuDIlYmbmnHmwcpq/qYgA4tVfjqr5fsWeCS2uB08XaV
	lp+t7q/9V//I1q7Y1S9WDdG0i4a/fgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797519083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NLyJDCrQWzj35Ic2yB54sQstlDsy6pZPdqsdTQT07Lc=;
	b=qVyN9Gzf9Pi+AWMsy9s8Qz99MXdM32+GYNV0x7l+Z8U8ex4+BXnUlI/FsJw8+JRgF2x7wK
	63w5i1VlNbF9O6aG4Ua9f8klljMhTTTZW2LBwjv558nCr9EV2r10iEUvTSt2bwK8j1CdJ9
	obrURSABLO6oTF7fiAxgRPzZqGdCwSs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XAXBJTNw;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797519083; x=1829055083;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=NLyJDCrQWzj35Ic2yB54sQstlDsy6pZPdqsdTQT07Lc=;
  b=XAXBJTNwGCbBkIUMEC6m0UyiuNX92L7q0B9W9/3t77I47acTlHl17krA
   zG/mA42iM8Ex/lhzL0+k6XWd1sbVVkgASPApIRGC9qtR2qqnKVC1OVqXH
   hDjAY8OV6r7Cap9ffKGOolLDYWxZ72s/GYkp8IAx6Tct9yYRO5ROYaiXs
   hbylGdedcgLDcpzk/Gx3VsAu4b2x8uFikS0QcQGBLp5hh39jXoOmajj5T
   6lBDPxJjwlYIinlZgpezvdi7xNqVSdoqfKdog7GbzxXp8Yp3amINodDkB
   3spL3pBsCK4RlqB2kxZfh5PptPk/MdMiQpJEr3dvty12Ryow65SSmt9vW
   g==;
X-CSE-ConnectionGUID: 76eDqKrWSfK1Tu2J2LaLWA==
X-CSE-MsgGUID: yDv5ez7tRc+u+yhaeEbDZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6532162"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6532162"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:51:21 -0800
X-CSE-ConnectionGUID: EgsYphWMRPG2t8pBM5nfUQ==
X-CSE-MsgGUID: ICZa4hJNTvyuX9lpNGBgLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17549546"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.110.135]) ([10.125.110.135])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:51:20 -0800
Message-ID: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Date: Thu, 17 Dec 2026 06:51:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: Borislav Petkov <bp@alien8.de>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cnykdw8wwc87eukzy4hahgna475yp1eo
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 976A31C000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797519082-272139
X-HE-Meta: U2FsdGVkX18DrLlLHwaRgKSuoEPlqYe6hueq8VQIzkOci5z01Sfh3h7sIERtpXvNqzw7d7YG+d7LarVEpIyPNXREMNz12DZy8WsMQtF2bdTrZzYRBdISfrR3nWn6Ur6cCXc1mxBV2EifJLq3CSuGRcEjgP7ZC8W/OLykcfydeGI9CqvC777CmDPzelFxGr4KYJM5htqyley2i9edqGQPBUQR61rADn7UM57pvtED+zNUb+RTRr7Hgjya82HYLJoA/J6582xgXU5B7a2joybnbo6FRmYZqgZ0Vn9j1+q+WZvQNpuMu6FystqVDK6/etK9nIS7Q9MGGeGf955jmUYnwMZG4CvUNjEtREZwZM5il3WN3nMnoMbQmdRMIBJExoc52y1+W8xocKZma22UD2V4s0PO2h+heqNsvmuy68qSor7NGmV0+g2P8fn/fEwds7vPFafNs0crKM6fbNr9FroWdxRlZI3BFYFlqbIEKNEjUoldHgNB9AjiIaGfWUsOLBV1eaSkSBBLA1JkS4d3DkN84ccacQLEpJ+jZfy1+J2Y3h4xTN4JhDf3YBKPVV3vBnBBjvwEAWfGMdThsNYsR6NiAkEpOhSa0EeyBg5h906iuv3M892ftGBLsFm9PUTwjUohTIsBJjPGNLOGylLljgcy759RaxJvAGLBT5xH38i63v8VKqbK10H+NvZ9Mgof1VN8DpMBu2vKfgdVqZDlykleILcBCHSDbXh8763uSUM4owAx7/UXt2zvMZM0Pms7w2/1iPRuvYX8EnthSsLTJRdhwgoryncgKDZaVRcF32WTwgz5EsZzdYywfznsLY8KWkP1V8Bc1tfsK1FSJtBBrB97g7iTPg6tQYFUaW9Z0Uzo6FXZyv98aoRdwMwVKguMQXJWq0W7xL9MoxVEEEMmpDks4FfK8XDCStan0QgXnDK3oUEbSGKBCI6j9F89wk2GpFP31ndZNYlFJczyyuufuP+
 yxL24v43
 huB62hReK0zxPNTFyrds2Sw0c8AVzaGD9ug55/htzx/bIZMpbqNqvRJor0z2Fnc+KbGRxlHG+Lc8BoqLYoF4UEL1lyTnQfuHU7991/IYApzqHDU5zXwh1/8fjM4M7s3e7MZxXsMxMrWZ7FNeNS/V77y2bsyO9IpQWQ9/GAgGIO0BJ9hRYfn8cZ6eeI/dnl9fLjH4VyVtlzoXXcRtdtAJ8onyw0rogtg0bIivKTvF6olCDHNiNWfU8N6VETWnNCIF02f4Kiyb/z+92RfbtFLkWjgJvaMfo9Pp/oe96A/RU++PsGM6NnPDllM25i8Lq2sEFW8kNnEKa2ZmpKkTBJ2/3V1tvE1nAXuprsQsKemj+crBJIzftMRcQn3ldmkTucIYgJCegquSnP/38Z58+7vaaH9Kym+81vZyf2osq/3ltQMUduNU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 18:42, Borislav Petkov wrote:
> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>> I meant the CoCo firmware stack. As you can see from the existing x86
>> callers that need zeroed memory, they do memset() after a
>> private-to-shared conversion because the conversion can modify the
>> contents.
> What CoCo firmware stack and what does that have to do with zeroed memory?

IIRC, there are SEV (or maybe it was SME) variants that don't hide
ciphertext. They change the memory encryption key on conversions. Reads
after this see the old contents, but decrypted with the wrong key.

It's not quite right to say that the conversion modifies the contents,
though. It _looks_ that way, but there was no actual write to memory.

TDX also _must_ write to the memory as a part of the private=>shared
conversion process. You get machine checks without them because TDX
endeavors to hide ciphertext.

Aneesh, I also think it would be a valuable exercise to collect all of
the "encryption" users you are targeting here and explain what their
properties and constraints are. That seems like excellent cover letter
fodder.

