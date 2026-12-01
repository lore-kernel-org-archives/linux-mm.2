Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 201DF606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBUeQ/Ih
Received: by kanga.kvack.org (Postfix)
	id A2F4F6B0674; Tue,  1 Dec 2026 15:12:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A07516B0675; Tue,  1 Dec 2026 15:12:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91CE86B0676; Tue,  1 Dec 2026 15:12:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 652DD6B0674
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:12:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD8E78102A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:12:38 +0000 (UTC)
X-FDA: 85496511996.25.D70D3FE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 353841C0004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:12:37 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CBUeQ/Ih";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796155957;
	b=5JZ/VNQIHP+x7dch3knE641Wh1IMadY9rWd+yqXzGdxnM9Hz/VBSQQB0nPzbWkkwWT9NDX
	3o0bTS7xC2EMzVjTCxkWOqeYkZQlIzhjXJAOGmkU/x5+tkcLtHv37GPZ4IPbiEEKmQVmJr
	LP6wyC40WLdDVaQEawSCwr70CBwp4aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796155957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=viDGvX49h+GArHdACwxrYEmq6wkl/v3hW8VlEsOt4so=;
	b=VxXyHNju9KC7YE5doEZy/lp95ZzAtFJ/O5vDcJu5BVvUXktA5ljEc5yFxITUcuBVdA7eJT
	Z7DgvFOHHzaMtKool0tc4jeF9dehVmesMwCukvx2JMCIWhVlluF8ZY9n6mynEOhLQwcgRv
	oHXYdFSLk/a11rB0XCzq/zLR5nd4p9Y=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CBUeQ/Ih";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96B13618D0;
	Tue,  1 Dec 2026 20:12:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F22B1F00893;
	Tue,  1 Dec 2026 20:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155956;
	bh=viDGvX49h+GArHdACwxrYEmq6wkl/v3hW8VlEsOt4so=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=CBUeQ/IhRUTzf9bL6kBo0apXFm9IWxwhGM5SdRQfCd9dZmnvoyYsg5DzhhT7g/hIe
	 pLvjfUEH+hhJWuULMozlOGfuShrfxhE7MdmpbH/SaDCTvvbkN6HciNFDLpYEAMg1cl
	 j3wb22DYqfv9q6mFdl4EbEXcVbi+7jWIoQuT9qVK15x83Eirf1ZZP9mPXkJMma8gqn
	 sV/TvILeycfoWysXqmePGU9WJa/TnQBzZt9xA99tRQiwz/r57p/isOQypPKrlbNea1
	 AUkaUmNx7gVE3EGHwqqQrph6qUetFtHmLc+pxQ5e97nbFwKdPo6W3U7hNvpIWMfXB2
	 FC9ywgcYPsTgg==
Message-ID: <acd04edd-0f97-43ad-92c9-326f0272519a@kernel.org>
Date: Tue, 1 Dec 2026 21:12:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261201193049.294531-4-joshua.hahnjy@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201193049.294531-4-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ndx3y3dm8dzuh78fujmiu7tw6zrssuu8
X-Rspamd-Queue-Id: 353841C0004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796155957-225034
X-HE-Meta: U2FsdGVkX1/BFyXUc+Mgf0dQ3fKVsvEvNlFRi9R0/AsCh1VTVZXk0AcFV7LLXpLh2AiZ4i8aV4mTkfD7SzWU6WdKr1ab+F0mOjxtJCmWNAxsJqbe43MxltaXBF3bDfUSWwwZzqpqmwUitN9TdUr5SOI4g80L4c1WXCNRjRD3e1xDLLT7iRfrCKu/NrienBHrOASYVen1VbGCVlpqS+PkoTPpZOyGzEnE6zuyujTBYGsu49noRbNJzrcbVWVzy7C2HibCujDpjugiLcm9EnB0FzaUkPn7VGE6a5/ELEJyY0E5f9G9K8IBvdDUyx04Ra/jdESDdALMp3VWYNSMoVlUv5vZ2HM8kRSO6W5U/imiDmIeBmStqmr2B2EV+kR8TRFoE3xT7I0iyDMURgRCe2LmahBNxjYqhmMQkPTkvVvCl5MI2FDVnYsIK2dx28pboLMkgRl9Q9SwQhCGZ+dSyj5Kos0skZEC/54wmy506qqqL2P0+n/thBfu1M5Os8ubdUnmDcoK7TtEWzJ2y6NuHWzsEN9rfVwPza0H7HNOL/7LiMXYkhtt9dIHFhd6E4NA4HhOobIysjgcGDGyLNqIMNIQw0EseLMUCcHhum2IBNkYw0wz/sNcbrkMCAeK/tNVDAUcIjHwOWQzn+F5OmpTNPLeRPknhvQQQi1/336KFxl1r4QDSsfB7oph4PMFieRZutO4wQf5zd3Qe+Fs44QchHCezAVEWpLK2RSeIpTOd+FPa+UnAXQj1/DkCVDKvUxJ6rD4H+SiSM2q66lJYmniUmrl3/Xqt+63Z+2kj7tpVUwvfsFdmXaVcQcsJF/zJrnw9QItgOn7L3Ww+9yoyRXW2D5fhktCO41HyAjFwyenU+7GqdxEJ1HRtMpt0kn9Y3fVJdIG6EFHbbKKHmXHac4F0XYdc3C4i3G//5jN5ViT1l0HEaEEMvF2zJgtl5aVdvNwFu148LxtD9M4muKzw8zy9VO
 rE+A4QxE
 Ut18uSQPOERKY34Jt3OhAgSVV7fXf3/+Z8Pg++PlmZ95mUK1MRLo79Ah1CTPZTZLv6TnKEPu2r2q0cxnVMc4EZ+9osXeJ9XtPJs4+vKfeZ1Jd/b4BApr7XyqxH9An0wfqJ1OdZpO2ZHj40Vv9Nb2akqWPkarBHZQ2UnbHHzHUX3LGNQBDlP1O/mD+nk/JYD+J4Pd+5qumUYGQKkFSMURz///moUoDhZXpte7cu0sF8NYuxtGozi1eJFjZno/RP/Sak4rnabtV/SKI08P5r2su+kJnzhPaDBhNR7KwUk/0TXAvhglE4NAXFfqBnr1YEAoYasdzkg84+pWdYkhSbblhgSzRgITkpzZD9k6YGhcFIF1vidV6U8uWONe89WlLcAUC0XqZO/MybpZHn6Uef6C926YKUWRsxXtFJF8LYCgSLU4ORbymeL78RJqvr9r+7WQhIaLtW9IPAaYwnvyk8twfI5plXRQvuG0cKUbt13IzwHcAPepVAI/lAx0NT2sPgWQNEvaYZx7OGb5hjLN4l9hMMiAJEcKA2xYMl5Yi6k8fMv+OdDq0plyZS+PlS7B+ZltYHKlfN75M5fLii7s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:33, Joshua Hahn wrote:
> On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
>> Over the past 12 months 282 series touched the migration entry, drawing
>> 1,328 replies (182 series, 772 replies over the past 6 months).
>>
>> Byungchul Park - no replies.
>> Joshua Hahn - 5 replies.
>> Matthew Brost - 23 replies, 3 over the past 6 months.
>>
>> Remove all three as reviewers.
> 
> Hi Lorenzo,
> 
> Yeah, I think I was definitely not reviewing as many migration patches.
> I've definitely been more active in the numa placement section
> (migration and numa placement used to be one entry) so this makes sense.

I think I just recently split these:

commit 711d886fe76e28854814759f51ee175e279ef8c7
Author: David Hildenbrand (Arm) <david@kernel.org>
Date:   Fri Sep 18 18:34:24 2026 +0200

    MAINTAINERS: split up MEMORY MANAGEMENT - MEMORY POLICY AND MIGRATION

[...]

    Let's split it up into MIGRATION and NUMA PLACEMENT.  The latter is a
    better fitting description for mempolicy.c.

    Make a best guess about which pieces existing reviewers are interested in.
    Move the split sections to keep alphabetical order.

Maybe my "best guess" was bad ;)

But it highlights one thing: we have to be careful with reviewers just added
recently haha

-- 
Cheers,

David

