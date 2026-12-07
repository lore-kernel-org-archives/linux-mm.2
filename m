Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEFA7606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7g29AwW
Received: by kanga.kvack.org (Postfix)
	id 080E16B05BC; Mon,  7 Dec 2026 14:04:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 059446B05BD; Mon,  7 Dec 2026 14:04:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E895F6B05BE; Mon,  7 Dec 2026 14:04:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C3C876B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:04:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 499B2160A71
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:04:25 +0000 (UTC)
X-FDA: 85518112890.14.3AFB59C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 53A6812000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:04:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K7g29AwW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670263;
	b=lOjjiMBe34V1j8HBJea3EEQ5zusQnoArG9UXoQ7LW/gYoJXFlRMExPxDjCF7eqilRl6+GE
	UNL7AyfELiUNEfz6ZA39NCdCHEfNSqUprS+IC5l3iboFdQCqdMdU19z7qZombRM+1sjvSb
	3MzNNQiMEZpKDWzqSArifhrvYuQdd6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=95Vs2wdZF9pxj2U0biuBvhFGlj9HD6wXyBTWEp6/KZM=;
	b=Doau4I5PeRdz1UgNaXzZCkxmX2iupm7jhTh4h7dXYSDMYZIn9hOdde2X7J5QLOgvgXoL07
	bRfewtfLoDDD2TQhlWQ+alRlFCNMiBbjNMQoswNwyFuzMQ44prBxfXsqnZXBqQXuhoyHPb
	1O/7lbdVMnfWpr59C58gmWr5T4O1oG8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K7g29AwW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB99862412;
	Mon,  7 Dec 2026 19:04:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1459F1F00A12;
	Mon,  7 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670262;
	bh=95Vs2wdZF9pxj2U0biuBvhFGlj9HD6wXyBTWEp6/KZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K7g29AwW6ARJhS3TbuwcYLcE8S1AxtobH35qJ5Tl9Bz3WjnCJ5U2YCAmNhLYbBRxR
	 hFJw2evZOpQPTkW5d3b4ul7aE8RTJox2BvNL/JySktD4mr5QJFZ5PDAWzIIrBt9eRO
	 M8nXA9CFRc7x2/KBQzFbPyQ3nEoOWxGSFLAYoS5IQFec0qbZapAcX4qWDkViYgv4FX
	 ye+YK+DWjL3nw3CSude1svw+GxBfU7l4N0KFGHmP+fyrncxV5LpxUm4lPGrLV2doUc
	 ajRFi8VUlNVMyJUEHgg/J+MkcLOYr7CsZnS/kh15mc81KwZcSH4YI2I4JbGC9qMZZ1
	 iHH012AfqvUlw==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8CE2A198003A;
	Mon,  7 Dec 2026 14:04:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 14:04:16 -0500
X-ME-Sender: <xms:IwMXa68dIfWzTWYwS79hhuFajmhzQf66szXGzE9pQU0y2O_GcpwH8A>
    <xme:IwMXa36wYWlFt9QKRhVIkVutZSprs3dZZH_PyS_O-Y615k_S3AEoFGvWjsv5sWLP3
    ad-vt6SwTkqOmBUwv4mcJXAmDFRoCj9tWrKXue3ZEw7A-TslgaBCx49Hg>
X-ME-Received: <xmr:IwMXa1c6lxdqpKoo2qlN3nnZ3XS0Ldw2b74R1nrIdg66A3B54HCPVERXn4U>
X-ME-Proxy-Cause: dmFkZTGWxdE4i9tMb+P8XBmZNaJ4tOMEQS+2nesLwQJu4h8vNXJ7gzBLXiIlOzSicGuQpo
    RXTutrII8fVPLsb8wUR5c4E1j4xHMrnyngJZpnbzdEAqrxb/TyR0uBAySPjp4uGFw4sGvg
    EtV5lABx561Ot3k7MErRd8KCAyyJEri1/Pr09fIycywSvNO0CAgkBq87VmNi8SeO0W0K3u
    gFvD93HlMKnRb5eDEHYDF2/FI9xBc2G6quw3JodcjRWnsbsdcu7fnbrk8pZ/7BK02txtH8
    S56p6PQkdVzKgFdUsIeVpljji+MtaJ608yyyIGViM0B2Nt5xqiv5veS12d+WW0NPlNu4AP
    noZvTsJ8HI3fZxV9r0vUx7XQQzgSI3hbMvh6nNAbQZqH/uQJnxXyqL6IqF0HRK/ZE+YQ9T
    XuUxQlkR6nIecjHqGBYa/H2Zh9lTyIAbsBfd/JEuqihPKqp4MWiK1EGr+vVvqeVAuEF7dm
    cs/Fq0uOChlUwX6OoJOgdPXPBcb99OmN2XjBP1pO13DGxg1VZ+qewKTgsmTBoNE2vSDmnv
    2JtJBh3TYm60Pk8VZBoOydXTGSz7TDx7Kfq+8O7ZaqlmOj7O6WcGZjQ1hETquP0Z1Gr1l5
    Aoj01jdSvHmBidiNvJ7GzATVm6uiCj7kBJh0eYCrW5L0pwZHAwLNmJYj8FTg
X-ME-Proxy: <xmx:IwMXa9gQwe4RoqZYertKaas1qyhkcTLitTEE60gp6ilWtMuw0WJ2gg>
    <xmx:IwMXa1Y48H9wuehWtoK8zwx8MpTeGTWZKlTK6JueG6g8PTtGQga1Mw>
    <xmx:IwMXa2OWLzNE1ETVaItf8ac7NyRgqnVUbIosbl2-EyPZn-NvsVGCfg>
    <xmx:IwMXa2sbdf-TfoTLid2Oz2Xgxu5R78atQSn1aAGrdM8kDJL37xIBGw>
    <xmx:IwMXaxyiJRoSl7Og2nWfL0MTi3de2MwLLv5mqziIC4e0ae3JX2XiB7ws>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:03:57 -0500 (EST)
Date: Mon, 7 Dec 2026 11:03:56 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 02/31] mm/shmem: don't skip parts of a split swap
 entry when punching holes
Message-ID: <axcC7sP43nn3DXgN@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-2-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-2-9aad65727632@kernel.org>
X-Stat-Signature: qtsg857z9bt19rdam4i6os44bhz3815w
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 53A6812000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796670263-966601
X-HE-Meta: U2FsdGVkX1/0ePG+nHcayZXYUi9PmG44FjI05v0zSfyHv3dI0JfM9i+U37iHtmM2dPZUbxhjHhg4YT0M8BpWrPoomSsUb7hGenYQcC4DV0pmj6XK+BHHrbxVw5ej6eMdax8jcM/KhaG2DtnDQ7wYQiHFjzphzpiSDeAt8NX4+5xdWZC7S7HnIXjIKlP0MIinnYk0gs4+IYgQI4Kp4pblDutzfNofb6/VFENnCka2X1DOYvTD7vLGZc49o6Q50XkHasXuuSuUoIW8AGNSXQKkSJuL758M5uCIbJu7Er5I6kcypVMUE/I4mYCmj8R3w/m61nRxqkdX5SOPE19Sqrv8dHKV+l7S1WFHAJpelBf/xfu5e96NJLqChhDKGHmZMB50ORecmH8rqfUEr21FMpbr56rexM1cqoqOm+oHQVEi7Z60ZpchPiaZcery+GwA1FfADRUih9SNsftg3LoZIIqA4lrroTlBRrv9O8Sy+n0dguT0TNKMpWbQyqtt3qTmml1H/zrIg8znbYRApjhpzOm5lZ/FUKcKLOv+G67UZhhIaTSSl4cnRMtkjfkW4yDMxdTVV+MaUazvnARlohamaZs8yuIPXANDGXRLDtgYhVr3QMGcQhny+trbn20LETya4QRoL08aIBqf1Mf27B7zYvpAELnZURPTb270I61XC7zTLPO+QhQLm+VO9nstH7xfUMrbBU157xPAswpIXKHcFXhed5a16bvP9K+/JG27MFAxo8MnEBBDhHswlfiNno7xb6fHVtfDpGgi1VS2SLiCWit+I0t/q+VTacI4k71oQzSbahMOGiclWiyhUtsi/5CdQS+hpjnIs5TxPDZvCoVIbWD8pOn2KCnKntZViWm2YD+spYMvpcR1UbtHvlGLpHx7HpLCmWmlJXcvfreHK5L9xWqPxbsGeYSO/jKXnPyIcex0kOCMueATiASgW7AabC6ira6cz8qIz1zoss407RnMS58
 O0Qc0mwO
 rwUagKEMId1nCMaPnXFlyCLXgTZcNXHh+gvrjr/QoifreHW6SvXvnLGliTdk3YIFLXEzO6uIdxp5zmELHrdMz4pT7itv9VHt9I7OkxEhfeRpS4jCe8lUune3BOrDOzCCwPPpcL4Dnae8YS1KYYH2U7F8kKtZD5Vq5DrOslo/2H4x9oG2E8GsH7v/zC9m73Kc67KYyzxKmzzdm7/uuKc7VRUbpQeNUG1tnIVUP8MKj8F603K3pWFgMb5FG2VlZT5tlAbGUU/f9BNUY7IgzdhHC+2i6Y8QjrSlxz3hppaykEXbar89+FsS/n9N9AxSGRwG6ehz6HdDibbwDdYVzVNKcRLBX5TtFaufa7VdbGOOeQw2mPahp8FhqzsBp/aOmbJudmvApt23osMTM6hquEdmiromUIpQQcmL+cW+jnlw6S/ViPHWPawhA59aZpFRogBNZGP5zKvciZRefzqbExCBkBoz0kwJcd630Xs1okOMdIgxysnjnW8c/n9vQQEN0MRJ+5wRCOyGqPChxNcAO/diNlHOpkzdj/jt7IglUlXkxcPCcZoatynjwF4spUBgON4tAfAfS+jjxASwZd5jn756iWUhJF0tcR4uKEBEEZh4h7PAn+iQXpL2+TtoctwSoVna1af0hIWWzaY+PxOWrEsKn3xMbTWbD4Ig56cXy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:53PM +0100, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>     hole punch                        read()
>     ==========                        ======
>     find_get_entries()
>       index 192: swap, order 6
>       index 256: swap, order 6
>                                       shmem_swapin_folio(), index 200
>                                         shmem_split_large_entry()
>     shmem_free_swap(), index 192
>       order 0 by now: frees 1 page
>     shmem_free_swap(), index 256
>       /* 193 to 255 are left behind */
> 
> While truncate scans again until nothing is left, a hole punch only
> makes a single pass and does not revisit these entries.
> 
> Consequently, punching a hole into a shmem/tmpfs file with large swap
> entries can leave old data behind if it races with a read of that range:
> fallocate() succeeds, but later reads return the old data instead of
> zeroes, and the swap space stays in use.
> 
> Let's fix it by letting shmem_free_swap() return the number of pages the
> swap entry covered, and looking up the remaining entries again starting
> at the first index that was not freed.
> 
> As the first loop in shmem_undo_range() already frees all swap entries
> within the range, these additional lookups are rare.
> 
> This has low urgency, as the race is hard to hit.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

