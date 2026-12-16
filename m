Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E168D606A695
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7/6bM+
Received: by kanga.kvack.org (Postfix)
	id A00DF6B0633; Wed, 16 Dec 2026 15:06:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B2256B0635; Wed, 16 Dec 2026 15:06:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 803D56B0636; Wed, 16 Dec 2026 15:06:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6074D6B0633
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:06:42 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ED33C40D21
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:41 +0000 (UTC)
X-FDA: 85550929002.30.9E61710
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2B83120013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xb7/6bM+";
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451600;
	b=26Q6auNlyItskyj71uN1/08SdE+7Di1vRB2AR3uUsZbRjiBsPOe578miMYamBUukvnQIKY
	HgEcDjBLB1KZAYjAy85cSQIWcLGJ3ChNGcViDQ0L0joTcdG4SoZ9C92eEW2268Fry/7EWU
	xt7d8ktvQV9uh1dW1lGruW8JRBbM+DA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451600;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	b=b3ouSLnUWj8j97S9O1182Yt+543WQOCP/g0lzgFKBCnrXSZTvfcG5OWwdO0cFCkxQ8wqee
	ffvC5/+s8rNzbE4B4rsLSEF6hO+zyZHBw9qfi5jfwNOniT6/f+YpeRtiLFMK/M74/fCTMQ
	IjndAjMMozEBwoLuaUzCRmNATNI9WHU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xb7/6bM+";
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66864467A0;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE0D1F0157E;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451599;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xb7/6bM+kTtjM3IyaS3vflUk+qK/pVu//9FETn2MVxFZDsRnR+6c3RbkPqpUVvpLf
	 FYjl1hybR5fvVoeYOfGQ3KE10405+uZYsJ8R29wYHwoJAA/e9QHhguUPmJa1uYHz6t
	 daVXd3cyA/RhZW3/kQUGajrnTzUpa8BGZ6g3Et1OrkFmAD+GSNplYjzJ2bF7JojmbB
	 JrgJj+P0irzWEoEJLkbik1uszeCsf5Thk29S2MXNq5CmVJr0CNWnnop3xnN08ofAPW
	 HMFKvNTaKjF8cDIoecmSARCC9EifwTjyoooM0JpBgY+JVzcj88bO8uaxK2cUGUYuHT
	 tIKaqIDjRUxiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:13 +0100
Subject: [PATCH 13/28] mm/gup: stop populating on a fatal signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=david@kernel.org;
 h=from:subject:message-id; bh=JOetry98sMgA7uiVV7W0QV+N6hmPkzgpz9wzht1mo8I=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVYFytsNeHVnBt7zrbf5lli2LEV/w0LIzeYfIh3f
 H3f/U1+RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpADf5EyPD/h8rRLS8vFLCgnu+
 1FziiO7Jfy77NPjo92kyZcnPIm9sYmR4PWV/6x7btiluU2P9hU58Xiw2n+FS0GfJlal8WYcDxZI
 5AQ==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2B83120013
X-Rspam-User:
X-Stat-Signature: c9ystci7f3rfxy7cm1xw57yccji7tf1g
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451599-492153
X-HE-Meta: U2FsdGVkX18X8eibYlMpfVEpMNa2CWWyMZMo24pBZTPX2nhKh/J9a/Y5B5lJTLVlqRLhBcwh9u97AoiLaeXl+GdkE7S1JIGiEOnBkjyj7ajb0QHP+3/tNeLfQYME2140L6YHn9PQsEal9GElmkpYPoD0fwF++FyJvleKFx7T53O8ZJv102ISW1Uq5ehdF27vKPDJjQfSUZzzJVlYaFYpQPWfSA2xGDmO6VrQNCajJIIs0gjFw4VGu9e8ZxoOvcrwoc47RnlZDXZ3r9z+2wQqfgw9h0tiCkF0dZ5f6VH1hJiT5J2b184KFGdwIhexBQAQz0vhzCXLoCNh8hVpBI2HwX1Hv2CAjXSESs/WB5mQoEvYWXNqeaAI+7EaLDY7hzylBg8tS6hY+HzbFEZBbR0DZuw4Ut7WSRTPby60xh6ohWme1JD+ecXLkRAMsBBOwOte8PFz9nIlvGcEY/Cip+xZ3i6xQZqZOQs9leOAXXFFVwv8bRD6ZAua2P6emIOT+Nvz/x6X3oi3mbbKRWyNS7cyiO9Orfn157BhUy28xaWNrjBFZ4CRCNf7ROV9K7fxrKRox2tIvrq6pl6T3aWUzSvxycf1PBYiXRx/Spz4cV0j8bC6Vi2uqfgYF/ZkAVU3JxRx6TgTf0hVUcZQkMIZjicJqlVlQS3kT7qGC6XBAQcdZlPbHs/VdoL6FbwckOaAj0wl1d0T23mNkLby9v0b5DfJf8JFmw0mRh3sl+DJ9XKD5AaC+GaaYCGhWglZ5i6wowbzVd2Kt3T1CGf7BwMVdXmxgmNia1+xQu4IwQckAngFQ3nARIrH79dQS/iz1V1Vtmk6hBTyZWoZVhjSQ0Bel32FkZgGkflnnSfKMq8IS0SIA7SrW/T8/r1DmTkkI4HCGX6RzvnApHiRWxrf4F+bXwdS0L8p9vZSCIwWc9nSRhsF0fE2AUKF5avMinBPMDXLoTjS4/keRIMS/3kNNfj9Ayc
 ZHq4NE/1
 zAxXyg1pCV9GeFdp9f4BepZGbuLN00rA4D6oQWnP/jX47Sffb/rpAmKN1hycT1Dq4NGCRWBPCLkIAcDlw5WaaE9H+0rSSMqdrwL9kdNS8QjYh1GLxuXLMxJGRcI2+Gcxi+1vbfazLdZCuXvHCaw1OBTlamui9PILbnRlf7F88DhWBF3SbstPo/5sTP2ZsM1v8Jg0Xk4mAUeJn5WrZraLQyQqRP8u/WbulG6/hN4D5geANirV1HkWiviyGpY/n1b07wS5X/Se4iYPsdB3ZfponpNSuIMXtkFOVSOLduyM0bn/zecEGsQxI7vrea+u2uplVm7eUi3FNCkKUCaTMhxb5dINo85/+da72Ff+pDMyROul+GsKbMpcYxDF0oT5p4LDJAzAzg8A+nxCrPAcqvZHncXgTdtjFPS3R7ls5UknHq+t4X+xeRZhTria2YIAPVP24deXYL426amslWCKuJhCDxXri+ejO2t3UiqY06RNqqZ/HttJ+33fgXvl/AreHWHQXo7qj/Sv8dv57gsnTeKfn939m73oe4Y34wLFZNWixU2x1TPsyT7uKia3r8hRiNymNB6tj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mm_populate() ignores errors when populating if ignore_errors is set, and
simply continues processing the next VMA.

That includes -EINTR, which is returned on fatal signals. Consequently, a
killed task continues with all remaining VMAs, getting -EINTR for each of
them.

Let's just stop on -EINTR even when ignoring errors.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index c7fa85a4e71df..39eb0eb01b67e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 */
 		ret = populate_vma_page_range(vma, nstart, nend, &locked);
 		if (ret < 0) {
-			if (ignore_errors) {
+			if (ignore_errors && ret != -EINTR) {
 				ret = 0;
 				continue;	/* continue at next VMA */
 			}

-- 
2.56.1


