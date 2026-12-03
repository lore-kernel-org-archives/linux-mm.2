Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 074A3606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXkcXyF7
Received: by kanga.kvack.org (Postfix)
	id 0DAB86B05B5; Thu,  3 Dec 2026 12:18:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08BC46B05B7; Thu,  3 Dec 2026 12:18:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E94846B05B9; Thu,  3 Dec 2026 12:18:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B2DDB6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:18:47 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 51F4FA83F3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:18:47 +0000 (UTC)
X-FDA: 85503331494.14.D5B2633
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	by imf22.hostedemail.com (Postfix) with ESMTP id 81DEEC0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:18:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lXkcXyF7;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318325;
	b=WGMcTM6bOBYszrrnPzg+xazUsl0IIb8LEyGpf9LkrqY2wlBzYUE0QUGu7zB4VC5Lmg5RU+
	VsPGAROj64s3eOC7CwDnVnfw1aYGmY0yzZJEyey08qwVoQ1+Cfby67B+6qcq0ljtJoIlVg
	DRJ6C3nKqqUeyh0JfMfvgfn5kD58bLk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jsf822KDIm6mV+tJXUp6xF9ErBPrh6A13FG6vwRUZ4g=;
	b=NA9VHzkNexU8MkjcVAWM7RwTX3Smjm0l2g/GfV/xjhUy6mW8BoYnF95DI5qBi91BDGJ36Z
	4ezdUwHh1GlswYMpa7zpVxLS0T/B1r5XASWHa/cIQSFWcICvwhvCyTr0DYc6IJ3H4cvLsG
	xw59+xXDKPXxhkBGpRzwwXKCil/TmNg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lXkcXyF7;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318324; x=1827854324;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Jsf822KDIm6mV+tJXUp6xF9ErBPrh6A13FG6vwRUZ4g=;
  b=lXkcXyF7VO0xPsdDzavvm/AjeYR4KQvHB+b2ycl5tmxTcpQWW3h7s1jT
   Dgr0WBCh+dbLRAeCUP8LkJ7dBIgwjIV6VUREDrHu8P29F9DeedeJwMKoW
   WNpOkGIPczcBALuIbWw93zrnB7MBi6f4KS3V6y8vFn7pDt2D+P2ESH7x5
   onsZbdpL3urnd7YATpvd0zyTZkQPxpiEWlBuTht5V26+qUhxx4rGiUPkG
   1EC9ES3YPvE+zwTLdfaqEEQxip6cRgpHEcBQVjBWBn5FEy5V5EQssKs5w
   xeBjCKl+WHeetsWT0PqCwh8c7f0iUtqzdmY3GMMgumAIeGGPQbCaLFAqL
   A==;
X-CSE-ConnectionGUID: iZs8XuVhTMWygPpUnNCktQ==
X-CSE-MsgGUID: JttCmgyXS+G6muS8wXL9uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261516"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5261516"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:18:43 -0800
X-CSE-ConnectionGUID: XbIIvKUMRIOnx4XildUaHQ==
X-CSE-MsgGUID: rE2VKi3WRC62ExQQgAOY8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13783879"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.108.39]) ([10.125.108.39])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:18:41 -0800
Message-ID: <265c6949-2427-496c-837b-b472ccc093c7@intel.com>
Date: Thu, 3 Dec 2026 09:18:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Yeoreum Yun <yeoreum.yun@arm.com>
Cc: sashiko-reviews@lists.linux.dev, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org, kvm@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
 <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
 <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
 <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
 <axEzokrHgG-UP5Qi@e129823.arm.com>
 <97de3320-c9ef-4658-a358-d330ee6909d7@intel.com>
 <58e73673-d5f8-4eec-ac5a-3b8f0b562073@kernel.org>
 <7dd16b92-612e-4d90-a705-f2b5e918845c@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 xsFNBE6HMP0BEADIMA3XYkQfF3dwHlj58Yjsc4E5y5G67cfbt8dvaUq2fx1lR0K9h1bOI6fC
 oAiUXvGAOxPDsB/P6UEOISPpLl5IuYsSwAeZGkdQ5g6m1xq7AlDJQZddhr/1DC/nMVa/2BoY
 2UnKuZuSBu7lgOE193+7Uks3416N2hTkyKUSNkduyoZ9F5twiBhxPJwPtn/wnch6n5RsoXsb
 ygOEDxLEsSk/7eyFycjE+btUtAWZtx+HseyaGfqkZK0Z9bT1lsaHecmB203xShwCPT49Blxz
 VOab8668QpaEOdLGhtvrVYVK7x4skyT3nGWcgDCl5/Vp3TWA4K+IofwvXzX2ON/Mj7aQwf5W
 iC+3nWC7q0uxKwwsddJ0Nu+dpA/UORQWa1NiAftEoSpk5+nUUi0WE+5DRm0H+TXKBWMGNCFn
 c6+EKg5zQaa8KqymHcOrSXNPmzJuXvDQ8uj2J8XuzCZfK4uy1+YdIr0yyEMI7mdh4KX50LO1
 pmowEqDh7dLShTOif/7UtQYrzYq9cPnjU2ZW4qd5Qz2joSGTG9eCXLz5PRe5SqHxv6ljk8mb
 ApNuY7bOXO/A7T2j5RwXIlcmssqIjBcxsRRoIbpCwWWGjkYjzYCjgsNFL6rt4OL11OUF37wL
 QcTl7fbCGv53KfKPdYD5hcbguLKi/aCccJK18ZwNjFhqr4MliQARAQABzUVEYXZpZCBDaHJp
 c3RvcGhlciBIYW5zZW4gKEludGVsIFdvcmsgQWRkcmVzcykgPGRhdmUuaGFuc2VuQGludGVs
 LmNvbT7CwXgEEwECACIFAlQ+9J0CGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEGg1
 lTBwyZKwLZUP/0dnbhDc229u2u6WtK1s1cSd9WsflGXGagkR6liJ4um3XCfYWDHvIdkHYC1t
 MNcVHFBwmQkawxsYvgO8kXT3SaFZe4ISfB4K4CL2qp4JO+nJdlFUbZI7cz/Td9z8nHjMcWYF
 IQuTsWOLs/LBMTs+ANumibtw6UkiGVD3dfHJAOPNApjVr+M0P/lVmTeP8w0uVcd2syiaU5jB
 aht9CYATn+ytFGWZnBEEQFnqcibIaOrmoBLu2b3fKJEd8Jp7NHDSIdrvrMjYynmc6sZKUqH2
 I1qOevaa8jUg7wlLJAWGfIqnu85kkqrVOkbNbk4TPub7VOqA6qG5GCNEIv6ZY7HLYd/vAkVY
 E8Plzq/NwLAuOWxvGrOl7OPuwVeR4hBDfcrNb990MFPpjGgACzAZyjdmYoMu8j3/MAEW4P0z
 F5+EYJAOZ+z212y1pchNNauehORXgjrNKsZwxwKpPY9qb84E3O9KYpwfATsqOoQ6tTgr+1BR
 CCwP712H+E9U5HJ0iibN/CDZFVPL1bRerHziuwuQuvE0qWg0+0SChFe9oq0KAwEkVs6ZDMB2
 P16MieEEQ6StQRlvy2YBv80L1TMl3T90Bo1UUn6ARXEpcbFE0/aORH/jEXcRteb+vuik5UGY
 5TsyLYdPur3TXm7XDBdmmyQVJjnJKYK9AQxj95KlXLVO38lczsFNBFRjzmoBEACyAxbvUEhd
 GDGNg0JhDdezyTdN8C9BFsdxyTLnSH31NRiyp1QtuxvcqGZjb2trDVuCbIzRrgMZLVgo3upr
 MIOx1CXEgmn23Zhh0EpdVHM8IKx9Z7V0r+rrpRWFE8/wQZngKYVi49PGoZj50ZEifEJ5qn/H
 Nsp2+Y+bTUjDdgWMATg9DiFMyv8fvoqgNsNyrrZTnSgoLzdxr89FGHZCoSoAK8gfgFHuO54B
 lI8QOfPDG9WDPJ66HCodjTlBEr/Cwq6GruxS5i2Y33YVqxvFvDa1tUtl+iJ2SWKS9kCai2DR
 3BwVONJEYSDQaven/EHMlY1q8Vln3lGPsS11vSUK3QcNJjmrgYxH5KsVsf6PNRj9mp8Z1kIG
 qjRx08+nnyStWC0gZH6NrYyS9rpqH3j+hA2WcI7De51L4Rv9pFwzp161mvtc6eC/GxaiUGuH
 BNAVP0PY0fqvIC68p3rLIAW3f97uv4ce2RSQ7LbsPsimOeCo/5vgS6YQsj83E+AipPr09Caj
 0hloj+hFoqiticNpmsxdWKoOsV0PftcQvBCCYuhKbZV9s5hjt9qn8CE86A5g5KqDf83Fxqm/
 vXKgHNFHE5zgXGZnrmaf6resQzbvJHO0Fb0CcIohzrpPaL3YepcLDoCCgElGMGQjdCcSQ+Ci
 FCRl0Bvyj1YZUql+ZkptgGjikQARAQABwsFfBBgBAgAJBQJUY85qAhsMAAoJEGg1lTBwyZKw
 l4IQAIKHs/9po4spZDFyfDjunimEhVHqlUt7ggR1Hsl/tkvTSze8pI1P6dGp2XW6AnH1iayn
 yRcoyT0ZJ+Zmm4xAH1zqKjWplzqdb/dO28qk0bPso8+1oPO8oDhLm1+tY+cOvufXkBTm+whm
 +AyNTjaCRt6aSMnA/QHVGSJ8grrTJCoACVNhnXg/R0g90g8iV8Q+IBZyDkG0tBThaDdw1B2l
 asInUTeb9EiVfL/Zjdg5VWiF9LL7iS+9hTeVdR09vThQ/DhVbCNxVk+DtyBHsjOKifrVsYep
 WpRGBIAu3bK8eXtyvrw1igWTNs2wazJ71+0z2jMzbclKAyRHKU9JdN6Hkkgr2nPb561yjcB8
 sIq1pFXKyO+nKy6SZYxOvHxCcjk2fkw6UmPU6/j/nQlj2lfOAgNVKuDLothIxzi8pndB8Jju
 KktE5HJqUUMXePkAYIxEQ0mMc8Po7tuXdejgPMwgP7x65xtfEqI0RuzbUioFltsp1jUaRwQZ
 MTsCeQDdjpgHsj+P2ZDeEKCbma4m6Ez/YWs4+zDm1X8uZDkZcfQlD9NldbKDJEXLIjYWo1PH
 hYepSffIWPyvBMBTW2W5FRjJ4vLRrJSUoEfJuPQ3vW9Y73foyo/qFoURHO48AinGPZ7PC7TF
 vUaNOTjKedrqHkaOcqB185ahG2had0xnFsDPlx5y
In-Reply-To: <7dd16b92-612e-4d90-a705-f2b5e918845c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 81DEEC0009
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: j6qsmectx74s8t3g388bzh6jgeff8rhw
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796318324-87610
X-HE-Meta: U2FsdGVkX19Ivn4nyM/fNLjiYMIFR6C3NKe3EH5shsOekjL/kDklqL1V9mCr8P/HbN1QPY8b7N8L9yNZ7tRwE5QPjB0er6N8vWoESdpFk76kIydAQ3Ax/OyxammiRGobOi2zTa2lROSp4I8nh79WRa5kGHMtaPSvzLQuiUNWZ1tGdsefqXJVAi2c6Kg8krM2GpWZEjQ0e5pcYadWoqBxc0/YyLL9h2taiERsA+Gzs5O1VofDLjP2sjqK7SPME4xfK+gRCJbt7QCxF0EJbrmAOeioaXVl6080+45Hb1Kf3XzMmZ2XyBGzNRzMliAYI2xa+FeS3A0An6f4eDSqbPFTUVcHg4o6ZbfsizPH9LfMVE6UW0Gdb+2uLQTs+3GcuAZs4jSOlhhNcUZXy87V5DiqyMaKaXxSplDbGDOnAzE+WtVqVsjzXRpIyecoFNzawcAuxlXr3gU48oiHK4mbDFD6mWSRp8bbXBkMrNT59qEBy7DT15Kbk0zlSk9Qr035uDyYbDib0SkMFD2fhuMkHcK3TAzb1O3KlmDXcCr2tH5L3qit5SFu/j6Ypz9w9Ip9gddPOUfdx+RsJhCGYC3EgV4yAA7ZpjZxGqMiPBit4xn+faglGbY0m6uAtx2BhKjVrdmm2UrC6mtGqPX9uttvWe4FNKbmwC9ZRoOtHY+VJgbaunW/NHN8hJpt6L0bNhjFPcvQjPcyBBUw0tF3HklWFsiqysMn4W9Byw+M0YnJzTQOthrOAauen4SmXn+UyCmw5PBaEUdwfqr0jJkG2R2MJdIqqwtXkW1oHGd/uJjjgE4SDWcve+B7UCniJJBdO54GNCnHuQiui8JjLVMjcUUw0PHGYrKO7De6Gs9LMz7VSHrXHnmQQRDe1MLFJjAoGZypud2Sxps4WTAlauqCMv/tRiyTeb3bVAk7X0nefhIicKB1akzS5JuqwukkIp8IxjEROFtshW+kiLXJRUrkXthQTVs
 p2O/4kMQ
 bBAkZz8kF+71wT4MP6KLavwJlRzthp9jsWogvNtaWsuoQSKmGEzlD1wyHNCDIkofbgJFzPGiCF/pOpkhzqT9irgxhB8C9A6BEzcjpck456ZKn7+2YoV8nxpQDsuxSdy/oyxWsutRT5Y1focQZ3CzvEhPZKTAe/hXvDpPzUqoc6UH+Gwvl43XcKU6n6iD2GOvbe5eKenN2xLaar7G0r77swtW7MXGzrvOTX34jB7QxndB3REmzEkWuV85AZ/ipAReDGwDGj/9ex3bLSOfiYhwVO6hx3wR2pg/ZewgY6aNJKYhYOVFUZwzmW0pdwIGrbuYcYqW42KtzkEj+MoilTGGhdZYdR8YOKXfbUhsMFSv3vaOhrUZxZbY8h0kWOTa6u58EBGUEaM6Ubhexvqc/w16Bk/cpoBKzD5IlBV7d4abkd7q/euNLJ2H081lN7CtNEm720ssg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 09:07, David Hildenbrand (Arm) wrote:
> To be precise, it did trigger on CPUs without support for 1G pages. Now it would
> trigger for:
> 
> * nogbpages,
> * debug_pagealloc=on
> * CONFIG_X86_DIRECT_GBPAGES=n
> 
> Your call as an x86 maintainer whether that's acceptable 🙂

This is 100% totally acceptable to me. I fully understand the tradeoffs.

I guess this is where the disconnect is. Despite the generic-looking
names, populate_pud() is in a really lightly used tiny little corner of
the x86 code. It's only (as far as I know) used for EFI mappings, and it
tends to only get used for modestly-sized mappings.

