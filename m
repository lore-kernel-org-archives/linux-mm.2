Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C18D5606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocVKsihH
Received: by kanga.kvack.org (Postfix)
	id BBFB76B05B3; Sat,  5 Dec 2026 12:28:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A4A6B05B4; Sat,  5 Dec 2026 12:28:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A10B76B05B5; Sat,  5 Dec 2026 12:28:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7230E6B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:28:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EE8ABA06F7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:28:03 +0000 (UTC)
X-FDA: 85510612446.22.6BA9626
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 390FF16000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:28:02 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ocVKsihH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491682;
	b=fUe6InTiJvqDicTqCIWYXG1Obnjf7r4S4IxbTU0dK5izY1n71IIvGvNJuk71NsO0BpXk6l
	4zlKIKqAoKtMuhYp5s5Qe2ktnTxbVMXhpPIPvzO+LGQqbPUDA3q5VVB8Z8YNlqlf5dcNau
	p/9dtd/yZpB2+lc8Ey2eKqvc+KZ3xVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uyj8EacGDHZUlL4t99RmrV1Fy/9SDh9CXKwXWlbGRAk=;
	b=5W0YXF/WWY0h2I7Gp1eUD8GbaMjRBw8McDdRjbkFeW06VKwcNzVTEgO/6gYxtnPQTFLFoO
	yAOjIL5y4Iz50YTvv7Q7kuK1nnCpGf8ocwR4QRvEB92ayaeUW68EyY+GrYaLYUGzUcEQvX
	myf9N4Znxa0Trko5GeCz5E9opaE0t+k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ocVKsihH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB4B260108;
	Sat,  5 Dec 2026 17:28:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE651F0092B;
	Sat,  5 Dec 2026 17:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491681;
	bh=Uyj8EacGDHZUlL4t99RmrV1Fy/9SDh9CXKwXWlbGRAk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ocVKsihHKc7hUtUolFLM4u9MaaeKoorqgUPf2TthWexVqPyHJCfPiybaUb0GnBKjL
	 PHadF6QJCbhdpkN981/NLTX70lVrF5Yn6YSHDApvcGGBZpDJtu7W8ecYSRfCK6y817
	 2T2BZB2tqDq5UA8Qn4Wi6u40im55KQSG9fIFFMq56WVVbnH1K0GzV6GoSGCt9jnRGV
	 hQh0OTIv2+vYbcX+U9jjceJQ8oUE+hIrlXfAkgwIsbzFdw1nWzlu12MEUazme4VAwb
	 we1JN0VIrvOQfjhy/hut4mAMniFRqyzeCFJHykoaMhLFDGpitUKain4E2PkuU2K+rn
	 WBHZSDVedoUBA==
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
Message-Id: <179649165994.7065.11530957760194134706.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:27:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: wrhk43y3c43h7fn39ygs441mgc6b5c7t
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 390FF16000A
X-HE-Tag: 1796491682-59729
X-HE-Meta: U2FsdGVkX19edqwF662GT7WN3BW2yEhf8BQ8O70k8t/S41Na1V4RLzKHRU2VTNIobsSuXxeyJ/uuYT8Zv6ehJ7bf3OAsuldLmys2V/SpMcPDwrZYS+3GSdkAhBSOn2g6oqLr3X4OcOi3pKlFYhXNycwZ+7xyAQmBWsISKLf8FErIFc4rAvzSeitvr2QrlgwthVxL32gJv2LfY54Sntt9cMWo+eM4d2DrF3niP1ksfYwYRj4vyszJ7rVQjOEJYeTHD/tJMOgVWOOB6q+YrJxRjbP4iPuOXmAFx61aI++gMNh96NxeB9sWj9EpIyR5pA2ynG/7OJx7aNgRGtgE+WiqRchHoJ0wqYZKK7MRUzpBqCO8Tl72vyMsWZBl8QlYgh2KJqjoyr4Fhvsynr/roMM6/rq/S7I2Jay0jxMrhncCYHHmD/M9317V/ZFidHOZDMRnLuINaBtR+v05lNOh2MPSvA5/ht+4sW669axdKyp6fy70lnF517byjylndvZ4jqu8pT+6q0BOE6YmpG7ZtBY6Dcw7ufWwFrnuqA0ePpXiKmEszcIr6aQjuw17x6umUwMpphvZo4nLaorIxGWLk+J2z8iOB8Ye8BaRGBsyaGDQcG1l36RKLsxfUzEYOXGLvw8PvnCI2FVVFHqPe0hYC8jZLQGqevAOFiOsKFq9ku726/GM4xw1D6D9kLLjy2IWnQivAkmYaGDbC+XNo9npdbOM4PqYRlnzTqp9JoqzZh+ck/0QuJvceTqoTThlrnh4GRnUAvFIMAc5bOO5kRobFPEXo8HaUsLZluwNFJSE5KXYThiEplz/2wKg/vUfIcUj/dij3LZ2PkLHTm5MOMjV8yMLpyIr7kld4w3NgvPkZBQZARAmzJxQLNV48ooTZy8ILDxy8largDBWOAeidkTy34YjGltSxfVy48EhAWoxuFxRFWl9U3MAAR/g09Wn461wRwdk9zD9jZfgypmQfPoe1mS
 ZrLj06Aw
 vgMidazW2Nj8Ak4beqbUGLqvAXvLPGdfh+zZ+Gx9XDFBcKZlYSIsC9mnnTXLcPQ330b6YZN3zQtQ7U4I2BuSs4UY69NqOw8FMEL9wh63Tw7q8BP3a/L5Wns7jQLo5JYVrNTHykMRfiUx4s/rncFLTPdO4UZhWHGhpjrZNTlthNqPuLkiC35S9P8jgpdIl0D/EWZxkVMakZT0Zgi1ESLhZzZndJ6JVGFZcxB+4Epa8j2zQuBmpnDXTF9e6LVwbZk4Wj+XvGC+M8l825geYVbqEV4/6wNEzZywI/qsi+HPsDXmLleW5bGNnuBS9vs9Y1IDBrsuOUwQbIgGe+KeHEnR9mLujr9oKIQPIU0SkEuQwhyWr5g8VbqiKCl5bDMn0pUQHABJah9UFCvp8YQFGJ5AwhVzZBZlWX1yCAXvoseXa65RfCor4lsFzxDnu6RIy4UhHVMm6MjApHzeEMfIUceMk2CizFf39TzsLovdolCplAnhdvJap2kd3lx2D8fD6JL5e0oCEPHorabcZunDcCUVrP5ARl8/3gfj0ohpY0CHqjpjCnWaEsCJOsJBiiT80+7mf3xfp1gqay8Qn5vQ=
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
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[01/31] mm/shmem: count only the swapped pages in the requested range
        https://git.kernel.org/mm/core/c/28046f43
[02/31] mm/shmem: don't skip parts of a split swap entry when punching holes
        https://git.kernel.org/mm/core/c/cd1c5034
[03/31] mm/shmem: reject userfaultfd fills during hole punch
        https://git.kernel.org/mm/core/c/72b51473
[04/31] mm/shmem: fix commit limit bypass with very large shmem sizes
        https://git.kernel.org/mm/core/c/820780de
[05/31] mm/shmem: don't pin inodes with eviction held off in the huge shrinker
        https://git.kernel.org/mm/core/c/21090d29
[06/31] mm/shmem: seal the size of SysV and shared anon files
        https://git.kernel.org/mm/core/c/ec05e6db

-- 
Cheers,

David


