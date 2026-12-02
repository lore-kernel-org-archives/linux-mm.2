Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB517606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDr9eZvR
Received: by kanga.kvack.org (Postfix)
	id E3CC86B00EF; Wed,  2 Dec 2026 17:28:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEDD26B05B1; Wed,  2 Dec 2026 17:28:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDDAE6B05B3; Wed,  2 Dec 2026 17:28:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47E9B6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:28:37 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ADD0C804D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:28:36 +0000 (UTC)
X-FDA: 85500483432.24.A128AF3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id E4E344000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:28:34 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDr9eZvR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796250515;
	b=ZDPLkeaUP6CFrj++3RhkYGitA0wSQMIkxnV2uMvbnBjC1yOD3LT+AFxFCy6Gue63M2jah3
	aUaxh//NgTvB1i0SBDdGn9NPy1MR7hfVhjfybp/+/3QPirtZHCT3hCd08Ddo36VWh4nrnK
	/vGb7bdblGO8deuIln/V6XKknW4HC3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zdgy1FzvEPfceilQkJh1u5Ho2aATwsgXE+/GR9oikCQ=;
	b=hCkTzi3JcgP6Z2gTs63x6BQfclXfuUKkuvvKPpuFLcovx7kRlRte9d8z7rAWjrBE2iCIMc
	IoA9GtxXQOV+Tk/zWstLmgKxD2VQ43LVuKXeNOXXqWQ7NY6yHsC0oOIfs4lqZffmnPJSek
	2tCQBuKzAY6uvfEaWs3JoZsBHfH5VOU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDr9eZvR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66FE761CE0;
	Wed,  2 Dec 2026 22:28:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9241F00893;
	Wed,  2 Dec 2026 22:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250514;
	bh=Zdgy1FzvEPfceilQkJh1u5Ho2aATwsgXE+/GR9oikCQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=ZDr9eZvR4ApLbdSymKrUWpozBesFqIGbSwLQofsshbc6na73LvROF0gDuNEW0nfvr
	 8HrlP46Tqrksu8WZOwTy69zzDC1bBWQXd84uxhtoe7dt0dWmmulUmOhG80zyvXJ5Vf
	 j66LXugIMpRXTG7ouXLSJ0JWLVfFMYby0AoyUaOp/SditDvmycuZKGepwS+d0dSPy0
	 7q8XTOS1u2Mv7NXIx9s3RhKFwzqT8K3jdxHZTGQMujRuzm7mdwFfEqogVxCO2lqgWC
	 lr+BgFMjhDsoQVWt/mPANTQz2ZnESCtX297y8U/6ljmYXqWzd5OGjctb9MHQUIRN5Z
	 +vI3LXDjng6PQ==
Message-ID: <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
Date: Wed, 2 Dec 2026 23:28:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
From: "David Hildenbrand (Arm)" <david@kernel.org>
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
 <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E4E344000E
X-Rspamd-Server: rspam12
X-Stat-Signature: s13q4sp3ctgjx8myzjssy1cjsrfnq7e5
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796250514-888968
X-HE-Meta: U2FsdGVkX18u8iu3MJEUs+rTdcgE1NdXPX9wIDcIZec5/kgnKXcIQPtw+FnKWh9MdekgcVl/lhTMguH9T3CwgdHyjeCINBztNFqelB5NwNdqBbvhKX0x22wXZS9G4wKbjndIV6Tx+5KF6LBPZ4X8N818nmEN6KJK/7dbK26vd0H79o4xcM7iu9PXPH1MA/czXLkIzXwLluTI9dwjzdYJ7OagGm6DvqC6md75sEbg6KfYLtig6G+o3a3WVtKHS6I5TI0OGEf/Ja+8u+9ctK8ccCWq7nXmEvwxWjrG4d6hO20T8eQl7AiCGoYjy6JI+74YmB+TOt3qUxBekytq8iFMZRyOnvXxCVEMQMEush0gcgFlAJe+sL74mXCn8G4nKZAAVT5xWKVHnfh5eghTDyFQ+APRTqR58Kb8JWGnjBLukOfVXTpx1kkEmrYw0GtgaeQUDhd7YB27f/jhUFGivlkedxvVR4E4Ozj6ayQXRtAkxvM3GFrswd1s9dRt1kNScD3cFjZBgQfPvssFcIsXPhNa43tNDXFmbrwr7hvATNkR+r1ZuioVlww+RA7YlpMQHU0Qcm3Dp534k1cFAzWysYyXWFD+E9PU8LEk3eHeg8N6JFCzJdHSxObOxaNJf/0mfairOAWjta9rHYgBRWgMQIgstAZyxfyhGvgPoJj3bk1I6Kd6WxtkuNHqPL22V5D2DrzHIh5uyQnX9+D+A057+XNRlzM63tEFV4PU9gfKcNO4FoiBr+U4pbcZ+Cgvemt+t7ze2QegBAeqyu3La7hPo17dkCqmbB/gpl6MSiM5dV/TAwydM1x+bC8sUf+jJ0EXnKMDm8x/ILkN2l92aNMvym11q2iEoy3ERBUn5Q7ya/stSoGrZ5jZu7jLJIY+IPVTqFSuCIEhOkEBJZ96IkIgVVn24/ROYtAnrFEvZ0c5/Gbi9CQbbIqdQI3ggjWotj6XT2ajAEigl3Gw0TFNCfUTQME
 6ftyI/hp
 tHmFp+6XZIwauP17yT+SkwVipHB/wTCjWBiRlnFT/fiXP4Nosqzk3jOIG48hrtFK2CI/1Hw1UaQ/ol5i/vNZl8U570oZ7K1qpmFQ5G04ms6BhuefHluVnhWR+T3x01/Qrhd7C2ULV/uMB7/7SfzFZGHpOQREa8KQ1SAciSiPoa98PlOY2ap4dlm/+LGEsbxflt0FkRzuHCXG63HwPDu+k3Vc2jTvDTMxpgFPYMTOCq7AqBeDdMsdcbs5/PrqyOe2uSD9R/4n51x3ij+Au9ZKFia/F9A9kBO/Sia7oCEfob3t6HvfqNwBFzjwJXwL67wrZv+V3zd9zQmTNzRm4xXVdn6NK9xoCxE/Qexutn0A+iaU64pIksN32ZQ3K7MtM51xmd8k15pt6UZjl4OnUukRCa7Au5dFE0HfSyZeaaqR4Fz3EFYXUF0xC2BhmSkUhXfdYI6KHPZ/RunPTYz5iH6scP3qHc1Li1ZnCbEcOalOeP1ITgMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 23:27, David Hildenbrand (Arm) wrote:
> On 12/2/26 23:19, Dave Hansen wrote:
>> On 12/2/26 14:13, Yeoreum Yun wrote:
>>> Well, The problem is as we use direct_gbpages_enabled(), the
>>> nogbpages options can affect this situation where sashiko complains.
>>
>> Sashiko is a tool. It spews irrelevant noise. Just like checkpatch.pl.
>>
>> We humans need to be on the lookout for that noise, and filter it out.
>>
>> Given that, I'll ask my question again: Does anyone *need* a fix for
>> this? Can't it just be ignored for the purposes of this set?
> 
> I thought the original patch we had in was to make the compiler happy. Levi, do
> I remember correctly?

Ah, or are we only talking about Sashiko's finding and not the entire patch #12?

-- 
Cheers,

David

