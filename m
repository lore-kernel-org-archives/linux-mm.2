Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBF59606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtSYeVUZ
Received: by kanga.kvack.org (Postfix)
	id E94416B05C8; Sat, 19 Dec 2026 08:51:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E44D56B05C9; Sat, 19 Dec 2026 08:51:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0E226B05CA; Sat, 19 Dec 2026 08:51:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6FFD26B05C8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:51:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E338980C16
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:51:24 +0000 (UTC)
X-FDA: 85560869688.17.CC14E34
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	by imf31.hostedemail.com (Postfix) with ESMTP id C34A220005
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:51:22 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TtSYeVUZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.60 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797688283;
	b=1SwB59h76W1cQ05g43RWzt8pVIRoKFn+RZZItDgZkfib0wQOPpeYjzDPxDZ84kYWEN2V2r
	r6W8r865fD8JIdMkhEjeuRB4woM8bEh611q9uXVLQ3l1aVvPyy+TvhBu4C1Sid/KSehBTJ
	Gag5n19B8j71+F/9t/8EyHZEgelc3hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797688283;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Iop2Vzp1s4YWDXxF7+kzSwNxpBnItjS+MvQ59tGMm5I=;
	b=0q4bsLIlDYPSJ7a69xlwe1wSD1lDebY3sSnFVp4sBh05bVKgYtFnCtVKPlBNQYySUCEXss
	v3i2VXVLHc0byA7pvv/WCWI5lEimgGEV1DW0MDEqXATMXcfuZbNz1zg0Bz9nD3/RFlfPMU
	vsO5mCPl5bVxWp9MPnOAN176wosv4cw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TtSYeVUZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.60 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=W56Csj8xLG5X32CCpba5O/5cDk4uDOm93dC6CtBVqmo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797688279; v=1; x=1798293079;
 b=TtSYeVUZEJ/j87YZjEif1j3+O+cnhurbgzCL6N+tB1pQob/2UWsdgvDIybMjR2C+dzT5W2eh
 7z5Sfm4FaoxdQx4sCJcDAT5MBPdirRbcDVP8lo1UE8lf44Q5ZxKTu/V+eMmK0WTA9dvb2S0BQLZ
 OoIqPKhKbV8NYwblbzzTnfx0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 358cd04b818577d7;
	Sat, 19 Dec 2026 13:51:18 +0000
X-Mizu-Trace-ID: 358cd04b818577d7
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in migrate_vma_setup()
Date: Sat, 19 Dec 2026 21:51:07 +0800
Message-ID: <20261219135107.41868-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 97kr5qo353uhq3ehh7d5udj5hpaq9isi
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C34A220005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797688282-18694
X-HE-Meta: U2FsdGVkX183ft7j4vw4VBF/BySjUEIXsm3Qhz/ju3HufD8iRT6P3qV3mqeCLKeqihtUrpwDlcqzWCkk/k6hl4YSFC5UGJvXAeoC25M8wgU6mw8/nZkpjRqnTuaTR+PqwySQMCyuu02fvz+OGvHrG0VRv4jUVQO0mXfwXlOZDs8LKRzr9pk3AZQ+Vrma1VxFhJ8eIDxLyzaaRRSrQQLy3BzEkfHUkVAExfKlsdXWWH+KtLN9izmXcibEwMAm5uLdMj/+nDxT/qZ3yjjDoPLwbsKhV0JE8JSkWYnT593cLUbEbkETyr6dsvaeMWGIw5OSC20PLZmS687pJEtxz9O3x8mhlX3qEHxjD2K/N4kEbFQoWIpinXwsurz0UMywlwEJVNj7uC+bNfd9mvNy84qUhsQ1p52ytsdK+Q6W0agFEyubk/kVXQdiH2+cOLbrcuavYlrGvYd1bTQ+lPziaFFMNbO1fwymyXZkkDggBbaBbA/UUNIcPNErCvalhNVwr+OY6u/DQRPJC9E3kx5LaxvTuQEiErAAdo1HLCfbEzm+r3eCaWKn7h+9gWUTKaSUovvmQlNsig9nBhdeg5jcaBRlumhEcM7pApflVwGiiSwCxoEIq0diH2744Mkfsm4aK6xZ2+nAdaz08brtJ5BLMkDNLyfpM8aG8DuPo84dMAHz16IG9XaDqajx3ncKFWQ9MnHn3tUtjlpbikONqTXYPizLfzbalS+EFwKxK6eHoTqsf+D5BIkn2Pea0WsTyLUJZHekbyiB6cneemYkUS499tigev98BHZiE2OHvm7e6YBeRhJLpEHuSScHpVDoqtHQ8bVmtqN0xLwwsFw5q9TVMZQkeZi0bV1EdG+MOLwvQifbYUGlhVJb6/3RO0uRczDp2Ee/3KOXeCqwUXPXgnD19wU9OvVYkluQKENiaxNxT4407RU0GhmD/bMw5iHYRtBuL79Rupcv03mavPxUcOGiQNg
 H3bbMkf9
 /KNFGkRBZA/7I63aAI2fiSsrZ30bDnb/XjEwdSJtsb0RIiPmHGdjTLSp6oIE2pGYXGPmaCEGyzoH0YdyfoDg6G5eJI5FgPcdDnQxncARB4L2J5n5In+t+MEX96K/mgKbu1isQq7p39kPqwXWwJTGXJ8yO+cnwFwe3dc2OiS1LRLTNsaUtyeTZJBtD34qd8MoCOt6AC0ix44st+fkbysZYSjKBRtEBtQBteCgDV7S0dcFf+DcrtvG5g4fFYhvqvoj+Q3BjSXqx5Ug+p2BDAs7VF36kjdJEBUl/RkDUf58dHVwmkeKVwgJ+FIOXlEFcVi7e5Bq7e6nCENpN07DsIFZlDPj22tfZLSAzyR4dmfHRj2BNVvp3mzbt1zDQDF9I0NHaUeVGscKLY5SW5DUSVHPMbbaqDMNWlCwxgdu9Zur4NARMA3bCTChi7GHQq5K/MOmXg+yc5fDkIBRVPYwxDvmLxiG3sctSGRTyCP7r7EadIKmNc4n5mua2DMjB+yEGaENhL8TLyrXiFdDakVlCW+LjlM9hqSWe+t28BhbC/VyIY+4VdiDbzvg8hWRzuv0owJr4sRnARPLVhzpXuW1cEutATM0egA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:04PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_setup() computes nr_pages from the unaligned start and end,
>but then rounds both down to page boundaries.
>
>If "start" is not page aligned, the rounded range can cover one page more
>than "nr_pages", and things will start to go south when filling in the
>array, as we would write past the end of the caller's src and dst arrays.
>
>All in-tree callers pass page-aligned ranges. Let's make sure nobody in
>the future stumbles into that by just rejecting unaligned ranges.
>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---
> mm/migrate_device.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>index 4f2f9f5576005..07bf84f6a8f38 100644
>--- a/mm/migrate_device.c
>+++ b/mm/migrate_device.c
>@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
>  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
>  * without an error.
>  *
>+ * The start and end of the range in @args must be page aligned.
>+ *
>  * Prepare to migrate a range of memory virtual address range by collecting all
>  * the pages backing each virtual address in the range, saving them inside the
>  * src array.  Then lock those pages and unmap them. Once the pages are locked
>@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
> 	const struct vm_area_struct *vma = args->vma;
> 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
> 
>-	args->start &= PAGE_MASK;
>-	args->end &= PAGE_MASK;
>+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
>+			 !PAGE_ALIGNED(args->end)))
>+		return -EINVAL;

Makes sense to enforce page alignment :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>

