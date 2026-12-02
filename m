Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38B87606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1J4VV6O
Received: by kanga.kvack.org (Postfix)
	id 4563F6B05BC; Wed,  2 Dec 2026 08:31:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406016B0622; Wed,  2 Dec 2026 08:31:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 343E76B0624; Wed,  2 Dec 2026 08:31:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0D2DF6B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:31:49 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8B0A6C031B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:31:48 +0000 (UTC)
X-FDA: 85499130696.20.A89168F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id D15A1180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:31:46 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1J4VV6O;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218307;
	b=BXU3sPfEB6k9L3j5+2BZRK2Mnx5ab5UKkaF0NtoImEQuoj/MO5EIjSVkG1dWZD1RU13Q4D
	bgYxHiycIidNTMumWRJEFCXK3Di8h/oFSL7UGg+TXK1/vMzNJ5abDcmSXEbqQRekBlQ9+L
	tjUVryn85H6UM7idPCqVFLegxQDpk6w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218307;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4d7tewAAe/LQjBb3eDa5F8IKd8qUwpQKpnYKSO6ZvbA=;
	b=8Zmti4Ern8qMhwyc1ZMdwcsNh+x04Jt5qE0QQvB+bv0fiW8zSoOrFmw/zs9SvtHy+DaGxt
	TpiZCwfZ5Oxll4V0JbBi1eNYYNgbCPmbLuxgGF31gLtYJSgmU79G7uFs46uZuM3bMbU9B6
	///yOqiJs7GEiAwIytbkTz5CmYzICSw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1J4VV6O;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 254DF44F41;
	Wed,  2 Dec 2026 13:31:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A5C1F00919;
	Wed,  2 Dec 2026 13:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218305;
	bh=4d7tewAAe/LQjBb3eDa5F8IKd8qUwpQKpnYKSO6ZvbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o1J4VV6OoOiYa4SNy/NKHG4rOX4jYznfRM2u9YRE9faTomvZUkjtYQnNisnrI2PBk
	 usGRe1OGdZoKIzt38BM6IwODLPG+ABmzYbtmTHC7Um5TusddtM18/dmMy64HPbUBbg
	 zcxLfp7iA5AjM/zNAPHZyp5a+Kd7jEw47MR9v0ZAD4fr6h7lw9SW+vXYFgC9XMlaiP
	 DNJ4UjBNDZI/7Mt7gkoUDg2wQj3U8BIqRcu6sgpZ66julcP4uovSp0hQjklFDUkadA
	 Cejm2z1NLPOpDRTULwfwe0OBnJ8CJnnUxZka8FpteabFXL4NhZcCAdYUqHqcu6pUru
	 Ff61F1IfCRalg==
Date: Wed, 2 Dec 2026 14:31:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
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
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	SJ Park <sj@kernel.org>, stable@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
Message-ID: <20261202-demotiviert-zugunsten-lehrstellen-2e48f254f079@brauner>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D15A1180003
X-Rspam-User:
X-Stat-Signature: oc9yjs75bnx385attc63f37t3x7pkcik
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796218306-553061
X-HE-Meta: U2FsdGVkX18rsVGY6PKbEMH5jQoM0S5sYFn/e1Zf4IYTYEEoE5Qz7yKtA0E260P9G3W3VJeVDE9DjYNj3E+Hrp5mIgfrvfPYTZNNnKDOh+0Hii/JVRIua6zgVtKe9ZhJEtpwsYpTPafYR1nb0EN61cNbSupcvBdZBBy0PAwP4O1J2e89+T80WHmsFoqJSfX2p6pMjQXwhtJkZuNE/4hsMqHsoKyZrRnWpcuq8Mh2XvKEQzR1hhN4Kxk/NeR3d4k1V4NrBvQRxHKPSPcytUCsTgdHtnQt3HvgInxyQtEhYX2WpVvZbg6N1g+2Yu5/UQYlAngWfBB3oqmfjDWFQsTx13F81R9J0k52FuaKGvEbBZqorbzzVtIr9hXKHNKcOcdvctzuZ+o3ZgZzw0ecR87H3JI+jtp0IGMoIGp6C8cmL+1cwniY2GgbEYq/15koYEk/lBgI39BAxzOxslnQ/9KeqOJYdoK841WoSwUXuqgT3CoUnmtzZEn3+AtZ5t8/dfDUaMFXet/I7SJxZv5XG7dwF0vsdkw5Ga/Q7KcJeZOLWG/APZOdcpuRfsLehd/bNANzuZG7M9eUSUs/uRWygYaZcvYdzBxzQ5or7pv2Zuemc3kt6wkauFnVhXy/wTQVkctdyXpRdrge3z+ctoWfV8bkQ8Rwpc4l/mM7LG8ycUOyEhEueDTWEnSBZHAYdRn6L+85JDKnwEhUBopAkMMoO/dW1oWDy9PRw1IHOFBbxmJ2RhWWM84lhmlHy1gY39aoPMlrS1E1pLTMezVFrkNjYdTVA1kGF/ylu4hVIqJbbyFQ3QQkeEhrj5+5YREwCp8ZeDRaM8GaddoYa6Cik8hojgtzAjpVpdO1Cg4Wxp2+ZfLYyNDxxj/nK1EBTWoP5V5zOdqse1Q2rL9B2wrlTH8qe0VF6CZotOKa+OSCcUTb+1m1C1jq/zbXDtP5//nAcdrveq3ZT1sbKj0+UdxnJA+/gW0
 Tx0rLiV8
 UZrs9/YRTVOl/hDZ/VtkALhZX2ibDp7CkDB8cXzlW8yHlffFYHVfbD6OEbqKCtuGzLX+Mf2/b8Zk1fGfTQBGLhjOVhxZxSoBLUK9CwdhVmusL9Y7NLXIY/ACv1p8wv/q4RpTdT6YFe4aZW8n0o9Xal5/ZjaWMj8LJOUrmyfkpc80jVuhFLtmsVkhJFWjW7ROpcOwZxi515FHz/9gX/ggky3Cf0q7ZaZ7ZulSYv5O0fJ1OvGK8RAa22H56PqxoPpcDMm89pUEQPrDjmpPatXvtk4MnemDH0S3Pzl2xwzy77xFcWzzBgTXRHY5APM8k4P0rwy71CxqqtRI4UoOh5wo7ju+1buETI1jnrmujzXOZRk4DOCp+ts1ydTECeULMaFxbIgy4SvAzkSYDqr7y1x/RJiqIOP0jJHuALPmN8HSKFXzkykEjZS8xBiCsWCcUVXfBJ62SMVcyT0jTXI6ZgwqW3x5o71h5alAYvp45MWyXt+Jh/W20rkD5q2s3lw9Xp1rTfb+u9d32Qq6zHLSEAJ5x6mzh269cAjIkzyxEMjmdJoHVADFrv6aqBvBiW0GmtRYW5Er6gYqhcP8ZbTO5Wme4OHmP9ry5cKa/O0iFlAIVzYVKW4MQajb+6TIRqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:06:37AM +0100, David Hildenbrand (Arm) wrote:
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Acked-by: Christian Brauner <brauner@kernel.org>

