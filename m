Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D53A606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VkjrhPGv
Received: by kanga.kvack.org (Postfix)
	id 208C66B07BD; Thu, 10 Dec 2026 06:56:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DFB46B07BE; Thu, 10 Dec 2026 06:56:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F6506B07BF; Thu, 10 Dec 2026 06:56:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D6DC16B07BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 681B5406BE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:39 +0000 (UTC)
X-FDA: 85527921318.28.C67A48E
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf27.hostedemail.com (Postfix) with ESMTP id 20F8840013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=VkjrhPGv;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903797;
	b=pimvR0pFaBtvdGqnq5Fg/UTAzIJReNV6f4F0KgATJnjdp4aMs4g+9FzW1+3sJ/qa6nNgkt
	MEns7DYMvthaQZS61iyHEa0QUK0wW1S+5HOEWFkKRt5aFQOlssZWurCzATcog1eShCgoqt
	UjyxABQRgrT4en7+r5UgmPaxy3PiLFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xwGVrGvlvrD1hyii79zIjarZl1KN2UfNqKBAF9yAhH8=;
	b=8r05eEihLytfSIDEE8mUFczVUI0uQmcWAyd0Q47QZYZmandVB+x3giz6vehh1Jvg3d0kD/
	0oZkKCCZeDNg+n/OHfuZRZ/iPI3ssPmxdV/Bq0mr5gnxFszzgA1NFW0ZI7ni2NNFc/E18H
	UjSk7ahwF2gVOLAjJClr6XK6EsMh3pM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=VkjrhPGv;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ne6oX1051836;
	Thu, 10 Dec 2026 11:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=xwGVrGvlvrD1hyii79zIjarZl1KN2UfNqKBAF9yAh
	H8=; b=VkjrhPGvuNAQggI9OIh16i6GE6GaZkJkO7LxMwLVVApddrS6uFx4hzrgu
	YKi9SL/TfigRggB1I1AkGlDHHXZWVgNwpJzu1t6cA5qOBEaN8C0+VziIG/rFSZw7
	Z7DntwkDCELOiPIiGILAG/oekoeojgJQZNMo878K9a4InS85VAMq/hyvxh9+Enyv
	+5RgdY8AxqhXGIISqItz4kRuF8vz6UOT1cO4viut097sqbUVifcU+Nbd3Vxqo8/1
	+QHtQuXjZdHdDORYYiMHHQaFd7M1hxeU2QN+59wEg/c6QJAAbMrrQcbJ1mQA0hos
	sHP0xPZr3cTaKDAC96CZfW9rqbStQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43h301-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:19 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnhfc2877009;
	Thu, 10 Dec 2026 11:56:18 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxg5md-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:18 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuHpN8389184
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:17 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6A2A65805A;
	Thu, 10 Dec 2026 11:56:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E9D35805F;
	Thu, 10 Dec 2026 11:56:14 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:14 +0000 (GMT)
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
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks and re-enable HVO on s390
Date: Thu, 10 Dec 2026 12:56:06 +0100
Message-ID: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX+Pd4FrZOSw1G
 GQNKl83mCssRJVdHdV0w8513Nn/ZOZh62656huvyL7orHMNi0R7qNDlgQStxMnH97+rTF9g1Ao0
 9HDj9Bf9wm6h+wKFvnE8+vA5SyppcznQ2un81q1/mrqUmM4rARaiHyaZWENV4Ti+RgVlK3xMFCG
 rso3VUpLVdQJYX4HvCru2bYLjAAYVW5GKlIT/z7pyaTfIg+3jn9XKN0PHJYyQ3fAzgMZCTcU/Ee
 XX8j5EU2MJOHwCl2aLm9rp4YR0r74Dz/4ya92XmxBnAJoO9fYoExW3l+Ik0QjeD3eZqGc3qsGY9
 SRUvsNo9w9CPwSm5xi8j3r+nAceH5E/TYfZkWMZwj2M4XIdgEyIeffJ5GkT4ymAK9JzmNYupMcW
 Qa1j58+TJ4psj7Pt9qhQzxgbGsJXEBcxT/HQYx/vh3HOjKC1XUv9FGdF93Nmd2Q98yK0XtTJcKG
 vXTL/rvuktbQwKnrH7w==
X-Proofpoint-GUID: 9b83H1RBwEzRaxioDgBDRSoYNQCHHLeM
X-Proofpoint-ORIG-GUID: 9b83H1RBwEzRaxioDgBDRSoYNQCHHLeM
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a9363 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=968KyxNXAAAA:8
 a=77nG_YZu6DKSzoIOkMMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX80fkF5iQEzw2
 TKM+6Z8KlSP1PFVRhsSlIgUy5Gd2rEvLM8wTQRHJp756u8EyOqxVl3ZyMH3uTMVyhJ0k+G6Icun
 SeFbeHpFcQGkfO+7pfsjSftNY/hMPvU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Stat-Signature: 49uq667amqjncdsds6s549o444ozdruk
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 20F8840013
X-Rspamd-Server: rspam01
X-HE-Tag: 1796903796-301237
X-HE-Meta: U2FsdGVkX19qjVOiIyHxf0DE1Z9G5rvjzgqx/Gm/GT6vCamw3jvQhBehd1lJMufjJpqMx1W7Ts0+ZqtYEiDhpa3DFDQ2pntFghHp2W7yMiOGT+yDnjyRse0KfowklSEfDx6WIiqV3Fri8U7/9xqA+z2/qxARtYqQBuyLzuu6zgV00hIowcl0yzNpNov60gwE4arYcy9M2t2wo8sPyuBLdla51zKbWK8NiTNBUrjF7Ab+1GKtOKtoNUj6+uMWUQaTLkOxXrkBX4QpTCDI162ld+J6u4Oi7gyethYFB9Qtvq+K2XIrPoxSnsW3gCNUOXNhpHAGmojpbjhc3k+nr0FVXfMzxKb3UtPlFZwh8elbZ7xpA4lIkEaIH4cu9iSanLucp43G3adzYDVbLBfH5JA0DXe7uhQuuq44YxMtudV9RuSCx8FD8i6uVYju6nw0AcUK3CJpSYlgN51dDERG0lonwxlLi2fi/YXjj9GYEahjjksKwXTKJiEBHCY5WPyH4e7lp5qA/7PC2flS3pPz1GTlg6LEvzo8hsrgU7tt3RuKoC2vhDlpOVhwO1MPC6BAUroynpQdyaSu6ro6mgjF5djvVV8edEmwMoKWteQD2JC7MCmIVGTLNQ3dpwNST3C5fFZdWaB7PeKpzXMbGZs2VwoFTbR3FEC5oNhnjI+TokPesc2H/3B5/MxtfI/7LrCpDR+m/uIeeDZx71IjVaArEDgxBDOqPi9C637KEI6NeqlHuZdYGVc2B/J+B2/+jFz+IKNg5154DqMcVMiObpRg+enohCi0QlvtuxrevssZDiEdyUNoKOu7T6VaQo2MNqiNJDHu8ynW6ktkiSAXgpLDTleOmineHNHfvkYNwkQtg87uS1Lf2+laHCC1w1QFTSe5vxCfN1/9JHtMLyvPUbteNvaWfmKKryedufK25/VDgp5xbr/GfUegiVQfi1OfcRb4fMVyncD+Chwt4NVRR1thIq4
 8fQQ0Z8L
 CwFYsiTjrj2sMB9ZZ//buABhIEORGBcRWISz2tgJTcIBaKwGU4Wia0YoPJumNsAf0t5R4F3nRTlffaJGuui08t+F6ah37+3tCx46mRmzX/U0SyOnEFBso6M+h+BO95fI//hgxUR2/woieYufCK9x7Cvho9cVnGKko1RegQf0IqFncVJU6mQ3aKYGTPm5LN/Zj/1hDhu7n2+WBz3xOBUcPWe5SgDBkBmaNU8HVZ37hTAQvYfO8hCU49Ich2DXCHC5yzTaQV/mpSwmuN56iySwAXMgYqbfQXdC8ZU5hkMI+jnX0xNSCDnUbTmLtXEaVCimhb7Y+GCCV1zoQglwHYRVM8H/0Il34ROPuwUzf8JiU0yb4MXizWPL67VLDSAmdvSEXoLpzVws8h0sip70OZv2d7evv2xRqpQNVYiGQPFyghaojXF7rqliDvWqGvpl13SI7Dv737NpmgjGG9fVPReMEijTCsCqgQckVFqFGEU27Wlrk51SSQuRpNPRBWXmOTf+NC7pXDtgG6qVIPHIE1JKOaEPgtu2+KBYD75YfJRwbdBB+h8UGhQwjAq9SDjyfGotFam2fYRGng3tFvpKbrsH7ohh4Sg72yS4T4pdHqGvp4EtPDFM=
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

This series introduces overridable hooks for live page table replacements
in the generic HVO code, reuses the existing set_memory() primitives for
s390 kernel page table updates, and re-enables HVO.

Patches 1-4 are from Muchun Song [2] (many thanks!). They make the
generic early page-table paths honor architecture-specific allocation
orders and initialization, and convert s390 to the generic vmemmap
population path. They are a prerequisite for HVO on s390.

Patch 5 adds the vmemmap_update_pte() and vmemmap_update_pmd() hooks
to mm/hugetlb_vmemmap.c, patch 6 adds s390 helpers, and patch 7
re-enables HVO.

Side note: patch 6 is identical (except for context diff) to [1], since
it is also required for other page table updates in kernel address
space.

Tested with 1M and 2G hugetlb pages, including boot-time cases, using
mm selftests. Everything seems to work as expected.
/sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
mappings.

The series is based on mm/mm-new.

Changes since v1 [3]:
- Rebased on top of Muchun Song's series (patches 1-4), which converts
  s390 to the generic vmemmap population code.
- mm/hugetlb_vmemmap: (patch 5, feedback from Muchun Song)
  - Rename arch_vmemmap_replace_pte()/arch_vmemmap_replace_pmd() to
    vmemmap_update_pte()/vmemmap_update_pmd() and drop the "arch" prefix.
  - Turn the macros into inline helpers and drop the mm argument.
  - Move the default definitions from include/linux/pgtable.h to
    mm/hugetlb_vmemmap.c.
  - Rewrite comments and add one for the PMD variant.

[1] https://lore.kernel.org/all/20261207150127.1701117-11-hca@linux.ibm.com/
[2] https://lore.kernel.org/all/20261210055409.21985-1-songmuchun@bytedance.com
[3] https://lore.kernel.org/all/20261208133219.1559914-1-hca@linux.ibm.com/

Thanks,
Heiko

Heiko Carstens (3):
  mm/hugetlb_vmemmap: add hooks for live kernel page table replacements
  s390/pageattr: Add helpers to replace kernel page table entries
  s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

Muchun Song (4):
  mm: make page-table allocation orders generally available
  mm/sparse-vmemmap: honor page-table allocation orders
  mm/kasan: honor page-table allocation orders
  s390/vmemmap: Use the generic vmemmap population

 arch/s390/Kconfig               |   1 +
 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  78 ++++++++++++++++++++++
 arch/s390/mm/pageattr.c         |  34 ++++++----
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 include/asm-generic/pgalloc.h   |  11 +---
 include/linux/pgtable.h         |  24 +++++++
 mm/hugetlb_vmemmap.c            |  34 ++++++++--
 mm/kasan/init.c                 |  13 ++--
 mm/sparse-vmemmap.c             |  18 ++---
 10 files changed, 225 insertions(+), 108 deletions(-)


base-commit: bc42ae8d280c910250cca7ce7b55101adaf6ef27
-- 
2.53.0

