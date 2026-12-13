Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E93BA606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 03:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MizXRGJW
Received: by kanga.kvack.org (Postfix)
	id 834A26B00EF; Sat, 12 Dec 2026 22:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E5176B05B1; Sat, 12 Dec 2026 22:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AC716B05B2; Sat, 12 Dec 2026 22:05:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 30EE76B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 22:05:15 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E22A80508
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:05:14 +0000 (UTC)
X-FDA: 85537468548.07.9D8DD7C
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	by imf20.hostedemail.com (Postfix) with ESMTP id 02EE61C0008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:05:12 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MizXRGJW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797131113;
	b=Yye2hRPHdy/sn7GWtrukKHYqaWUp1+OUpWdfouyY39aDB599ehCZoQ+ZxCxxTfC4hCjMjl
	jcKfvoXn6/asoAlBj4t0EQojJQSTdtus7AH7Mh9GbfWC0AK+tU7oESuZFJ15Vvk6F/iPfi
	epoEvbrzlocQ8FFUsmQrcKkzOsmYXKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797131113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
	b=mOjGKMfp3Jr095TDmTo1qGPxTwGpIUQj4Ubt5C4vXHiZMCdO9JMhUTfOpZT2lJRrnshBJB
	I2aPIu4208uOCEOhUmiQGqYJSaOzoVGYoFJ/nHixFRoRUjqHs9e/pMEytfD08Evg9qLnYe
	pFT+1qfJAamVrMa12GAO4JZJFPWTBM8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MizXRGJW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4739150c88.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131112; x=1797735912; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
        b=MizXRGJWws73cS2jUY7FrxLRuow8GSxOrq+FMwOPSRkhiQkP4k7KTY71Z5Cgu0TtrM
         RDtteGvwVK7OM6JT5rL4jNwOecn2SqjAIJA1WNvQIazrNbbtY3l6V/OWaUIPCHBRX/u/
         f4p7vHKU5Bw1gnUFYVieWNEyavIMVzcYjpC7UnBJDa3Q0PEh7017pXRT28NtZ9fNDzHX
         Eho+iK9/WvlUYQSsJiPnnFBJkJjcTQSfZY1/1ZzSoJgD5/pw8XMj70LZf5pdkrFzD9yi
         yIuScYTzIksZpZMZdfzJtOX/+KCTjsUejyTQsQx7HW+MrZW5xZmUYiRIFpC+BA4XD2H4
         q4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131112; x=1797735912;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
        b=2yDLbCztwluIspSUh+35TKBe+0C29pc+EpSsU68z4jJmLsZpP0MbhHs7snT/4cnwpb
         3Ei/N6zw1tR85slKbloWJTjJPVSxKz/kPJbUyLRXM/Tmku7a1mCrdF7Tp4zG6QvCG38h
         eTiWNXLwXHAUTCSS5OALDWziFLQL/kLmzB7WxKIlvKhCavXHNOq5xEtMvbH56kPE3j30
         kjnlk3nJc+VC1WDBhqC6QoFrgT4AFFxrLLqEWhDGSyQdhKufCl0AjASJIY6A+auHWvOw
         acx7bhoQyvkD2ElxCI4sVe+NpYGtGrC41JKZr8e4xld0h710m6QAw6I4Kn61kagvsnCe
         5UsA==
X-Forwarded-Encrypted: i=1; AL+hErHljxzT+l3bgFyJlkkbG5ERZ4yTZGLBhfUr5JdpNzUdXfRo6LvAzelq5laefMZMoDxcYb/Ec9Vcdw==@kvack.org
X-Gm-Message-State: APuU4Z9JjO0v0zVqHVrs5ig5U4HcpPF9oBlu4nmoLw7oYy6kqx3pryHz
	7RB/jxmUlYW9BdstxmOwfKD7tSSMRnBmeXxx+OqFo7shsJqEOM1+H4ma
X-Gm-Gg: AZFdTZfDrpRRxe4u919N1Q7xSy1N+4smJfsqKN0z4yxvC0JlDQCtPU93vetryBTmbIP
	sAlheesosVFShfnBCutTLVejwtfWz0VqlIW037kDu3L6HaxIkff8y86JIB/nc3IBnpnb8E54uhU
	XUpnwPX56jqsy/YnTxV0xdjmcMbekT4VxplVogRnDvw/kUe1Xk4Ca6UjBZLZwVOnQK/q87Yq7bt
	4txuP63myqHoJae5x0TWPHNRjK7Ms/15M5xs1V6b7F2xEQAgc9rFdslSozhXCEtYQa0uLg3RYjx
	oJsW2XPtgK9KctdvLmqL3M6E8NmzGNgsGslyDsl8ghn/JKaqcNtfQWWL6cZxWvmJK6jJHySX9Dq
	eM3l5mo5SjnmfRmnrexOja1wOrF/TdVVbb8TKMuRCbk1ZBiOnxjOAl8/dpxzl3fR6gcY7eKriJy
	L5R+M4ElTIoMGF7v3YbxoL23BdhiTPWS/b49LnJCRs/u1lfJvlI127WKGCpZ+1tnI1BJqTAVauw
	hO4AnCFJ67/RSwLrIi+S48Cwo+4y1bkw9P2N/x+BcNhGJX70JBi2/hzug2oPSMMayvZWcMwcLd6
	LRJrEwbgKj0DIxsg+taUG+rzy1o=
X-Received: by 2002:a05:7023:ccf:20b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b621bb05d1mr2190071c88.20.1797131111635;
        Sat, 12 Dec 2026 19:05:11 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm12515974c88.6.2026.12.12.19.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:05:10 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
Date: Sun, 13 Dec 2026 08:21:12 +0530
Message-ID: <qzfluc4f.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
X-Stat-Signature: sp17ackqcf7hywx1nc68u4ydjc8unn1h
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 02EE61C0008
X-HE-Tag: 1797131112-175612
X-HE-Meta: U2FsdGVkX18CEGHYJf5MZE9aFiCd4keXAURIOOWB/rK0BbwOdyiLdeqSDjFuxqfmEhIwz/9cwLlnQLb9yx5NpKYR2ackQScpXlrUwaiXhHdV9Yb9XxlWos8rPUMJAuZg3Z6EblOdvyj9Nd3Du9FXpuu0bwfDIEapmO6v3hU5P+bBoVAHa9EicM9StJBhg9dQ1V3aoI6JEzuEiL4tyYdh8l2quyd6RMhMRj7Yhoq0RbWCqokbux6zC+S1xcqyf3X3BIWw2Rt9k27NFO9nR2u7rqImLzAxUeziMi01H/pG/bDDjCYhEVPHhlqlxgO1sMrQRmJS58Z7XZz+f5HS1CeTqGMiERacOfw6lzF408X3TzmfLrs7RYDQOHf8ciozz29vfzjbHVeAnxxrSxLDpIFx2RowJHWWshIR8ADVL7wMXI2tgPb2gAnlYXLRmygRqqk+XJppSSAOeDcSYOtBUHF/E+MAjA5/MG1hkXpYw9Al0M/ZGgmNDgWCMQbEfOLv3QkZIdY3exbnXDOedQRXlx+AdwBt/kaHRPxCMsrh9cpkAh+f9tRohpZI2qCQbqA6A6+/t6yUXHZEEnwzx6WH/1a96Qyg53yJ/CKPfU1P3QNjxekZ8H3kVLvFsTmp8ick/P4C5XsLMUJ93Gfj30tDo/RI1b2YKnDDBQHkdYvIKnHnrgMAqYT2BcBEtImap/RGa4khhN0ZwAeJExpz+SB8oxkwTYem+c4V0XvILGG8r0t/2tqr1iKdMn11BkoWbdMn1gLAanmCtSzSPm5jU9cBVZSkCYXIjzb7ZEBbYCsNN5KnfPeLo3Okda3NvcW5n5bkvGbweYp1XRQ7pM3EQ1ZllnKRfn1uKTQYObqbZefNPsesHoGDXucTgQngFa2FkTpQbMgsXeEcTJdybVpqUOWW5NE9/+H1hMRuAvrAHMsYhiaOCiC3U/C1JNivwfigxG81y/FuM4YwaVSkWcfKYyusoqv
 sxooGmFk
 KwsohR4F3/S5CGzu13cvchy1h9uj+gZxZNz1PUp8QUFmxC4u+PtGcIKfmdRvRyGpPDHdbuieGxOMMogxha0pdiUI8q0ZszSisBsrhwHM5uUPltP4+LWd6cfN1sj7PeJCiO3VaDZYRuK7elRpC6qTW4AHFGLXH6Ah49Y+yB0kKdJXmHaSM3vJU956BjIXYgEZvQiBsPSNpTjpo2XmITu7heEGfo+0clMbABRa34pQYflLHhDxp93NuOLw3VYG4c1td0ncNPbIjfMiGovHgeasBNHFjK6dSes2dm9DTeMy+RG6Xnz3aGFklTtqkBH5q6HPHmEy5viAi0xFn3v241bIStZBv3wb+B1yTz/bWuz2WEbyP+fLy3M+1D0DJP+t7eiv2Zq54x1McSQZjNrNyfskYuvXFTe03bQAlydEbr+xKKr7K503qLleXELmO0S48gWXGTYVAURTEyvcM9gng0F7HGdMvnNZdK+USkBi86+Anf0OqLFNK2PBOSb3wQu5xwfKn+pY4DRM8yXANIfNJSIHbB5aby+eQknqBhVLtGqBWaaP1UeeuXogNWHWjpS02V4cCfmku17KHKB/17KQpPhIalOXi04up0luBm0xWskTO873qjW2HQzBt5d5V/nef2kVtn7uqv2LHY9oJ9mfTQnMleikE0dZqVj2OeGp1YPk6+1TqDl/QWe27n61gD+mQhC+KTdIgmHKw8kl4BDBzttNp99kRf27GE4HKdODQS/KyGFnQufBbIXdHu0GZa0CWwGN5RAeFESmLAqK+Bjlps3u/0XWivM/rKsW7GrpRrveAGCfIiinvNebvvo1TXFsH3SGZZeCd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <muchun.song@linux.dev> writes:

>> On Dec 10, 2026, at 16:17, Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:
>> 
>> Andrew Morton <akpm@linux-foundation.org> writes:
>> 
>>> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:
>>> 
>>>> PowerPC radix currently uses a private HVO vmemmap population path because
>>>> the generic path lacks several properties it requires. This duplicates the
>>>> generic sparse-vmemmap page-table walk even though the HVO layout itself
>>>> does not require architecture-specific handling.
>>>> 
>>>> First, PowerPC uses the regular page-table allocators for runtime vmemmap
>>>> tables, while the generic path uses vmemmap_alloc_block() for intermediate
>>>> tables, bypassing the normal page-table constructor and destructor
>>>> lifecycle.
>>>> 
>>>> Second, with 64 KiB base pages, multiple sparsemem sections can share one
>>>> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
>>>> the expected shared tail page.
>>>> 
>>>> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
>>>> HVO-capable section can therefore encounter an ordinary mapping created
>>>> for a neighboring section. The generic path rejects it instead of reusing
>>>> it and disabling HVO for the current section.
>>>> 
>>>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>>>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
>>>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>>>> generic path now calls flush_cache_vmap() after population, which is a
>>>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>>> 
>>>> This series removes these restrictions. Patches 1 and 2 address the first
>>>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>>> 
>>> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>>> 
>> 
>> Hi Andrew,
>> 
>> Last week I was on a week-long work trip and and have only now caught up
>> on my review backlog. As you may know - I have worked with Muchun in the
>> past on reviewing & testing the powerpc MM side of these changes.
>
> Yeah, your reviewing & testing is really helpful.
>
>> 
>> Please note that I do intend to go through this series to review and
>> test it on our internal PowerPC systems.
>> I hope we still have time for this?
>
> Merging into the MM branch doesn't mean this is the final version; it's just
> for testing. Feel free to run your tests, and if you run into any issues, I'll
> push a new version to fix them.
>

Hi Muchun, Andrew,

I have tested the series on my PowerPC system. Pavithra is also
independently running an entire functional test verification on the
series and will get back shortly.

I have gone through all the changes and they looks good to me. I was
able to hit the issue which Andrew hit and it seems to be pre-existing
issue - which your patch series helps uncover.
Other than that, I found few error handling issues in the dax driver -
but that is independent of this series. I will try to submit fixes for
those issues separately.

BTW, the only remaining part as I see of this series on powerpc is, to
find an appropriate backport fix for patch-6 for <=7.3 kernels.

I am working on that backportable fix as we discussed. But I wanted to
share the findings so far on this series.

Thanks for your help!
-ritesh


