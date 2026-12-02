Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D39360A5BE3
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DC126Eax
Received: by kanga.kvack.org (Postfix)
	id 698A86B05CE; Wed,  2 Dec 2026 13:42:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 670D26B065D; Wed,  2 Dec 2026 13:42:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 586CF6B065F; Wed,  2 Dec 2026 13:42:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D739F6B05CE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:42:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5ED59160434
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:42:05 +0000 (UTC)
X-FDA: 85499912610.19.CB53DAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 89ACA20009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:42:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DC126Eax;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796236923;
	b=xwkbc9T1hDk81vq9dCxPDgPDOiZgsVRA/cZ8OkqD777HHr1X1nufM8zcYglndllYvSCuzk
	pvEh0316CHzOf1Gt/q1D9XsSBODYFju+qZyHPbifgej3pqpZJ3JSe7x9SULfQMjxzOf3FF
	tZ2Z8UXOejtrG9OesmTR1pgCo/S5M7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796236923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SMiMLR4A1RiuplKT3gLQ23d1/Svv1Su66wcOxoD5jJs=;
	b=OcaC1ytdPkdWenYXWn3VkBzj32M9IV7z7HFPU0JHrdWeoE9Ob0okHfvOWF6IBXpFj89VYi
	fo1WswLMWTqsGjEfgmmupr23WY4o6AIlJXUxWyJLxgTEBk1acjD3Ckfmah4YL6KrEYGcHe
	VUb3dwD/zB2DXh7RdLsVRFPFMpxvpz0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DC126Eax;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B91943C57;
	Wed,  2 Dec 2026 18:42:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FAC1F00893;
	Wed,  2 Dec 2026 18:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236922;
	bh=SMiMLR4A1RiuplKT3gLQ23d1/Svv1Su66wcOxoD5jJs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DC126EaxV+LVU0+5sS4XQ4eCJuE1/qmcXypbspeM5wDv6l51khoyX3Q1njpHZjBrx
	 WXOTod9rflcUfKO1IkwQUx4X17d++sWnTmcmBnKN722NWhF/P68Q4fGmBZiLcMbNcr
	 MFJydea7VpzxpQqbFhRED55BkDDUBuk3t/NCOxhFBXPQCriXLZrNaigvzhzg1mVSkr
	 I9Rc9NSIgQ2k1Rcj9SFtPGhh3RDldKMJe83j99OsyJcmWJX8aQB+5H+uW1amlzH0HJ
	 1cJV3iAUQ5SsHN6f0GhvXfB7Rf+6JGVIgWiHZnonaQT/H8y5/hrDI/6gBOH9Ao5wI5
	 r5fBjrNzo9ZjQ==
Message-ID: <84375aa4-d7d6-476b-9d21-a4fd8d7ee36b@kernel.org>
Date: Wed, 2 Dec 2026 19:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 30/32] mm/migrate: fix KSM oddity by checking expected
 refcount without mappings
To: Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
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
 <20261129-fixes_core_3-v1-30-f66094116801@kernel.org>
 <DNAEORLU5NJT.356GC2XF1PXLG@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DNAEORLU5NJT.356GC2XF1PXLG@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: p9nfek3pub5wzdq8sp98tgsapfxdshc5
X-Rspamd-Queue-Id: 89ACA20009
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796236923-227253
X-HE-Meta: U2FsdGVkX1+NzTi4WRuGZKIAG17+R3uxSGitYf3NwoRC8BMB40AtsOZeiDNKHh/BN5mgxc0Gr9bZKEEEV8OdTbfqh/TUbpAcDR1eml11B4as4P2ycqrMZWvaHfiKOGiEHzxGD3YQ2W6whVJpppDlvfZSPsq/qNvwMENOb1wOJscDmRn/+EXNFEhp240biLfkANZAzXJf5Q5DkoooMnTEPLBI15eUGQMDpLvcnNSZhS8VllCnEnMEMFEO/MGMpxRVzYOv0mDh5oWieWCOoIvXaCEQUlidMgHlU3N1p0gxPm5QSU6SE77EQmElXyRLsGa3Q7XEN728eF/3n68NhG9TOujO3phF37pY5OR/Z+kNkgGvDxvdKtxFqJ7HyuZGREuwJgOkxRjTabSVvgqmzi5StSxEt1WjotagrpvAgXo1Zr6h3mwYI3l0vNm2wkJNDa5MwUYQVIYS3RvHpy5sckikur9TkK5t67c9+Wq2skP6u5MNDRKuNukcdU7BWI3nh61V7hP/mK+KOGYOZc5EeFUOYRyjaUQfqJNDR7RiGExGwcqQMs8zGISRSBuTFGv+WOc+7t+lpwF/yoL+nXi2SjcNOTKsKz+DRhewKhmikFvig+l6xePz8edmmfBMDKlcTWdZa/OPO8QbsGy0mtpsbsyqQ1Kk0mb3oMm7lbLBu+Iz5P5VntI08VUp63RGzEYEcwgZTS0Qd2RPSQlZWukcCPMd4QJIq52tFAHlXiRBePUywxCOpOJDFf3lHPmknNfN4xiCzlH37rCHGd11+0Eha7N0ppJ+iUsFlg5b8TPmQXknEYzEq4lp6qXKpzwfiYUg319ovmBK7B8HhYma/vnw0Am9nNaiHS4B2uLzTJcb8ukNNVx+UNVJmZ1ODXkRAqCUqK+nsNxp5g//LOA1X15UWArTalRk4dkG2Ymb9duvEYmeZgFjNKTqAgewO6oEdwM73+z+ghHkPgeG1pPYoNkStcM
 2sC+ezhA
 hlyvwXhNpPvy2vTGwbKBYEj9PsjnJ8ynOnbMcVvecjkLz8v97Rb+gOddlrLNjHwJv4LmI1fJgtE8RUYR6J+jbQnDUBNMa24AzSplhayeO5SAGXRyg4MYeFx7lr1Cy5iNQRqP6TYbCACAbZV4yL15d6LvyZb6F8Q1USwYIn1aGLIXCFKH/iS2zIQi8i+H3tIesfEvl/vYtqra+YmiXIr045XvS+AB9Y0Z5Sl4DSc/fvEqpYM/N4VgOJpNk9e1qTvkdAh1wi8tP4UZGKd6ddBXYDFo99tomk6X+phdjJeavNKAKl+lNbjBCPhyKxTFlvTBIcUg9xIT5iPSyKgakewvraCsXk20Kw9fxUSeYl0FmJ/DtW9Hg/J55AW6dGD59l1REjL6Mu8MWGpHKUpE32cgps6pU7rrLzw0DZl/VTZLoDAYJhhhPZZWsVODzvHA7uyIESogbYTwKygVO1JBlhT0sM/HMPYBXJPsvIV5XRPpyhE0huObpVMFoxRfO/en3tDViEjf7eFHADhwTReA3z8ezpcn3UjT02OdtEwBbiCWinEEAzupaGdj5zAAMVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 18:00, Zi Yan wrote:
> On Sun Nov 29, 2026 at 5:07 AM EST, David Hildenbrand (Arm) wrote:
>> KSM can add page table mappings to an unmapped folio while it is locked
>> and getting migrated. While that is completely inconsistent with
> 
> The first sentence is confusing, since I read it as if KSM adds mappings
> while holding the folio lock.
> 
> How about ?
> 
> KSM can add page table mappings to a folio that the migration code has
> locked and unmapped.

Yes, much better.

[...]

>> +++ b/mm/migrate.c
>> @@ -914,7 +914,7 @@ static int __migrate_folio(struct address_space *mapping, struct folio *dst,
>>  			   struct folio *src, void *src_private,
>>  			   enum migrate_mode mode)
>>  {
>> -	int rc, expected_count = folio_expected_ref_count(src) + 1;
>> +	int rc, expected_count = folio_expected_unmapped_ref_count(src) + 1;
>>  
>>  	/* Check whether src does not have extra refs before we do more work */
>>  	if (folio_ref_count(src) != expected_count)
> 
> Sigh, another special case to clean up later. Anyway,

Yeah, KSM should just take proper locks. I played with that but it turned too
ugly for a quick fix.

Thanks!

-- 
Cheers,

David

