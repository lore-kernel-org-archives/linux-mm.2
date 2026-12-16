Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50D29606A68F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7
Received: by kanga.kvack.org (Postfix)
	id 729E06B064F; Wed, 16 Dec 2026 15:10:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D3DD6B0651; Wed, 16 Dec 2026 15:10:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C3C96B0652; Wed, 16 Dec 2026 15:10:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E7EFD6B064F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:10:16 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 76A22C09E2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:10:16 +0000 (UTC)
X-FDA: 85550938032.01.F51070D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id BF8BD180006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ALtIXTb7;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451814;
	b=shrnwI6N9+b1+V2XDgxoN6mlPJCTyQolADZAswvSd5xTndlibxSeTRZQjt0ArYlopLes3L
	iDLd6oE19QI+4S9ezIpoe4ogsAu0AfwbUbJe3dhZncS9VDl2Pjx7DJuVsbT4qkOjb5QgP4
	okVyDxs9kOUfvexhIrjCH/FTn3FbbQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	b=BVjVLv/795UgOVlw9tR2dLXohnwz92uZcFA6key0lc2sy9tQt7eCWQi3ml/DxzCjdmNb8O
	GQQdK63X4ER0GFXH/gktcHMz7DBBklBavOCP1sIzE3gpnedNxE30uIWxPMSUPgqVdahS3e
	OIJTWtVEb0AvcBsFkJqKMBTn3rCYHlI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ALtIXTb7;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57F7D61F6C;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C251F01567;
	Wed, 16 Dec 2026 20:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451814;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ALtIXTb7CBVIjru8yOBd1A9J9gWfAZb+F8EG//qM7SX+h1G/NQmiHPFTHSHlOs3My
	 BgaqSLUeCVAtu7s/+5cw9hQ5UCJ/9HaBIwxzwslGdlA/c5asrBTfYHWx6lj1CmyFN+
	 hljoEiRxhtA6RNx+kgiZpodv6zEybnqyfpzHpcvpIhggv0xWFZZwzXwzKAhsOiof48
	 CU8BWe1dkQ4H5swIgqpb+qbMI5u0EorSdCrYiJqsToKRcsTGdnKSVRhfoVTrt8f8bM
	 /ABkmX5h/dWCJLHWSafMoebAREuCOJ8v7sYpSdg2EHZjg4VzeWpSABmyKqHytAHNAD
	 ecoO3nQSHfUbw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:27 +0100
Subject: [PATCH 27/28] mm/migrate: reject move_pages() of more than INT_MAX
 pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233; i=david@kernel.org;
 h=from:subject:message-id; bh=TDuwN7RH+3JMIGzSLzzuHn9x77Ng7G0G82Udx5JTAf0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVtbY5atnyv6IxjhWsvsaV/Ng1ZpuTwq2dlyDJxJ
 YMrjNaeHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykfz7D/3DW1oqkhQa65j8q
 PBquLTa8u1A66xQXa4qz51nzcgubbYwMF6/pna60bXhyo+rW4gyBiVWhxprvdRYHfTj3+O+puV8
 f8wMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BF8BD180006
X-Rspam-User:
X-Stat-Signature: 141itiqpi6cwi7iou7bqt44ypy4gudob
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451814-759552
X-HE-Meta: U2FsdGVkX18gVwJwU6OITXlqCfEIxob4GKSFRzUYq/zaJPVKIfFi6+S1BsYcd1n/mu9I1RLa6KqKN4CcUWbdmPJiU7vlEjvhXDrP6ftVJTq7jUFlXQm8hVfymAXR8KKknrrqVIyGCDQicOXliKwThGSDdJNLTUZNUbj9KO1qbuOoxCr5gEELm14FJ5ZzwnOQu4AAc4wKzMDKkHLdX/C8ntmC2lnYyHgIpWmZalwWXutzaskFzGOD7k3CynRJpN/GF9jlqNiF2Sx5i+zGS79H/XuRaWqqlbS5SRr1FoTvoyDz28ruyKzJJH7E9b5tawl1oNO1P1Gjj/0moLDylRElWJQ8Z/FkUZjCpGo+TkjGlRpw1N5To+vQi0YrXrIfweGJi0CYNCIExUJ11vMMp+scT5VHs2Psx3KW1EMQyMrggjsTbzlEIMYbBTqt02oZG5WJxb1c19RTBc8RqCLKBRTnjupyuC2hwHxxdAxwDa4yO5A1GDBiscfdGTjLUf57T0A6zKvq+8C+SnQ/CsGAJ5AJM58f7AkFwu8XugyC/TwO4sPnkAkOIJczAcq1/xyMg8u1uTGds6TYXRmxwM2OL6TUf1mrataYihBAXTGU+F7gA4fOKkZpjBk2/gpr1ScPWgAgPzfW5LyanAzFKxG4hftC8eeYM2BP/Y7fdmPB1NrRL1rQHrEUVTVzRFY2QbYKCXf41wbyf7yW0Erxbf7UnCkZIT+xAlmDELgAJN/mbYaF9KbkFI2g2M/EVcRicj2WU8QoeCaxWL7Nc2Uf10DyiMdZJ7kk2LxMsbZO08LWXckLKKedb04pdVSqo4/kBeCgTY39PxsLtA8JdC2HlGDFptaN/dXFhdO1Gi0im0yQMwKo5mzuO1KcK5UIQmuSkPgRBjcTJbb7AlEuWMlR6uOUPHp4YgnUAktOPU+lpurMNtoNlFIHfppoAgEq2Xvr9Riqex3gq00qLfpqYzfLTGCetUc
 b1urEasx
 lx63dY9wESy7fpwDbCYAq6yYTzW1AVxn4VNCmNzbOpSXs0GLTXdimFx6akkA4zYzQwkdvUZJ5vkp62sQXQf0oZbyoIOTs/u4BqsWEJzQ85MQr4tGoUYnZBvnLxY88jmzNMhVNFm3ckHz2VVBiCUzjMHbmzu6QvUSKo598HYjLaZ7vd3/KjQZIzj9sHEHySNxpxYkQHBj4KVUIHCOAMdlufiaD9Ze/GWReP4fthLp4UBvHRtPtBTpRjKpvgj0qlMF/bPesWouYzOsgDFjfnxGMT4AVJcRyeA0d1e4XQvzErhZS5xKlZLJmbNdFZaluzBGFzdhkQ3ZMICZWAGVF1q6VoKjst0aE8NQnKZGQZ/uw8o2Xst4dMkFckXWzzpU4RbqH2gjlrHLEOVfYwZ9n3cwcAmwZaAigRvVeGFOqDp6jlN1M8IiSDpZJa49aahKQ9UhKTRXjFugOcgDimYM9u2vZXVJyu/oxaEGt+TmFQxmB7QbjM26gaokyPISDVFIcVzea75fyAIH7Pzg0vsDHqBR9Iv5gfNZmp6arqChH9CmtMFLnfUmy5GuALGeaYkvPXe+C+Kmf3XIOLVeJnzdyuXw/fGRY4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
int for the page indices and for the number of non-migrated pages.

However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
move_pages(2) can return bogus values without updating the status array.

As we only access user memory through get_user() and put_user(), this
only causes trouble for the caller.

Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
pages, as documented in the man page.

This has low urgency, as it requires an absurd nr_pages. No need to CC
stable.

Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced352..0c6dd7ddad721 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2729,6 +2729,9 @@ static int kernel_move_pages(pid_t pid, unsigned long nr_pages,
 	if ((flags & MPOL_MF_MOVE_ALL) && !capable(CAP_SYS_NICE))
 		return -EPERM;
 
+	if (nodes && nr_pages > INT_MAX)
+		return -E2BIG;
+
 	mm = find_mm_struct(pid, &task_nodes);
 	if (IS_ERR(mm))
 		return PTR_ERR(mm);

-- 
2.56.1


