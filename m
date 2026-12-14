Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2ACB606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4UmSkGj
Received: by kanga.kvack.org (Postfix)
	id E00BE6B05BB; Mon, 14 Dec 2026 11:07:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1316B05BC; Mon, 14 Dec 2026 11:07:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA0A36B05BD; Mon, 14 Dec 2026 11:07:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 88B016B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:07:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1593114042B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:52 +0000 (UTC)
X-FDA: 85543069584.08.963E7AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4E1B8120013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I4UmSkGj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797264470;
	b=qSVC9SnLbGKlz3w6oiVwMw6tm7WnNCVbKBUBNasmxZoR1w9D836kqbeZKaA5UQCi6uOXmj
	q3ZnfHZvAUmpmM0FY5ah/O+5qYSipUnMWb7x0vsvZyBXhf8oKxjBx9L4jqteM4cpE9aFq2
	SK4CyDNtAVpq7+xWwMT+oCUyedj7SRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6M+ResI0MWFVKGNfbuCfmUZIQOh9upi9WNkDBeDurb0=;
	b=FFwDy9aDDb54I1V8lGh86cGq/MGt2OhcFnAeU+FUHmJnMp+DuSzMT/NKHmpoJBwnFLJUDS
	UIwoe8JGxeIrpTErXfbsZ8GSJ/vmiwc0uxE7NAbWH0m0bZZijFcexZ0R2yu3w/XbF7ljKz
	RzQWHsY2epn8Q84PFanPpP3jKHKX7RU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I4UmSkGj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5330A43887;
	Mon, 14 Dec 2026 16:07:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A781F01564;
	Mon, 14 Dec 2026 16:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264469;
	bh=6M+ResI0MWFVKGNfbuCfmUZIQOh9upi9WNkDBeDurb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I4UmSkGjTr3jpOYxnuZq43X/drgzLCbjOBNDNPjhlHcnRX5PNwPucs1vp5HWw+Kcz
	 2DvBw2FJJJ25xlQ244wVnmlP34we6WkO3/cvk9f5+6rf3u43oLWaiRYqWQfo0gnr+x
	 9O746pTMsu0gjDz9soX9Vp9yonw1IWHBzap7bRTBnBwGLryPjPHdf3z5iaAsTWgNdo
	 cHAU5z8X42hE4132aoNhFIgSiE7tT+nYvmbPzOPSAiGiABZs6HelEv7BEw44zDzPLB
	 akbQUQo37nPKUyLbiY747oIIUm/TR/4JFUSyn6hC3nmKLr7iK48enPUp5e8cryQrOt
	 Lw9zD6xsR5mfQ==
Date: Mon, 14 Dec 2026 16:07:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayAS-KtHz67wcL-3@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAC7-5MFPK4wEyk@cmpxchg.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yypwfcoiih34ymspy9drzme5s3urnqrd
X-Rspamd-Queue-Id: 4E1B8120013
X-HE-Tag: 1797264470-410496
X-HE-Meta: U2FsdGVkX1+S8To7MrCR4LM1J2vRlhtLcYMOcJgqMOL9mGNqhuUl50Ys10PymKiBEACUoNmJKMJoWehQZU86iuh+R8ZibSuubzR37k05lL7YMytu8audQnS2F01u5aiBOrkHkjlfUvMHspCn05xFAxbDzjGJ9nT9USMs1S3hUfaQCYPVzNlpsThiLcz5A9nrtgho70iKiI1dCAoZp9mhejFMekuLPn62VAuc3IUfgM17qQhUfRbAH67vt6gxlsRm9rjvj8HWQTUI0BP7IoFA9851M6c1uW52fc4xc3S/5KgBz0jJVhCkhIsn8R0texyvu/lk1+NEL9HzhdQ+5DQi0zKankdGCKZyD0jDoMowTUZQMey+WnN3YaiUfQDD73S6AO8yUVCe76hkZx87pt6NNLP12D6uBal8r0ZZKWbY7Q9x6PudMqMSYXn1x/AHa3wCCj8KsjeetE2KK6ooYfiVUWVqyEtc055woC3wGVfQpyVCXhmcwG0miY+tzFvA7bD1Gl3+kSQKso7UWKxkjz65petRKaw2obSD3lejWttu2jvUYCKSkekUlj/vdK0Nxjva876N/Z+nWu7l5SzTWN8xM0UXs0LOYxMsvoHMhi7ap9O9/DUOtOv/bNb/OSxGJzpjdg9VDGfy8+0W1WAF4R06Ir4QqmMYgf9GMVa0ZVE3cn7YtmcDDUjWlANbDLcfxPDB32L+ISf4CgWt7dOCqnr9mlJ8XAi60JJQfYhLPy/btwdONxpF1R60iq1V2hg/MabqNdR+Ukdka7MOu0HbMZFJ2sIWyMT1bMktld5lPmKGZdFEUbyWsrOpI/stR9fAFERAkanavFHGQ+EbBUosHy57097u5ZxrB3QQRCm3gBklUc+Mr8mWiyvnwLTYDehQcxwOT+XJd8MlSSr12ks/A3j0uuZ+Q970nefgienRy+l/JgfHW1bFQSDaHk/LQrkDvI5SmdT86l5GNJAttpIzETT
 DYwM1BL7
 vx0PUtLOb5oPkzxgmHFr9n16y8Z7jU5xGAB7LXVq2O1lV6nuYgWXVROAX6DBuD2kmat9CO0y4MGwHsIvXrqfsYzasLgik5qjFREH1AgNVHP8bwyF6LmJnq+nrqBPaRS3zONR8XV30G6lH5OubCymNaA2IBd9FCQ3pDx32uz9bSMDe68bWF2d9jWE7mCrVOrWxd2ah7d6GAqCEJc7JRnKEEgEefcklHjoIdPSW9iRF3EV7zEn7KV5tOVVjG+xYcIZ+/uI5oe3aZnaF9Tukq43ksonW8cblWS8Xq66cy7Vz3AThh5CLpQkrTcrAHhIB+XaPpY2RHoebTzTt0Kzr53D+hsd8cs/WVpJSlB0t1syKf6c8QD7BAkXTlxnUJfXSFCoXYfEgv9rzJJxnzJrnO6t5hRAt9MYrALhXZpc3ZuUVCR7N3N+6DZ/WUwT3EPXXFkWEdVMNCzxzGlgfk8Jnxo6Wz4O6fJxhYIM3UqKZv/hD0JmlZplAz4OlqFkqnmh5KNKspHLQjQL26gE47wpfUNLkB64hM5U0UBiishRUFJ3VhhxfVn/QYZX9bzfYyhjvpNOlifZkjscDvwA9s1M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 189 series touched the zswap entry, drawing 893
> > replies.
> >
> > Chengming Zhou - 2 replies.
> >
> > Remove them as a reviewer.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Chengming is very good. My understanding is that this is to prevent
> the situation where people send patches that go unanswered. Since that
> is no risk here, I would prefer to keep him on for a bit longer.

To be clear, none of this is a judgement on people's suitability, it's purely
about reflecting available bandwidth.

And while it is about ensuring MAINTAINERS is up to date, I think it's only fair
to set expectations equally for everybody.

Obviously though, as mentioned in the v1 thread, this is all open to discussion
in the community :)

Chengming - do you feel you're likely to have more bandwidth for zswap moving
forwards? Do you feel this patch makes sense?

--
Cheers, Lorenzo

