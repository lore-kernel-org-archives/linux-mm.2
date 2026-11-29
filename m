Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEFC5606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXYJXtbp
Received: by kanga.kvack.org (Postfix)
	id 11EC66B05CF; Sun, 29 Nov 2026 05:13:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CF9F6B05D0; Sun, 29 Nov 2026 05:13:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F01556B05D1; Sun, 29 Nov 2026 05:12:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CDD816B05CF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:12:59 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7B3981A05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:59 +0000 (UTC)
X-FDA: 85487743278.17.0542927
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id AD883180003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:57 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oXYJXtbp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947177;
	b=BQkBqq3c/ZJNeJ88oeZ9CtXLuvG0jjX5amW5DlbuiApecKkB96SIW4vDnu5RecvJiW4Mgz
	4R83Itv/pxrn8WNpCcUBq8V3IUxtDO+Ix7seQoPjQ2/Z91kMa9jYzqZO1oyJtuQgLo7qHn
	C/Uqkn4pc9FCvFEgrGl2xdB91wmkiY4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aadtOgrxt2eFu7Gz3d19rKKke4D1dE+gUQmCL+XP+7U=;
	b=2b8D/9NG4CU/JhxPf9++r0r4WQds4YMQ0Gf7XrhhSGD4WIXJye8HShg9VAEQcLbF+VXdSX
	pXWL5hwfsr2iTNZZrw0/9IHB+1qHCSkipmEwkH5/glbxGQZqJowksRPn3B4sLFQny1upsw
	K6xpvMbIUE9yunEmpFZLpvRICpPBNVk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oXYJXtbp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF01942376;
	Sun, 29 Nov 2026 10:12:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178CE1F0089B;
	Sun, 29 Nov 2026 10:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947176;
	bh=aadtOgrxt2eFu7Gz3d19rKKke4D1dE+gUQmCL+XP+7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oXYJXtbp1lYWo0Tt4eNHY91wYriNzp6R++O7X+CSvnFiaRBbFNYus5K2AEAA10T32
	 i0ugXw5G8q9/qp5wRypS1msMEZ4HAWzWvhif7pBDSkmOkfeMIx5XJOjSJITkxYeBVe
	 ohyCvVvp6Ds8cUxOicAz2DJUovXOrcK0g/S69fBnbNXl4loG9/nzi+ZS1xMQdALTOJ
	 sE+bPZAoFL1uD6seiWjmD579um8M4+35WhFQRyQdsbbZtrIVOwl04wFiqClBiYSiDA
	 LyABgQb5ce51YrV678KkwHz0qod8U4XhZIzpR7slexFcZ/RP8KEirzBuh4doCAVlWH
	 93EJl1AQogGsA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:50 +0100
Subject: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=david@kernel.org;
 h=from:subject:message-id; bh=tgaCcWQKkyOYBMB4xQ1eBC3YeojWwmM77ORnOwGzNUY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rWmgQnyPJUpay1i9QXffI15VC0tNqF2tpy++y1p
 6bKfM3sKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKZOQx/ZcqWf+O9tk5pv3Hu
 rHnpuUefF+6X3D/96Zw1e6bbM0oeOMTI0Lmn8NKlY13a4mXyt1pz58tv5Nzwz0W4+efVg9PVmyb
 YcwIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: AD883180003
X-Stat-Signature: y93bwf9ekj18615zywbtus9rh6ozqpar
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795947177-822207
X-HE-Meta: U2FsdGVkX18pBwdE0Chl0NbykeqFBCROyNjy30ti9qfWGHi1szqdj3E/N+7HqS7hsNRoCsKLaIdXnhRYPc1BrMhZG2QQ39HB3Qc2SMohOHGmCS/3lrHuEDwrvXOWDR9nkzDEA31lbpThs+O7p75qsY0bwAf0dv3f4H7TkoHTL25mUA8xehmu9vkxfYQRrj5HrYngzdo3QS8JTyXnzWK8waek1y7VMKPU8n+wjjZ/DR0phlxJ925PKOz1WZKJr2SmY7su9A2JjsHv5gYh1Vvx02a5A9OFpVyX3DCwREqOVN1IrEMgvQdb74110nPoy8i/50vRSQ0NCM8wc3qC5kfXgIOOEgZSm7L3svFt9P1/reIDuRcmc7ffk1sUaxO8tv6AyJVwTnKqiuyvKF4D2lbSuxaiA5Qduwq/H5PHDW0gDd2/xbXpsmer+a67mHneu1pMJdQtnJkunm2xiHg6ibiPkWiYkrefsaNTAkxKJUxZvyYaF2NHPorS0U9tWfHjYKdzE9MhPbbP5HkwBXK/u3PClnaNAW3AJN4zSoYjK1QqkJGJ5O1dlQkg5mwCKdlF5GJml1dkb2AMGuWGL9OarS/pDUcxzK9dEc5jUGuwt8eY5BsDDsfH6bhDty0Uy7/jnSobMJLI/eipQr9gWtAEyYR1f/YT9c6Owv4k+IJ25ZnQpovZb4c3v9sCii5In7rtnQFif/nF9mYGSnbDxagykqKbQuNQ4niihlBybMJUIjBbMyEFw1WuC4wojfjEN3U2xWg6TtCDUeV1zoKf92wTFfN7FIOAco0CK6IPJhURGJ37pkx6jiK3glPB6A8gNDZ23Bp5dyFKHBPvlsNl63P3se3UMaPnQtNvL2XgzCG0UMDAGmQ3rAPLZnUjO4tBc89HR47qTfWxwHXsdsWQ8etZnVDuHJne8Brfd98bmP3IdoDfP6IsIJnTBHwKEoIE4j0fuKkEoOeXB1Embd8BUnV8lor
 cMDwmzTo
 neOufzW1adsGHhODecYRifFDyncPJbf2fP9esLjl6E7fHvS/6baiG/X2MarKGKcO+6f4OsUUnMANom+3yhMJl1cyYcd5CB8Od4T5YMkx2WV4YAfsXdd0XlhTNXZzrM3G4XFU9WrRntCXjV4vnXrhUNqi4szE1e0vmLHR/3snl72LRr7BiuOwRS+LsFCZP7hsIewzag7K/8z13gSHt6wAmdd7sXsNNngiAk82oALl4mmpoeZmQ/p4sU076B1i0AL3RHGc1h5dwTBJoJteiT2hcFpZfkDXGdEpMSs5qE4DxtQG0zPkH9FG4q14t8khOcSOHstmqmDbt0cSRdMTgj5ycn33Gt9AQXsBpW9c5ANmRlDQr2tUcsMLWniiE89LdhqxEC/7tJ5ouftm3uIhv6aMK4N+NymQOGa3rZ7i2rQCYdaS2C2pBHAUIQF21Az9TeHNviwKh1q4cfXOcsjPLABrob4nmNU8iz84bH8qYUXsxwzUWQGgwNjEiA17HEUQKyTTnTsJBAklbn1xxZoE55EWzdV+N4PLFhIy7AjEnFcqSEx+g/tFHFhKswDqV4MpgHJT0mZOjnvDFPnhu3HYD6rh9KRVCpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
that are not longterm pinnable, which can take an unbounded time.

Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
example, cannot be killed while it holds the inode lock of the memfd,
blocking a fallocate() of the file.

Let's fix it by checking for fatal signals before each attempt, like
__get_user_pages() does for __gup_longterm_locked().

This has medium urgency, as permanently failing isolation, as recently
seen with hugetlb, makes the task hang forever.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ec0bc99202169..a50463672f803 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3623,6 +3623,11 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	flags = memalloc_pin_save();
 	do {
 		nr_folios = 0;
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto err;
+		}
+
 		start_idx = start >> pgshift;
 		end_idx = end >> pgshift;
 		if (is_file_hugepages(memfd)) {

-- 
2.56.1


