Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06429606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 21:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/aeIp5b
Received: by kanga.kvack.org (Postfix)
	id D14A86B00EF; Sun, 13 Dec 2026 16:32:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEC546B05B1; Sun, 13 Dec 2026 16:32:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C01E96B05B2; Sun, 13 Dec 2026 16:32:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 521936B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:32:59 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BBF9D40167
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:32:58 +0000 (UTC)
X-FDA: 85540260036.10.7CDC2CC
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7C9E34000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:32:56 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="h/aeIp5b";
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf17.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797197576;
	b=EOwERXMMXIDFdSL3rp4JRaPpbFO6EcJkubpyuG1OGsDQbzapi5UP8IOncP+OGhifSUakpe
	hyQxRf2XUukh4AsXqU6YP675SRM/IhDHEfS/b8Ts68OpUqAex90mZ7YCDCpciWT26B2crL
	ZoefDBBcJVF7X+PkhtepJq/tZ+YfaKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797197576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9jmVY6I1i7Gz8f3vltr+H5nn4Lfj6huC+9EMcaQRXII=;
	b=xYwx/ytYebFzV3OLsFOMhqwgzWWwAULGAwqUlIe8y6u2FlYp8jfVkgf6mo24VWkhRqB30q
	ZBktT/RjDxQc+Go5OVj+obvobgEyZZwfkI98oX36sdPyr6HHszuKcs1oQozf+kdyn9AaTF
	hpmTWOn3/vXRKKGu+71jKMwkitcTKqM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="h/aeIp5b";
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf17.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD9h1AW2450464;
	Sun, 13 Dec 2026 21:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=9jmVY6I1i7Gz8f3vltr+H5nn4Lfj6h
	uC+9EMcaQRXII=; b=h/aeIp5bLy8OEDnDuuOZlKcKjDtLjTr84a6zNR409uuan6
	90cwC7VA8wcARghEkCiFeMAkLP5+GGb00PtCzdPY+gGHm7Am57s1ke+HjULP7lUf
	R4a2LW/8qf3Wsqv1X8kPBst95aQn+fXWGrMzgLz9SJadRZRmCW7y9ij8VY/DIYMV
	l8DCDBtRQMUtDIbNGAxHzTin/aVFSywf1C+tnNt1Hlj0XKVjMl9l1yd5HIShghFT
	wshrIl6j3JH+o/bwHv5+8bVjgf/G1YS5oxRAtHTTtV9WY48EQDWna6KBveelKS39
	VwHJxSqVA9tQpfJyXp0RmLnlX8wYKV52H2AQ3Rfw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb5u7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:32:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGuEje3004655;
	Sun, 13 Dec 2026 21:32:42 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yabsh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:32:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDLWePv25690756
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 21:32:40 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F81D58059;
	Sun, 13 Dec 2026 21:32:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4678958058;
	Sun, 13 Dec 2026 21:32:37 +0000 (GMT)
Received: from osiris (unknown [9.87.133.177])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 21:32:37 +0000 (GMT)
Date: Sun, 13 Dec 2026 22:32:34 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
        "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-ID: <20261213213234.13603Aeb-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
 <20261213174504.10198Ac4-hca@linux.ibm.com>
 <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RVMs61ZIRi18-m8PDHyIv0E4RhoJlEO_
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1f0efa cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=B9Ex7STjvZiVA8O2eBAA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4NCBTYWx0ZWRfXzfXIkJste+AG
 omBlDYhBsXHXvroFQqfZLib5Tqmo2XhEB6t8hjaNTbfRWq3D32TpC0ti0mEl3BXo0ApAJkJKbRO
 dt1VQPPsWVvtohimAa7ZRjBG5syqYS1D19phQ2XtQXURZLwsHx2tob5vTMwE4zL3u1HzunqAtlo
 Jn/zkaoJXnAiRTGHGvpGud9shfZGvqXU6DV0Ho2R2pXtdJsfA7TG00likBKnGqNS9Ikw7UTBc/s
 DfFzLgrgqyyjEqGnj1pHm9gVcv67elTC6E6TWAsVno9cvg5g2D2lMf+HID8KXWKTQRs5/Ob0Swd
 UQBG65lgN5Yg1EQVYzqe2/W/mONBmJvE2WAW7m2A6oVhqrC0F5xx2vYkSQ8YOA8dX7crjwR/WiG
 IXNhGDyrV7AiosduDTqA1xk4SBWEuZVoLBtFyr5TfutadpDzjH27ku9x4DLLWom/ttNJnARQ/yO
 hb2yWOXUlDE+xaeNoKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4NCBTYWx0ZWRfX+nf38LqJSKNZ
 rtVhWlgddcbih3kTJZETHMf3SAVh4Py4HxGJdpXwYukFDZ8bfrlvyIuFmZO8FCMmfsbLtYxmes6
 ZBqpg/aLh9swKFG5X/A2j+QlHUPkQIQ=
X-Proofpoint-GUID: RVMs61ZIRi18-m8PDHyIv0E4RhoJlEO_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130084
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iznacx93anokrmnm9z9e8kus1bugbmoh
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C9E34000A
X-HE-Tag: 1797197576-311145
X-HE-Meta: U2FsdGVkX1+Bs96QkyHN7vWTjyIBRKAqjRkBRBaGNI9gc7SjtnizVKnKaGeCGXHfZcOkJuxxV5eCqFUb26K6xKpYRZKY25fyMJwzVzzT6ZNOQP0NTLDg1l2azsKvUexzonARHkrJC/K/RV0t4WrotpQjzI+uDceJPvMwgHrzUF2oKXqeheuyHKeKgMV7ibTOM+grK7gOiDqUp9CajP04eWBcWZmy+U3kdRa5/9y1+NKCX8c03y915c20Okn2dF+GBbrSh0iyxbzJdXBeE8t3bRe+uyFJi/t9i/q7ZV6JGGUYd0NlVUgHMYKckRaC2RulAnLJhpWEpyyJoAPEzFN5Ys+hjW3CCplSdJ0vjNSW5vSoGbhro/8TMhDX2mZoqysyjJ+ZmxpArLnuwNJ6zJLbvjc1VApM3ymbl0V83nTsebG2u3JmaE9QG8a4KRphKRrsNg7cM1iPv6kxW4eQ1FLTQEeAnFw0E5udLLaiWOxrR9Zm48MlKEKgT16g3tWhwcNX/DpJUWa2izbKwZHvDy2OpmAkSnnmg88PX75JMp/h3GUrtiUhQBbzOhmYYjbd7sfitd98fV4ag6CSXO1fpJZQKRAJETuThb00NUa1CIEfuO7SCwv4jaGIBpjSbRFW/m2D18oODs5WFK8D+aznn31vF6ZpI0+z/h/SWKezq1nJtZzDCUkY2jz72p4vqZN4Rr8qXMWKjFOUaR9dFiBS5vJ/l4nu+xs6WLI3xc2LV3RK1qeHrjg4qDngNA+T7L9nIslW/JmfEC9txod/7diqwAFBFvsCHooYGxS/NhNvQPi6L6ois0fj8U4jv1mZXZSwdUR6fptde7U43Y8BCUIxg4ZKx/byNCwHZwEfy1NMEQs1VU69LWJuaB0U5QPicxo3F7JxCwzIC47I7zXJyt5nF1mUVUEFMsfxT+IJmo7qP3ZkhnxarxY9F4CVhnWAtz/Ee1OPyzRb1YQdkZU0GFArOnV
 eYaFNjtL
 X0e596aVfb7GLNznIYtus3XP7E+lYTEe2H4+CcoT/meyy6TuARKPeUS7x4vdNTDBH1u6HKZSruyFW6tNc/AEfwNm6CrT/+bTDnp20KNjer6I4LDPLdmt1LOVJidQjccwJ2JyEGP3BMdOMSPFwOA8FIBPiAALrSrJo0DdIIX+eLGTP5ZHX3VOCsYqFVChbRVSY28RsIihkRa61b5jqGLrWchXfEIXtLfPUsi3+/UfCs3HJM+n0vJSkE8669Lami+7+P/RoBhBUbVTt1MACnaV3BY/HBIsrgf182U4i1pYUkvKjqamUxWzx536hJ5nLE7qO0531A/WyhX4q9P9LAncXlPvxOY9RD5QLmgxHJVD8w1Y9bN/1DdplGs0n5/7VfyyAtOkrcy1zpe4KvLlhx3LcwwkQyrOCF9FRltrS6WaCWmswbNB4dsGh/SIk+MH2VYvgCH4j6RaUKmiqfwGT7GbU+KCFq3TpKbl36MsblibJe7+DnXEGxXbm/sgvzkyuO+/HaO0nt4G8+uLFLEViIgW7vDR2W0SbAOhdld04HfreKU2M7OuKWoMRHuPO81T9v28vpYoh18iZGlvTVyn2rjnpVl/jjX7o+q1eugybocGhOff5pkU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:52:45AM -0800, Andrew Morton wrote:
> > > >> This keeps populate and free in sync and restores the previous
> > > >> behavior (the out-of-range chunk is rejected at memremap time).
> > > >> 
> > > >> Please note that this will still trigger a warning, now at memremap
> > > >> time instead of memunmap time.
> > 
> > Andrew picked the series already up,
> 
> Well, not officially ;).  That's why I suppressed the added-to-mm email
> storm.  I added it to mm-new then forgot to comment the series out when
> rebuilding and pushing.

Just when I was about to prepare a v3 on top of mm-new :)

> It's super late in the cycle but this series seems important.
> 
> I'm planning on getting all of mm.git's MM material over to David in
> the next few days.
> 
> It's presently looking like I'll have to accumulate a little pile of MM
> material for the second week of the merge window so we can squeeze this
> material into that, if you feel it's important?

This has to wait then. I think there seems to be quite some confusion
which shouldn't be resolved last minute. The warning (or better: the
warning from the previous code) should have been there too for Luiz
and you, but both of you seem to report this as something new.

I guess we first need Muchun's DIRECT_MAP_PHYSMEM_END fix, and then
try again.

> I do think a v2 series is needed, please - something which does oops at boot!
                                                             ^^^^^^^^^
That shouldn't be too hard :)

Please drop (or don't pick up) this series then, I will try again next year.

