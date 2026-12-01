Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20EA7606A332
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XK1thbuY
Received: by kanga.kvack.org (Postfix)
	id 35C146B05EA; Tue,  1 Dec 2026 10:42:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 333046B05FF; Tue,  1 Dec 2026 10:42:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2494B6B0601; Tue,  1 Dec 2026 10:42:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F1F4D6B05EA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:42:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7394D160F1E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:42:22 +0000 (UTC)
X-FDA: 85495830924.27.2FEBE62
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0DF7C4001B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:42:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=XK1thbuY;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf27.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796139740;
	b=rb+zydbeswb/+bAne4d7reH2VToOAi7HGf7a70+vyrA2l5y9ZOB7oleg20dNqfXTy8rImE
	sNkcoi2NBiDiCEFurZUNJo6TlCE7QDDOPRvBAznoVWSyEegd4FP6nPpdsntmmqRBVTMtPr
	4QcIZiGIwNHMrL5LrtOwLkzWyfRGBFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796139740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TZ8FcjrmBBVJidCmNpOWEjyB+WqQ6i1hIE92pJPzknc=;
	b=NLguTQQ8uw7CgiOR9SR7vKdOAdeJkhoAaHscpvQuj2qckASyXo3wz9FCauCen9GMjxJGOP
	Y173U6jQFwripiE/XelnVBTOqGl1q4hdwWj/xnT5Eop2A4zXv6diQjNPF36ImHV419xNcf
	/U1h2p7zsx2Uf0PQH/6ThmtmGsTpJPc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=XK1thbuY;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf27.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5nZJ2132221;
	Tue, 1 Dec 2026 15:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=TZ8FcjrmBBVJidCmNpOWEjyB+WqQ6i
	1hIE92pJPzknc=; b=XK1thbuYggA8iATISmEx7OUPhN4ioIjCZ6CCHqrt9xb38/
	4sggMy4lmuGWhwpOxx96MSydAbz8xLWi/l57gupV1Fy6gjIInO7clrKT3K1/U6Tw
	cwymUdIKaX3SB4SCzuyatI1x1331u94IjwguyN3K6pRC073uvEuWEc0Pw9mgg/GE
	mwplRuxkcd/uQOj50s9XibLJRlwKvN7HN0+jg556dTgF5f2CDWAFVzJH+Dxp8RFP
	Lh+L3iP8yA3wOyVsVtfdww59NsZZWdt308NVzi1BLC2JRICTn/C6uLz00EBFJOqC
	+MLXG+aURpuwn+8V/VsCfMkbkVktRsN24QX51r0Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5wc26-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 15:41:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1FDa8c600022;
	Tue, 1 Dec 2026 15:41:52 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq02rm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 15:41:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1Ffm3v56492362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 15:41:48 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5087B20049;
	Tue,  1 Dec 2026 15:41:48 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9DEC620040;
	Tue,  1 Dec 2026 15:41:45 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.55.67])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 15:41:45 +0000 (GMT)
Date: Tue, 1 Dec 2026 16:41:43 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
        Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
        Kyle Zeng <kylebot@openai.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
        linux-s390@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH for 7.4-rc2+ 4/7] s390/mm: always clear
 _SEGMENT_ENTRY_READ in pmdp_invalidate()
Message-ID: <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
 <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: r3srgY8WudDnJiRPbhSwncluznf_aexG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX6Pq0I5O5pMNJ
 L4OzKocUn/oFU7i/n2/P71j/558tAAcUSeCe8P/hlk7vF2d2gAvmcVg85zpVaT0dCR6cGnLlR/b
 CDhbkdRWtuITTJo3usHJAXwxygiIys8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXxPCoPMKRZmU0
 VxfJt9Q738UPlO/Kz4c7WcB+DiPatl5ncj9sI8Jd1dvlivFo+2v8OYLk+8U9LXINga8SccayZhS
 cRBneb5cOK4T490cWk9nktfGZezXaQJizaHNqthoyDBz4KHKA47f88aBhOMf4hT3LAWWSi2s6SJ
 cV/iBrV5alBL5spkS4vKkIsnXLja0nj/E2AkxxleaPErp0WQ64fQTVijyVOGLenVdznB6MsrdCp
 Uv4n68E0KTdmd2uiuaPzMWYia3V17tvYYHC6DDuelTrQwBPAs4t9gKkZjQ59y6CavpCDh+pj95d
 qgzneOwXQ1C4RW2C3eDZg2X5ycSzHK8O0rsdDt5EFZAeJL9IGu7wt6Hbg/G8FiXAVlCWZpFpevF
 vyzhBXPKmSFSuE3piyM9Sw+lxhs1KFxEC60BuFjcDsEuA/tJO5J4S3+L8Nc8cZETL76VErLLL1v
 n9lzwIZallZ1JogvsOA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0eeac1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=WclinOlt2HLyO5f_3UUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: DzVVj1L6uYqMNTX_AhGqIamF7Ul0HpBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062
X-Stat-Signature: xb8ho5355tk4imns3aszrqdn9zcyimbw
X-Rspam-User:
X-Rspamd-Queue-Id: 0DF7C4001B
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796139739-903562
X-HE-Meta: U2FsdGVkX19cM8oEwZObAWVnigd+q2F+a8k57IP77XXhArsNPEGcxvop7FBSZtnOuVBLz5GPPmR1s5xbOeDDk0g1ZAPL4kd1eHhwVn+QCWgcIvyoZE7o+E2xd/5HfHYCZUw59XXnooCafi50Q7kM/h5ar37EvJOEqb2EngWb2YnDs/1hWN6fk2xYObpuAujYAyXdhPa78e2aYTDEpetuMnorPTjLgxJfgiNHHK9C6zWVEO0vA/wDrCLQnB88hQ2kvtVH6dr/4f0OOpfB9+lBpkQYn+g6DGZNUsBhLwL9qeXQYRDx8xd1yMIG68uOxuQXTc6poaQFqcFQRtRwRBkUEMiTEGJvSJsY5hoyLWW5zI/t7HPb+rX+/OgxF3gi9KrLabJIOS2oPzOGGRlQWLjHJMImxrOiSXIN8o4VbuvPd+LiUkwNMPK2A3QLnP54II+Pp5nvy2MLZms4Agfx6otMRZdKVe3AVqkvFxVIow/5A+esqKuTt0l23psE47+LjhU+JQ/mMSV0mTkSxhXkM3qMGEddF6EVOLoZMd9yDkqDenL5hRoaICkwDdZRa6JzTQnI3EWb8IpOzXDOz2Q4xtfY3enBgYx64kBLSw8dQaGTdAfk6ZY1vSuvhXElliCcaGqXFLTUReJk7cLrXqbUK2e66bl0CUVPgGIg3FuY2os8OEMciM8QRm/RzTLDSA5eXCfgC56fv8MJ38gdSMifIB1DSblPIvOzJyEqw0Gyqw83NUn+yxvkYItQChweOypclevXm5dSHgB1GhsXlRInjwn1VnNRJWdx4bZVQnZ0ofH15vg6oT+BYPT+RY9G6huOHxbU/XX0/LlzH+nWy6Wk4AkTo0Tznb5/AwAWsL6fQBvHCOc+DX7Fv8RJoDb2dzXzndJXEDtBDZf8iW8LyLJwTL57nHFzigcxQE9ULL9wv2erk1JSzo0vmjoa76EITrF7DDeuxC5+yujAPTf2XHap6IY
 D1qclp3z
 OnD9WhuMqI40MQDtrWNIIQl8WzTnP4REImq0r+mwwtQrpNon0C78pjO1nQFMxgeA5OPqkxosiAD9PzGsU6Lh32nU53BTAlmmWEQFxwMhAR/sidF5QH3KELyDcoPZ3S2K/BXofmTHrtFY0PoIrdi1zlUyvu73tzVy8YtAT15lW1+8IY1jVaHQrP07ncJc4gE23lH/v7MVZHa0IGhuCKDOtSghXio2bGktyut6nAa1LE1HagjuxWHOXFoECaDECtx5F7t2yCmrSWM85abjRB10RSG3z0A7IUPVqrL6/E9BlSaGNRhz3LJTDbT55yOP5QSntWhy8DLBGkOh0c7E3W147rmfQd3uRmuHpoNh95UJ/MuUgUwvdhrucWpGvYsHfZoM+hhPeVq3zFWiCwh+C3+hnRQkMUQXpqcc/xflLMh+OEMrcM3ujXnXtffaIzRQ8r/2HpQ5WLJ4Ef1HnZXJV3Z0C05ARNr+dFjIdviSTi4OiYApKayHe5wisN3OKZ14kVLSyG8EyKFqx8RE3b7+QTEPgUKejpRiYs3Vr4To37TfNFrwFRQXxKQ2W707QA4ER0nVBHUynsB7EV+h8q5I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:06:11AM -0500, Zi Yan wrote:
> Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
> I would like to keep track of it for V2, since Patch 6 and 7 depend
> on it. In addition, I will need to convert 3 more places in V2 to
> use pmdp_invalidate(), so V2 will take a while.

This is 7.5-rc1 material. Do you expect v2 could make it into 7.5?
If so, I would rather get it as a whole via the mm tree.

Thanks!

> Best Regards,
> Yan, Zi

