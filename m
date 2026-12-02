Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56418606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct9HkKY8
Received: by kanga.kvack.org (Postfix)
	id 63D1E6B05D5; Wed,  2 Dec 2026 08:22:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 613836B061F; Wed,  2 Dec 2026 08:22:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 529746B0622; Wed,  2 Dec 2026 08:22:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2DC536B05D5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:22:21 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BA658140310
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:22:20 +0000 (UTC)
X-FDA: 85499106840.14.29785F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 035E0C000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ct9HkKY8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796217739;
	b=vmh9jj4bhtT4oP84olTqalOMWAz/dWN5PzjO/KR+5lRiNH1oBkJTlj6/HsYq99PHms9284
	HFRf+G/gZPxNkrHVfD7vWybffMRRprhhHbusNfLXBLjNuUsi7dE7LmzmC0ab/2UhD3IJxu
	2pFQSb6rccOc5Lt0/MutCax45+41fZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796217739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lR84eCpUdVWQzJ857/sQ6VzowIyVhu9fFpWWhrNOrqU=;
	b=mEwnsTJKU1vQ2H7PT0dI3dMKfqLWYpG3hwDtoIN5C2wfQhrcEJU6Wkw8bTBRBv7wYwbtUW
	ZfS4V5rB4Tsq/SKZGLj6hMMQEE22/21Zz5UI3NPiJwlq507YIg0iUBRLbfOWxCayYvVkyR
	GGYUCef7GVEIa21y/gkQeiFAqocxWUg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ct9HkKY8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78EF8601EE;
	Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD931F00930;
	Wed,  2 Dec 2026 13:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217738;
	bh=lR84eCpUdVWQzJ857/sQ6VzowIyVhu9fFpWWhrNOrqU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ct9HkKY8PwxDNG6SRc6XxAcAS8Iy69zlzDlUaNjX1bwEvJKFvlNb4DqEY9iPiWWLQ
	 3d77r/Xm2woaM56vn+tf946eQ9tG4QAyjIIjxWZpKoY8UUbSDV3QjJVo8aELs7xdLm
	 CioKB483G5x/Z7BH/tbOdQYnuEF2gUZLWrmDryTZ6xPEFm+gnBIyizWW1EF+JSbv0X
	 aQaD0yc6PZFdCaO0weXKK1gg5jYc5TrSZQM84a75lidJmQy+mWnRiWzKEbWaeqt0CI
	 b/CVowjDFluEpITYVGFF4Bi7VpdeFFhZ0omG6kWvqwEjrM6eSsc3zoHADqTuxrJ3l1
	 S8Svbzy8zOt5Q==
Message-ID: <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
Date: Wed, 2 Dec 2026 14:22:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
Cc: "vbabka@kernel.org" <vbabka@kernel.org>,
 "liam@infradead.org" <liam@infradead.org>, "mhocko@suse.com"
 <mhocko@suse.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>, Greg KH <gregkh@linuxfoundation.org>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
 <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3yinu3ta3kb87m3bocess5firicg53js
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 035E0C000B
X-HE-Tag: 1796217738-144441
X-HE-Meta: U2FsdGVkX18t/ezvP9WKcYcKSbfCThprY63BlTmTyMgcvM0YQ3IlqsBrZrTSQGzl8mTXo/GltE94HvAnpI9V1VoGl80elWEeNbrmLrWeNW6rZvDqo81WLtXvnMNkjm79mlHYPISMsl+fpkWpOxLWAaxetO6gvqH9TOVNebRWtzgRlGeGrpqFDxJf95x0BDxZI2XUgMzRabpsm9cdXdBwGakyvIrRqydKjAmvRgl3MGVQjfQqW5/zzF5lFgLpRTqoEqMKLw+9NTwZ6OD2/brDl0WbIf/33TjjDz3UMg8qSc/s+iQvsYqbaECkyABOTK12EABlR5Q/E+PoEpDh8IQ3BdsvVGHRVZLIK/waeH7nR1/0QkqzIdfbZldRYReaJqfGv2/psj0dQ+9kxvUpT13Ok1LRkmV9j0o2l7MklW4LtaaKKI5FaFBG62DYAN8hhjX9s9bib96mln0Z1c3QZoL02z+xREa7XPf2Viv74OqrAwP9Wi9WGZ9fgfbID8tiWCf0QE12cNXwDRgfioVjAhZsQFMijT8sPm1BMWqFLtuDIkuj8k0ePuTSCmahGCEoau1JOhqSXuO1Gtj5SGf6LDwsI6YQfVaF7TN3UccxH7mYFKtGYEdZBpP3XMpf7fcGYI0hs7oJB8jWm2EkOJwhTAr11b0tlGWOx2xahgxtnmZhTGmotgTO6W47ffE8R/VG2xaxNfAZJt8EewXCAnvB/tPlNUmI3QqxTWTCH4BTLt0kmDWo4wnMFFMDeRWS1pRt+hIfLFkIuqYekoSj+W2ndL1/zc2wrxqRZR+taP0wQXJ4U90JNmr5QVGBmSwmm6ZszXIgzXBOOc+9HNuLCK9W4/214RrAQoeIFdISNUkEJGaKd1bxyZON+q4bxD5nEOVitLz/2l/wfta8xLEAbE0HyofQNTyxneJ+itKP/JoBKtzTHVrMrR+CMLw+BUFfKRE8lB/bIPRpQrfE0C45cOMs/R8
 omr2fCp8
 4KJe8RLaJ0ZEOpmINrduEcJImwaW8AZcpgUcgPzF8DbB9cWTDMHCqT9JxsBa6NE/ArGw/bHwGPR1KINOdasCeF8L5i46aMT5Ab0XIqwe4HrFSZ0nME1DEZxQ1l/Q6H8plEkPt6nWjsvGIFCkF7NrKkPMMR3Tle37yhl0UA/mgrN063xPwu3mQLz5hgCvxUckT1i/04et2kZxZu8rpWLKLOA+5Mm2QzvG5xz4TV7biexN9+4utEBgrtXFKLKaoU6Wx1d3WbUTCaQw3sseknupWYXwi9YeGYhu6khABU2xkjbA1EJEOK58fGE0XR1RjExFfEWxwUP3Ay5CZTkFEZY/3gTFqiohsX5WzHFlI87YM4OjolBRnaR19rRiWOnR3OKJW0HKC338Rq+VRTUPt9LTQ0ornOThqGSMiGTnYEM6Kz0eDAe1lVuzb1m2kD+w2/c1UME1c8Gd+jvWrdyOFDAQW8J0yOwuHj8oHvPH6Vh/4/kjyTbTVj+WlCKWxIzBAAUORMucjhrWzTHPT/wyZm8mR9xrg+piFr4wnAcQKM18txVwN3gUMTkh/nr7qKa+4Lx+HZoL05jvucLAGQhTdkk1Ksx0hIjhBP/7krl45ja76JNYY2s/ZxKlXSziQg3ODNQeczjbaeJ6txabQKKpzvxCoPpJdTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:10, Sverdlin, Alexander wrote:
> Hi David,
> 
> On Wed, 2026-12-02 at 13:43 +0100, David Hildenbrand (Arm) wrote:
>> On 12/2/26 13:15, A. Sverdlin wrote:
>>> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>>>
>>> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
>>> mmu_notifier_range_init_owner() are macros which discard all arguments
>>> except range, start and end. A local variable which is only passed to
>>> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
>>> builds.
>>>
>>> Callers must not care whether these are macros. Turn them into static
>>> inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
>>> case, so that all arguments are consumed and type-checked. No change in
>>> generated code.
>>>
>>> Cc: stable@vger.kernel.org # 6.1.x
>>
>> Stable without Fixes? Is this a 6.1.x-only fix?
>>
>> We usually indicate that in the [PATCH] tag and describe it properly in the
>> patch description.
> 
> yes, this is a bit tricky situation and I went a longer way to
> describe it, but you've trimmed it in your reply ;-)

Which is why it should properly be described above the "---" :)

Because that's what would get merged and what will have to be self-describing.

Stable without Fixes usually doesn't make sense, especially when not even
mentioning the problematic commit in the description.

> 
>> On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
>> deadlock when PMD sharing is possible") left such a variable in
>> __unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
>> stable trees are not affected.
>>
>> Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:
>>
>>   mm/hugetlb.c: In function '__unmap_hugepage_range':
>>   mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
>>          struct mm_struct *mm = vma->vm_mm;
>>                            ^~
>>
>> 6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
>> ("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
>> export"), so this will need an adapted backport.
> 
> So with next-20261201 I cannot reproduce any build problems because
> upstream 92daa8652f88 is different from v6.1.x 02e932981359.

Okay, so stable-only problem.

> 
> Now it probably doesn't make sense to address this issue as -stable
> patch only, because these macros would probably cause issues again
> and again until converted, that's why "master" commit. 

If no build in mainline is broken, why should we care and why would it "cause
issues again"?

> And -stable
> maintainers probably want it, unless they do not care about "-Werror"
> regression.
> 
> But I was hesitant on adding Fixes: to "master" commit because:
> - 92daa8652f88 doesn't cause any problems
> - 02e932981359 is not a root cause, but only a trigger and it's not part of
>   "master"
> 
> If there are still better ways to submit the patch, I've no problems
> to re-spin.
Let's ask Greg: Greg, how to fix stable-only compile problems that appear with
"-Werror" ?

-- 
Cheers,

David

