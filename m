Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9DC8606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j7ytjqFI
Received: by kanga.kvack.org (Postfix)
	id 0DEF76B05B2; Tue,  8 Dec 2026 03:28:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 068266B05B3; Tue,  8 Dec 2026 03:28:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E992F6B05B4; Tue,  8 Dec 2026 03:28:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C0C0C6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:28:58 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 370FF120BC0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:28:58 +0000 (UTC)
X-FDA: 85520140356.06.E580537
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf11.hostedemail.com (Postfix) with ESMTP id DD38840009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:28:55 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=j7ytjqFI;
	spf=pass (imf11.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796718536;
	b=JEHKv1sJOKOB16mIGpyGZ1idG9NWZTuQKt2LBrB+TczJS1MA6PmfTUfA16wKrrUIQO3aES
	IIT5JYwN7cQDMEXpuwiq+n6ZLfGumd6YCUqWK0moTzXYOZAotW7fRGme/2aD5AprlcnDVh
	OYbsejbPMRKuexssedbeE4kgX2ovnqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796718536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3OEWQKSV/xondMKUHdoEDPOMMdqVnFcn8Q87cQpTRDQ=;
	b=KRwCBKFZK0OTus7MF7ouJkKCaEqJoAqrmXVVnZrZeXbm8KVb1w8OdwQJcD7I6xBOS5CveU
	S2ZJzTOWDma4YGP3LS+cgG+kJKeTSiJeAvbZkh2VloGHCZoUJpVdta27wQIy/qWGu5rzkF
	2pcZsMhObrAsEHTRWlJmeaFSgZzP8l4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=j7ytjqFI;
	spf=pass (imf11.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B806T2T3557475;
	Tue, 8 Dec 2026 07:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=3OEWQKSV/xondMKUHdoEDPOMMdqVnF
	cn8Q87cQpTRDQ=; b=j7ytjqFIYSuB6uOq7Lp1E3CBDa/i7LQofm18lWzRNEhsoF
	DKDa2EdEr5afWi2ptx1JSSNbr0hNWwPJR5lCpCj7dubwhl3gHIL6Gl0H5wqJGO/t
	014Oj9TBpDNu93tKPZph6/uIHvyHakqVFXV9vA66qd2Ra7M4WaJ+rLOho9AeHdrC
	1axCY+Qq+qFltZ1LqqQG61ygZduSOqUmybz6Hbj7pbdxqTZCkuXbBiJ+iCfVSUhu
	Z5wEUzDfyFeHM+sJyE9BrQYZi9itcae2jwzAIy7+yQKEIlbZ0zZWz/7dQqbixoc7
	bNP+Mfs2gmIlS6jQeSe9z7o7oRZ/j2By+36a2OgA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9qpu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83FGTJ1872875;
	Tue, 8 Dec 2026 07:33:04 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h19bu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:04 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87X3og29360606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:33:03 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D2F258093;
	Tue,  8 Dec 2026 07:33:03 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 882405808E;
	Tue,  8 Dec 2026 07:33:00 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 07:33:00 +0000 (GMT)
Date: Tue, 8 Dec 2026 08:32:57 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 11/15] s390: Distinguish hardware and software PTEs
Message-ID: <39aaba01-6fdd-4db8-84d9-cc6ba0f16a20-agordeev@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
 <20261207191607.40922Dde-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207191607.40922Dde-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: cD7BMN88lsf8YQoSQT-6Tjhxk8P5UAJ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX2W79Y76g4hre
 aGcNvlmXirLTuZWM5LFg1nzK0iPqReFoVah2qrRdqPcUFqhwfd7ysDAUz6rfoAa0CY2pGo3BaM2
 YZcsUmGju0BIWwwXoih8u29g8/T77kE53/zixXdl2GVccipgpl+fGV/k9z0zQutFgkba0rJbs6k
 HA1lj/N4nCap0quO4E4V6Vs2u72IVc68nrTTgSaW9S4jUI8/YpWSI5CJQetH8tfkbzT96Jl+iuk
 al3403qQmT6vqFi7Av+X3Y3wINJVf/WGq90mLg4tKiHhvDBr94cHlTp5j4aHRT1goKSW2KzWMQP
 bMfYJglr7ALnOB5lqsuAeJKKnuPl0HCUxGhkCdXyEtleEteXxIe21S8K96trHBVlmGHe/+e6SY/
 lDjCNdH7bKzundCnM5ijwVyEguSNzIOLIDKGtGWwqfuE3zfkwlokSPu3LpoxOwrubfUb4rZw+sZ
 ip+tZrqnqDpFJAUSz+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX6S5FLQlxFYCW
 QmoqaApaUglPmcg0+3CNj+A7fNKPp8y51KFBCOcbBJYJT/QK8+B++c1CqVlvAcgnznKp+LF+w+5
 3HB8FvYpQpIjQde8RH/gvjiDgl5vDjU=
X-Proofpoint-GUID: q2gMDo3tC9DCcnV_EdoSq2lmE5RBQKC_
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17b2b1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=p6ryhPgxBP0pvG4n2YIA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080026
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DD38840009
X-Rspam-User:
X-Stat-Signature: kx4x51k6uduw8c8in8tnwdh1guipksr6
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796718535-107498
X-HE-Meta: U2FsdGVkX1/xLEcG8v5zzYM6HBpj77pIZsDOEAnhH86qwty2vxdeg4+o2E+Zp4/WXDA1rnLWGEQzCPvyy1pkonduvXTG3e2Lu+zqxjoV3xUI/I+TsWoC7dfN9wabZMNPH/JtEpLiUWox4UpSUh63qGHoflxsKfiYeslx1srxd1dR27R3n/DFk6yujWw7TyBgp5YtFhLhBmEYX9w93t91GlRVPXypFOAuAjyu7a45YIoBRF1A3dRVDQpF9zaORjA2AfWdsSgMFVdVXnw3c4zNwVbkg2+9+d4WO8pFak0ZQDwgsScaDD7nFpjt7tCj6MTZFtVw205+gxWXgznJVDNAksy77P0Uri0TnX6Sf1qoIoNlB9YDr0sygBfBdW6r6l71wn3vsx+9aUwK3gLBFwK8lbLMQXXnqXIfr7VsK/FspRZ0tS2gGkctfGenCvA8TqJUWzFT7GVa4pdb6If6Xxfx/4DC+6LTeByRsN8Q30IBrjThVsWktSUPGXE5G8eVxRd4znpjmACWnYojUigWH7B5EMmmScq5j38FiL1PWD+VXBIgJP7CtXwbivQPV7JT6BYw2XWCiiszKyT1AySj/JF+biNn+xvpRxymlIQrLFVQ2dK79YpIgootsa3aK4EFF2N0XmmaCRwPUkCd51Zvc6OuA5Z9Ik0GgzpeQ3cLPmz5lel1d8GeKI2zNniwlz0fhbF4ILeyBWe7BSb+ZOo0irLP34TFxQIsxFUR/gOxxjGw08m1Q/CVJD6bij/zHhj/PgcwxlhDIFmOHI+MQ4OWK+E3dDJuvF21HuhMYUPHbK1lTs6EEhYUQgEMuRPOipRdgqPCJ8l5wyOqQ+2Z/zuVseX8gmh+MPh2TPmjYCBhbmV85STBk+HDznqirK0bCevphjeRG0ocphU0imV76GjRQd6qDHQ2Bln6bz2A5aKYwBwoDZ0HYUXWzUHJ+K6bkTiJtJQcTcmCLHSz3MfdbMz794m
 7MSO6HSc
 Deq59nQZ0Ic4IUn1ADQFxjdNB6aTbAnAu4YdxUzoP5z6d1Zht+fv/TrmRhpk19Nahyyecn5Rb4EZxUt1C5Xk2PIBBTBJWoayaD/O5ELBQdkQmu5GfVZmfdMhNecMR/bMNGN0H8Hk2+AqzgsIozzwuIyhiy0KwRVQ5rZwCvbrkU9vXHXcupcgIuGocsbmlZuACnY7stkuX94MoIYKcJ0s+49ZnNCQybSkXMuSSo2j//qTAkZxacSFxHM/EDax+6cJ3vsHQJ41LXCELbD2nONfrgXAlICIBUsnINKwqByv6NdzPBH8OU/SDQ9+xkoAM3eBq2SLmoZcgtLDzMOYJE+dng3gOt0bYMSlgv521kKiHCrmZRQ1rUnN3zACLxC+K9B6XVOFKFgncq2J3W9TwVAFGuuxWyYlCMaW9jkHxxtndexWo+z//+q/l/jyMVdRxsd+tFEDLNp6FuiC3sotxPx26xe9jQfzT0vU4CMcmGUAqDeh9zFvjBBaMbv73q+o4cd+yVHSVvP8S05uonhoYkvpwWA2HWPhiuyWMvh+hTGIGBBOdkRF3rKNWBetDt+HNZUFFas0RrlyQL2Q+2KccqYrMNw3LAuE5bXgZII3/zTXhFJG3fyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:16:07PM +0100, Heiko Carstens wrote:
...
> > -static inline void set_pte(pte_t *ptep, pte_t pte)
> > +static inline void set_pte(hw_pte_t *ptep, pte_t pte)
> >  {
> > +	hw_pte_t hwpte = (hw_pte_t) { (pte) };
> > +
> >  	if (pte_present(pte))
> >  		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> > -	WRITE_ONCE(*ptep, pte);
> > +	WRITE_ONCE(*ptep, hwpte);
> >  }

Sorry I forget to notice about this one. With the bug fixed
it looks like this now:

static inline void __set_pte(hw_pte_t *ptep, pte_t pte)
{
	hw_pte_t hwpte;
	
	if (pte_present(pte))
		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
	hwpte = (hw_pte_t) { (pte) };
	WRITE_ONCE(*ptep, hwpte);
}

> This looks odd to me: with this we end up with a hw_pte_t on the stack
> (and it is the only one tree-wide). Shouldn't this rather be something
> like this:
> 
> static inline void set_pte(hw_pte_t *ptep, pte_t pte)
> {
> 	if (pte_present(pte))
> 		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> 	WRITE_ONCE(ptep->__pte, pte);
> }
> 
> ...which would avoid that? I guess this sort of layering violation
> should be ok for the only primitive which actually does write to
> hw_pte_t pointer.

You are likely right. I guess one can not assume that hwpte always
ends up in a register.

Thanks!

