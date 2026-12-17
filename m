Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD367606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tF+u9Gt
Received: by kanga.kvack.org (Postfix)
	id CD6716B05B8; Thu, 17 Dec 2026 04:48:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C807C6B05B9; Thu, 17 Dec 2026 04:48:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B481C6B05BA; Thu, 17 Dec 2026 04:48:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 880266B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:48:30 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 289B8A7AB5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:30 +0000 (UTC)
X-FDA: 85552999980.15.EF99C60
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4EC7F140012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0tF+u9Gt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797500908;
	b=pdkGEBmKgrdU4n+5xqVWJLOJ4hyG6VkEJwPl0HzsYzSSd2PupMqCFQprKibaaW/O5NjlG7
	ebp6kLbCLRknw1rQp4CxU1geZ30YzSRW97ZMxKmia+HAVqByRTJtmtlwoW/bhTARHshS3Q
	T1769TnR6Xd/02gb6gWJMg7OTuDbhm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
	b=jdcQRTBVFzyZf/y2I146soKDwQedhoqrVEthkq5H2rKftqJN53SsRbPKNd36lkYJuSAWhN
	abBo++DXxB12oazKcpVZ5N2+JWGcwplWYii3J2sgtw/2BmPTEmMHavRwT1wneWoN8EFL2N
	n2LtyZCkcfZna5eiefO5+elFcWvogks=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0tF+u9Gt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3590405e9.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500907; x=1798105707; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=0tF+u9Gt94bwHp6l1YDFPANfHYw1LCv8LVgj/YmD5UKVzOj1XIru6aktEztpt54V/c
         bbRlDg1gK4CIcIHwPhVImO1kgHpAjjPkP5JNvj371MtobzVYQM9l0vYf9d3C/AdBWEBa
         490CVpbuc5lDReq0KjSqQd97Q94i7Ouwi0qWBrHxgSCVJ4RKg/vYQODkfqNmGJK365YR
         zu3wkasTfIx4EFMw1RpNkr6BFGkjFDVk0oSOcQzw2tPYwuQkQx5T5261BhwmISY3fUSl
         QsAOnkj0+imyT0vnLulfHUZXtEliMa5w68tc1TH+dCOhXJhc5KILYTK10K9QZRPDpuNs
         gR5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500907; x=1798105707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=DCDlR+8mWFJCqdr6zeSLexKBjqtg4RqeNUb/LkcPDSk24GTss3twY9cdOHmCxGe0BN
         ghuzEkXvJ7Qz8AWZKWmDV5023sBwlPdV1nWLI2bwukxQ4+kvVCIM5K6w7yE/x3hJaxXW
         Xb87rNHsoomv2IPOyB2B1Noinf/aKXCmOQ2+muJ/QOIZBDXVPCX2na0DR+2ULbdB/O/7
         ygsP1Tqe1x3/zp3LWbjX0XObVPeACWt83YnYo9kt8wgEtEtu5pKAYyr8uvARx3qXiuh5
         XNRlDUlffkc3YWpw/ILFxNlTUdBHxaOLrr5314Y4HTOtih6Y2qwEvG/f7fNaLMU0Pfvd
         8hYw==
X-Gm-Message-State: AB4q+uHXhfJixOTzNEulq4ypWXnQmCrBxul6ND3inLkRZk7WRh3f9MNz
	liIA8IPOsP4XXpsUZz/bGNwoobxn+/l39TKOO8fvi5hJBSb+JXsWjfeZ
X-Gm-Gg: AZFdTZeKcw/48DB4XtOya9ka+3WXHSGxeeqdKebeFwThsGfEO3G1W6YJxsPGteZfP3u
	0mvS9LEqVLvXCrLk16W2/n++Ve5IRaTupNpVHh4MRdPN6AFQ02vb9GlhqrRpELfMKxA4SRcxNuJ
	YrEgnHAJPimN/VrrrGqXjgFQlYyIPoNjVQWjpqGL+sh39DuI6Bf/Ri8uuzdvwWV3y22n7zAzlPS
	39BG6WsRxd17c+DsQJgmCqGojPHwFSetWJnow1Mcud7Pg3hGXSShUrnCDXuO0IpxnC8BGoenVkO
	SRJGtnnrL/pu23wora0ifU0BiCKNC9r1aI+Xa1qcuJp/EE0QWQp+0JicZrpthgbs1QdPHBb3OS8
	bhtDH+SwWlbYdem2Y/8jZY1DYl6wAdRSXVxexu3TVVcrV+WPdTkq5lsCiOwaiuDwYaLZN3dJ6SG
	PyOAy4puuZS+W1/OROnv7PQvjWINCRxZ8HM0TYXfm6SG6Iv8YCDxdwLB2up2Ku3qhd9vI7X58yZ
	NVTR39bQCqUp4UiVwBuH5XrG8JpkPwGl+57YBw4S+/chYmf0auz0K5AAyk4rHdPwIA+QHDVUBRP
	f8VFktZBfmK+yoEuALnGb9FNvbg7XRp1Ro+/KW+xkEMPB8vyXvySW07pSBGEpid9aedsMa1rRZ3
	0XQ==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr23836645e9.26.1797500906729;
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm201507605e9.13.2026.12.17.01.48.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Message-ID: <4464e3dd-d204-4e68-82d6-7c0840dfdd75@gmail.com>
Date: Thu, 17 Dec 2026 10:48:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zt3ef8d1k7996rontzf6aw1dimwctz3t
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4EC7F140012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797500908-763027
X-HE-Meta: U2FsdGVkX19NhFqezpJuiFs8RmePKCYFFC1aaZlT28Nz2lA/FurDAPqvi0zs6qslblfyvAOLBWX+xpnU37OJ4b767e3wlHfT0qg4H95kW5UPMySX3lgJvTfDDW06bUtrEaE95cLJ28gYPpTjdGMNPICXqkV1UR46LsKf0BIfTzKATasvhZ2V5KEgjo8NWDLmKlr/msT3ZD6E1rEVUNlO8oTvB4WTkckXDZMITux2nkNWN0dewQH5VXr975jEf2fnwi9ajXnozKdcDWlmX2tqWDO1q409MB6gHURf4FUqHZ/EcQNTzgKvZxKw7FVlKKcQx1VISyhLMuna4hV6QnwYTryEENl9vXozXXEoNPfNWehq+CPx8S4xNcER8wcb3ZjH4LbYDKbg/m5MYwIuKpYkLJbN7X/3gy7e+8LSiogR7yAYEeQuCCKu1/r5/9UvEzjV2SktWtOIrXDDhR5A9amGWN+1X6aIhx3HvN3JozV9WORy5vo2pl9gxInUbLweCGm1CIq2XDDqbC0MyRyP5tFn5yMHNnQ3m0wIKjarV4QgYM/CT15BQjEG9EHLD8aeMHCMQkNLt+oxaDR9s64NdgAJyQ5c1shsJIkMecr4zHH4NSg5f9e6lxpZ1iE8s4GYvn0VyquLvyE/IH7CDn1v+hhljHxOo+/0fnEH2Aa+hxcDcx3M0M9zGFku3qXBE8ZpcPdrLyMqq90fLWkXiECdNsJPLLu61nXBUZEMKXVIvCsiQwxwaUQqj8KtkdmneKQ0D5OZBmL/C2NkKVSRt35Fx3d5cU1EsruWJ6brekXafSTajUedlVeR5wDbmUsHNMgYUZbH82sqauufiVvP3TJLcwyZBnWWgLtL9EGh9DwWUkJ2zvfvoKGRDwU/V827qf/N//3vKf9eCpxumrUbCGhfEAMPNT0/r8KsSRrlNl2NGLYCxH8lGFShQoMTWMuZYTecLi0tOT2JKlLqO2TyFWMDPAf
 vHvc1/i/
 rLRbHt7Y9kv6XsVhjtj459Qw4eKDbzRm6BHxaWLr/QdHo5uLE/Yr+gPrBNYma3gDYWFFAcvqsPPcT3+o/8S58LER+2db9ukEijyccwwfPOBXWXGcbPljeAmSIUPmFSifhJ2Dp4Ld1vgiMjO7FmO+WghdY4V4Yj5PJWASTR8F3CK/3G9QCFNa878c/TkVLpR7h+AhNkH11gMW1UBD+AiHRdZTAmUzwQx6NYz6tldY0LGFZw4v/O5F62NIb3mpOYTwO2J2OEzqmPvV8j2DideGQjgNfat9PddoL6hKEAExXtuHTmfK+lmQq6awJimsZi6DheliGxB3AtnYiIffUMYmZiq8EmNo9ZAQPbKaHf6+q5UsPcn79JP1/Pqf0jFra/I37xt/6FLFN2Gz5lS8Iv413B5Wlxv/9AyL+p0haJ0Ptjx+3dhOAWeuHB/F6/1CuqsSlOSsc6zGSsO86ygIAqteg8lFpvaP6NLIp/gc85fEai+4rLUAGU0uBDyLV6tKuWIlAa7WFrmkDnqua96HG67JLVdKLRd/it3WSMMgjJ8DrUR9mqev42x/sfqKS0g6WATyIxXFdkUxUEovMMVvRO1qgzEY8hTLomDoMbHG2z8OJ3pZ/HjFA4kdxvM6Q1rXoHWLePA9Um6pwOfVnm0zoc6t1NzBQlM/r8cKXtAiwzewUcaqlHZx4w49/gFIPSOuUIIpkOvsAcSWOLsqtjsZaKBamR99uatSZfeUeMbpP/YCFn6Rn0qUmDsbX3jb2YwnaWLF5nkldRh6MsVoUbWKHq+p3k1J97x5dvEg6kFNld7mz3aivY424IkE1OXBHP6WHLCAvrLOk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

