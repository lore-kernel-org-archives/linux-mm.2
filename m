Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A581606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBR+oly+
Received: by kanga.kvack.org (Postfix)
	id C20F96B05D7; Tue,  1 Dec 2026 12:51:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF8AE6B0640; Tue,  1 Dec 2026 12:51:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0EDE6B067F; Tue,  1 Dec 2026 12:51:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8AAF56B05D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:51:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 15B70120F81
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:51:52 +0000 (UTC)
X-FDA: 85496157264.03.3312DA6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 37C89C0010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:51:50 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JBR+oly+;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147510;
	b=uxfZ73QwkfqSm94b1Xzoedw76eekdATDFLflmCYEXxcFp0KKIlFXZeQIK4AtqjisTIa4fs
	5FFdwaM77adIpLwPXKKw/G280D2FYJlehknXhsYBkD8jmh1lyr0Wi5iiyFuX0Hk1Ti7tte
	jDD0WSCtdklk3hGmDpabwn90ccDyBMg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dw1mRUqJgU8jNFnBYVP5+9uHzditVuASncyt4KCbCYE=;
	b=h0CiFUvJwgS+hQbOx5a7J2/1cD2SWMUuE/oILxz1dc+tm/G21zhPo7RnCmykfmLaFUQPWu
	u817DqK9xKRXsMuny40QqUVYxmYA2rbdwS/QZhiZP8ef3XpHoGkXifZH8E0nVVebEqp1dj
	BL/YeFs7RlJ8dHlNLatvocX3RRTLpvg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JBR+oly+;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEF656061C;
	Tue,  1 Dec 2026 17:51:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F41D1F000C1;
	Tue,  1 Dec 2026 17:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147509;
	bh=Dw1mRUqJgU8jNFnBYVP5+9uHzditVuASncyt4KCbCYE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JBR+oly+cDCirvCJnP5/rZThXortL6peZSfO2USuZbwrADUWkkbGaXrWIPHdQe+3J
	 bgkC2fIu4sdLOQI0+VRM7MRgF4pFd6shRKkjGsgMX1m0p8xSII8sEyKJrshZp3lDlK
	 i1BslhRjQZYpaiyC1OiaxpRMBRGBo0U5jD1MNqdaMhHeX+8R/wrR93DWdgzSXsx6dV
	 ZRiSMZfZq+2bc5+GGRO/ckagREnZXNlNGHF8hdFZt04ilP5Kotpe2BzQ065GIcRe/+
	 sYwktxmAR5mmeF/ERRG5QX66UnuKQPGLdnoUAyfP05A6BfJOYYSmnIxle9ihNmhKrm
	 JlC9nx80Vfttw==
Message-ID: <fb2de06f-67d5-44c3-8a6c-c9af571765c3@kernel.org>
Date: Tue, 1 Dec 2026 18:51:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
To: sashiko-reviews@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>,
 Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>,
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
 Stafford Horne <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org,
 Muhammad Usama Anjum <usama.anjum@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
 <sashiko-outbox-243885@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-243885@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 37C89C0010
X-Rspam-User:
X-Stat-Signature: pgjic65ahwffrygj7qag89zw5fn11bjx
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796147510-843800
X-HE-Meta: U2FsdGVkX1/uiLcGjPsQoZAOoDON5ehfEMrZaKszwIHGH6iAC9/uyt2IYEtSVEG3yWlkk8JO+COpT53c7ohpDhZEAPuHFpTZ3hUlFWqQhyJgNpn0pp9MP8LMHLonwlXIYAJJXk5fJc2kqiVMP2yuKE82zWXpCADMsBoithgBvhkauhh9czrbzq3Xod+DRcpvMYaURgKdqMEHPVbfszx2tiqYlMBhuBYyp2eRKztLRRCHjnIorZG12hhrPNeLPd36OQSnb01hSzRPcLyrm6MGj4K+6kXkaSn8L8wJBJUpa7fkAoWMig4f1dlJwmmytV7z/kxSnHN08MvPCR1HoH7qGSUAeg8xMZTKgi/NZl3yuFhQySPO5oUtv6qKBEDsdzICdBJx7h6BrxXmo5CN8aQlfMyLYuKV2TT5mdOmkLnpXu48WSEVbESZWizmPBRnUrM+cktWuHY9Nj6CZhOlnp/Qp4ikt4OsHMwojzg/G7SUgBLTfs59wLNnAd1Ycyf8DKZogg8UgIduuxOWqP6ZdNMPAJX+tPhNIXJ/PlRYQaE9/vo8OzlVFyFQN6VDl9Xpp0u5rSwbruTFWZbmUBNLbm+UNVphF/DgD0TUPHll2y/itpg7rD9PvftVLP2M1Qrsn0ag4+SZEtP30pIQKwVCFqWma6FGDuuf/qsvnDg5uc3i8EPdmA6IwoDB0euPwaTdArhF48Xv/f/ypKTv4hcWo/A5TGZZPoDhpo4tmJmpnEJ4lGIXvw9A/3JiXYv+bGlijSYmxafawFgbWajfzZEkjewCcBb/Dv+w3ZHSm6WIN5O6aRbTZ7UVwI1d6EezmZQZIPfVJyLRqbARSpq5LxNwUESbpd8w45YzfoVKlGytbUn5+azDt2WlDFXhFPYsAPQpaDq33zWymkoeBox/Kov18oB+UBjepWyCEtLstBOinf6gYMds5Se8uDzCs7cewIlqYw43gr6SO2Ga2JwSZ4BzEFq
 aQLUTJEn
 hQaY9GdSxzdoDvGhTqYlSWpihaP0zwIdr0/cz+IKiW5OfX3Yc1tCrSh0WWwPN3njFwwEoGRuLUpuG3u+CrFVDSsu/qJm9lH5jSHjxL+Rjj95m5k2hT1ctHVyGh+e29X5vSZ8+q0R5+t/Hvhz4T4wE/P3q+kjYkKXhnr5g6KAYDJlwF0xr1HT/IkFAWCCjSTyqRjaQMIYvEOsPsSgE0t2eutbE/qGYyfy22+Njco+qQqM6JkEjcr1FVVHdHH3XWqhoUfzYBssmM97I7eYCkCapRCCIBrs9R86s6QIrjAL/+DhMGK4sKnPYe3NuZiIhSdS7XxaPoQYQHtlvaxkYonO0Q3eAtFX3M20rFREoU7jRKBN7FQvJdC7fH6UXSfXXUAiSY6Qk1/ut47P+QSj/n29ims9hl9GOgInY5sB9durXZF0FQP/nOfZjZTb2oxTvNpztoKjKjfZ/6/6De+dcGqBSJX37+6shLAW01Z4/TeWKnygcK7dcMnaZJVObdgXakWhcAOm/LEgrM0GhbIRjT7DsOHCvbI3tKGozkuAMksq2kakZKTM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 18:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] mm/pgtable: malformed Fixes trailer and invalid SHA in commit
>   message

Yes, that needs a fixup.

> - [Low] mm/pgtable: commit subject names pgd instead of pmd in
>   offset_lockless list

That as well, I fixed that up on the patches I picked earlier.

-- 
Cheers,

David

