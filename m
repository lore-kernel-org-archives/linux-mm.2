Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E966606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ecC2/4t/
Received: by kanga.kvack.org (Postfix)
	id 402FD6B00EF; Tue, 15 Dec 2026 10:31:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B3A66B05B1; Tue, 15 Dec 2026 10:31:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 254B46B05B2; Tue, 15 Dec 2026 10:31:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E99B26B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:31:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 493DF1A0E4A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:31:44 +0000 (UTC)
X-FDA: 85546607328.17.B0102EB
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf07.hostedemail.com (Postfix) with ESMTP id B93BE40007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:31:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="ecC2/4t/";
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf07.hostedemail.com: domain of sshegde@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=sshegde@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797348701;
	b=4ih9wbHqfQtMbVEYcvqsX80ze/L30bjmpQh3ijVCr/9WlhcGLQoLF2oz1q/bo2Ij5OdrIO
	vTf40LS60q0cSlIO48Lb9EUVdwtU6WwZCegt3gQqyl97O5mtE9Nhqi2xRfazk2W+VKzzyL
	zoEYhAJBE28/Fo/1IS9L9gxqmrQGz5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797348701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nyKLfC1OuQR/5hkWBlV388TmrZcMsCp3A9/hTC/ys3A=;
	b=gLf9EwCaMqg7+yRrIcCvhFDDVslU4TKw5JBqRyjdSBTVUn0uaHXDiqtZC3ly07Rb62OQsC
	9wlGkUC0m5DnCPdPDP3Qdfvj+9PwBF8zWlSzbxaQlAlrC6Yxtk8wtqVPo1Gaks8p7eSoiI
	XVenGd93ts7x6pTVYhVUwL3gb7vogyE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="ecC2/4t/";
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf07.hostedemail.com: domain of sshegde@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=sshegde@linux.ibm.com
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0AqH3134655;
	Tue, 15 Dec 2026 15:31:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=nyKLfC
	1OuQR/5hkWBlV388TmrZcMsCp3A9/hTC/ys3A=; b=ecC2/4t/7W/RROCoXoGOq9
	bl9kcBeaeTf1DBWWIQ/wx0wQnjhdhOlwLMtYXMGMLDtHSNjdWzbl3t8006Dyxch7
	cw7oeAEMwKrrppo+wDh1GS68hyHS560uXpqAUHvfVIBn9KtvVNAkvGcRh0ilRUdf
	GF2VEAb8Yh8yDQ6g5jE9ZMUQhThpGJHoa5iTftE9/w4Zn/qcxKy7xIvmxI6MUp+k
	1CRJa9DHsNPHr63Ky7ahr7cA5MFJ2DLjfxELOSltWjy/SpHD3PVGocvI40En9G9Y
	FM0/wvEz4UMlk4Thieav6aJHe3AWUlQbFCh1ZQm9hv2AaJu9EtCUD9MJ3GXJJpfA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemg7ak-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:31:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4JQF3958434;
	Tue, 15 Dec 2026 15:31:35 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k314yf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:31:35 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFVYmZ41550324
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:31:34 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72C412004B;
	Tue, 15 Dec 2026 15:31:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F75420043;
	Tue, 15 Dec 2026 15:31:31 +0000 (GMT)
Received: from [9.39.29.186] (unknown [9.39.29.186])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:31:31 +0000 (GMT)
Message-ID: <92386b2c-afa8-4486-89eb-6775010c00ac@linux.ibm.com>
Date: Tue, 15 Dec 2026 21:01:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
To: Evangelos Petrongonas <epetron@amazon.de>,
        Joshua Hahn <joshua.hahnjy@gmail.com>, Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Huang Ying <ying.huang@linux.alibaba.com>, nh-open-source@amazon.com,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>,
        Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261209223838.90502-1-epetron@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX4h9jYzxrNb2y
 a05L9K5ZSUcU+66kjkQc42xbpoAQFKlLCWNZtY7ST/rf2YQLBlkED6Wm4fLDk7QEIARNsS6ueZc
 SFBiXcLZLHp8BKcgplA/nVOyXc8pVQo=
X-Proofpoint-GUID: YvAGf-q8J5ivp8F9_IgMWz9a5xgpC4ST
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b215d59 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=_W_XZEzxC_-KM_6y0RwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: d8ZfmOz1K4NwqosZ9RT1P64_T3S7IYkR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5iTOJ8DoI5j9
 9j9Gi49XQm4fDkzkF6PpXNUANwF2pd4vY8BE+3brll+VnrqYhXgbFC55ENXlwHk3Nc84ibmPyvd
 14yvMSloVw+14qt5WQ101b4TiGabgkZ/Z4XTAU/+EtyGCn2m2ljb23JfybvFYTRDSH+cbRhTTB1
 MV4Rl5wbF/4K+DjBxFAhpPB5vgU++t/RUd49cj5gMdeeODKGc7a3R5/B5X1qHqQgjtPR1OD8WVv
 wOLr73GRRl/9wo/8psQr8byk+bbFkEg33y8KqShOZOXkEV5fcymw6LTNCUceAWuek+lQRMqgDWg
 EssKvy0to6E9xPnN/WneFbcya5fCvH46BQCpofpAvP+j6D5XVaK5KXqMPO+0+aBCsFLdb8BqN5X
 AC9wSugLo6z5W1RoYwpQ6+MU6HRIhfpa+jSvlqFP21YgG4QqTlBNiCkWrm2M6i34F0IIIu0FLnR
 VCpGAWTypaP0A9+bWIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3xnsec34qn5e7hammjw6iwzygttjoxyh
X-Rspamd-Queue-Id: B93BE40007
X-HE-Tag: 1797348701-678131
X-HE-Meta: U2FsdGVkX19m0tmIcURcQwoCx5Rx654sdYWQ6wC+pAu+LsibRmu5WnFW6SX5+m6bjycq2C6nEoU0dpxgQ0x9tRjU7ppNXymZH7cYhOpxK1VYyKySb4ZvYBHw4rNeRtEvJx3R7ea+mLnhF6/mCw2p3hYfF0u/6BfMZ36RA3yokKsgK1NRY+uSw7Vm2pNIrJk+Alk44iL5JlmOxz3/IhCEYTR1w42MP9Icjmfc+SqCXec40Zfjra5j/iqvOwdM+paSc7xkjHPJvoIu0awlWoAeS5fqUTK89JElx2NHSC4vPwrs0KL2q8VHDM/4I5ZoKhz2Q73tysr/1/6ljgFLLl5Pct+jFcFGpZZ4tWUQihuzVhJwNtYfVgJ7qOa1UoqY6UTUMdG7MowGyOo5OMvyTEVvY29/9/dOacJ4BKjDfDXgbS2myNH1L3RPJvzxU7SgZPWscT2euBnIEMooTg214BGgIp0hJGyld6n45L6ZsiuNqZbE8br9SvKwH/hV2safiKaeQXmjL1creA+JlVBp06IyMSEO5G/Yxx9XFzcs0YdAiBLwxqt5LjFUlDnSqLe+xF+TbeD3NZFkk0d+0XSbbQriiKo80+tjGEN0PXyjGFs0ILqbUaNjf6gEIKpOIKLcVfZjpn+o1QIHZqAwzquTrttyfzeThqlfB0tCz+wMZA1RCrczoXrEtkj+zBWT2FJd2Vy6Y/3rEb57jqF6NS9rBClNmlw4R/DuqPhBJbusR5HSjqKPlAojoplzswn+K9MXy3J7yMKSljGaipf6hWkSyapnB+okhMiO7zLp10LEhniGGwvsshoMd2znH9nXdaE97wX5Igd6+toWq0x7ajYcgBeWw1yb7Zvc0BDv8ng18kPPiCyGX6A47wurPzfHqWmRukHf5WDZ807g/FxLvCBJpLvaB7rQSejvrIzU2wbj8lhISFgx9okdckW2lCyJOZtjT4PtBDGqNHPohNw0RHhWvDl
 Q6nyiM5N
 hSu3Z6oVhQ0nraMs8PnPR1exW02N2cmLKCj+Z3aopUchl8Q+gmiwLVRRKOAT4KvABmBBHHXhNJCwElsJAserbeQ7stx5ZJ8M6p3aFjsYMYxfeWojdGM41bETK9+Slbo85ICD5IRuHWy+9S0rWIqvaHu1Okh1xN5AyF7sct/JeNndiRS+XPhPmITG0dryf85q2vlLZWjXe0UgiNrD2DPirRL4iTyECuzZirbpszzm8y43kISYhW6AKs95AOuaoEV2/0+GoZh8n92nVL26i933WYltfKZDixgRga+Gxmo9XmLr6+5ki0IuYiV0UVdvheSjGZV0L6CB2ReL3grROTUPnj0RwEBBZa/afE9AHXomhI3nI1FwTSCoQHkt71Z+GWj7jRAY4IQodkAlGGvHgJNtbf0HD4QvsXk3ulU0jwlQ3sxLUzrrfBzjt09vDiekI3GtuERLA3Lk9cdOE6xqA4ZCcYvEcwA8NxQQWG1iTs90D4f9R/IOdxL3zXxXYR+jcX32pcl9CnKAvV8MKjnjwkUhg5AdN1K2gBXo2/IrBKTwUQq4BrApFB4eMCc5/virHXBgiSFQYmMBH1S9dQp+DVH/YHBFLZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi.

> 
> Today the kexec and the bringup of the secondary CPUs in the new kernel
> sit on that hot path. Will Deacon's series [1] parallelises parts of
> secondary bringup on arm64. The CPU hotplug AP callbacks are still not
> fully parallel: they run one CPU after the other, and
> cacheinfo_cpu_online() is one of them. This patch tries to make that
> part of the bringup cheaper.

Just a thought, not sure if it feasible or possible.

If these AP callbacks are serialized, and if the allocator can tolerate the
values until all CPUs are online, would it make sense to call it
once all the CPUs are online? No need to repeat locks and value is still
read with lock held. (with few cpumask tricks to avoid repeating within LLC)

That may fix some part of quadratic search concern as well.

> 
> With the Caretaker approach [2] the goal is a blackout of under 50 ms,
> and having this figure as a north star the 1 ms could matter.
> 
>> But we do have to weight it against the complexity that we add. For
>> instance, it looks like we introduce a lockless read for pcp->flags
>> which then breaks the convention that is outlined in mmzone.h:
>>
>> struct per_cpu_pages {
>> ...
>> 	u8 flags;		/* protected by pcp->lock */
>> ...
>> }
> 
> I went back and forth on changing that comment to "written under
> pcp->lock". But free_frozen_page_commit() reads the flags as well:
> 
> 	free_high = (pcp->free_count >= (batch + pcp->high_min / 2) &&
> 		     (pcp->flags & PCPF_PREV_FREE_HIGH_ORDER) &&
> 		     (!(pcp->flags & PCPF_FREE_HIGH_BATCH) ||
> 		      pcp->count >= batch));
> 	pcp->flags |= PCPF_PREV_FREE_HIGH_ORDER;
> 
> It tests PCPF_PREV_FREE_HIGH_ORDER and then sets it, and that needs the
> lock. So "written under pcp->lock" would be wrong for that bit, and I
> left the comment as it is.
> 
> On Wed, Dec 09, 2026 at 04:22:10PM +0000, Harry Yoo wrote:
>> "pcp->flags must be accessed under the pcp lock, but
>>   PCPF_FREE_HIGH_BATCH flag is special and can be checked without the
>>   lock because the free path does not clear it"
>>
>> is quite counterintuitive.
> 
> I understand that, and I see it. I struggled to find a clearer way to
> put it. Any suggestions?
> 
> Thanks again for your time and for the review. I'm looking forward to
> your thoughts.
> 
> Best regards,
> Evangelos
> 
> [1] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
> [2] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/


