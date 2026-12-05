Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5B49606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asc6i5ed
Received: by kanga.kvack.org (Postfix)
	id BA04A6B05B7; Sat,  5 Dec 2026 12:31:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B509A6B05B8; Sat,  5 Dec 2026 12:31:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A19456B05BB; Sat,  5 Dec 2026 12:31:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6FE016B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:31:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E1E54140633
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:31:31 +0000 (UTC)
X-FDA: 85510621182.20.16AD788
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 40D5D140007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:31:30 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Asc6i5ed;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491890;
	b=ABZ4vvI+Il6x7qWUT0mGD1b9RejZB0h7VZCIzAC+j8oWFbXaFtuRQImxIk75MenSvK+rfi
	F3/LKsOyMrMt4OMz4Smz0zj3sberYTcgwOQxeeeoX1gut6z/Pk/qIeGEtEZLSPKq2q3Avm
	cLFkzqeN7jBPqaexmKodPT2ilVI8lOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kKmLY2vu8qGrZ9qR59dlHivFdqfTmV0WFLCVrV1m+yo=;
	b=2Sxgf64dPt80/sKDsAgrZAfcZCnoRoZVQ78pdCk3D4YXbgrOkucb1vLtXea2qDxues4l43
	zno1OgDpfuUPiJfutiGnOZPyPxy6yNd8A17WtVZqWd+Y+xs58Qdb2Lbsoebx4xPWo59Tf9
	AWd5Oi6H2XQ4uhQ5s89upGbUAA0BYwE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Asc6i5ed;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5740601D5;
	Sat,  5 Dec 2026 17:31:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964961F00936;
	Sat,  5 Dec 2026 17:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491889;
	bh=kKmLY2vu8qGrZ9qR59dlHivFdqfTmV0WFLCVrV1m+yo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Asc6i5edAC06qZ47JXjaeWTzJZSLRWqxsf7Rc9V8YmIj6w+s7Hb4HlFQIZgaKFE8g
	 poJor0P3kmP/PqlR97PGrHpI4h5Lvtl5eL2/PWi57voYxJo2cv3X9MDstO9oWdM3Y/
	 f371GW2ocQcAqExvxg3uxafKSI7m+y0hS2ievgPqVdCqHlkbTRT2+K3i9Vnw610tna
	 0CU/vNEAy3XYOUE1zwz8mWQwzmNY1BJTpidQQtuGJGxR2aVn/4jNnukQ9Yl+UEq8Ud
	 cD6Ey+NiQYeU5hAY6iGx9yxiuGXNb+/ycA3Uyn1zU/VKMT2Juvn6Ha6EMA/bC5aLLV
	 BkKVa+/7Y4stg==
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
Message-Id: <179649186425.10545.9689256336680301288.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:31:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dcujtdypc36d4wbyhqthznuyo4mxt8cq
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 40D5D140007
X-HE-Tag: 1796491890-912088
X-HE-Meta: U2FsdGVkX1/r1zFAwgW7p+DGpkeVovBdPtq7mWX12K7SzonfvrbKsjo2KH+0rIFDUjqaqDhp8TpohrMjrbfjXE/dzXQS9Irpkrbp3xBM0+CEBurrW5QNCM5KqX9pI+qfBwxo0o02EajSP0EvENqMw5l+KM2uTMa+WDww+7/ygm3/cjmP5R2LASun6IuKdeVZkQNaDZs20S2gWuHBFoehV0nOjkO0z8KRc9tA9QHiTMBjgO9+VAah43bj5taZV10de1k1O9Xu9x3KCBxg70u+Gp5palkz8oELUwe4kAlPGZfVppYA6AX9YzxwIlqBkEozMw/bD2QnCZKAiH+R6KeWaFnuYfegT245cv1FGdv1SRHvW74CXd3WRBAMu7Mgu+Sw/rPPzqFWyXy+taY63cZU+uxX4O7ibbm4PFuVp53KJeUsd67r6ZGjz5vk/ZZA8myLHBO4euTusrDd4K8AxCCf6SnUlYXq3NOtLkEBIMhHhe2pYd5TLzGoZ2xn3T9e3xNzbNpOnLnA0b96WTyQCemAe1u3AIFiqbHlm1aUp7P5nFHkvsOlaz2H5xxivcXzWACAPjhIDszUJ4xF7kygRJMao9OlQ1ufWnhSmel2nqDi6eqF1NGIUyMwFGj0ZbikexKZe1SDf0j5UzeqFHRDYn/TMIdvy0I7QDJgxTLusvJ5qLuLWTOrWv+HUEBBumzOrbacMLaBQ221m+mHLqj3EOcqL1RpogxR/hgh5TLM1PF5ZpuXBht5Jz8SjhgN/ezBmggSxkqNtsVvJM282OVh9QEj/fXMuexXaiP07VpA2lG8e97e9BAVBeFlUN0a3niXk3TTocw+VhzS6okqyQXUXK6JPYaSdpnQPJw/i6a7e/+dC58gqju1ajYpAFemdvXiPOG6102MX+YNXAvc5bQCsvuOcItHDPhFpMA+qJ1rsS3fahiNtwBbL/AqOjWxlgV755CFBs/+PyWd0ms7N7fmndo
 eHb2y6xj
 JQz74cxREi7ly+531niispuNV1J9G1oFJoeHOf//izSD8C460jf2wjdjNDaeHzJF3ENyV6qj2IH4dK4N9r6LdEfDV0r2CZ1Gr6VJKDL1g71H3jlTGmHJFSmfjjzVHvjbgYmIa/FPbOEXwUyxGvJdIXDBPRltlB6ydpuZVgQlVQmf49bSBcvhqwiXlSTUC63Oh1cit0xGhf/eJwdK1QfrS3XmL2nWXcnprIwie7fvbvGNSKWD8MtIeoxy/qzK7mMGkA7+9KCsFQlVGAJtYm3lBX2jKn525FokY9Xy4lfhaqFIeQnF83wQDqgbypWIIACUgM1WlFWqhz3HSHKuMsAR+ITb7dN7pdCe9Ospin3H6bcbV2Qeo/aRMJGs1mOAEnyyJs6kJLcgFkI7plXUiMO8hkqWhESXJShnxfXhXj0/qZo0mEa1GlG5G7eGvPtVV6jL+em8UmGPROz26/ci/qI5O820UWsPQzN5Ybu4k4+R2YTSNDYHm20h0mYdjqLlDfLq9TAIaE+jlfhygwZRpYgg9aK5HOgKmTxXHuD+wjt2gDIo9Wnly3DwBfMqcZICgXlTFWnNJMH4OnXkr8aE=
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
branch: gup-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[19/31] mm/gup: check for fatal signals in memfd_pin_folios()
        https://git.kernel.org/mm/core/c/b22999fa

-- 
Cheers,

David


