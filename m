Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B496606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAzFHGB8
Received: by kanga.kvack.org (Postfix)
	id 629C66B05B1; Tue,  1 Dec 2026 07:02:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DA516B05B2; Tue,  1 Dec 2026 07:02:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A2C26B05B3; Tue,  1 Dec 2026 07:02:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 207456B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:02:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F2A5120E3D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:02:51 +0000 (UTC)
X-FDA: 85495277742.16.1CC0B80
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6672240009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:02:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wAzFHGB8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126569;
	b=kLbXppX9IiU4D0hzljp3ftGqJvL0cracJyU8eAU4f3mDPS91wZkGGv0tLxw2ZXhaW7acVy
	kWApgzCCYuIV47cGXE6OLnLIkodTU+sUYbQNoAmQ4LvEWx0fvKDyU+8F4OwMW9kWKfUmxW
	7VJZhxotkxLfX6AcIEQFlrIJbbNe6IA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
	b=hKAScOHUFx/ReevjOGsvaLnkyKhYEK6876UdiNBBpIdUy3XE7galCl+Gcr/cMKWFa9RSMv
	uabneiwc5T9j8UaPc7FKbdBOtkHmogLinb+TsVv/UB84QZEMXeOHQ+8BGNgBiLx7lpsbBa
	A58I86V+1fSSImrzfjmF2JClOQ2IMuI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wAzFHGB8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9857693f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 04:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126568; x=1796731368; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
        b=wAzFHGB8pN/kTcy5v8hBa9QNJ2r5oFq19W/OrZkeytDfC8c8eW46hSDjO8jTN6dsPg
         dMdqrsuNnZVPM04TVBYNWCZGSvg/DeN4fo+N1uqw2+2l62ddvOxw0hCUWxKOkYU3eGX5
         AWjxsmxexBb/ocu4zoHyw/EppDkDKcMa2uHR5MqlUShh5tk9fjwXpOS5i1fslBnm+3MD
         E3hDxqFP5ZikKGEHmiWUdwXJNu3Q5NDYzis9TS0JaVdYbjI/AaQVCc1Zj+hjjvdRz4LI
         kHgutOSete/ReR8QygWd8aNB3L3C+fMCMkmKB8pC02WkTtRliX20tH+tkgOJxZQNFpaR
         5Xsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126568; x=1796731368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
        b=eR4CteU/+tg9p3ouvEzBeO7lIidL9DiGNs2C4VhykCc0d+s3tTbEgEC4cS/Hivibr7
         supGkEbhCmY/pzsq1FOG7dYU7P3xXooz8Z3o23fUwJbWGoub6dnjCXxbMVqUYgl2cyzZ
         qqctxSQ4KyiWn3K/CqS02tZcirEF+YGmU8TbCUaZSgnYUQnDDQHhMb0J/3rDx2aJI6oG
         uAF4BC0fjKJI/jT/kdrF6HzH8rDRGMBlAAqCe/BnIgH2S9mfIZRRGGdr+2K+2vC7wkz/
         id4xnezJ1vdti6+g0iD6WWRfqHsbCGcfwWUi+QcV1Hi8+v+/65gDfPHW/katZQUTi7p/
         3IQw==
X-Gm-Message-State: APuU4Z+r4XLPauEX4MHa5QXFShDyuEhjq2933FVW03nS63n6mUWsReeR
	+E+r2aVBLafX8SndbRG5ZQ6Fp0nX3CyQc5Yb7XwPFfOOvNPXnSZxHyag
X-Gm-Gg: AZFdTZePIIB8/Him2xl/4BnCS3kd75pQCHufUB6ASjpGroSSi7U13D9ardGU5h+E8OD
	2sdUPenLy2O+Uo1DGgZtZ8n67Gl+83vb3VcXB7F1QMV7FLRB57mCt9UqIIWSE+wpJ6sg7sZ0ExP
	i9h7u5QRbIQmdrTWOOck5BWKox1Hcydxe1Hju/9uuCIn5Fol4bFeoo1/nk79VUMafEHTdKmSWhS
	p1j9hxfEAeyAgOY0m0ApDGqdkIu8484h2ltZYEYdGhd+0KSbs/8iYen45SeX7RENKUYCxIHD3RX
	LB29XhVrziEvNDamnt6u4mt2Vg58MucJcf5QAlMx7rmQ8cFKw5kiph684E2uyNvFrKaZYwr+D98
	xGtpJL93xxQfYX4bAQFN/uk4WQphoQhhCN23wLM5XP10TKgE+eo+LGvgw4U6aQqHwQub6RIlOzt
	1aMVl73ExARMXNb2zEfZtVJWnuQCI4JYrX4VmibueEIvZzDKWKFb/kfUas/XHC0hG7LoADriAvT
	cK0RukIoPUZuivLjV+TK8I2+yH+VwYW2I1HVBMhZYcLxKL02nAJZP54Rw5hjaCj5n/ApPCVTEJ0
	kgqeOZyL7rS1a2z0ImLW/qklhZoKIdkxZ012XuBrI4gia729b/yJspY=
X-Received: by 2002:a05:6000:26ca:b0:4a7:8406:1e6f with SMTP id ffacd0b85a97d-4abb0c5d691mr65772785f8f.17.1796126567785;
        Tue, 01 Dec 2026 04:02:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm74100747f8f.29.2026.12.01.04.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:02:47 -0800 (PST)
Message-ID: <499c2776-eb2f-4419-8a89-baae30224a7b@gmail.com>
Date: Tue, 1 Dec 2026 13:02:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
 <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
 <fcaeaf27-b0b8-437b-a7e9-dcb31c37be63@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <fcaeaf27-b0b8-437b-a7e9-dcb31c37be63@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4do7qfb89jmx8iki9xooo5su9wn6nzu9
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 6672240009
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126569-866063
X-HE-Meta: U2FsdGVkX19IV7EH0CGjNSQeE32CPO3KL9f1eIIDcq2ISN8lnDZpMuqRisM16UC7Cgw53kjY29e0ntuzHHcSC+9qdg7dc+Z7TxQz7XhcxnSQJye+s+d5tufadgxXxc/44LsDnHZU38nY3+8ST4EMImC1lEDrUmPu7cLYfZ9w4dFt0/7tKEPvdpHh0OYdoYVh2fvhwDb7oiTYEwihXnL/gm2S0/jfVZrQ6P3ksJYDmJ3bmAuqAxt+vGPqfLT3wFrApoxLQTGRvq2RziJhI9shsJaDIfGRWAK1Pkg+7WroKmoqAxsJNBdqs5tMpSwFFreEuZgmm5FiLCpdQlfIeidlV7VGz0aO0HIE60d7lOXFrhjKo3qPGu6+o76s6YWIjR4t9etcohrtuDrBiJGhT5V7AZY46bcZ0zZunXOVEo1MphYDySiVn6Fd2a1mWxblWsp+8vVNVEPliGzg2cJ9l1O3UEdHIHYZJigny3wzC3oh7BUoDOO3o7+949i46d5HfiCKKubPubAkRh3Xdrc8b4XWqvravXbUuJB+GoXpdhM6gwojfdQetTcGqt4bKzZ6U0uvwQ1NdsWqZVo4hLGyRvRraRCZ6I/xHxCIC0ukVgQGj8xpdPTYvforNuHkWe4dk4df5nPoXOZI2+CD+0XBM2rVa6UzY7QV8CScQdBPDFREQIsEvJkdbuF84i8VzwEED9o1NdruEm6XeZ5lnEYO3irOueMcbacrBqaX2ZZASsJ4tm7pw50X4e16qudodlsMS+xWHYKjPOVvGTNJhAIt5ekD0/pn+qM6bualusAtI7gbWNQFWVMI+YMSr6YQ7+eNeH/3rgYVhUwhDLoFueE4ZfBevST0UQeYkf02L/GbikIoAVu6kwl5ntEhOfRYoM1PoC1bTWLdZ9SjM+JsNUg/3WlqfQiNdgcrK9ihr4Kat14Y4pBgo0FzDp2HM7DLjX+2K/QuCM8ByVHVh7M7Ui0LD7y
 gW9ix8pY
 4M9y9mgl/ieHL0vcCp5L0C7VxW+y/yVL8da2YMBQuEFtQzxNm8PMyavMkX9sAaDnz2VL2Zf4zDOn7mQrftswiWs64Lu7qGIehaM72Ht6tsJcDUTHk9xO5sQUZ4ONEy1UcHSo7CewYtrhRSkSW8WZlMEBtaSLgRRyZgyqLnmES9QoZT+Mb9NUv0aZV+eBjnmZsXQbjEIsBp7JSROsoVugFDdTJKjrVmYGs6TS0E79hUqSgz0NktvgV3DnBXnQWniNp1hlke3sLsTGM678JrQ3rvgEpYNlKbMd8e37/UrrHbYrqUXwhpfeiEYZGsTT6AzP/VW0u1yQinKpH8+laZCevG/m7ZNdzstjg6Zs60Y9cDZxcsXoR1wfTQrbVqT7VJOIPtgiW0fLsYdx9QQz1W9fd7YCZEpMxoPb45mY6bSiUBntz65GqG48zThF65oO+9MjiexktmHyrbHCIhO7uSfbMT5csOh4HdtyWZXxrqmTEo65MDcmIdXAQ7fmLfZPDlX6DfRXtrnzCnKZySGC2WKVHsmGP3sBkcicI6bUK6lh1oKICO486c+vN+RpTCbOr5280oKJbzCNwuQxYY3yB9NDXWWDDJh99GQZGK9iEV+BnM2StlrhWIEoeUhWipyMf8nv9N4BlN04AZ14oD4lv+CvkRGQIoeDGj3vSueDNzqdty/RdZpid3+es4PfVsRf40f/8AYlSJlF/9x9F4PnoxFDaIH+iz/M8fDUTDqTXmn8v3CJPWWWYXQsRj3hcLWDBdi7WwJWNL+MbJyar74eO3mIdaCdUN7/eaz91r8at1hgpsX193D/fLRQDoOo0mKpIPDheMDvs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:54 AM, David Hildenbrand (Arm) wrote:
> On 11/29/26 21:41, Jose A. Perez de Azpillaga wrote:
>> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>>> change_huge_pmd() and change_huge_pud() temporarily invalidate huge
>>> entries, for example during mprotect(). The invalidated entry is not
>>> present, but still contains the PFN.
>>>
>>> On x86 with L1TF, we invert the PFN of a not-present entry, which for a
>>> PFN at or above l1tf_pfn_limit() points into the lower half of the
>>> physical address space, where RAM might be. That's why
>>> pfn_modify_allowed() forbids such entries for unprivileged users. But
>>> we never check it when mapping huge PFN entries.
>>>
>>> This was not a problem as long as only DAX used huge PFN mappings,
>>> where all PFNs have a memory map. But vfio-pci now maps BARs, which can
>>> be at or above the limit, with huge entries.
>>>
>>> Consequently, an unprivileged user with access to such a BAR can make us
>>> temporarily create not-present entries that point at RAM, which is what
>>> the L1TF mitigation is supposed to prevent.
>>>
>>> Let's fix it by not mapping huge PFN entries at all in
>>> vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
>>> restricts PFN modifications, and fall back to PTEs instead. We clear
>>> PTEs instead of invalidating them when modifying them, and mprotect()
>>> already checks for PROT_NONE PTEs.
>>>
>>> This only affects old CPUs that suffer from L1TF; not worth optimizing
>>> for.
>>>
>>> This has low urgency, as it requires a CPU affected by L1TF and access
>>> to a vfio-pci device.
>>>
>>> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: Chris Mason <mason@kernel.org>
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>> ---
>>>  mm/huge_memory.c | 14 ++++++++++++++
>>>  1 file changed, 14 insertions(+)
>>>
>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>> index 0b4834f843c73..38b16333d3987 100644
>>> --- a/mm/huge_memory.c
>>> +++ b/mm/huge_memory.c
>>> @@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
>>>  	if (unlikely(is_huge_zero_pfn(pfn)))
>>>  		return VM_FAULT_SIGBUS;
>>>  
>>> +	/*
>>> +	 * Disallow huge mappings if we cannot reliably temporarily invalidate
>>> +	 * them later.
>>> +	 */
>>> +	if (arch_has_pfn_modify_check())
>>> +		return VM_FAULT_FALLBACK;
>>
>> if I'm not wrong, that only checks the CPU, not the PFN, so
>> drm_gem_shmem RAM pages lose the PMD mappings too. is that okay?
> 
> I'd say, people running on these old buggy CPUs should have other problems than
> benefiting from huge PMD/PUD entries for somne odd things.
> 
> Not interested in adding more hacks to core-mm to make that work. :)
> 
> Long story short: I thing this is just fone.
> 

okay, then:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

