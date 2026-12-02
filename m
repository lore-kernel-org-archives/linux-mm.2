Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34BD2606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqLEoFK7
Received: by kanga.kvack.org (Postfix)
	id 316BE6B05B7; Wed,  2 Dec 2026 17:27:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EDD86B05B8; Wed,  2 Dec 2026 17:27:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B64B6B05B9; Wed,  2 Dec 2026 17:27:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E71456B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:27:39 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 78A3EC052F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:27:39 +0000 (UTC)
X-FDA: 85500481038.05.344AE9A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id AA3161A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:27:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZqLEoFK7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796250457;
	b=mGQEnm7w9XumKvEWeFsdlLkSk/Zc4+HLKH8oGgqfdh0EluBu/tAr2PNH5YAymyPVU7zeKm
	F6uTd2IJyI7serr82kit8wUEqxs+GBHiMNWnE8UgkFtPTiuGvkw5XTuiQSw/BMe9K6Mvf1
	L837erWgrWYeko4nDK03bMeMRb1vXqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mU9ThZkuzOUsPISAZi7fBm1thRHtHCagSQVI4nV75Wg=;
	b=CEXkJLf0NFuua1s4YPMUhm4JhhkMjpuYpF4PyulSNY3JCibPaii4sgBXtsXWce6rgsju9n
	GfTEL1/xpDXPBQJIVfrR/FVNyYvvhfFTaJ7S07isGBVRQ77Fpk0YwpFxudLvl3PCvaDAGd
	vUrCX5VpAh6NMN67SRPK8aalsrTif68=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZqLEoFK7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6A9041631;
	Wed,  2 Dec 2026 22:27:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0D91F000C1;
	Wed,  2 Dec 2026 22:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250456;
	bh=mU9ThZkuzOUsPISAZi7fBm1thRHtHCagSQVI4nV75Wg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZqLEoFK7UDRQxp/wfVZlrWUYXEamwqT1pgCZQH94jtsRhXOF2nchxFI/dbLAoVmUl
	 lxWDuTetKk7RmcPxhvJebI7kUcmG54sQDkVNnn06GNNjUwo1Y0S5mFyWU7XQ0ehipT
	 zkGuxuizsFkvgVmIIQQ5dZz7dbeGstcNxhZ+UmDBCUGystj1GUTbrZ2m7qaXIK2v7l
	 qewAkm83W0MjzuT6HwefixkSuhB304Gbu/4J++FjLOlk//b3gUudbr1pDvGqhHUU36
	 K7Nkun+pwYyiSDWxfP+Ffn/nRiYhc1UxbWM4mfz0KdBiX2n36PmvtXyD9kM5G8lI3Q
	 ZRiUReL4slmZQ==
Message-ID: <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
Date: Wed, 2 Dec 2026 23:27:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: Dave Hansen <dave.hansen@intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>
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
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
 <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jzusr68mtj6xxt9mfhjpmxeqbc9y8iox
X-Rspamd-Queue-Id: AA3161A000B
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796250457-16746
X-HE-Meta: U2FsdGVkX1+vuk/v8w2NJCtCdQD0TkghN8UVKRk8lw0jagVQDdZPeHdKtqBF8KjNDZTCpkumsZbH9S8NIuLDSl278ORB1fkpT9gBGkXG/+4yc7ZPSdKjDRzv2/xiNto0Mzqd7uOycCG17QQ46HWDfgVluluy4D1omtK26KIrLaekMXtTNFNOgF6gJo1W5D1CsWkq0FHgBa3ktdV/MGTWK1KFG5ChCATGiK0sxwtV76z9kIpFdvOON8Jnmr4O6djp1VKxgyH9DWv9Gk22pYYqqk9FvetEIWcEZNAQtFV4SxUlruT5qgMoFAOy4MQn17cQnY/lOuS+N32bY9jiyH/lX07mqCCaZidovJIiY8h7g7qz2TmOLkZlm9Zi1iHnB9buskSVd3dK5hj4ZHnVxVds5mvTa02EuhwdzgU41BMEKU0IvVIoCjapL84qKvJ+vtfXYKnHxu6LDvLEhJG+skhQtOj3BUPQzJ8Wc4tJdluF3ONA7MClEmdVrVGIotz2epHUzTtA/YLhDSfbUcStRaC7bA14Mg2skN1sLbXQaibCYIAaKIXJyhUoaVx/G54nCRUHOvN+lx5bFgWc8qEbuzo9CBMCsXHbz19tKEBF+taWY5UV7h3d68vWrceObOyPck0cip3wU9PLN0DEZ05uXrVG/nvj3X1vbdA6ECVCrDt/eZ8S0InSfzfUayKlLRWya6IftCKB7Cis1aQstA7xmQVZFHx/ZppaPF7cLT0iJyFYQE0fCv+Wb+kcqnW9oL9IB0KpzUm+tLOwqtFdqcw3KOya0EFVVOSSfB9sbMMFrg5WWzoEwpSrxyBQibpuN5yTweSoWj2aNzF9/r9JKLdzQKGesOrVOVxjlJQhE7/sxPKhIO7kHAieJvk3w33Ni/ZV0zEb2CqqOi9lOLH4S2Ek5v+dCT5+UTRJIPsV2fep2LBj8KV7/NGfRLh0gACo6zY0e2NYP9FvGlELg+LbwTEbCUy
 nlbOfHa3
 EamnrA5ULjsGl3dINDClIsv9uAHvdDhFa7zVzQObcMmG5nmVHuILuYdQDS7WCYdTs9xA0AvRxl66xKZJDPLY4V1P+xRaI+lirL/h1mXfHB4i7Q5GTtqtk8zWC5L+aaeAwq4cZhLtWDs/PDEo0oLSEXRsTyQ2U67lcOZ3r+Rl3fi5WtUkvz8SCbSWPYs2nCE7UyW6kVrICCdq9QzhZH2aVHLVuGXqtZWDvENKczP2ySatPQJxM4CufEfyIzhIFEVz2rVfd35QjRTVcYmuc5ov7baSt96aNGaD5v27RUbshLXmRptannko0yjdH4LO2Cq0kr+Ke9WCNx+1xUHdwmD2rxn0HF7DsfNIi0RwGYzvF0RDk3aV8un2IYOn+IgxWBxY5rZdbn35XCHPc03bscHskFlvxe5psQA/ehMOUo5+MX4DZOcQnDESRBlHNl8lMaQkAKN8MtEhxSjwyQlQDJzs1I6Qm/XE4Gi0xceKRyyTFBoVmsCI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 23:19, Dave Hansen wrote:
> On 12/2/26 14:13, Yeoreum Yun wrote:
>> Well, The problem is as we use direct_gbpages_enabled(), the
>> nogbpages options can affect this situation where sashiko complains.
> 
> Sashiko is a tool. It spews irrelevant noise. Just like checkpatch.pl.
> 
> We humans need to be on the lookout for that noise, and filter it out.
> 
> Given that, I'll ask my question again: Does anyone *need* a fix for
> this? Can't it just be ignored for the purposes of this set?

I thought the original patch we had in was to make the compiler happy. Levi, do
I remember correctly?

-- 
Cheers,

David

