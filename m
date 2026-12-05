Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99880606A337
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlxOxzz0
Received: by kanga.kvack.org (Postfix)
	id BF55F6B00EF; Sat,  5 Dec 2026 12:34:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCC426B05B9; Sat,  5 Dec 2026 12:34:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABBAC6B05C2; Sat,  5 Dec 2026 12:34:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 473046B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:34:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D5A32A05F8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:34:26 +0000 (UTC)
X-FDA: 85510628532.23.9D4EBED
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2BA001C0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:34:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XlxOxzz0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492065;
	b=LIGJ3f7+Mv7yuZFKmOVjo67QOT052oQuf9FZNKvMakU3Lijjuf+nAj9lU3l7AQpE22h1sz
	fMch55IKAU0iyrfX+i7oU6nX1k5CCimb8G0oSL49lxOATcsNuoAxakOp6ph20VrP1372bu
	bJPs1RAtbdwkK5K7fNnjisHi2FeiHkI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MTIKlfDOC3KzBvC+Ex8PsTh0ybE7ntdTNqHtelVdVFM=;
	b=i/63MNRIgdrYIpeUrPlh7Kc09zQmXsT1uENKc0xcllfwDfh+T7h5QbuuCOopBXi5Hj/Bow
	UffDh7ZQBj92AA6fVXFM2Wr1UfFAQ1hA9B2fp0DejqvEDx7TSz/k3g/LSRE2tjHl/Z8k8j
	gRz0HP925vkKTq6hZe0bm1zmA50ncm0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XlxOxzz0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4DD760F8E;
	Sat,  5 Dec 2026 17:34:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0871F00936;
	Sat,  5 Dec 2026 17:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492064;
	bh=MTIKlfDOC3KzBvC+Ex8PsTh0ybE7ntdTNqHtelVdVFM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XlxOxzz0XzI7f1qz1/T1p4S6l2SCLnWSt/RDpRZx6t3a5y5K3IwIfan90IfEjed5G
	 4EAMkXoNj/T//YIxb3/vZptBzq3CprRvA7XeUls4kK6MCLUCB9cPIm3oRygvTJD+lX
	 vhPu0rvf6p/NEYjvygOAk+TyavuDUISG8aHfaEzKtjWurjlgDVs5p44uOLlaPTK6pW
	 YvwjNnRiqU/Da7N8Et7HbGm0M4DuL08oKwucDU5VDtdp8Cun4wxbgAgRUQ26gVndni
	 gtBmRTztlEGUNpwm47GAtciek6k3yw4bhvcUO67lHq35NLYEcEr9BR0ecLFHpQ+yji
	 8Hx9M9bFiaGSA==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
Subject: Re: (subset) [PATCH v2 00/31] mm: various (urgent?) fixes, part 3
Message-Id: <179649204189.12735.17402367660049032364.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:34:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 2BA001C0003
X-Stat-Signature: 5dom3qrz7i6bykg3f1wj3soob9bpcm8z
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796492065-856534
X-HE-Meta: U2FsdGVkX1+uNVCnTG0a3aSpJKWk435nbRVM37VICGHcFJzFi3coAh69CpOH/+MyRDVbvDm6n0nd3TrCKeyqFNKwH8BJwNKtHpE9VJDS/FtWIKrew4KMzscFdDc2AXstkdHUr3Yo4jILKkChNqE54da1v0nMdb7BAS4DozwrTsnryiyL2rW6UV5ltnEIDBa5YwiDLDsCpL94LQUURhotsPA5H4skKHG47M0fDlL7LICtiCumDvqi1ObMvsILdMjNDlqNeHJwyGUFX8GyFrcisqfr2u/vkEIJYH093+CX3oH0a7oWQ0RpHGeAU8fQNcYtOEJfVbJCzHQtjFeGLqwzyBLs9U8JiwqydEvYOXw1XfIo30Q3gEifb5IEtEzPl+yXfOpVV1jsWttAE3FNDwBFIu4FKOKVNEwtGQPMIEnopmnzY3Gy4zh05DpKDEZCDZGdEsXtdDF1YNfBkRjOl06yhaPXiwF386sGnLuGAu4QufWe4kmpj0J8pjBGQ4e3oCTYkZXhID0gbQeA5qP2wXLlOLkqyzC/a8x1V9ngJBb7f8Ek8L8s9Z3gc2zjQt6EC+zK/4CXQN+dMIDvubtcFxgP1gSlwucqQgWf4KMJvRQYIOhHiKzIkVc6PEfPmRIC5JrSRbnNbw4R2A3JQLUYP/hGYuPhWTbmxH/4HqH7mHFwVbXOECw1b/NoG9uNXqzdjQ9rSdsKGbHFSsbuoHemnsEWNovfI5hRR9F0P7sJ3gBRlWcWGodypAVOU46aVBxsSWvD6+lntgkErYq1MGqOaTQJCdN8Uy8wLt0LuCBsiWQHRfk9FtfU2uXbF+TqM4sj/h3jIX2IyKzJI/A7hbKGCNZZgGdorZH7K2nufyrky++qq24zaX3HBOTG0V9xtyBVNFhIG6gpI5dQhUdrXmu5LfffjmmHW1S4MjvCJdcly7trNgwmdzq+AUG4MuaeBMKE06HjD1jO4fhAYUriGeALP9u
 gqNtPqyC
 VtjOfwTKrO0f81rZOAxEtQGwoGwyKXIF3kmv3mhepHA6St/MYDQ51bzkvBD3tQKxwaBBGCLxIiMjdlZTbpE6BYDt3W+0LvsoqGsyxqXU/R2u/Q9ihJifkLlvZ6LnGpNekaQixpMqex1yZfEgQ3EehLJjgX0qtZ1AxAL902L3ZfTzLejvzX0afrMnVhelJQgsR7QeqXAORs/p8lNAYzz6F3ttVSNbjxSlU8PUSdztvpzb/8PYPil6v4uVaJf7I1g6IJHtIXrujVIs47EQ9U9V8EeKqzNjLTC/9wXCX3sv4iwJKHGsKiDscKBQ0Bs142dKes9z4STpLxlKE4WW3A9OkWCdqDNlmAr0Niw1S8cn5OA8OvP5HhYuCgAAEbu5T0EjXKWGCu3VqAX/kIv5CzC73GlHnMrhuYEx2YcRMERFelUC6REQzYjuxs1R87DfZ3pd6+nUSabk7hlD6cdNrUkJXZ11VayUaO2mqPZuyT7Ro6qbPq135J6jEFtk0Z21g7gxyvg8ltmgrY2sVbjbxanghh8nSWvMTaARi7GuL5m6SiyqKPaImTeuUzoJydO7GITiPOitLVYrkRadwtB8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 13:49:51 +0100, David Hildenbrand (Arm) wrote:
> this is actually part 3. I didn't indicate part 2 properly, and it
> caused confusion for people monitoring these fixes :)
> 
> So, here is another set of fixes for core MM that I will pick up once
> reviewed. This time it's mostly shmem, khugepaged and some nasty, nasty
> KSM things.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[22/31] mm: taint device sections before setting subsections valid
        https://git.kernel.org/mm/core/c/eb2e40ff

-- 
Cheers,

David


