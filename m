Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BD9F606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAfsxm1e
Received: by kanga.kvack.org (Postfix)
	id 1026E6B05B4; Sat,  5 Dec 2026 12:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DA336B05B7; Sat,  5 Dec 2026 12:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0AE26B05B8; Sat,  5 Dec 2026 12:38:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 886076B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:38:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0C633A06FD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:38:50 +0000 (UTC)
X-FDA: 85510639620.04.A45D77C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 68C604000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:38:48 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PAfsxm1e;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492328;
	b=RYqrjgH4P64rfFNhAc6Ek0jrECD4Ei+fx8uq2ehYkUMD8En9US7o9XTDIwVbINYrtpVXoI
	cIbzMB6IUZFWLuPr2sRA5D9XQKhrHZwvqUz03TFjagy8SqjQq9bABewsIutA18R/jCAp4G
	nh0mLrUgf43L6lsB1lOx0CRPOfflRAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=77klo+0QRsYFWrnXNiZVgl4YW9KXe74cTg0417bMjUM=;
	b=BoqnaiYyGi/+gRcLcnHwGItWV3lDBA7WvgZQO9bS7cTVObW46EOtzttHuW4NvDOmScLx7m
	7sCunp/YXFzi3gQpc11FeL/nestaC+HI5alfd9HMrnyVkcAVHwqRL+s9ZoBSOj9/WkqFFc
	CBgN6amfbGqMzd8s1Zt9P1whPyNF9WM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PAfsxm1e;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DFB5B611C2;
	Sat,  5 Dec 2026 17:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2940D1F0092B;
	Sat,  5 Dec 2026 17:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492327;
	bh=77klo+0QRsYFWrnXNiZVgl4YW9KXe74cTg0417bMjUM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PAfsxm1eoIV5z76JJsCaFPYtVUlNaT1o2FIETyU62+DxjDIKbKC7hkDENMuzUNrA2
	 73GhLg4OasjgtpurxhQcdTPZr9PV4wfILATqvXzHjshy/NdVrgUApR1qeSNEhwlmnQ
	 hDLrBUAum1U7Ap2yuDufniSg1ld4Xq5r21aJMgWuwgeRJxJSuXDRwSh+TfOq1qjvaG
	 hvNxwb8iFFLlA6/mn/bBOCx66XCjNU4gtqj6ceuaJHXLjzeO/BqI878FSK+XqajXCl
	 OdXWsggImx6J+QQcECiqqaDm3Qk0Rws+T77nCIeY44Kk+Qs7AOfFv8+hqZZJp/NaZZ
	 5bcMa8Tg19jIQ==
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
Message-Id: <179649230587.16119.13751699961433975112.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:38:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 68C604000E
X-Rspam-User:
X-Stat-Signature: ad8c7rj9rt58sgixxduuted1zdiz31u6
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796492328-746262
X-HE-Meta: U2FsdGVkX19fvzPAwWHJCrf0cLCZzhkeC0zfSNzHNhhEkYn/H7jIJU9uju1UN9g9Rq58OpEsyZaGkzrXGiFhGP7GhNoD/UMXAw2ybSFesQ8Cmxi9k48XA0sFPYn2GDUbtnssvIX+GNXGwu8Nearm75H8K+xSBrtO9Z2liT4KODSBXNsNoT5Yh9MAqX441qKsGnrnHkLSy+b/4vTW0BBh/X/Z+01qWcVFrXOrozv5GEf08MgftTJFmIm22mAWwJVBTz5jUk+TtYxhn2qh43wxzvo62SNBLhVrw5s+1dvW1/A2ApMkq2aYFCiMJGNAm+KbtvANqAJWVF35uP0RFCjU849Bc465b9UV/jH/Bjb9qMwMbYI6qj1YTrOPaO9sdLEqTp0G1hDgHpCQaxHQS+/SOOB//yspWmrzxKtvzy4o5IV2N9vJ6bJoJym+PUjZsQrQbqrY0HCzM6tcallK1GWb62HP6nu/fsGfo7gqez2f+HzvfBHk8QD0rQ+JkvdWmI+lDURRl8xDpZy6CcPwRtiUpvQ91y4KVx1Fz859fijLWG+8Fo3xJp3jOy9eoMqjto6aEZAGcZYWRmQbCqjtdxIid3Aif947q68vT3ByTpbxak88G3h/GvS2OrvSVzPkUJ8EXW4LXWjBnGbu/Femz/N5FCHBxoV2B8GZo+EnE0fTKwPC7U6ZTxeoM2p9p1Sk/ni/DZwCL6al4isktaqfdAOYBYFQ8ajLKz9FiYOg2xX8SCxUtkenZQJ5j73ZcotPbeHWCEDtV6WRDe5BZuVKICsB+BgswCo6XdIhh3wKOcwxHE7rtV3/Z7VpC0XQDjHfgPhg2wUA0a9A+I8I6DTKR3wB6GhvfkX9Fpflrl65+jeIt4wR+L7a111T6tXCoUntj+A8nWrBi8+c9lBXshhDONS8kxms40AbViF0ofWceQHdDKkUUhkDHZhKz6Yi7ForqeJFrBZbCy+xwfK6RDehmDY
 mA/yvPI0
 CyyVz2UmsytqwAp0gasJREI8d2o306G4R/26feewgO5B+sJ5kUPMcyFYpAFge2omhAYUH1/XHoAAk1F+jhuYcMOuar10JXcMkANLJJgYQ2Dlv0pzBfzJG+zHFMrVryGF3X6/3uhrsB8+2TtS70NeJuVLy+AQa5Mt0smmRwUTcXZmLL4EDrDSgWRBTBpAeUKDyWus6NxD28ixnrzV2fbxuWY2PuPe5wrWDtVbbdf5UGWG9mag2NgTpY+lhHcFcfwKlcqt1lgAYTt7ipGsw6uN0PkCIZJBLnHs8c1nN7BfIj4UdByvYVzZxI6i088MQaPe5p4S5gi0O1OChnwH91gcRXp8871s2eUECWZxpuu1ziuTvhbsI0w3oGCCNPIBMyFzdyed78o9CcldGl0cci4qEhW4xJOMcgPAP9yddmscliUAUa7xnDj6gv3htIvvPUY9U+o7D/I7l3SgOOvkhe/qv6CGzkB8R73miG79AGtuQFu7RC+LIin0URpIaV06NGwAvUL5y1ksH1CuBX/1uNgiZXrJuSkST9Oc93WwhNyXt/CAbm08kv+Foop59f/GXsvYBKrPCnBKwhWiKngk=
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
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[25/31] mm/ksm: look up the folio again in cmp_and_merge_page()
        https://git.kernel.org/mm/core/c/cb916b8e
[26/31] mm/ksm: copy KSM folios at swap-in without VM_MERGEABLE
        https://git.kernel.org/mm/core/c/89cc2f6d
[27/31] mm/ksm: don't convert a shared anon folio into a KSM folio
        https://git.kernel.org/mm/core/c/27e6f22b
[28/31] mm/ksm: use a migration counter to detect KSM folio migration
        https://git.kernel.org/mm/core/c/95d2a964

-- 
Cheers,

David


