Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8BE3606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXYvbvwp
Received: by kanga.kvack.org (Postfix)
	id 933886B05BF; Sat,  5 Dec 2026 12:33:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E4286B05C0; Sat,  5 Dec 2026 12:33:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 784786B05C1; Sat,  5 Dec 2026 12:33:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4DE936B05BF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:33:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C3F518059A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:22 +0000 (UTC)
X-FDA: 85510625844.20.A1BBAAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 157B2140002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:20 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fXYvbvwp;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492001;
	b=khRDDR36e0eCkkjgA0F9hjrpN6sThvQ0FeNFtY12Bv1FbHvGDsljVDVIFUcWx3Io3uP26F
	jySvtvt5xBhHHfxwdwBSLuPlis0d2YW6NGB2uKapbtZxuN6xSCorwhaWOnublEtitxTALY
	SRd1PQdyhX/mGYN3ep7vayr+dFAcY2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oecp6/jpUTeRRBZEG9YX/z60NPi+q9gG4pSWvTKedvs=;
	b=yi71vkZErnJzvqXDhxVGodcr14uGKXEtNMOzLt6MV5xv4j4A1GQeBwQl+kxpmELfY12e7y
	vG2xuDi9i9qizoeRNDjDEQZP7g5/mXIor9vjy99jUnMBpa7r4xh0Z+vT/ls7sgh4RKjP4U
	JRaIO11mmgQGaNGi5ZmD0OR4W5Syt4A=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fXYvbvwp;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AACE40E5A;
	Sat,  5 Dec 2026 17:33:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE9B1F00936;
	Sat,  5 Dec 2026 17:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492000;
	bh=Oecp6/jpUTeRRBZEG9YX/z60NPi+q9gG4pSWvTKedvs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fXYvbvwpzjslsq5wKKSq8xGjcnToHyxcbkqEkf6d15ICtDsVFGkBk2JsloYBGj1ze
	 5hrKhRTWsXjNYDovHUYHnvNZTjh+F3rp2zM7c3dkZkp5gtI69MntCi4bHE0f3RePGL
	 eELqDFEV6uZObkkTUix4n3xK+e9M3TVfGrzsv0H5uOrm90waa7eaLMh6uuu5rpc/h7
	 bBpnLklitmxiuLKu3+Eg6H7vp6h9NYVIRJ2yS35lEJwQjAEQvVYdMRrx1jIq9tLe+d
	 8oRT8uKzAZkxDissWdDs3S9+twUKAubfus2QLgrZyr056J7pZVlvjp6iDm0aVjYVSN
	 xuofh0TRLwIRQ==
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
Message-Id: <179649197365.11916.14568773087527888048.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:32:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: 4u4g8a6wku5tobimb6uigm54q8ajhebp
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 157B2140002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796492000-936593
X-HE-Meta: U2FsdGVkX1+HQTJyiJUgru8rKIXWzwClqr6+EkKDP6RsdVhLkTAQxU8paEeIfl18H1i2/B8EfWddSGNxrnrVv4YPOn2WJn8/ZE3dsuNjzIrAjzyzBCA71f1E3OTLgfiyTTVD4DKost1m0buMUVCMLyRbjnlcuBbdme5luK55XZaWEWgb4rJ2dhII8pUcPrOJrisaADlciHmNr4IYCnL98TeLhz5BYOQn9f8/6qqhivAV6VSWgsSB5+p298a3Sh3DVkBlDlPDnViolmmGkfTaUhee79KBzQ9PDVydvIZvmscEWksiHvm9tZ/nWJQcxTbx/UWI2mQm+XSjTvoCqovrEDJ/4HfgmBEFxmIWl1iuzZVo2TUC0v4nezzZV/Yu9YAC0cy6BOAyV9EYkp4L0m9VAI6RuBQo57Krh/8QSbcrXBKd5UqRwsLMdt82stu+qyUnrc3CJJNqadzFLlUIY7ETxA80pkMYDfUHdfWz4NXtDUsGrpowL4jffRh/+werCPH798RI9MwwS+jaXFKBuOpLOYnvPGG82hvkC5lJqs1KOsMoiya+u3zldPWtHvKmE6evbuGWXDASsDOGDVTklYGXPhjpdegQfArfmODcl/UlfzsJX6zBY7+Qaioax+jTiYuVu+bfd98mPlnrzonMt4PY5ht2hq5q8v9P+g4kTQMAAibRIim4c5h8kbi6awJIJHt2xwCmXuGmR20LsOMIeB5dTE4uWz7d4sytLe8SUbXLTbEKHfXUsLrSxCHIKjkZlqptz4H3NnycKfBTXRIxCHxfTcTijo1VuFuE6wJTbnR3+dUqGeNm56fifMOvx3jV30gR/Q6xB9q9jRJs/zMurB8JCeJoPrKzW+C4uC14Ia1wUune5b4PvP5tlReDxvWWRziD9Wpe++LpeLyPNcc6Acf86GmAZAFeN7+OoUMy4wsY5GOZWpZLmlTkqpyDo8+5TX2oUPLNduh32evgK3+19rt
 09TeR/lY
 +/dZ48iLbOeMVfOrbDEm/P5gW2ZMLNLPosOfQh3vyHDZJvHFTj0BYSqJc3Ww4b8936BtD3g+vJf/zEdNnf3iKI5nrxk+G27VI5LAbz5OJN/Ok3NDImkXfFN2Aa/yAKCFsMz7HTSLMFzCmA3oN7yaKlY1ZEDpq3X2bNn/+HcsiAfFbs7/6Bzw4ryldMhZT0XbS4k4c+qPZLUr1QFjN3sXemYq1US1mbx/Y6hzdbFJVudHMYrKBRaNEDuMR9Eyg81Ofp4ltyDXWVmujnahOJwcNL6xXvrZUzlfAx6DD2OrCH+whQRh8CnnpCpRVdeoQD53aVO8zpuZmpZ2NlojbUtdb7iXhtr85EtWWmWbaevQe4zYcYuuPIzLnXYH+YQ39NjiM7Jc1uV/AupNCSC1qbDvZ9anulShD9ep3ChStkin3qux0MaeRuu5cvapDj5zd3l4x0LVyJyFuF9U6lrbgqkQ0QGP4RiorAWFj40ZivlAH94bYmBMlh0EgQ05MF1TPSkwj+huhVEe2XJHV1OGoiZeik1LCH/Aw8BkyNDnvgpNlVq3v7xRVAP7LokYyu/S7kngWzd9cpcKeLuHiKRE=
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
branch: migrate-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[20/31] mm/migrate_device: don't collect secretmem pages
        https://git.kernel.org/mm/core/c/46f27cc5
[21/31] mm/migrate_device: mark folios leaving device memory dirty
        https://git.kernel.org/mm/core/c/08beadf3
[29/31] mm/migrate: fix KSM oddity by checking expected refcount without mappings
        https://git.kernel.org/mm/core/c/c8d4e1b1
[30/31] mm/migrate_device: don't collect KSM folios
        https://git.kernel.org/mm/core/c/a65c121d
[31/31] mm/migrate: use consistent folio locking logic
        https://git.kernel.org/mm/core/c/d11ceab8

-- 
Cheers,

David


