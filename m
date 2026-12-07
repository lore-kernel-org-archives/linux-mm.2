Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48C09606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bezw8fCC
Received: by kanga.kvack.org (Postfix)
	id 35C8B6B00EF; Mon,  7 Dec 2026 18:23:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3349B6B05B4; Mon,  7 Dec 2026 18:23:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24B146B05B5; Mon,  7 Dec 2026 18:23:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA7D56B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:23:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 78263A88E4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:23:41 +0000 (UTC)
X-FDA: 85518766242.01.95EDB17
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 73115C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:23:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bezw8fCC;
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796685819;
	b=uxrQHZQD2ccxjEGsnvA2Zz6dt80gr9Fzc1CPKCKfNDXaBfw2pqA4rmfg0/loyu5fncwlW+
	fiPnkrOBqRklNRm9w/vXJy9f+E91KkwIC0TfdTgNCRVfRkPadMDPhmumv1aLRj7OuUlFQb
	qYlZxtJOoHpTpbu2aBym8dpV6K+av60=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796685819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=INTPKoGx7O1GSZQ4aWWWiNriiRJueP5AFKkrQuKsja0=;
	b=8aoa8c5p3RGkVTmYmty4OKSs5m0QpvJ/fClQcHqUzV+ptiATcVp/djXDu1JVpYEsXOl874
	UFaZMP8QeJI69Xq8ieAoGK2UA7HWcJnGhdWyhhuSjBvKkD9hw6QRgVP0Ixz7eXUTrjJHnn
	pkq6VsUcVoB2C2D+Y//OOUiCA7duSkc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bezw8fCC;
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1926410DD;
	Mon,  7 Dec 2026 23:23:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A563E1F00A06;
	Mon,  7 Dec 2026 23:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685818;
	bh=INTPKoGx7O1GSZQ4aWWWiNriiRJueP5AFKkrQuKsja0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bezw8fCCnvzR8uvYS8PfTM+B9e3TMH1yWj+98J3YwsrS0ei2YQe8J1L3KCyMb8j+J
	 TdATbWDXTVn+FLYSwYq4z1lKj+xgRWhVhcBc7yuwj2dhKDcn/UbBZjhzmFEaOrXXSC
	 7QS0+biOheYc0zgdVcr7h6UhLnzXLwuZiKud3aXx0KCA7mVGJZJpmWUer1DeHGtSzS
	 9/WX286bT0dgdSAspzfBN9re9Pps97vtjSIhdqUF8euujuAlrqyQzxxaDUPpIeEZ0j
	 cRHSvjde7pMg3Fvk/9c86ki88oPAvtj1VEgASHc+gRZdEjpqs7bakaOn7mB4TiI0RH
	 DMSqpBUHfE14w==
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfauth.ams.internal (Postfix) with ESMTP id 2F69B198003A;
	Mon,  7 Dec 2026 18:23:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Mon, 07 Dec 2026 18:23:33 -0500
X-ME-Sender: <xms:5z8XaxQZnbmLaNjLGYJmVRZMn4j19NFahrVI-tO75EG6UPo5NN6kJA>
    <xme:5z8Xa8W5VwTFVilvzly7zLCFpG6BSz26755vFqvyU-TqVw5XvaVRzpHC9q3PVmHzc
    2_tqATtHIDI6vQu5pyjO7aJHXGr7hnm2XmSJgrVFEsqbmKzWAc_cQzM>
X-ME-Received: <xmr:5z8Xa-DjiXVCTn4Pjn_GGnDAA602PCCNLYMFnYK2h9xo3FCblsOORw7qxls>
X-ME-Proxy-Cause: dmFkZTEwyDDINFhHiGYLwON/oO7xGjQtvMO5RwjpZh/Qf9ETSJEW2LsWP2o5I9lBg/qymX
    qzuUjQ9hc8K+BXDNqvGT/DoT+xUB41j5MT42UyC8ixBhlW1OjmdB15xfvL4jcTuhYzQ6CQ
    5gucGuRLGzXUBMqvtwAOD1jjZx/zoBF3r+gGMGjIjIfI5FQPoqOkYmQqOQXGRqyyssN1SF
    k5old62QHh2X1c3p0KQYJSA80oiSE0YpwrOIeO5FMntxpoYNejaEwWoRVY64VQ2g9i79ck
    Ncl6h4xjepVYFKcfqy8GrMAnQsFT/BV8nCjSCsrvHDyMvQza3zr3WQIZajVRzKvAakUfCg
    O4P5dCdf9Lk6CFJhMqYEn9AEs0wH6CuOjtBGIz/nGkL2XHsWed+e1mTBTf3RWlV7xsNIrr
    6TobmfQnLwT5j7BNVQxTzMnOaW95fra9jbB9Vy5xz2s3RG3g4jagm00kq5dCwF6fhF73+c
    /r73IUVjZzYrSq46nH2y76+5MeXDeweZRRNbcVu6dkGUnK86yPf3MVNOj3BZ8jcpv64i+j
    PghzOgd53NMuOsayGuet6+g//DYWF5hvlfUL10pRIrUqqEp31l0HLDR4CWenyrQDnEYnBu
    E97h1ZCJFxPLlLU7+tVfdQXct7e2tw+1su/C5q2M7jyKvXsyrICnZve4yt9w
X-ME-Proxy: <xmx:5z8Xa_FOs7GT0OrhslDCS-djAwdcdcx46I695nr7ZtL-1oq1GqsCug>
    <xmx:5z8Xa2dLKhlbID7WtfKjKBPLWQqh5Zsc4feTO0E_9ESVOKKopS43Jw>
    <xmx:5z8XazGvtnhdfKM9_UYZ5KhdDbTUVM3EwCJRe8twZ4Mw88XpPE2azQ>
    <xmx:5z8Xa2KAyZqm8GBha3rgtUCbmuClF93UPEQd3sqKr0lBOxz2CnBdgw>
    <xmx:5z8Xa4sjOhfACOWcnJHSAilUDs6LKKsXy7lgm-j3OTwzBF8V4uxV2H8p>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:23:16 -0500 (EST)
Date: Mon, 7 Dec 2026 15:23:15 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 08/31] mm/khugepaged: flush file after unlocking
 folios in collapse_file()
Message-ID: <axc_0sALCYNmLMDh@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-8-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-8-9aad65727632@kernel.org>
X-Stat-Signature: 7oewhnbjdw9zqip6m9t57i4txpiuj6uk
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 73115C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796685819-141012
X-HE-Meta: U2FsdGVkX1/nVTME37+ByICLZtBlFxVpuSiC/S7g3jM8eIOhcLNwmtqX1cf2wetLM2ni7YP2u/tJJOaY+52qHC3b0spb0LlrgAoKTZk7GAXVjiltZ+uBNCF6iZd1q/5lx4rsEC4A3X6M7m0mAlw07SUqwZWYLR87I9Tz+mdnzAI/wIKsM8femAUydywju18lYoJeulEvlXwF7CoRoGFrbcQ2XxbmS4Ml8JhChVbbpzgyDW7HwnRLUn6C8L3VWk2jStMTWnyILWBA5J0Ve9XW3MroC1gy7cjDWXMGmlhod543oJntLgue0ea08Jb3x3ikV4rBEoUawoWRvEZhuHJb8/LGN7EtG5M63z2IyU/qrtiqSD94x7BfLa2IaEo40RYxGhW6Encv7njJs9pm+IAlsMQUSsbNRnN901nE9912vFgThjlaZafleb0y60cTwrzhe0V6HL9JoSlPpykeBQtbsvACroYFGRKy+y4RnZ176eWdsFE1kvS8hKv7klqW8dhkpNZbUfELRGkhssoERJo2mgY39MagfY1SQJDotLCtwQkAzoTT2NLyO27Fip7oQSLBDSsV+FrgdoPCcJevdq8dkueIjp9fyLekoNEJJe1Ila5q5jVvuwwZ8uWTRQndKlSbBbTnz5gu0RAxu1yNvHZ10G0tP4msc9pwa5hQKydJogWej9rmFj094EILuNXQjvgaeRRe2iq4WmGAdHs2L6RbXIuQdkdYy/IG4WTYyutOyYPOQLhu7G2R3E9KgQLPmM2D+JrFjD+av+RSuohPMix7scJ/MXLwkXkjKrJYcHb7mI3LPX5gUSFtYNI5g9RB1LFmxTqm3AiuwNoZZBdaenlN2XCpVYp7NVC6b8tI7mGnhHyemuzQr3S/kVk7U4mrnWJR3OMtwv1AzCc4ZYsaN5PCTxY7DZslN5Cb/MF9ZOdy153W+JOuQff1k+p2a6oeJTbAS0toK6p3hxjw8A15VtU
 PbBo7P6B
 NZdpn+1RNbO87qFLQ7eW7A0XvPckG1EmJ3FUsGv4o4uV+SENnpFFNXudraZ7D9X8/Xd9qLWEY/cA57OxkdFwe68FhH97NIGDp3p4lOsExwi9WXx7kvYZutCBCKvxIO6fdwKQ7oSXUA8T7uC2J6A17neUZpmcSUpISzgzeC4Y4E6eROd5Mlb/K6LdPnBeaSKWBIOxSAOokBDq9zOTsT+yORiwY5LM5a7hrAH7hHola+Faltx03uG6h/WZywm3nE/KMUrZw1MYB+eP598gCwPyXv18R9zOruOv0u3RpvJirn+bdpyPYq0FGLiKhI5VJg16Be/xGLXwD276jC6SCneigm9rT2uWaNjzUVt9IrXmAetbVdDAYOMw9LaVTo9Gq2Z0wzJ6VUwvHrvEvF4uhcW2Y9leZWBfEQUyWdttQwIvLbRlSHonDJ1qGSg1Sn7KQYaGm0qMEELWnQCkloAFIQVDMgPL87MCEpwL8r4+fMoL2EB/IwP73sZcaLNckYtIgGYeqXFTClxI8l1rj4ghz6keFa9TzD9u5OHu3vShqGieSDMah2uEr0sNCzs4xr1paDaE2NwZNcQSR85rpfn6xd9vhBXrek+nCGM4lYWQvLcRisXRx+znYMhjtElc5q3md+DjQmD+OJE9GvE4v9iPuThEZCbq46CpiVid6KGO3GqlG5frVqoadQr0Mo6txFQx9JuA19auz+dvzhcigfGiSWQk0gKv5oirQmZ7sN1jgc58UlY/KYn8ccW6A4OT2iJxcBJMUbOOm5nMo5u7D0M4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:59PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

