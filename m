Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61466606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e3jMHs8o
Received: by kanga.kvack.org (Postfix)
	id 5F3F06B05B9; Tue, 15 Dec 2026 05:30:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CBA96B05BA; Tue, 15 Dec 2026 05:30:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50A426B05BB; Tue, 15 Dec 2026 05:30:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1BD826B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A482F140655
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:44 +0000 (UTC)
X-FDA: 85545848808.17.E256C66
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	by imf06.hostedemail.com (Postfix) with ESMTP id 88DE0180014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:42 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=e3jMHs8o;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330642;
	b=vOcH6czvCEPhfkzm3I47dInAu1NQObCvBUTVSQFOWnKDiK3C0PfDq/hKQnsqG+HtoNKH6q
	oKIU3zksV0MSmpyD5gJZOVnacrMG2Kg0FMPTD3U/TqNO5wJs+6sDSSliMQk2tttpWYGzlz
	yMWoWCbpStj5Dw6flqxglibdV+I4M2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bbBUWyzBME80CqICLHE+NSUtqOb//rkseijNf0ho5VI=;
	b=T1Mqq3/IrlEWS7boL8u+TTmLoLuut22G/CKYjiJxk1MqTWfimk7CN7OOTR6CiJfRcVwlic
	MWS0BXZk88Le39fDlrVrgpv6QHAr8jZuF9tjb1Mty0HNH7wK0UklzE8EonlaD+iCOvxy5/
	hQeqlQwiE0sR5Gmf1/1wbfGrH753jyM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=e3jMHs8o;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=/IDlpU36lyJT95bX+RgLqcebJW+dRX0oMu+R6gpXmhQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330641; v=1; x=1797935441;
 b=e3jMHs8o1e5M/pFXquf/z3SUmHeTRYSLCaXsoAnoowaZaRSeaWH8HL1Bp7iXhWCrQ8ACeam2
 7nb8Csb5YaVI21+vzi5h4D8NImzI94PAoPkm386/bVst2ynEgEswhdMlNNhDguJmJvATGxx2Vxc
 grRn/10ah4U3+XtZjQ0BH5Uw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 45e68bae0576a9c0;
	Tue, 15 Dec 2026 10:30:38 +0000
X-Mizu-Trace-ID: 45e68bae0576a9c0
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:39 +0800
Subject: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=1977;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=gPRe4z7KAudLuvh51LycXjlNsi7gOuuJ/gWFo2tEZ54=;
 b=IBYo14jhzIH+LjuWmRoqRDEKoPZTDIEMvUygNKn/f/zNtYs6hJFtFOg0xaSdABEt4M747/Cmg
 qbROWmtC0lxDdEkFDKS+Kz4Md21/PlxPKpnqYdeTUjuAorve7YiFTdh
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xo848k3gio1ryha7yys3jsj7b81qdfh8
X-Rspamd-Queue-Id: 88DE0180014
X-HE-Tag: 1797330642-24017
X-HE-Meta: U2FsdGVkX1+oVkOmpT5DtJ6YqVJUOFKSxq/yCzIdSHIlFxoO47dYTmircew23/PQPYrJz6CP3lbEoV7OaThhgpLiqMMUslmj19E/2iGyBh/SE9Vze9C91rE5Z04FWCT1AdU7UKLDc8DlPmp4/OMDxxZDPEZSeSfBFhoaNmdCCV7vvLgCwHjQtQ2dngcqshTQqyFG/wFQBOHsQlemmGXh2TL7mfgN1j6wiD5itoussLFpqaHKXupp9snxjp0W8Veb3bx6uX1JVUc0afLbC2rAlhXRCixZiTEP6/FUG9ol9jAXnRKNttfUOe+Ek4fftxkN0EwXYD0yfItSEOH+MeO996sP/8J1acY9nRoa40is0jZprjvRu4RbXCPLgKzTSCPg/E6EOEX2t524Xj9ugkFpmsvRzSWpynajj5qzMQRjO+NIdt2PuMscG7hXmueHdF2SlI1GA5RBhmoV5HwTxcKbnf24c1mCQ+288Fd4OOu4d85B+rGeCVPShLhO2mRG1gM0ZC32p0yr3ylQ65vrc1BrcTIpl7LLPpz7uUXL6S4F4Q76rhBR2Beiulmy6WOfXzFd0ZmntN3GRs9Zb460CAdZKuYFuMsO+PO5Z9+c+V8Gjv6Ps2q9ZsRNgeVLqF58LtZidq5Q8BV5wEyjfAB8+fxvoW66+FXWHTT1QKWXMYGVgGmfYZyfjrj4nA7v/k000PKv9XTVFrM3dZgekDG6QNVxCLCxVbnIvI70j4KoOhGxp9+t+PFID6ENnnxmMi4SegaoC86RodLVGOHU5H1rYMPAjZSqBYfSiUXuNZlAn2m1EW+QtJVnsx3aspIuUIKhcoSv1PFXpLth5gtJYQeFzPDzV2VpV+irNruRgUUGGnOtHKGSi7902LrC/zy/chPaZfeYsmw//ZoheXm99YdY2zBbRpJMthex1GPl4hzuZb6h3/RHIdylz1sfn14aIqUz6DFLLJOF3JmvNP1clVoGOdd
 /uubaMm4
 kWcXuIU27cuWLFWshceDBYs5woWDKe1LGJUQIRcxmchY3wQy7RRm/SzC2HUm6i6usIzpNKYo2JDFZvK7iBw2qCg9EGEofKX7o/aetuajr++LU0qKPUlk/UO+wucmEcU9NQPd+M9QpnnWHXkWBdFPXMBu3NHzlFOZ8CAn3CBCsEPDGUHiImFyty1XAURX2OWTGJv2rjEy+2/zigqHABTNjOzP/GbdRLINWoj8Vv4wfbMVFwQp2rAbcUAOGr69xQyYB1MYS2oMaYJWGUKWgnsZrgP5SYAN5qSV8HBzlmrpD0UeLlIu5cdRzyyZud2pFp2EfB0JcB+h8Pk5JZp530bA6j+Azi/tHcIUaR0Yq6EprMCnYaGmkLHQ20E2nC+WIkx1Xao0EfJzJ1HeE026G7t9jmEXFQR3TBbxkpsZkDAeTs8ojPwPPNmOtORPcRtLWd1PpIasiRy+Jrc0YNeSB4U1SvA2KmBHZWdLCADCGKDBlBw4itLE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

When the mm has no owner, hugetlb_cgroup_from_mm() returns NULL and
__hugetlb_cgroup_charge_cgroup() fails with -ENOMEM.
mm_update_next_owner() clears mm->owner when the owner exits or execs
and no other task can take over the mm. The mm_struct can still outlive
its owner because other references keep it alive: iommufd records the mm
that set up an IOMMU_IOAS_MAP_FILE mapping in iopt_pages->source_mm,
held with mmgrab(), and passes it to the allocation when a kernel thread
populates the mapping. The mapping can outlive the process that created
it, for example when that process exits after the iommufd and mdev fds
were inherited or passed to another process, or when it execs with those
fds still open, leaving source_mm without an owner.

For such a mapping, the charge would fail with -ENOMEM even though the
mapping can still be used. Fall back to root_h_cgroup for the hugetlb
cgroup charge, and drop the now unreachable NULL check in
__hugetlb_cgroup_charge_cgroup().

Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb_cgroup.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad41757..51a62f4c4f09 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
 	if (mm)
 		task = rcu_dereference(mm->owner);
 #endif
-	return task ? hugetlb_cgroup_from_task(task) : NULL;
+	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
 }
 
 static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
@@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 again:
 	rcu_read_lock();
 	h_cg = hugetlb_cgroup_from_mm(mm);
-	if (!h_cg) {
-		rcu_read_unlock();
-		ret = -ENOMEM;
-		goto done;
-	}
 	if (!css_tryget(&h_cg->css)) {
 		rcu_read_unlock();
 		goto again;

-- 
2.54.0


