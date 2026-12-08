Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB16B606A682
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cnA3rMKb
Received: by kanga.kvack.org (Postfix)
	id F1FD86B00EF; Tue,  8 Dec 2026 08:32:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED0AA6B05B0; Tue,  8 Dec 2026 08:32:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D70DA6B05B1; Tue,  8 Dec 2026 08:32:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B24DB6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:32:38 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C8E99120C40
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:37 +0000 (UTC)
X-FDA: 85520905554.27.A3933F7
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8863340006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:35 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=cnA3rMKb;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf07.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736755;
	b=b833cVcOb4fycEGsmmJrptAXLmVfcKLRTDFidukfBQdYXcoltOv7hR5sfzeGSwFsui0wgr
	w7RJpZKAVmjaXinZ7rmGJ9RAb7hPf+UvjZg9+W/T5P7Z/dJTOyvVsu25RMOHI/CxVlW/2h
	QA+wWVSYgKVtqOuBzPQz3nHWWftbD8I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Vr1SNbszfPjnMqtZtaAjve4JsNcigYYU1a6qXlaFSf8=;
	b=qdxXM1AqRijZ38Wt3njRRf+d8QL3AdjyOrAT9DouJMxedh2ZvNx/ipYDZm4Nm+I0ZIUdMG
	CWsvxD5a6VxKDQ16mgQ6eGvgW3QTPytKpVmxmgjoBz4bmOxwMAeB+OVXUhnWPhEvq1A6Sv
	YIRk/QBYZxANxNt0RFFfagl/JHR5TfA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=cnA3rMKb;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf07.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUCnb996611;
	Tue, 8 Dec 2026 13:32:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Vr1SNbszfPjnMqtZtaAjve4JsNcigYYU1a6qXlaFS
	f8=; b=cnA3rMKb6++Q9SF1wBzSceu/nMLigo2sAOshsvODGSYWy3dCZKMgrdrQh
	vKuCj04+gO8Xb4/UDPUJpx4n1rCwwlHt9uohH+ANutDphBLQF/TWj/dJGYyXtQQj
	bBjsRDwi/8ZEjk11S5sTNM+COfQg90yISCno/H7n9dmYo9fOslHxGHsBRiW42I4X
	fYC6+ss0BCDloDEfw4Vf0q04UFz6qleLEQISx+vs6jDb79eUoRpCMVU0yJqfSQs3
	lhR9zIDg7ClairnNX1dcWZUAb2FR4yLFWlVqg0QTKYCkK0iXjRFMmmc+TnPraomL
	rca5+jfY93tn+4NSYBwnNAwfFAS+g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436bxn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYKO13008353;
	Tue, 8 Dec 2026 13:32:23 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2avx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWMQB26214982
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:22 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A69315805A;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15F3D58056;
	Tue,  8 Dec 2026 13:32:20 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:19 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks / re-enable HVO on s390
Date: Tue,  8 Dec 2026 14:32:16 +0100
Message-ID: <20261208133219.1559914-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX/GFoL4dWkEwo
 lIvyeTDfXjAaWDocBKRIwYKkXPeWS6aWuNXtvoH+tdy26d9ayyshuNTFE6k1b2DHmSPwgdoLUvM
 SW+620elThRVu0XK/QL/JXEKX6+4tHIw4YfGWX6jp5jgYQmVuMD8w71yFynUtilcz7Y3UVRHgms
 U459df2ULg/zeKCceCavHzQmQxll1R36lK+3KLkw1R0dGFnRwj7RMbP9Krszl0+7Q3c4R/RAya1
 /BUsv3xvNU3BtF2yzg+Wil+UcZbxFe/+WRm1GXTrrFpvJ5Lzr8HnKY4KBIf8C9cojw5hIqpwJXH
 Ie+8NYbHN/Wwbk9Sh6BK6KLeXdlNq6WyOX3PY2GvnZH+XmL9asgHqBzwPxdKIatS9F2WLz5LR59
 p2CXYNmXMijlJRf4eVzI5TFkltkOSD/8dXwCT8dLYg5m1ZL9YT2d54N4vp8rJYS0oOcakHQeanv
 ZC/NPl6Dw5sBYrRsTvw==
X-Proofpoint-GUID: w4cF2o71v9tDsV38-rtTz8BI1OXv1bRI
X-Proofpoint-ORIG-GUID: w4cF2o71v9tDsV38-rtTz8BI1OXv1bRI
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1806e8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=BryWUQZQVuIa8PQzEaEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXw0ux54QbkPXA
 f/nS78z4KHSIxG3/QFYTG8ZDA4fGWy62SSRCXBauJl3dzfGBggaaedyOESraASWMUiqUWbSsunj
 3MdAH7b6BL6bOzhDVKcHhzZ2En/UoMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046
X-Stat-Signature: souhhjkhk6sw79qbw4899ukmeieo7j51
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8863340006
X-HE-Tag: 1796736755-28855
X-HE-Meta: U2FsdGVkX18JR2fpw7upNh+ikjtp7kPYz8KMB2LRjoyUMcP03EzAAoFO+KAsqgeiLAb2AibNFjkUUyjIshvqWOM5qPmCeTzuZN5fmYLsg16N3xKr9YcDUIWFfglw9JoCxoRAChdrXkQ+bLQ7os55el5BSpzU9t5Gmrl+VLX10CHKOgy0Jz8crRLqWp3a72Tb0ywpB2/roYbbPtONIVKtSPaaDBjcd/NNYrhVcgUa2+mG+SNSP3UWQ9upXwI2Kdl4bYF5pnHHVphvl3cmYYGIMx1HtXtwiYgsux0aHPHAvSKwhuJxJ9skJKh9B8RsA/SUMxopU8j5WqCEND9txagDuU5JTL06wed14qjPhJUtBna6bc6oXvXilse9fWBelO9tyxmZShPdzN61kfJyJ9ZZd+YRgVh2tGNLLIXSRjkr9cqPsBZ4aPQINai2zrQiPEaOh91X00k9x+VCjIhv6z2KMmy7mOFOSgOyP0djbOewwS+CgGcF2kHD7Uc84dpGfLaNXn3oJneTcrXqW3Uf75Ti6PUB8UTe+c5QnLZrBSCkgED7NQLQoLoNEod7ESrhzzXgLI/+VN+aSHChKH8Q3zj6Iefegrho+JyuDfizjzHn/zkgbJEcF6k/9z00j7rEJKJaG1gqUvjY+lreaq1Y6CBNjwPvD67jvRskVL5IBnoQXEgRJGdUFxW+0VTqvulYBmtOf1V3izm0K8vQvUdrCixpsIm9s5WWZG0yzVaT3kvqqlcNqqwZ9Hl83JZQNJlN2kRuX4s/rVgVNLkRm8Yes1fAYcqZRXe9hcVkgtcC3E/GFKVBJ+TB0wnDaQp/eKJVa8ZIRaIrWE10b7k/g2LNAJlsn1kkFVfU9z9ZGs8fdOutntL0KXcUA/sqkOGAwqYJi1JSxf7GlspdfRVnC+TgX5TKgzbirqS3EE4eZ3hjpbrKk8SQVGLrNEZES++8Y/XR/Oqtx0vRmdDnU7vYWWLwBPS
 3Jg17oY/
 gqFemhtwEfhQv4oEyyLTp9jeNvj4f0ILMyRlLKqG/ywLOv2OA2hJmGsTo3xTjOzUraPZ9Ecn+Tl1S0seMmUtN1JFPd+PYaf9Hx9yHWk9pWY3bOqk8kJWILgq58eLKVqfZ16i5jQ3u+OAMAAAe309w5WdB0juzBYGQasN2Qv5y2h4QxC1gcAvhqmpiohfCw2Pb5cahwqU7if+E6GfcXDRZFxRWVRn2Efztit0RcCxvUBVpkLF8STSZGWySEWZT/1Lnd7xK8wrI5QcZ0zXwcMWFX3P2DhMvCGNN+BFA9BKQlfnbLtTHwUuvkVl9aCL17GREKNZVhJtzsGfFTYqr7OyvegHJIEIrgVLzBV8AwoNlWqbL0gdar6WhnxWDnD3lf5qCa2bej5+Ohgi1DF+dmdVBUJKtwMSA3KHr0+gP+ITGDS0lyWkV+piu09sIy7VxeLpAUTDmlGa6wzGyflOGfpCyvmHF+XDRI2hyulh8uq91pRhaOmeYL+DBY4mI/zkQmVdLW7o2Tra2S3lz4b/RgK/i8Ij5XYavn2Go46auyXxcJPoO/dx3HrFRnx7fS/2ctEaTRvMQJBKXAsd9UXiNT5dyIwkcqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
HVO code performs live valid-to-valid kernel page table entry replacements
using plain stores via pmd_populate_kernel() and set_pte_at().

On s390, modifying a live valid translation entry directly into another
valid entry via plain stores violates architecture rules and leads to
stale TLB entries, translation errors, and crashes.

This series introduces overridable architecture hooks for live page table
replacements in the generic HVO code, reuses the existing set_memory()
primitives for s390 kernel page table updates, and re-enables HVO.

Side note: the second patch is identical (except for context diff) to
[1], since it is also required for other page table updates in kernel
address space.

[1] https://lore.kernel.org/linux-s390/20261207150127.1701117-11-hca@linux.ibm.com/

Thanks,
Heiko

Heiko Carstens (3):
  mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements
  s390/pageattr: Add helpers to replace kernel page table entries
  s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

 arch/s390/Kconfig               |  1 +
 arch/s390/include/asm/pgtable.h | 40 +++++++++++++++++++++++++++++++++
 arch/s390/mm/pageattr.c         | 34 ++++++++++++++++++----------
 include/linux/pgtable.h         | 16 +++++++++++++
 mm/hugetlb_vmemmap.c            |  6 ++---
 5 files changed, 82 insertions(+), 15 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
--
2.53.0

