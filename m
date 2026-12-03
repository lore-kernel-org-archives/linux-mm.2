Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC257606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+g3bJTS
Received: by kanga.kvack.org (Postfix)
	id DD87C6B05B1; Thu,  3 Dec 2026 12:20:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D880E6B05B8; Thu,  3 Dec 2026 12:20:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C503D6B05BC; Thu,  3 Dec 2026 12:20:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9EBDB6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:20:52 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DC0B11A07E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:20:50 +0000 (UTC)
X-FDA: 85503336660.15.4AE9FC0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 017FD120008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:20:48 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q+g3bJTS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318449;
	b=BrWKQ3hfyKgUoKz/gs58cHdMnjVFwz5BMObrT0r7NpBGiyP+U946K3c0xM4InxICxlKrXA
	zJIHUBz3N0Y0sLhBBjVS8Sxz+bhOklgASP6ZAdJkj+3sIn3bUqAj+KnhFEsKjzEX8UJxmX
	pzJ8TxdoGkL7vSai0InyTJGU+Ie73RI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9ufs7X4wznslb5/LUe8wkyYqG7yj3a/5Mn+Wr1UIANA=;
	b=vRT3i5mGrbHmY86QXzdLr4Ttbw8jMG1yXfRv9dvZztOJY+c2kHY6rw3kwLKtZuv+wHnVhN
	I57OXC8t829rQ0/8nT7fAzUl2uJK4VcBtjYBx0jx+SON1s7/UXqdlSupiwyI4lSQM0I+xs
	dNc+FKSwDwO08czvdsb5bNrybnZMj0E=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q+g3bJTS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2572743694;
	Thu,  3 Dec 2026 17:20:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053031F00898;
	Thu,  3 Dec 2026 17:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318447;
	bh=9ufs7X4wznslb5/LUe8wkyYqG7yj3a/5Mn+Wr1UIANA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Q+g3bJTSVXcIwuvn1DE4F+IvWLtrAf/edR8eyQsvzF+kJjkOPmv8rJ62K5S+3AEZ0
	 te2cBgfW80DjBpeasdVGVTCDoqfwux/dhF5G77YYXpc6151zTS/PCw8NvGBmLQuqQg
	 qAv9RxXVmfV9JQ8I/SXuHIi7Y/yEW2Q6CDyVEAnEcQ68/lR7OHnVsaxe6VcOHVFjRQ
	 KP2ekw/IO0eHNdL60v928CWsdew9gJklzndUhkMlJfQTftVmLmlZuEb2Ki41vW59k9
	 omx1Th5IXhfm4UKkAGjwK92SmElT5WMiblMfCZ4UhRtNut+eFudGaFak8QcX+MuzHU
	 2/moeYCDFov3Q==
Message-ID: <172cc928-9758-43b4-b6ba-a577fee991cf@kernel.org>
Date: Thu, 3 Dec 2026 18:20:34 +0100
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
 <58e73673-d5f8-4eec-ac5a-3b8f0b562073@kernel.org>
 <7dd16b92-612e-4d90-a705-f2b5e918845c@kernel.org>
 <265c6949-2427-496c-837b-b472ccc093c7@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <265c6949-2427-496c-837b-b472ccc093c7@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: f44wtxbcdjd75p6biwahohkumqfzapm9
X-Rspam-User:
X-Rspamd-Queue-Id: 017FD120008
X-HE-Tag: 1796318448-329756
X-HE-Meta: U2FsdGVkX181BloLyGFpAp/v8KyKw4lrQckE6WmIy4lfB6AWOaP1/rwyHv+uobYYYLmn/wf3ZIFGWjvgkQSEUNW5jmbTnHOrU0mLFDcc4Aqm59ZFmxIO98rH+nlTIIDoP4j3G4Imi2AqrfMXrCRDEhRa6RKTs1Hlff5Dw37mN78OJ4SoOUF1exM8FePCt4vOAxhSrQbv2BZmYbI+MlOdwwOv4DXqZvaew8dQJdIwa8/Vu3shXGesCkL8gPf7q6fyo7E4kGHt9MVckCwdcdRDv7sIZgmEboNiqwBtsq+vsi0Cup9wVb+GUaJZLKqvHJd+npbw9ir+YpPz10YsrAqPDXIxxbCa++1bm1MN6izirVjdGWHHAUawYQFLEr2J+HU/YDgVAS++KYQjijXVyX/+dxw/5VxXmzNgchbPmoErOGjfhYLeJXk9EOdgUm3TeA+WIwwJNg/NRCkNeBEdY021/kQjU8DvwwNaMTTOsdXBxeOFGRRn2kEmLmPrxhnDQ7LHDro4RRSppUwSnNzpbKITlNs5meuq1biiC0re4O3k39PaIytSWKz+M8Mt/ehKJMHhAQflV8ms3nHt+aXdb6SqJRP6YDtUGgG+TSBgj3ThRldkVfqUfU+sw2dnVX3ZYVsCZQRHMVP+YFyVab/XnADRWl/aHQFkZzR/kIaHBNI+nfe1/GBRW6ANV7ZEAbPJ9qAm9kAJTOeQhVnvqoqksxDZLgYqhIWXV0wuS9o27Pq4Nlabzx1zl2LL1Jya5azTcw6xtvlA8V3903XG9mLc+KF8opISibnt88N2XOgt2Uc8bJV0PjtFfnTiuaPX+DTHu1muXoYTHyqVSs1QvStHITmasmx46/MokYytpkrEW1N4HkTYJiM++gLMKccgL6WSKXwnN/K72ltNWNKO0jOCcXkGSdz1V6QxQg3jnJq7otO5jxrZthvaCc30lYFH5He5ALEkiAbs5fcsBNx4eegmZx0
 Wbpz5bgB
 ZX09pVGhCHRHQ9aMOX841fOqBQSbn0AuGIgNXq1uRv/V1+c6I8HJatfwIjNxw28tsumA1UFsSRV+9PTjaiONpYok9wa7yBNAt7l/Y3yHpM2+TkUW8vrv8/zyz7h+Dn21Ol42Xrw7X+uQL7nqMT86KZbqPFhTkY+27lkwJrpF8lT0UxsAwL8MWIEhqzXIwVuqoaFHBMaypMYUiWMkuaxgGByeIT33Zj2AF6rizB8IkObEJ8YSuGz3G1I0pGg99vr4yuBi/djD30TY5297QBQ86alSCLA/MdQGCXW8b8/s5oJL+oDaUiNahQPvAiRiLwRkSaDJUy3VdG9IvaGTFTHdAPnHf+Zq6KcOq1iIT0xP965NLbfYjw6QxPxMrXMzwySYa0WaM4TJR7Eu40U96YPpLwpxe1vN99o4s+gFeHQCJdNudYLADqoUHn30C3PfFhDwUwSFnaJBcUK2Xfvrx2qUOvhVvpL4il60Ba6FOt53Kd5Zx4xsLnnJ1fSqFbiiRqhU9hOX4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 18:18, Dave Hansen wrote:
> On 12/3/26 09:07, David Hildenbrand (Arm) wrote:
>> To be precise, it did trigger on CPUs without support for 1G pages. Now it would
>> trigger for:
>>
>> * nogbpages,
>> * debug_pagealloc=on
>> * CONFIG_X86_DIRECT_GBPAGES=n
>>
>> Your call as an x86 maintainer whether that's acceptable 🙂
> 
> This is 100% totally acceptable to me. I fully understand the tradeoffs.

Cool, so we'll just move forward with this patch here as is :)

-- 
Cheers,

David

