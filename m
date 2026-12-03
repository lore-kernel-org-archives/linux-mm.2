Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37F97606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgnHVyll
Received: by kanga.kvack.org (Postfix)
	id 01F3E6B05DD; Thu,  3 Dec 2026 12:04:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F392F6B05DE; Thu,  3 Dec 2026 12:04:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E28A26B05DF; Thu,  3 Dec 2026 12:04:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 933E56B05DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:04:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0C1EB806B0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:04:27 +0000 (UTC)
X-FDA: 85503295374.18.2875F64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 21B061A0014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:04:24 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TgnHVyll;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317465;
	b=AQS2TMppqqin14+ej220XY7eraRTvQab/cuvCQtzsjMDuTTHVn+gibPBWwYM9rUj3km7GD
	Wsl8xc2AgAwpD1VrKPwcKMj7GED3ECk30vxt37GsJGRP6/MzWeerXgbYbEPdrkdUQEctIZ
	2EYzhE5q7n8H62Zgrm1FZ9Awnlkxy1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2t9YMyf2O4b4Rx4PMu69gPW2Bg+M1wZDR78JLsUkUog=;
	b=pHaRHgkee4/i32e/zZjf3AhJU0+MVaEDe2XZ1xMwW0czX7XBMWoMHQVCaLx6LdJddT+6Z7
	pVCIvqVcJZRtH/h2b48dGoyi1UDD7fngMII8S4mtdFixksmVinTfaBUeHdA8U+YPJIlbCB
	EReqR77d/8bXlSgkLuqDqhJEgKagQ88=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TgnHVyll;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BF2841282;
	Thu,  3 Dec 2026 17:04:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1641F00898;
	Thu,  3 Dec 2026 17:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317464;
	bh=2t9YMyf2O4b4Rx4PMu69gPW2Bg+M1wZDR78JLsUkUog=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TgnHVyllo6ZwB9zQLT2qIPnXF/4j1HBXPf9kmwVRy8fibxvDRmGYmCR9fN2w1aBRV
	 mMAKHQISwe2xRqsc+VYScCJHngdu1fxY03j+m64MQGT4gDlEwvDQr2AwIMivVff0JK
	 82bgvcuP+/8FA3cdHNh7RxVpTZ4SnW56TGwdyf0gPE7nFdkHK3idg3bfSKSs00Em9t
	 O/+JcteneHe4Qpe8mincjbco5s3o/6/WjCHQrcICM8+hPLGEH4HeusbSKzjZQKafrf
	 I5e3YdVAmWlkLXCfsR3bpUWHJP6hw+VyR1JWEk95pEitLB5PQbGICiGDWQYrNxJIIi
	 LMGPZkxOyEbyA==
Message-ID: <58e73673-d5f8-4eec-ac5a-3b8f0b562073@kernel.org>
Date: Thu, 3 Dec 2026 18:04:09 +0100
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <97de3320-c9ef-4658-a358-d330ee6909d7@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dkm84igdfpursf5zey858ia37cenwr6h
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 21B061A0014
X-HE-Tag: 1796317464-151803
X-HE-Meta: U2FsdGVkX18/lTbv0F62eARpcgOOsCyNPGWZebirxOJziHepEnaCTK+nE8tVEUXg9GhAJ7MrLTUiHKOvaZPlVdQxftdRZNiChX5XRgAwM38gbjmY51aDUWzxZZa16/6cEeNjDQPXpewRdcNoQCk5UzYDBbJwriagto82VqvYztxOyhJHzuvSZpz8PbnN/iK/Z7lnvqEspCEsbiEZNvawdezM83KHTcbMna7Zr4PUaVN0rERd6haJnqiSZFHgh2FCn6o0SSANq7jAg1n/hCwp4IWPI0yXj3/7zWW48NZcm9lEERgwVAI0oowTQjBe5ATeuivxUCikUhtCVZwN3ZxotkgDEwOOhSOslAQHbOa1xJcbLKIqTGH73Z0UVR5JrGH7k0EvWrjiY3ZKHYkcNKYxLa7AKC1os8hic3ZzpPAySPt5WjTH8f1924By1WuU5HGgv2tJ1rH1smpVx9t475KUMakrlzUvDikAaiQN+ZznUHmy22u+01/QaYnZJkG6WBOZxHRXMSTZ0Tkyv3lEAr/n5rK62k4LI91fVZvzVTfPG6l4ln5uOhssnMlH0SZ3dn1rkvs2i7Mi2bLHM5gCOUYX0e5kVVkhfDC0sqiSSs+u+moohj0q09fZaq3FxnEuY6HzXJXSuwtXd6Ln2llI4oUcmoyrouP36qtF4VL1mqO2LEmeQc+835N5qSE+aZMM5hhmi8EmsQjzX9dW5xnnKr2/zRaQ14oRG/Kv3MFm+5K8LbKqF2H14+m12tL5TI1eJKU3RdVl8iJF343tjoF1PHa8a1Y9dx3kdDYx3B0G+qIGfocJ9fl/QPIa5Bc8n2VXN3rOvLRVQqzU8UpRQ/K3ZFf/MlOxLHIVHeaGMjVjIJYrG0iYdDIKsSioX5Q51e90FHvwmLhmr9D0ngoizGiwTd4PsYpLidz+gn+p3u00tgUzNxhXBuzm2vJmbC0QpCKuxIw7f0wmSN9en0Udv0mFp60
 OjYY9r07
 xWfTKiAWQF+UQEqDjpp5LWFTrKe4//bo1N9Dnj5cEbuqAaapyn0HmTuYlrpx5AK9tKlqcF5h+z+6HE8ITXYwoyS9+Z8qP05qMomoYTtk5i7pvdiEF5kXSrpUfHB//Nx662jvTKYgOUJtNmoOCmXaQLlZ9GOWQDAqb2E+yOvb0uHKaDSnGSJ9QxvylKXV9LdZ5UziSqFTRt0+FociHFQ5UZovZ9RL4L9s3m+/+lt4Ph84ZlWBNz7l6yoSpiMEOBXQdhNJUOiFasI1Tnt/E4wFvpzrYMAbSTrW1C+9UNb/Xeaa3Xcxzb6C3YQ89wd9MwPcmYxvZn/n4jFXyLxusYggCjvf9+2UURNJTc4asetvCa6XUWiv6gvkLqeSFBz2L5rqiVd596p9iK9pciEbxHlDW/hWxUWXFvIzqqTTMQhvbgeH6Q3kLU9GcfYj10zk07kr2PA2GYkb/nlhTay10TnnHUpaTlmpB4twKd4rThwUZ9PYfymA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 17:56, Dave Hansen wrote:
> On 12/3/26 01:17, Yeoreum Yun wrote:
>> So for the Dave's question whether we *need* this fix. I think yes we
>> need it since commit d367cef0a7f0, seems only handle for first 1GB not
>> later 1GB area.
> 
> Hi.
> 
> So, Sashiko is good at finding bugs in code that's _around_ the patches
> that it is reviewing. I think that's what's going on here. It found a
> real x86 bug that we should fix.
> 
> But the thing I'm asking is if that bug fix should be a part of *this*
> 20-patch series. Does the bug that Sashiko found actually stop this
> series from working in some way? If so, the fix should be a part of this
> series.
> 
> If it doesn't actually impair this series, then I was thinking we should
> just take the bug, fix it in a separate patch, and send it upstream
> separately. Then you can just ignore it.
> 
> It's looking to me like you should just ignore it, and let us fix it
> over on the x86 side.
> 
> What do you think?

From what I udnerstand, it's a preexisting issue, but we now make it easier to
trigger to the point that we likely do care about fixing it first.

-- 
Cheers,

David

