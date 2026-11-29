Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E385E606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFOb++oh
Received: by kanga.kvack.org (Postfix)
	id DA8696B05DF; Sun, 29 Nov 2026 05:16:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7FFD6B05E0; Sun, 29 Nov 2026 05:16:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C48746B05E1; Sun, 29 Nov 2026 05:16:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 98CBA6B05DF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:09 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ECDC1A05EE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:08 +0000 (UTC)
X-FDA: 85487751216.20.4E806F4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 359C1140002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bFOb++oh;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947367;
	b=BdRrDTzHuowQ5eu+0EAsXDAyyyhAvmGOuKSY1b4pkNwOf4ueVKan3e9UYvrh1K74pCpwL/
	7GMIFQUWC1kkMdMdHvqT0gytFdqgksbSbifZ7v5VsN+3Hn1e1X8TUlDAMI71NGuSH7uztH
	jpKLmkdgj0/rbw0G4pRQlLhamz92yrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IHftsly9Vjjg4QfwtlbkuIc/QHZTFsSXCeoe//Fz0YM=;
	b=L8/yKHUT8TVzQe8ZLR1fbrbh7NhCz2ZQhQkOb4fbF5WP4sjzElE3a8mb6cNs6FeGyEp+2o
	3wO4StjiUmBbS9arGOV3e1X+9FfwxKZpciIlWpahsEPRTsnedJCGN84TbC2+/v5opzri9T
	EI7nKf1a3ORtZRSv7ek+IZLr+RAK2ys=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bFOb++oh;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5F1A61362;
	Sun, 29 Nov 2026 10:16:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADB11F00898;
	Sun, 29 Nov 2026 10:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947366;
	bh=IHftsly9Vjjg4QfwtlbkuIc/QHZTFsSXCeoe//Fz0YM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bFOb++oh6Ig5FAP6P3Dy8j1F9NxmcFkmEwqoYMvHIeCXdx3cqMjIXJWWHqNLM/bVE
	 sWZ5jsKiScwuaRTsjxSC6++jwC6F8Ph0fHDH2sUeO2+tcd4l3jOV3bDkufQSGyzCSs
	 0pbXo2jXtYIrNXDZcXhcytsmqdIz8X531Bc91Vvi9y0iNH1Q2bGivYNHxn/lfeqByc
	 gpNmYmaw5KTHGDKPIBbSfws0sX9nzpvVftIAsoshpkk5M1aWPy1XwvLUv5Y8RfWXgb
	 wRcipxzLMIyTEqxoiybw7Z/mVgJDFw9Vas8/9nNA4K8PkaH7Qrankt+Q+oQG9VC3aJ
	 HL3ivE7OKt5VA==
Message-ID: <1953378d-5325-4a4c-be85-6218fa6c9670@kernel.org>
Date: Sun, 29 Nov 2026 11:15:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before
 the huge_zero_folio load
To: Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
References: <20261129024728.282267-1-zhenwenliang@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129024728.282267-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 359C1140002
X-Stat-Signature: 7ji4oaaz7xa3g7akhts6ypnczctc8ejw
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795947367-215276
X-HE-Meta: U2FsdGVkX1/fROKM898q6nNMck5nZX76E7XuSegbDRcSj+i9U/LeYUpWg01iSVnBJDtnyPujqIuInfi9+EAXHKrsEyRL0YcP1nP1xvUvODhLAK7Gn95H2LpsbHiGnkC/56cZJg0Ee60K/FYhsxATHij3y8YGXPejcVlDFeKrLYdZsx3705VOpEJBqUVipZOYqEeaFhyx9uSbhYPKdnuEwj+QbJ0aDTgIjzFgxgDYM22GHedDc6baSaNZRbHxs3BgbsOw9RE9IrddGPAh+/H6Q6gb/jxRfkxsTEvYZMdZp5Q13jYC5uD6Rp5ZkEcDE3OBSBQeRXpxyQh8taixb4cxITCg3LD2i7QR/ifY4/6AElzQo/+ohG4YB+LsLYGuZL8PIxA4oYHXT5RoK+wMRDI+RLr+4GT8cQ1mhli7zXPgfQUcR7jdHW+NVqDyW23HdQcZhaQFLxNofY6WHJQ2Jh+Xv5f3EFwb14eAGdXzNSo3a8A3l8k5fXF59MoCeadK83Vw3qqipYsSZu0TQ+/8DURc1875HFhN6rD4RExcKnmy6E3nIkpaDwHcqE5byeeQlpAWCH6syRsdfWsRxvG2j2Cv5C3+sNqjfHRIiMynm2DHRmdYc0NphuukXxmYpSSBGIByy7UkpJXtk0Ndmg3EEMsQKI0AvpYnAfd9zRvpzLEQX+/zP151zuFVENlbgyrKLIoIR00GZvTSCOx3QG3oppS7zXq7Q3lUMbzUTK1FpaCKQf43g7g6rN4p1sU1IMkGeXfECdkHmrG3TQKqTWxeCAJlJXT+05F55+N/1USWPXBwm5athqZSIK0ojnFeDeRXqLLlmCrLBzsYwaNNc+QyYC3gbdPxIFSVMkXO12BMLL/EtvhVamcY+sjUE/A4s0yRflHmsKvJOqF/30pUAVV+tHyt8Fefqf/GKvwxpfTvdBD022F8YGu5w5GbrfvDM+hAglLjIVIxN4M+HaCQQvxEAMg
 4fPgZfmS
 PPBnbT753eg7Qg0qskfjJ52JfRZu1hgz+2UZoFA2FW8Ikt7lfr3B417HTWtTAwQjLMWqmq0gSbjfxAW+lagz72LnhLryXeDF+bkZVsKb07LxIcGHu7U2ndVJbrOlOmUPzaTFTXzZuGJqz1kg1NMbNH4FdqNs69hbRj78jWniU3x9RNN3T5QTBGQTQuXwYggIJkBzwaET0R78SNlEORbCcp02w/dpPowXbFv1nsUdoofg+i9s/7jE8eF+C/8ZpwrzibohNa/ln4kx+6SxJwEmI0eom43cy/xKN1uoy5tU+B+/uh2jRRAAjdteFH37TYy9pSe2+jLfzzOW96cnO8DrpJtKo9qXhf8mHuwqHCS9jJv12J64mrC/8gyWe6EHV4YZf1e97k486RF1rMlHvSEK0K5+diRer5nvqfXZbAhH+qk+kBjLKuVByyFnZFnHE/7+wRun0PkchCC+1eM0Z0F7HmT4hbZnTrL6j9MX7Q2xgOjsZbw9aYD0bappJMWvKEVysguXWVOwU7MVu6f0SK/4wQzs2vA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 03:47, Zhenwen Liang wrote:
> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio()
> returns READ_ONCE(huge_zero_folio) directly if MMF_HUGE_ZERO_FOLIO is
> already set in mm->flags. The flag test is a plain test_bit(), so the
> flag load and the huge_zero_folio load are ordered only by a control
> dependency, and a control dependency does not order a later load
> (Documentation/memory-barriers.txt: "A load-load control dependency
> requires a full read memory barrier").
> 
> The flag is set by mm_get_huge_zero_folio() on another thread of the
> same mm: get_huge_zero_folio() stores huge_zero_folio, and the fully
> ordered mm_flags_test_and_set() then sets MMF_HUGE_ZERO_FOLIO. A reader
> can see the flag set and still load the old value of huge_zero_folio,
> NULL, if the folio has just been allocated. do_huge_pmd_anonymous_page()
> then counts THP_FAULT_FALLBACK and returns VM_FAULT_FALLBACK: the fault
> falls back to a normal page; only statistics are affected.

That's a lot of changelog for something nobody cares about :)

Can you reduce it?

-- 
Cheers,

David

