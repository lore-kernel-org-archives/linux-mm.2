Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E37A8606A6BE
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of89FW3H
Received: by kanga.kvack.org (Postfix)
	id 85C9B6B00EF; Thu, 17 Dec 2026 04:29:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E6276B05B1; Thu, 17 Dec 2026 04:29:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69E6C6B05B2; Thu, 17 Dec 2026 04:29:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DC35C6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:29:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ECC19A024A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:29:22 +0000 (UTC)
X-FDA: 85552951764.19.2D54884
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2A2A1180013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:29:21 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=of89FW3H;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797499761;
	b=Ah0EXPnwVmhFGUGHBvOrsYhnNbeOypX6QYU1Mv/IxE79tjbmR8yxCbicQBPpJSwlSJqw4t
	K2xfd0nC7EudxAfBZP/CbaXNz5bsJ9Z4Yi2j1e3O1bvVtQbWAMgVfO3+Ikq5LSTUysFBpA
	9CRh5RUmWW3cet4QiZgK7IHmO485rHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797499761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T6eO1BoyD+iZeHC9ymqPKYrDjjjJKXwaseEz20KOQHA=;
	b=mjBwsn8QbglfrjgOnT6G0S4SpfJOOSVqivC2sq2LZFoYfb+2aCgmNeRFOECUyvjKwLoX3A
	iCLhL98EmfX5oTlWepJcTUQvOAroneourS2azWSemIYTdi7TJHCZJgEu28ejR3Eo4dZ1MA
	WmkpAD1hMZlr9y2WCUlXjuJWR3Kd1S8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=of89FW3H;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55BF041652;
	Thu, 17 Dec 2026 09:29:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55AEE1F00936;
	Thu, 17 Dec 2026 09:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499760;
	bh=T6eO1BoyD+iZeHC9ymqPKYrDjjjJKXwaseEz20KOQHA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=of89FW3HwISPc1QwfnRBgKubfiUg+0jys4LGZZWEltR3KJqlb1Fv40JdwsD/7u+wh
	 5rrq4jFpzU4ZpkB99NzCveyHbUqng1ivTiFLMDg6gMfU4zBRwVG/aXwKJHr2cmauzq
	 xD0D43iPU1epY50zxO6+SrHaHtVbr5VxCHWN3qP93Q5vp4BAGvpD7M9ooRqjgdVWXh
	 mGi1zNgc2qPiH4kV0nC2KdAxoU6+ZKn+obfWHRJvkKXr+gs1SW2Uw+mpymkBNv8o/o
	 Mqtdt6FNlfX+hWqkFMSWgXLe1cra2F+/AhWGHhXdNULe7J8UqZ2GeW+M6EPFxArENV
	 p9K1R3y3MBjRA==
Message-ID: <809ce62e-d7b6-4ab5-879e-3911c3c69526@kernel.org>
Date: Thu, 17 Dec 2026 10:28:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
To: Muchun Song <muchun.song@linux.dev>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
 <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: d9mptps1yqobotr13egwhsnp5zeo939k
X-Rspam-User:
X-Rspamd-Queue-Id: 2A2A1180013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797499761-279460
X-HE-Meta: U2FsdGVkX19NKLIXFEkTdp45wj0fZj4QHtDw6R5+PABuRRThJCIiHu/DPc15q+C7easdsXScKjhvWBWjyCB2YlFw7IXsJHtNYuDSsmYR3a7M0EdVSOWgfLwa9bT/Bz122sItAYOpa0wwIZnk6MPUc5Zy7zg8SOSOlQoFfVXlb3RhIc+QiYRoDijt1N2fMDHBpLOuMsAeghSkltgHMzWMTZGcT5/Strn0UDalhaYFMYh1igkLljAkhwfC2i17yTSeblePhg3kc2/DtD1LLgE+yXUE/Brq29Fcu9Yb5gGUMtN89+zODCPPwx5wJJTU5DhQEpedfKUO7PqItmgssS3dWrGFOENDjvWj4XjbIf+PmKi2uyvlvS/rN3YVJG4doP9uvyRJg5Hgc1KEGrNPTz/PePnCNFF4dUb7C0VcWFJq4xm32Tzvlf5iYFL3FWr2/atHZUwo5TkZ8RplF53CmSQbCVZ/mKii4mGzzm2D3ehKzJZgYg3FwguLX8ArLWZBKV0DFlWzAnwjfaPr+hoekQM8p+xX3U1QRcYHPLlstJ9wVFjM9rGz27TBAmXbx15rKLNQ8Qiz3vmcnBGdlUBQoHKFWv1v02tD+qxXPtYD8Ixrziz4nTXNQlOK9PwZt11pAKG0nVoaLPZMIcWkCw1kzh3PjxfyufOhXR6x+Pidcd8Tji1bXJC3cpn0foP1Zm3CbXt9dWldahW+GTPZBPQEKlMxla8woGyS90Iy++cKm/8hYi23sOpF25JQdR2wuyPeZK1lySf+xJ2p5+Pm3oo6Gj+Vvv7xJ9HH/woOPKFUbQot6FkNd93vjM4dOGA1Cue71duUbpGnMu8nhGQVP8VK9WU9Xd0Bd632zZLeCF7+t9V5OZVFjkg7umN52ydcOftaxtPdZHGC6p2OeNe9TRAClFNHKFkzFRvHZeiOd1lvPinh6DNpO6F6BqOEFqlEliStckWrhqGckQe4KjUxhHEFvq6
 SG9749gr
 MEaAWW70Es4J4zU8Ohu2/yw8OHi4vKpjR9mZhEoA891n190ggM64APRZteW1pWJG9cnNJwqnn11bFP9XkKLW5TVAZLKG8PdEL5Oey7qWajBzKjakuBF3RR6focg3K0tTd0SVISaxQAhP8rimUSATScGRQZ3xuQQIx6k/SaNjerMvwUJVRDoLRdQ2aIDaKxerDOn4i+doDdj9Ysd4Eob+VIJzZNLON/HLWn+v+K/6sa8timwxo20q4ERY2Hwdrcvkioez9yzMpqMnUuube63rqqnxbvEsYgW9D/jusCNI2wbKHwYmb230a2jDXSWDVnNiG/JfVblFFgRV8OFnlfL4ND2ViwtFtx/BYjKqWQbIYTDnCMr+69zlu9/bR3TwBdcFRBW1K7zSQbhX2JkkErnur5h3JB/IBdpHNryzLlmqTgN15Vftiw/JkAWdvUcwIdWJPQyRL/2sTrTx0c69JEklLOZ/OSmz8m2Z9+EsqJl3Mg5D0cdj0B70kjGhuqPmyed04mXp2xVX0+Vetur31Qpixd227kXEAnQgOcribDW2A27WM6DiW6guxF7u+avLnPEYqma79dVIXQYgomjBsyfqa5eso6YOksOAhk4bmUx8Clx73PTY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> 
> Again, this is really frustrating.
> 
>>
>> Why do you want hugetlb to get PG_folio?
> 
> Just curious. Because as you said PG_folio is meant to rmappable memory, but
> hugetlb is also rmappable.

Yeah, if it's a folio, it should later have PG_folio.

IIRC back when I discussed the rmappable thing with Willy, we agreed that it
should also be set for hugetlb. But I think the added implementation effort made
him not set it for now. But it's something that should be handled I think.

-- 
Cheers,

David

