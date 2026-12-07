Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0F80606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd
Received: by kanga.kvack.org (Postfix)
	id 7793F6B05D9; Mon,  7 Dec 2026 10:49:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 729BE6B05F3; Mon,  7 Dec 2026 10:49:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F1606B05F6; Mon,  7 Dec 2026 10:49:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E1306B05D9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:49:43 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BC90E1407D4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:49:42 +0000 (UTC)
X-FDA: 85517622204.22.D8AE740
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf04.hostedemail.com (Postfix) with ESMTP id 455784000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:49:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=AyZZM6Vd;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf04.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796658580;
	b=fUc8zRLVmhY13cwztxEa2vtL9lRYYmdDQVVunp+7l7kaDC4BZ3IcdmCQx4d9zuVDNuePMT
	xKINGZCNFyk5RKzhcx0FzQR67X8JcLUPqquLPuDwsw+LAcLKO8LQMe6a1Ex6gTouNGDcWq
	13mFO+kVsG+vKLcQj6LhaXz7z3GMQrI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796658580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhRBk5W7Me409zUY=;
	b=AY8RdW9zCJW38CWPTdQXM3uEB6HcaajWsZpWtRRuFSlOdxcRFfdU2e4///UOv8RrnjDctO
	KXS2MEiIdkBLSoKneg6zv/3lex+Nye9puxsYuCHIvyXSOU8VEQOOM23mBqHoxW0lT3vkiT
	XLOaFAv8uJGeY9IECvL/cdmBeDGYRmM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=AyZZM6Vd;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf04.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUcRw2536822;
	Mon, 7 Dec 2026 15:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhR
	Bk5W7Me409zUY=; b=AyZZM6VdTxWvI1Q1zdZaXjnntisAusb0XdrLPO++mV35xY
	WKZSLow167f89LP5F3IBmSeVokLRn/UBS3/3wz3wcUuFxj8zi6tpMipvdb9+ieZb
	QRgLBET2M3euQ4EC5qb+KcMSAyHSCMsWzsE7F/g6nG7NG6evwVtCfE/Q/z/0PUKW
	BG7aWWlaFVGA5np8mZt3Gda1NO9esxfcGceTwLOn5MQVrhD7ekAW1eht/PueQwGQ
	u5ucjRNMbvXhbBYzIKH8e7stlREhUVTbNkuhXF1rvdsGy0rg7LIBFNNr7VSU5CtW
	LeptqAnBlcmGLnbGgWzjgJsbH1NuGalmh8FxxArQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1frp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYKtF1982968;
	Mon, 7 Dec 2026 15:49:18 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavnxyu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FnHMb31130160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:49:17 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F420B58052;
	Mon,  7 Dec 2026 15:49:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6685E5805A;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Date: Mon, 7 Dec 2026 16:49:05 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
        Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207154905.27838Ecc-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16d57f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=WvPB427MvLEKnGw25_YA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: UQ4jd3J9oLDq-_mt10TX8-MNWeBrR_J5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXwOgN7H52hPjB
 Vi87ruG3FHMP//xd7+F+0F156TbIhLKV1yXlF4yGhWJmj05tAz2qFJuOgZttMi8drEqLOoWux2u
 YuooQsjMrWq3fbi+X9BslrpdVTIU7AJWGQTRVYbFt+F+r6dnLOdh3sduzj+8ouTBrarQWTl9VlM
 wWs8Zv/ahdzUFGGJ5w5adBmvd8+cI99j6efHtF6/0mRzCBPGWxhB2c3cOvU7/agwsmI8jeHxIrG
 +9ksxjHuiZRzKax4r9vXqv6T4XxIPYRe+SwBUZDm0X5XOjFzjI7zF01Ff8OLbSL3GDp3Z2/MyDO
 9b+Jr+z5KsS04GpTZMz6YTPHMHCZnr4rTtfCr7EcFWRkGggIsaMwheRBr6joM4tTVB3RHINoeKM
 AlOU4jcfDF784VaHvJsMhVoGfqtPN+yxu9go658C4qVkgsOqGYPf3FUZxFAJlA+8E8lSHXFaaB5
 UspnbF1SwS/TSV0+c7g==
X-Proofpoint-ORIG-GUID: HHwq3ROejxvb8_O10jb1_7-hHstY7LlS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX5Pxls9VQxhlv
 I4+cjAJ8Krmq6sPTFhjX+hG2JPS+cGhpzx8OGCw5mct1bT+9777iRyEoQVgbopQoSc2NGBwD/d7
 sGcPUEkyy56Kecp9iqI1xeo6ZJyesoQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051
X-Rspamd-Queue-Id: 455784000D
X-Stat-Signature: mwm7mduttf59zugyskr1ynmrhymdpwbd
X-Rspam-User:
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796658580-783905
X-HE-Meta: U2FsdGVkX1/3+k4rZ4fGxX/oQ6kmScR9TnW5sbiDdvDT0rbrou+WkYZMZmInF/eXJNlEDANmj5qDUJ6qeys7/lgwF6UxtQyYm+vImNWfCH0zCmC8WQbg1sD8rQ1Tbp3dFbQ8xzznfGxCxUEMWSCBHnkZ5q8fWixdh1+7LvKcwih8mTUClUfnFYk5LFuBk+4sgkDSdswXu/JcH6tPJVIkul6N2i1Ko6t51ooZHiuBYE80Ms3xPI3IVqqLMvcU86UyE1rhbYpPkEQOH8qGIYWPkQ6LrQyPFZDLpfwbtZdGk5JG7Cc2tKdaoxocCAnOuxD3mJcnW8yWD1QtIdg0rAqYTCDGRT0E50jJgFG7Rws5dHa6XBgTEr9xW4ssPMTXYmF59BDS7kLSm+nplxf5KNBBbnrKSkvqBS7QSctee4kMRlAWHYDeuktt9dEqrYWd1mABymR3YA1EZMXb6SMpckGx8Y7Bp1NvCIv5aE51fRwqWKKeRLkyJ4EUL0cijNxU3yIBgqOQ2keichYi1M01F7Pq8bZ7We/JKzHFoFppUJFrAzHgc0LXIpR+s07cdOTJMnHBFYOUAU/xYp9DdnJgHF9GNHnd5qpHK2id+jueXukRFuIXmc9f4qKnuG4DqciVXISO6pZYC0rWUyIt/0LRK4Hr5UNA8PfGIn9fC3Y3qpnp4Mf6+hCGEXsJCboZaTpl1oLOrcQ6FFd6ARGxsq2tm1j0vKmLdvvrtreiPoy+exvPV6507IEC5fv8VShrmwh4Rvb5agFoNJAqZ1WKOnayrfhmpBArAysSk8wjq+yijYDcbx86FgfFi6Vpt1wEQQCG87iV+rsR8Broqn+luohJVj3w2kRTFS6tujGn9BGuzTfRm8z3kl7/9T2HepyMyJYSYn/EVMPlppyn7IUM/w6XqxiYlXefRTk8lSevNwRIoMhp0DxWhb4openo67d67lxoZdGTULlxxvVqkVU39eB9q4+
 jQraXeae
 OlT3/daHvFcwb24u4vP4YLK0el+IlMtM0St3ZAKlSOLecyJqZ0KcstrY2EzXTBRGUUih4Fvmb4Yf0txJJ/h0xlYx93BXWjfPi4Onnha4EVab3+njddQZNE8xLeUWnjp1H1RQMbOZA7kQTlJ58U0AHj8LhakPyw4e2Jy5VRWpjySc6SMOdV+kGg6G/EFstD3OdYjZlQzD594lgAIOTUEpRSMTfMKTPXjMQErlBMV+J/slVc8sVYyMU0NbhnyZrFvhAoL5Ens4mYXiGguS9bmWFNKOE6Fw+TsTqvSAKTqsELvY0/b0m5bHEBhbIqnySeyrz40RF0rOnlAcXLAtuD9iekfQm2cwHbgGk+EEOpJQFyKVEl1z45OwSGbEEjeuuwE7p1q+8JktXLjdrSsupb85yxSHVQJAP9ZU1+UsywglEmqKYCgMreFK0M1OVZv4b2dazMch4nVSmoPQJzB96cq/8ZeznqiptLmLDo72MKgDVQQRuHgU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.

s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
would have been named set_memory_ro_x().

But maybe it is only me who sees some inconsisteny here :)

