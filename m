Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6247606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ETG6pQ9s
Received: by kanga.kvack.org (Postfix)
	id DB6786B05B5; Fri,  4 Dec 2026 01:44:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8E9D6B05D3; Fri,  4 Dec 2026 01:44:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7C8A6B05D4; Fri,  4 Dec 2026 01:44:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A003C6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:44:46 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9FD83C0275
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:45 +0000 (UTC)
X-FDA: 85505362530.08.6F287B1
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	by imf21.hostedemail.com (Postfix) with ESMTP id 872E61C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ETG6pQ9s;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366684;
	b=HkLe9DW2YbTG8k1d1xrwT7ZWEAMQkShKXqy1R2dt5Nmucg+5yUFBR2BPuBOeI8P/RVTG69
	QlOD5nuxaiRBks4yvEsQAvElWXYkSq75+OnPyi+CayhI729CMleaZz6yypPz1WdVrbge7y
	kVEYfS5cpxnjrqU++F5U/+SMZanS9PY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eJfDd7WtVkOl/2OEDH/PC+wRxnj6xJYIxeVMKZ/MnU8=;
	b=P+QQHLPbfjEkSfIZgOYfOhCNAbKvebCs+6VKi3LxmnoCiumm5aP0x1Mk7hlxjevRrQfKf/
	6bUWXTkYBXd+b8ibZw/o1B7ZrPMFw2MwQEcHNPmNCdui6tLjAWL76E+FJncjhub7lhHcUE
	QLP4p157gaLnFBPdxEmelgeDPFe03hE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ETG6pQ9s;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eJfDd7WtVkOl/2OEDH/PC+wRxnj6xJYIxeVMKZ/MnU8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366682; v=1; x=1796971482;
 b=ETG6pQ9sWLsMIKXbrI2yVJR4kspIegEHfNQyJP20PRgZbUXXlRdp6heyrjSj35q0SwdsZbRQ
 ltSCe6PaAqDwXwOhlYSX4iCadlAf6MfvN4MTdkzgOF91mwXUm84haEJu9Ni4dacDdcCr6S7sune
 tl/63RVY5zG+WwXRI4VrMMK0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2433ab3a15a407d7;
	Fri, 04 Dec 2026 06:44:41 +0000
X-Mizu-Trace-ID: 2433ab3a15a407d7
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:44:20 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: 5zcjd6encqrzmp3sux6bro3akzf1jpu3
X-Rspam-User:
X-Rspamd-Queue-Id: 872E61C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366683-729525
X-HE-Meta: U2FsdGVkX19MqSAhlI8c8QEz5CL3WirZF49cslcCnQ5WWQmajkt6oVO5jQf6Ffto2o1fG8VDoAWkoh35Ml7IQebKkjhxFaxlXLIssCJirkZol8929jC2u1DiVeU52v3LiNzZO68PL7wVnT5GxL5w3IacRs06zjA/kh+Tk1dXd0njdNCTPYyZnBYYk+dUlIDeU+5Q2bWi+BS5Uj2229mYDGp1i3aoaF+BdCWtErubiff7zT7cZ6xJfJTHHAVO9JTg/qzJaiU6360VBB5+lJk1G3wx3BB4vh88X+axaRe2exthN5TGUqih7xVF9GVl04rNLXWGkDSs5V/wNPFK4KMhGvvC8IY4LIALEsuUVK6oGT4Z9/WkGqz0ekfvARYBPEvKLHZHd6wKyT385gNJva8EJOCC4EiQnHy7+vu6HRpbnQv96APdyvjS61+2u5XS7neIENeuSRWL7Wpz9oxN7S9JweGn/s0cplTr6U6p41FkJJE9itQNNco38CaBDK962vuAZkbAALMVf9RAp0EF9x6mq7jI1Ca0zN+7pFh0A3nyJccQ0YLl1VqankSlAcRkb3hGEAMdEPYyAVPQ1VA5rMnlW4/5wGmVemN1w1sohQznHCnJK+6K8T6YQisSq0vuHKiT4milqHCQ7Zx9FAT+8eOSuE8di0nvrl5tcHcY1mZeNLAq0Q9LPwMv8DGcsWm5pDdK7B7ybQ/LZmErdU67D1NT3Q2ZldwMAOSv9m1zzcC3ZlcRuMYY/q6b+7lBFVvSNQQZOvcYb1nU2CceFLx1oFr6DMRBuneUOfpcPs6WeNWzT6RiKXiNS7CcsJiUYsN+VKDq+H4sn5idbEyo32FNXpNCpCA4LGF/G1JUQXoEI5XNg606sE7y2GnqE4RWMpl/K4gROVnHGQQzxgrBfflkKTjWwoDlLZmqc9NZwaogCQMKlt8bs+fzbx4pUbLlz+11U8cDx7cydgYfm5AR8gaODL7
 bp2K3G/x
 3erx1IPIqvmStFV/sLo71ApINoAVTSBvpp9B90iB1L7URDUtmmD8TaGPmxirrDWFCmOk/ifr5FYfsZyPEB6uwB+a3hWhUgbMnnLIqVEYj+en1fxE0LllHtCw3xDj0xYs9IuBQPmWFx3Vq/Kn4ciipDgpWnELggDL4PKHPxOSHr+mkhT1MiRMSEz5qSiTfMM11bSjlx76WDPm6/JDafTMF97voGx/WrVfPAZrKTaW3S2WcSjweuK6wPtXnpHIUVu2ntrs3/34Zfq63Hx26AfpRUFrdj8Yo26Z//sO4DvlxpH8bkx1RSOxeuauN+14wwaNrC93f76DA6/n5V8/wf4bml3TLAFa8brFmDjAM48QPdDA7D+wjucT8UTdz3LCLuRGNDWDIjvwxVY3hwxGWpANCxCfPP/gEbpW7EC12YtcSDwvZKpg3oiIPuwHjiMyZZlu+U8+sPR2zgqf1L7JfY4wvlYb3yIeMtdvTXvp9pkmV028Xy/+LFinS6pQQweXajIAZc0CP8SempqoBqFZxk5mUaO13HjKVnb16gwvP4ocepkS12XEyXKk//b9vx6gFCFA1XulE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> When truncating a file or punching a hole, hugetlb_vmdelete_list() =
uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
>=20
> However, the end of the range can lie far beyond the end of the VMA, =
and
> on 32-bit, calculating the address can overflow before we limit it.
>=20
> Consequently, we might unmap only part of the VMA, or nothing at all. =
For
> example, when punching a hole covering the first 4.5 GiB of a file =
that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
>=20
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
>=20
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC =
stable.
>=20
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to =
take a range to delete")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

With Sashiko's comment resolved:

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


