Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BDEA606AC7A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx
Received: by kanga.kvack.org (Postfix)
	id B0E796B061F; Wed, 16 Dec 2026 15:04:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A96FE6B0621; Wed, 16 Dec 2026 15:04:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95EE96B0622; Wed, 16 Dec 2026 15:04:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 69A226B061F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:29 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EA192A0B9A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:28 +0000 (UTC)
X-FDA: 85550923416.13.BF60529
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2A31DA0003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rm3nLdHx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451467;
	b=OHHs1julV90dwrF7tUgnpBXBYXa6PWgIHnsaRVl/lw5OefrIg5UDTaKhSpAxyx0oRYxQVc
	9XX6JMmSZEFUil7EhDnBb3/kyT+IqVCONdljggV+Jrm6xaMm2z3sbXpIdkznEx/s8EEDrg
	MCO62MaMLWIiPhca258xZ2FyusybPks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	b=fbwDvYu9ch0ESHDdZeocGKz3B3kA2sd2cDeuuDOR3PI8nLe3zK7CoSyUg+BJWbAM1cSXoG
	NzHjwTwDBZZ5IUSj2rVwuRXdD/a5p3Fbh8Nzo/NdkcxeAfhMfcOjIq7BcL0Ww6UEDmGWLC
	sqQIbFCts/GVhXgWnjYbgnB3fpuK+jc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rm3nLdHx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE7F5624EC;
	Wed, 16 Dec 2026 20:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6101F01565;
	Wed, 16 Dec 2026 20:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451466;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rm3nLdHxWMDHqp3s/FVdVk4eUGXIsS4MYVUgOcXMVFdyo+m1DHYFcFDtBn5XhNBve
	 KbNmNNRj4RkWUOsxIptMiI+Kxy33HpMGz0Y3iU8ALLn1uXKM+ZryUW1T+SPJPkxGRn
	 wrqR95UBdaDVeFpk6QvoG3P4IALiQNFxnXOvVDPhF56ohUgOTI59wHCmsS0gcRT+rO
	 Bm2KVizhlc0ZfBIl5T6I627ktTwieYgOplJkHQsYS7Qp5UYK5fgmDogTo/8s7cGUU+
	 23a6qu9zf3cfluKpic5Yevnn0o7UcUi18cKbZOjUZrFsifHyvX0kCwKf3A75cemRWW
	 U+/lqIG3usWBQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:04 +0100
Subject: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1741; i=david@kernel.org;
 h=from:subject:message-id; bh=1aQaJGIG9dm1c+jKsnEPR2XX7b6BVJzbcnW4H+Oh9g0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUfZTnuXLDz2lyeKb73dkz12jljdeCrt3OPdKxj+
 xa3dePBmR2lLAxiHAyyYoosQcH3DV6+XFdb7cbHDDOHlQlkCAMXpwBMRLSJkeF6fhHjkSXqO5+r
 NLjqtcv+m7TgxLfI8u2tMw649SeVyzxm+Gf5ffHCFjtPjquta1+GT8k7wr7HQDdJROrmxOigDIX
 djpwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: n8sutdps8du1dehzfdjxzrpgrrd5npdm
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2A31DA0003
X-HE-Tag: 1797451467-121577
X-HE-Meta: U2FsdGVkX1+eNPgAiFIgFLDn8dWF8o0LIabdpilH1lD3AvaEW5ljnydvsM4XOKwcOuR7/Bj0ZH15Y2n3pZOMpH24BJ/9fdl9nHtVKahoNGX+r4An8w/dH+v+9GqjRc9+TZZt+aTMvUcxbs6tFnZKqTfSNNUH3lzjtfU2+CHd6bPxMpFGhZ5ckM7kGxHo+rucUmCc0yxHTmcOMma8Jpbez9ZkvbyRiSubEOAV2PFEpDINs+a5kopUikoJ9pF/M+4uljo4AntGyp/b0kdoFTxeXUs9V0jgdKGXgCSgtV7oMsF/CVom2tLK4mbJugIysnvNg9I4XAJkfoT/7K8rgAKMEaGghSkhoEDCFz4xqZn1JZMuCLv5DEfvkvF3KoUvfA4B3isGrlAoeACfXakclKJR3chaWZtKxVCZMWFHFgirZULo4D1WG1DQ1V2YZGKK4BIIpu0k/AaecMuQSPAxfnK2PB/PFWHLVGxomVXbC/mziI1e3/Ueq4sd1ZxdUS0QcozBZxVnYIqMXawea2lUML0xhGof4U2a3ANVmGuzPLmTz8hHYyH7RGRvGb5Zv7xBXR+6SU3U8mdRlneArHVAg8eVDw6fopBSQuDIR1jhtgKXqVlCX9WAQXd20G5HopQeOHIuvh2sJvnHog+nHo6TVDZEnVMuyv5vTHut9spsnsZMmoLHDFfcwBJzWOPwCodTRjuzPV2GR9kVK80TUddcAzX4s/2Mwc4BFQuKrOxN1AuX5uDnCI6OAjvJRCole0KpOS3GQw2xHjfg8bjcS3FPsD4XMzyH4A6odgZia9e4X4u26b71/kpLygc5A7IxI+U81X8OGIvDHXVNCviCkH/Gg7Ee2I45SYZ3rPO/awREFZ19QpReVMy4I/JG+bKwz98PZflm/fxWZ1JgfZZy2PAkisRG7pI5h6TWuVo960AceIprRkdPNW3l52GrshRNXh6H/eQRl1pzlp0pbiJzeUPzjBz
 Y+k8v3G1
 FbYFB3P9d2gHuGAHcOh4V4bQuuKzepEuRKZhcRmYCZHjScRh/NqhAWpUR0yDjELIT5cA7WdV0IzMu7lI6+WsZcTB624T/bCzgOAQcR2ngYHrW+usRoa8aHdbeSvRiOnflCp+EZ1y8CaFpmg23Gh+MZ77syWqBkzAF7qKQ4+O8Hs2Ehqm0cbeTAhD0ghE7JsRWufkwkehVCGd5cBNxylJNJsBIfefe5WPca18NardGQKBS3P3NihFUH5BcRYI6qlpFwQconyz0wk9TvT8RvOWPyfXWl74dt5ihl0Q5nk0qCpYQ75agJpL4W4V/ZkUW7A27RRaSK8D9tU+5zSOlECvljGJ7+fU6C3L4CsOgDB9pzCHAZEWerJ0OwkWUvJgIQbyQmbm5mCAsrsljG/MCUdFOhv8A7+oLNdYXfTmy6UhlFWWjRBLUWf5088ygwTajCj4KWxo9h1QdcEmhe/4y/AbgIturd+MMEKkWcCuctItenIBuXhfHuXcwCwaAICJ3ImjIBWm43KKnACygacIbYI/Q4qfwkQlBSR4d34UAP3F23DDzIjUaJHuNrCwprTiRQ/KSg2dsSAQoiEDd/TKKvlQenB+u7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_vma_setup() computes nr_pages from the unaligned start and end,
but then rounds both down to page boundaries.

If "start" is not page aligned, the rounded range can cover one page more
than "nr_pages", and things will start to go south when filling in the
array, as we would write past the end of the caller's src and dst arrays.

All in-tree callers pass page-aligned ranges. Let's make sure nobody in
the future stumbles into that by just rejecting unaligned ranges.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 4f2f9f5576005..07bf84f6a8f38 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
  * without an error.
  *
+ * The start and end of the range in @args must be page aligned.
+ *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
  * src array.  Then lock those pages and unmap them. Once the pages are locked
@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
 	const struct vm_area_struct *vma = args->vma;
 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
 
-	args->start &= PAGE_MASK;
-	args->end &= PAGE_MASK;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
+			 !PAGE_ALIGNED(args->end)))
+		return -EINVAL;
 	if (!vma)
 		return -EINVAL;
 	/* The migrate_vma page walk has no hugetlb support. */

-- 
2.56.1


