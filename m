Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42EE7606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SyVG5LJw
Received: by kanga.kvack.org (Postfix)
	id 4D2AD6B0671; Fri, 11 Dec 2026 02:33:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AA456B0673; Fri, 11 Dec 2026 02:33:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C0706B0674; Fri, 11 Dec 2026 02:33:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8A036B0671
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:33:54 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 21FE9140940
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:33:54 +0000 (UTC)
X-FDA: 85530887988.21.0FA1052
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE052140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:33:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=SyVG5LJw;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf09.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796974432;
	b=WJLMRow+AQPxZJ27knk5gpQw4TzM3AVndHFJoQdXGChI1xP4+el1ZWG7JHHE3f3Hy7F1kd
	YdQUawGvOtmt4be6Kaf5nA/rIhP3c06aPFSfCRIXmOMzX8It/wURukI8+ffIlIQM9mw7si
	vTN1DNhOK2+DZsPhq18OkUxwV6LOIYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796974432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d2ohQeLT4hkitcCqAoc/NZs8Hlt+JYVN1ghH1k4fItE=;
	b=AFcNfanFRN8juLQJ49GpYbL/ZPcV7sXbHe/gNhxR6cqvohPmvCWwe+WSQ4kQa8/oSa7Rfn
	esSQLt+Y1p0I6aze9BL3lu0UeN5WBPlCzDBb473nEFoMnRWmzpnOZ/U7DOUVmiLaJLhq/9
	ifTzpbP+YXCe2rgjRalRTIVowqBwYpM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=SyVG5LJw;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf09.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796974431; x=1828510431;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=d2ohQeLT4hkitcCqAoc/NZs8Hlt+JYVN1ghH1k4fItE=;
  b=SyVG5LJwX1d6umBD0JNGjVFB+kBY+hrQOiwueV7nQTszpio7E8A2Axlg
   yk4d7aIuQFs7yzT3Sv1Yd6upZevFmARruPlTd3y1AlXRbNf51eG7BV4Zd
   jvUVVq8mzMY3rQsgMrHeoby0eRvabyigA9fXVZUMGm4YMIQsN5H78uX26
   v3YOjj0ZD15Y1sG4H7sD5IiV7bbHMpzyonjnrK/yUSnhJSvuldlfII0BH
   +mZEFoWyw74o2cjoJbSdgP6IkZown8jdHoOF21tfhjPUHS90+1ijTZohp
   qJDVxkbFiVwvw6ldfBcIdoool4R+GCx9pdQ2nUNfCwzP4LLKz161/6z/I
   Q==;
X-CSE-ConnectionGUID: Lkirh+rXQxamsO7ZxFlfiw==
X-CSE-MsgGUID: N8nfgAA4Tda89Cmf6dOGXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5939564"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5939564"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:33:50 -0800
X-CSE-ConnectionGUID: cDkh5/0qTle29uR0Bgh3Cw==
X-CSE-MsgGUID: dlidUqfVRnabDkZLCGQArw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7296025"
Received: from rchatre-mobl4.amr.corp.intel.com (HELO [10.125.109.89]) ([10.125.109.89])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:33:49 -0800
Message-ID: <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
Date: Thu, 10 Dec 2026 23:33:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
To: Chris Down <chris@chrisdown.name>, Jarkko Sakkinen <jarkko@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin"
 <hpa@zytor.com>, linux-sgx@vger.kernel.org, linux-kernel@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-mm@kvack.org,
 kernel-team@meta.com
References: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1mcmd96ki36cef4h1axeb37mor1g3fex
X-Rspamd-Queue-Id: CE052140003
X-HE-Tag: 1796974430-979474
X-HE-Meta: U2FsdGVkX19JzUkZOlX9LGhf/qDumAm8ksTJ5sxYA8KWZ46CYhdJo4c7MOSgJh2vHibhjcvjHRdQHXj38lRiaPYlFTG5rNltdojbTJOjwFCNJYWP/fdqLta6+Mo3bkPw5Jf8JbTTw1oLDWiUhPZVRroZlZgkH2wKT1rCN058YpD9qcKsjT9VTWndH+Os9w8uGyIHFbTVRSj0a6OrYDI+Y0CBjy3xZtPUk/I+YNnPpC3/OD4QvjWWQrHYPhKdMR2pd0qhvEropi/5x4ud333q9HXblPCllx/Ir9gxTy4KiieCXGvi6QCDclOsYiwFQA9vXbxp9iWXgZl6yRzEWC1VIqQl2Wo/UOuAaQnVo21F7C4wvAzu9s1ardnjSQfJDx/ZWgWPjGqKTcOpx5B34QUEiHFk8jxS8xgpea30YxWWPsLFtEIe4Qb2nnHBvZG8Szwsj2HfGORHwSyx+JC8X6Jp9hx5NDp/mgNwSEOF2RPs0mKrljCHRl2zKmlOG1OraiDKHxVoAARvx5RWe/4kxR/wubgJSD/qMLV1Vr7TR/cqSETvDcMh08rLqCmfl1Wu19azSpeMJCZN2senc04YEBhGSUAXSLBtWpsOdw67EH64PMDGWMCv+Ocb7+VnDqJIpPrgWYm33ZfHtEQjmQQ2GnkMcqBJ9f02P18KiJqQG4KHiAX38UZWzWnK86+NX1JDpTHq7S9yVejh2jKGCmlsFCsd4zgmW61JfGg/Ym54zKy6zZm6+yXkEzcjBDR7ZfTme7yPaVPpd5dGamcBDuoRs26BsaVchYyYRIa55xWuCroc8H503IrDtRNiwvQuYocJWqii2fGGlJL5toGBNS8tqbOXV4yRVCsnYlgbTU8s1LzOkbVBVsrTjifNMMJdhhqoi+83d4mNICVOql+R2JTOtVDfHf912tet0yx4hBBZnKHs9yZh+61EA6Mg3zFHxSUFFU1+aGCrLpQLeMHFgELOvlh
 lVSMlcyl
 6tjiKEMMaNFYKeA8ZvBJx5OfuQT2lEHjWZujUSRHhBaXAm3kPtZDOpdvgEZM+ahfI1+3bC8owKiWJ16VsOkUsbxfszAjl6sNsx+VwSEgPq/sZSNcgWXsNsCz+SJhbd5AQxrGfgqjoB7udABfD8J+Z6S73DgIw4i2C0N5ZfPQTahKyf6EI1kYeQxYeuCaadvhY89S1dPvrMf9XYlA1BbUJ819qOLOg42vHljz0qG8OduSA0zJ/pSpx9GW6s/S7pemljM+1ZNAEDn5ABaeFnNBAKAVv66HFDLimQFVuIlPlmtDWvI9OMZj6PGaJejyPOt4kxr16iFehrh4R/RyYjZ8aAyA5l52qRAkN8YoORklNcUUKlFPw44+GDB9OW1HS21FcbNUtgGpMiXVyufnwQHCCWRMSOV/uXv49W9l3oOROjYY/hD8p8jHRIzpx57FYD+xbSJsCxj0Xctn3zbg/fuUXm3he8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 22:47, Chris Down wrote:
>  arch/x86/kernel/cpu/sgx/encl.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

No thanks. 2 lines of code saved for a completely untested patch.

I'd really appreciate if you would stop sending things like this.

