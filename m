Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCB9A606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r5KgV0BI
Received: by kanga.kvack.org (Postfix)
	id D1E166B072D; Thu, 10 Dec 2026 02:42:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF5AE6B072F; Thu, 10 Dec 2026 02:42:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0B486B0730; Thu, 10 Dec 2026 02:42:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8986C6B072D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:42:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BA38280650
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:42:56 +0000 (UTC)
X-FDA: 85527281952.12.434741A
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6446B14000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:42:54 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=r5KgV0BI;
	spf=pass (imf23.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796888574;
	b=lvECu4aHaHzYH2XrYpUbto1YNQ/Lw08sBitZkXxEIyIqR0Qri8fukG0lVd6v9iYagS22RW
	NYEc9i0j0C6a8rIB+06JYgGlvdOxH4bB1ps71E2Kk63knpbQJTAnNYkxvkxTPzvBj7eEX/
	BUcJxIYEPCeWAr4LflPTkF8HXKTIou0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796888574;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vDteMfPR+RTDWr2MBc4+EcO3OR0LUwXbRizxHgmIyVM=;
	b=lnd86734R+o2X6IDK/Hqid0vQfU2tLQHPXc+g5XjI0nQDsc6qUqa4l/O1m/mfjpFg6FKi1
	+ijFUqQA45xt5MfTCBeixqyF3kmRbPgT3WBB5omtWsxIsXfZdHQixdw1cHMLP/DdhYRlmc
	V7zeA8uvjFREKG5/dMZGVKgvZADzmpI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=r5KgV0BI;
	spf=pass (imf23.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Lu2nn3495162;
	Thu, 10 Dec 2026 07:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=vDteMfPR+RTDWr2MBc4+EcO3OR0LUw
	XbRizxHgmIyVM=; b=r5KgV0BICCxW0/2N637QuTp0/3KHrFPpf3No0MMoYjCws+
	m/LNK/PKprXbu5N/3YhojaEnpECbBDb1Yx2bFEBhgBdoZmNtBhp81D3yVCilI6ET
	GMGEw8v5NHwMBVzZ/y2qYBF2elDUrjN3iwH+3g3I0Ahih3LSunVfxMhIL74kc9MT
	+7uguahZ1Es3QUfpBSh3RcVZ3InQpJYt7cpTLKofjrp3XizekLuIYaClV1ywZVO9
	Kw8XZ5WzCum3CAYwv/A8FbrAmzniOajID2+UjvkTMsPQXevs0XUTsyiwVLUuBlZk
	isENy672FvcySG2wqFJLQ15zZHa8+TTj9J60jgCA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qmj3c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:42:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Lovi3523606;
	Thu, 10 Dec 2026 07:42:29 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurxtn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:42:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA7gRpP31654618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:42:28 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D129558058;
	Thu, 10 Dec 2026 07:42:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2B2B58063;
	Thu, 10 Dec 2026 07:42:23 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 07:42:23 +0000 (GMT)
Date: Thu, 10 Dec 2026 08:42:21 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Message-ID: <20261210074221.8558A66-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZBQ4F0P_-MuisvRVFv08Z9cHp1NHqY6u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX6smplYgZDsV8
 upC58jz3yeACyh+FV7qMoAIjqE6ohLjCNWhMvvYGp8gRd20zhPNX/bAytXybizS/+nLXZ9mwFJG
 1r8iUbEtD16GTCYEXyhCNdhakrK5oBd9yIetrs0u6WV/LR7oB8nhpLQLULg3zc2GyMv73cmml8X
 w1zQ9cohdqjEXd6fWfz7FdfSuZj1bbKNxoZRa0tJoByHEagBcSlw/RvnE1Mc8f/izSyPvSHhBrg
 pbpsoTp3LgzrbUJJw4tbXSviG9rbMATLnbJxWXeAte/ACXNquARcdNiKPVp1NKykYUsWMtfYft6
 cVhXSdKLzARZawIqpo3EzYkB3mDCl4skaeKbIcvhVe2i8gdvOch2IlLc8kYvD6EcrbbYs+lPm4r
 I4FZaJrR1H43dn08MPiuh9qZdv1Nx2ioIWbd2imfomlTYUEIP58ahoMYffFdHFUAxqLr8mIURde
 4Uru2eruhj7Y3hXbmvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXwyRf90Wu8Pj2
 AE5iEcolRSOita8EEG6n8ojL1gjTazQl6mLV+RKEKGANqfxgPAjks5JpuYqSpSTCu98+hIjzNV5
 nXZ5mpeLj8aGmivg3m1RSSez3D9FdZE=
X-Proofpoint-GUID: ZBQ4F0P_-MuisvRVFv08Z9cHp1NHqY6u
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a57e5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=968KyxNXAAAA:8 a=4N-eJmEtwTWwtfC_hWgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100029
X-Stat-Signature: 8fg4duy6qpdiqfrk3m76q7yqgo9bkzwj
X-Rspam-User:
X-Rspamd-Queue-Id: 6446B14000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796888574-289632
X-HE-Meta: U2FsdGVkX1/9JmNg9y79qR0Ko6qlKXUFKpLSP9myCi4x+XSdMIEMM1L8q2ye6s24xa9lFOK87IphY1BI29wN517Nq0hDJtiECvfpljYGmlWxuZl/0t9gvMbmalpxQQDkshnoAyIEMcLi5i/G9MS0duT/c4QSP6hRwAz6gce3vdUHT+NEX20Vbu5XqkDuhLNjCiQzZuYuVvmPYkfuuvN9k9xLSwdHtiRizPY4X+Mry8Xv1xw6W5VVseDMQSn/Qpn7FE09XzsbSA5xOiUfsALqE5F/mlhz2q16gNUJPkaAkWQG+Kpj6O9TIQW0GXslYRtjwmir3Nk7KN6fsshQ+hhcX2eMdssP5zhnKSD9U+MHLMmUdC5387j9S7PfIwGYFNHoGvFrnifp0xdmMseEyv+8rsNESOtP8IO7g3Zx0gtku4S5W2YGkifgWsJXTpHRYjpM2GGs/m8uoLTRCFquZHb3KAWn1ldb79qLE1wn8+k6O+kNnhovnnmxDHTQvzCvpEBwvIq+wggy/T+JLk3a8svKRj10SAIIAsGu7HbwX1m5zbvdZc6EQNgQwXuBbeeWXaXonFuP/rvj/A682k4JGGKxuM8zEs+5sDyGxTA0o11CtquNfATFs7s8uq/km2/VXOG+aAAzfKSLfs1RbNx5tiA66rhDHk1wLEk4V7lnEwoXZitpdIilPlAbU93OEJkOV5gb8gTdqN9kJylkkRo8HxqMYWkFO9nYCX+AOTCZ2Rq2Tf5bx2R0Fr2H4Uji4z/OT7903MNIh94Q2AAY+Thev2Ct+igvSY9pk1SudFSbBUPGiaMrKcuXIzuu8eRuDZAx8MdeKUoaE4ULeuYgpyrZt92fUp8camtXP4irOxSGWmejUwkaclkeowy+iuMLtPHjzxVfPYpbK3tr/xyAXWxkUfNGrA+dhAc+DeCtKS+Duz1kyaE+7+aiqia8SdUdPKn2Ti/86dw+2PYYttSlBtXjXLz
 Xq4ftsKW
 JERIdLfavcqgq0JMd2wDv9Bh5G23HZss1NjZUKD5RJkFZ6HOqbXPrU6mlr6FhevIodkkS30ntAJmsnmVH2ZRrQnZJUm95AicMwmRvPx72DVcEJjeElAgfi45pn9a3AUn4AU1/Rwd9OcfO1lefAJMcZHWw5zWcWA4yR80jh92jj3iCDWnlwULRXaC9wVFpez2msoExczJOlFmj9/8WsSGnPbLo5AMDeobyOVZYPGTiYh8r/0xxY/wgQuzWI6PVlSul3cJe4aIvqFCLp6OubIcmz3wTpfvCjrRD1fWv+IehlZ5LGOSLZdaems3PYZBRoV3a3fIcoq7OVXr+KzdWlxJJN2/WPiNpVRMHgVJkZ44/oS5HzIvlytc1C03yazaPfCHoFdN1AS8BJojxpHJJ9ioyBIU+twtm4C8Tkpbg0l1VODr68t3X68L+WrwTVj94J8t/Q0ApPhw29OuQkTCo/ieWgZJXC+82p4d5YMLOg+O1LbmR74r2O0XGHa56n3xVl3JEJz5vI18S1LSVuj8VsJrp9vlecv6xUfcbSlQiLPX9CCLDnsfHrKtDMPhy+teHFLcKQpCeDWzahFRPGAE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:54:05PM +0800, Muchun Song wrote:
> Hi,
> 
> Patches 1-3 make the generic early page-table paths honor
> architecture-specific allocation orders and initialization. Patch 4
> then converts s390 to the generic vmemmap population path.
> 
> This series is based on mm/mm-new at 74c1390e0574, which includes its
> prerequisite, "mm: Generalize HVO vmemmap population" [1].
> 
> Heiko's HVO series needs to be rebased onto this series before testing.
> Luiz, could you then retest the boot-time case with:
> 
> 	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
> 
> [1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

I'll send the rebased series later, and test that as well, of course.

Thanks for providing this series!

