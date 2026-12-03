Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E0BD606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+Fwjwmu
Received: by kanga.kvack.org (Postfix)
	id A74486B00EF; Wed,  2 Dec 2026 19:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A24A36B05B1; Wed,  2 Dec 2026 19:35:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EC8F6B05B8; Wed,  2 Dec 2026 19:35:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 54BF86B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:35:07 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CBBA6160524
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:35:06 +0000 (UTC)
X-FDA: 85500802212.07.67E40D3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	by imf09.hostedemail.com (Postfix) with ESMTP id E34A6140005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:35:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=I+Fwjwmu;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf09.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796258104;
	b=f5GoMMUdhkC+uIKbtKwI+HRW7wwKVeDUHIJ7Cvo+VqahBXVGWqz4si3qvgW0ojpnB2GmlL
	9vdkiEzmLpJyqzFjYuTtTeJEsG5c64CDBYbgvn75wq6QAJk5jWJF27eY33g/caNGsgmpiA
	CYfMgMmXLUSMTCFbPvvqq3NrPPo1MTg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796258104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3qFl1qcleYb8i95VVT2pbu4Jf8AOnoRfvA9gtWJf3Mg=;
	b=zsyYfG0/81klT6ULl7YRMU89WRx8DMeSD0gmh5YcUp3DyOYmhQ4bygWFMKHvcoc6XONBPH
	bjUgIiMf6SoDTuc+rl5eHtLNtWW7n/nqVQJf7pjPjwK18dgprvd1vlKYAZfVHt0k+Pnxpr
	0prdhXVFTlelc4brxZl3HZqVSAP5k1g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=I+Fwjwmu;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf09.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796258105; x=1827794105;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=3qFl1qcleYb8i95VVT2pbu4Jf8AOnoRfvA9gtWJf3Mg=;
  b=I+FwjwmuAix44HtAhYxFo1pJS5BBJT2mRSvE/kkkS3Pa+P1bjWl4BH0c
   c3QW7g717/SdjhjHh7lD2TUnc8rXbDqOiOHs7to8ZiNxaeiNfKklQKCMs
   PhwkpiEbl9nC/+A+3yXLBLaf2QT7kd+IAARNIaD9YA4SELx8zlN4FmUmj
   Aty5eoCdGNTJj2cff3V1bEDfllfu78nT6wgIeLll1NT20QTij+Iweiejt
   KQcbjQ16E0SP+P7ojFcTDT1wTKLIPkJ01tU+jcGMdua+z0QvtNpa92/Ql
   VCcfSeRK1y6kcYXXKgUvKDD/3Jq5pYWnNyJKByb56Fh3ky/LJFLBtxn0l
   Q==;
X-CSE-ConnectionGUID: iERUYXRTRY2Vb+XtFqNFww==
X-CSE-MsgGUID: dHdnKI4vShuZg8qpK14g3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5082346"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5082346"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:35:03 -0800
X-CSE-ConnectionGUID: oJdlP2y5RjWbOs9lVlAFjQ==
X-CSE-MsgGUID: TjBt5ZOxQQ2d6X1q4eU0mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14232037"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:35:01 -0800
Message-ID: <13f4b407-7020-451f-89c9-61bfa59c763c@intel.com>
Date: Wed, 2 Dec 2026 16:34:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
To: Suseendran Bhaskaran <suseendranb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Changyuan Lyu <changyuanl@google.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang
 <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>,
 Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>,
 Mark Rutland <mark.rutland@arm.com>, Michal Hocko <mhocko@suse.com>,
 Oscar Salvador <osalvador@suse.de>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka
 <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
 x86@kernel.org
References: <20261202001946.1226273-1-suseendranb@google.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E34A6140005
X-Stat-Signature: ia9m5cq9kic5anijwu5oiye8xx9m1ju4
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796258103-351436
X-HE-Meta: U2FsdGVkX19sUse1lpQRfNgbcq8qsaRAvZBDf2w+B2nV4m0GgArUjR4wwWFQg6kaqivHqb9TFtaTdcDHfFk4RqlY0nKbBLSWJSHDo3SLyXcO0e7VcbAEIt/5WmknzubzsGzreiLuEuAB8Kj+nB4uiTg/C7BCOSh/cPESflH5TNjDA1XJn9b/tPRAMEf37vJfi6rWV2OD60ZKrqkQ3mMKmyHW0JnaLqqiY4H7BKLTxe0jn71UuyOniFzMg6eFAL+A0amXlQlMuJiNCuLs86r0NktvueZiP0/ePbjsrOLJtKATDXgN7nISPVOKIOKRYNhdIxLTH3HoeQYpQLmVyTdX4eb9QLdeNdOf2QMDP/jXf8MALACUNJ/ZesWogGEEb2wbB2sSV5+yX/UtSEoUevtvAS6LDsyECtyHiw9Z+Gsg9TVEL15IqFJ6pDuoTJEuypf2e+y7eXq2T5X+VHCCkLwWLp+kOhPHRZLT1EKKXEZ9N3QRgnnz5oW2F8iI4IE9oSBCYvvEIysPt5foBye46mRycIU3VzAIumFgkZV48CurQ8LNcDPoVfV+xTYf/ex5aZZbxRz+61F0/0Y9hgKuHjZYtPFTCZv0YqFmSEq0O9IpKlCwOFD8CAGnuQVYGqSshtKHRuHmmUchc18HTFoAiMIM53KD1q6TA5U3QaUw8MXCv1I86HH2lbk5/uPdzu5dVHFx8kcpvt1CcuvfAzTuxMyUTX8HKxdjVOhkdWaIW9TgCEGHyqun2ms6Gk+W4iLvJMmzRdsGSTkSgKAcSsLEFzsXhH2usmLJW9Tb1AxU5RLc5dk/itCDpT9ES8H41bE1Zh52G5ydJtxU7VhUOq1RaTA6XtewUCanYl45yeLJMrSpeaFdJ5hHyqBUV4lPeigf4WtNtvvZf7PGXe6Ke5LCHdHp8CRaXRSioPe8D2IKuqw+PmgGJK0vU8FBK1ILVQIKxgHjBRRgSI3BbqqGfnpOQVE
 uo9oZ/ND
 OIpI0uWBmVX9kAeULnEYvcZFKwzUN+L6vbq6Mj2bFlw5kaeWTEe83faC0AXUIRWS250EONAAcFtT/GxuV5QaZkKraLcFmWToKHMr61swQ68YM4mpOkFJABRxqIYocOEL0nsIO9QytM6rvn0XT0a9XWIO8oBFPb8gG1DoOXBmKasu6J2EOQ9dUDY0nCDcAQJt0/JNMOOqmeovicQ48F8Kz60dzytMHFf+2P4ECpK209pQKOnZ+FHC6wmJmFrH7kVRq9vBq7vG0XFV3uh8OCNIGOm/6LvFTCSUXm2laVE9JRPo2XLWaWM6hSXVU8maE03ps9wlUhcm5yrfg68Tsxgiec1q4XF+KUaTwai1j+T+GVKZqSfCAG7326dFuAzvzj/6ZbV4HTkc5ljHhSollO3MhgKCwMy+59l7K0FLSf4NE1aCzFyQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 16:19, Suseendran Bhaskaran wrote:
> Many server workloads need a portable, NUMA-aware way to carve out large
> aligned regions of DRAM at boot -- keeping only a modest pool of System
> RAM per NUMA node for the host kernel while handing the rest off to
> external memory consumers outside the buddy allocator and boot vmemmap.

I think this jumps to the solution space far too quickly. What is the
actual goal? What does the carve-out achieve?

Do you just want to do your own memory allocation? Are you trying to
reduce 'struct page' overhead?

>  - Runtime memory offlining cannot guarantee 1 GiB physical contiguity
>    after early allocations (and boot RAM cannot be offlined on arm64).

Could you talk a bit more about this, please? You're talking about
limitations of the existing implementation, right? Why, for instance, is
enhancing runtime memory offlining to fix this not an option?

