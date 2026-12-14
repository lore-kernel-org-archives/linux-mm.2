Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D18BF606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPFpLH1a
Received: by kanga.kvack.org (Postfix)
	id F3DE56B05C5; Mon, 14 Dec 2026 18:08:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F15316B05C7; Mon, 14 Dec 2026 18:08:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2BA56B05C8; Mon, 14 Dec 2026 18:08:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B81D66B05C5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:08:32 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EFF49A8E94
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:08:31 +0000 (UTC)
X-FDA: 85544129622.23.DB0E810
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf17.hostedemail.com (Postfix) with ESMTP id 27F074000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:08:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=kPFpLH1a;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf17.hostedemail.com: domain of ashok.raj@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=ashok.raj@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289709;
	b=kGdyOR5bEzlui5FDradjVDrWSOlaDMkxvgop160n/MEho6ll7QF6twv8I/nfYOBhLT7u7q
	ZWwbzurAnqOVrtPSVDa8HqlvKQhsqron74naomnL4UN/wpPnU8IfTiNt8RieNX/ZGlU5wu
	j/UTsPkRoaNjnRnDQ5FZbNGuE6YrmGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
	b=YIYuPWeFGbeQOa3IlYI3ROPKsDJQ3mWbsZrYVzWyKkn+fxj/VuRd+vKp1/s+9HekY5pXBv
	c/jvurWBtJtnuuc+w6+dxlbmpOa4RRVASOy7Zz4jO0iFI6fTB8+MRGx8y4tAUGDm7HgoUg
	36lMOCJHb7SGuZg64UTIcqQSYC+wCEI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=kPFpLH1a;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf17.hostedemail.com: domain of ashok.raj@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=ashok.raj@oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6X443178397
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LfMYZXKbZaxvQi2eDJJThuPg
	NxcH3N2dR0SRZObyz98=; b=HS9CzUl95XDEFpe1yx9TxQkiPqwna5gG7fSom5JG
	MukpPxW5MNat+WgqdJI+DJQYsZ/le+8zn8NCQHYWN1zJLTc7hYqC6W2NBQFr5Yuz
	EYLefy/44OVS3YRJ4ogzN6+Vd4PHnYPjpMFfwZrooX3lKKjw5It6HY34qnxSBUnm
	2gSp8Ats3U+/KngpKbWFaWZy0wcWb8ipJrgSgJkB6rk98xpawWRx3DA0LuWIT4uh
	NEH5Khf/SoeDQEZvrmgRbDIiYXegoq4GpDa8EAws2Uu1fxBg+Im9tGR4+EP5qwSL
	0fp8ygZNvSHYaFZurrLEpEIpsY11uxE0r+M27XhmRjn9Ng==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98b1wr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:08:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso199441eec.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797289707; x=1797894507; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=kPFpLH1aDW2WNYVxLsqN9zkWhM31Bwm2MVV3PdVYdFXRKPvW5B2KisjTHYs8el5Au8
         fEeYZzW74yUEYDIrOi0XTm9sYy8K+Yj9FCqyPwp8lIRQmkYsWjAafUiBi1CB48bb4GJx
         HVtw2FCdQljUnALNLqKzLsVanubZgJCzBw0qgmudxVQvKff0ygRcxEAE4/hHVTiyowmh
         VIme3Lpnh0XBuwXAGvy844IvDj+4OJuNkhXI/SL43VaoIi53sDOqC6vE1sUJjXK7SXX3
         dKTAKChcnHinoqMGramwznRuwIPmTpfVlOP9sai5Jf7oYenklZBLZZdP4goPiEnR0RV+
         uMZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289707; x=1797894507;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=Z0tcJ1cEAwrGkuVDOFl4IGqE2Jxb+Cy3agZV4Wzd/EQYnu3ou5xfmw9dxG7yiLaUSr
         qDFPl0meN/Azg8Pv71CepyoiQaXWNON3YJJXoYAQyO7/7lJWXpPzzZUzcDEalL92VmIC
         ztCzGFTAL3QLAhraPxqo5AKxeymlZMf//sEqDlXVyTgmjePgzxWN+INzm9G7t0jHpdjJ
         Q0PHxy/ax73ioim/zoy5c8R7rOaUHYbVS++ZAlbpx70OSlFRyXND1qQpK7Un1SdIjE3o
         /58NPhomMzZPODe8gRzSioyqlE4YLGjRAZUaT/SBOs8Ez5VWwHmWPcCU59KzS2BXQQFQ
         mSfw==
X-Forwarded-Encrypted: i=1; AL+hErG61ye0JaYtD6/bYWstBn1zwE2k1weXEOJFbdHl6WbzJCUVnsoR0I2CywXknDaqdSDhFx9QbpHLMw==@kvack.org
X-Gm-Message-State: AB4q+uG2AUqV2DZJUfnAL9ekExnSiyqe0wePjuCie9firJqsVnGe35lc
	B9XmLTS38G1+JCRocWqKZJq5A0gqd0dLaHaY/b1sKGAC/5umV/3vWQwOOXyFh45IBGj0YDgNLHG
	euRelz5PxdYKrzroglMcYEluN2+7G57k5yxcyX7pA/FUu5K1kseh2iw==
X-Gm-Gg: AZFdTZfY5zwogP6R8ZOPWbzjt8XDiikhyd7pg67jhgZvbrbxefiPJE/KpHll3mAGLnK
	YzbWK1M1L08uGCnr4L+SdfC8CjqX0+tMd17DX0GMkv49p+Lcl1/C2FZ5z8OBkSNdX//9gQsuYbx
	Y9Bmzdf4Sb9MANmBqyRYjNcs2q9CN6/T1HKHDzM6xDD9iKjve3gzJ++RA8O4e2GpSbs0JQxDh8S
	rmJIlxTXGHNWwdb3hyuUzU2UDclekp28pPkH+NQ3A1JQGuljiZg1G59Y7HofmtX94NYsknO7YBn
	/BXi9IHeTkZ2uoEKi5Zhehb2jVg8dIiF4NXu47MYmKHIUeObOC50SebcbQzoXRmvvxLY5ShXd2p
	L9M9+yT1osUGY4fXMV4wgDgRuh85NjIkZz72BlRHF2OUfUuabu4ERvPvaG1UYvpt+b54sHantth
	0eXMaSaowtX0NqopvY4Ehtag==
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289724eec.20.1797289707057;
        Mon, 14 Dec 2026 15:08:27 -0800 (PST)
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289668eec.20.1797289706545;
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm177009eec.9.2026.12.14.15.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:08:23 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Shiju Jose <shijujose2008@gmail.com>, rafael@kernel.org,
        akpm@linux-foundation.org, rppt@kernel.org,
        dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
        Yazen.Ghannam@amd.com, mchehab@kernel.org, jic23@kernel.org,
        linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com,
        Jon.Grimm@amd.com, dave.hansen@linux.intel.com,
        naoya.horiguchi@nec.com, james.morse@arm.com, jthoughton@google.com,
        somasundaram.a@hpe.com, erdemaktas@google.com, pgonda@google.com,
        duenwen@google.com, gthelen@google.com, wschwartz@amperecomputing.com,
        wbs@os.amperecomputing.com, nifan.cxl@gmail.com, tanxiaofei@huawei.com,
        prime.zeng@hisilicon.com, roberto.sassu@huawei.com,
        kangkang.shen@futurewei.com, wanghuiqiang@huawei.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <ayB259sZuh1Jpho8@hu-ashoraj-lv.qualcomm.com>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
 <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b2076eb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=uuYq4WzTRrhTXX7AyMUA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: scRbv-IhQZ4OgkyAJWVZ2uYXASuxJXG6
X-Proofpoint-ORIG-GUID: scRbv-IhQZ4OgkyAJWVZ2uYXASuxJXG6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX7/fdKXxZfI9k
 JY6zRzWBhUUW7AL1Xh9PcwLquMjEz/e9ebYII3JjcfKciCyAiTWL+2sDIGIxYdkFcrCJLtQbnfh
 xmL7/qeiOC57Gl9nCb3iVBQ4Ub5X14RQnOOmrjIdPsPCRCiugufM66MHdbnlm5IJiXAPpEq77Rd
 ZMIXBJQI8Y7UmhQr47kXPGVfWEViQ7biG5iODO3HuU5sWRSRfNW8qBV1UGZeGnoeCnSFWCkd+IA
 w29YSJuR4g2HwgWWRDdnhPlSTcTBOK9B/aOZGUeSSPFtZs5GGAARidWuLPfOhYVHuWX3CxKPYdx
 vJBsABY5AMC4udGrtsU1Y73xCh9VTGod1ql6U0f/AFsGTh1o4/OT9WTa56ucTDpwlrGwr3zbQWB
 lKNKbIupe4RQKkW5VJgCyk6EY6u+T+ujvyeI0hXgYX/1Yv3QawfqVsnigKuDyDtxK47iyxRsR1C
 4XTlXlaifzJ2UKck49A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX02FN4t9y8RNM
 Dma5NITWGs4ZY1ZSRdTrBfsBP5NEeRQcz6MSwkzzt6F9snjp3jlI+jN+I3Z9KXw12MluPC/4Q9y
 rL5660aD8CjRJXxzvpY1KRo7B/CftFU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140092
X-Rspamd-Queue-Id: 27F074000F
X-Stat-Signature: m5mqeqikpcufs7ey4wu91wyuajgxm5rw
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797289708-883454
X-HE-Meta: U2FsdGVkX1+mxe5gvpuW79ibsS1WnEkDu+xOYG30I02asvc9C59DtkIElVUhMW+3sDwewShNWUej3xDvqf1NP67NyepJ5miIC6Kx8uSqZSqd4tlXPC0fNByM9xbVXxNQMi7rpavtzkZRCTUHYROGkDvK/+PtxfaBcQzC03HfSfPLn+e5/58+LkRHGyD18jUlE4Ul832AkV/O/MnDzVpcCsyTK1BQQYdEVRIn+U+zj0CeRk3o+UlYSXqtXKIdjbLe4h4M+AWEanPMaCCOfITUeb0fz/3+r6wqzDT3pr7d4VtqR8rReBdNygxhPRiw0PcFoZ9N3oJaHcQgX79frymP3uShkKTuy0ErENF9D1tAp4EqYSK3YP3A3l2DonARY+x66vCVUjokb6F87+dphTcmI3okez/qKMR8LLogwiX/5DNaTC0ZcSSC87Fq3pleGzsttN6wCCPl/jpZ9/ClurWaMVUTHVBVOEbRbQ0VizM1qXCZjpeM0+mvYs0q+xze8hjFyT9lpNxtDWwyQ7DOinpqXwSgBd7flVsyEnf4mDEWohmtoGNoNjwxDNq4SM4ciSp3h2XsEym6Snpkdw83SVa2nTsYW+ieUv+eZgtp+yZ1zeMqJbffXn9c81JDXMdCSWT7JK81twww08gkNtKl1Hs5415l1xEHF2NWUHFCqxPnsl9mtgQGDk0IBbkBc9MYi0Yuj9j7NCgtWWgb6gyOAd3E9vZ1X9RwosQxrJWxR1UZIITIl9t1Se3kn3Hes1SEcXwKdHNg5CnpUKQK5Uz0hYDm6gc5cbdlhHuXpfGXVo+mNJFqN4jAYUYHvyFPQc42ZC3Xw1tkHVqOLwvZjPkNV+7srcsG6XI+/kgcTSt+3IHu+jJ195YvwDjQVbpMQwaCpum8Zi5em9XeLUrhe1GmU6MFsM9UG3Dqyt28oWV8RU8onA/HbdJ4YB7oZ7D/PWwHn3BOvOezkSsTdmmejgSDTKt
 2krfw6g6
 Y6X7dNocDqtTS1LZY8D2QW+AlOmXnx5+LaArjlX7qfdx8esWd31DxDiJGvSC26dJ0DBN82HTN4qMxAGuexU8c2uvRrri8F1mmVgkurQx2jdbVnVrTQXo7MFP9+kUcyVSd1ItIwuyFTVNoo6l2AEWVAoY82DKoXfnrs3cy95YzAjdt1rZ2SbTHJWB3lsRJF5hNt1f5Mp7SpFyt9dRkDc5ZwncfVWUho4luHk2Dc9DtLHgT/h0g4Xvrsa6s98nx1pH4h/zlht3ghYySeAMwi2A184zD/g5HKPOkAB48u2ABxGPth7Xd1VYhv+QfYFKNTgS022ewFFunGbL0cMNoJl2YG2RLqh3S39NDAsM/4zD3t0p3qfql9w1vSzGP8LGuZ/ezT2a3ozVNcP4WdtmPTPEBsCDPuWym+uYFjvYnXuIvJTHVWri6MxfIT1A3Ebxcj3J2B2mEleTsV0CZZrkOSNzrWVSIYLeAdBg4Xa8Y6IGX6CmDY8QzCeomM3TirAcTGn00Hhp+uGeL9/6zcG/9BQuw7hG0yYxZvc9PSSA8CaMjlDuUvlSpCY8e7mzh13nlXa9ih/+jWyVLl1yOD39QntjYEa5SFMUk+ep2m9z9zUKaMF8P3RBj/u/+KUSgfzm2TgG13xr0SgsN184IHYUqi1YttATqIHeSHcCqX7bozcldXD4j/fHqVyVzD1ZBiX4NS7w/YB1WcJ8SEAPonItgJ7QyzgC7/KRZmOsTNJyQAEDn+l5EN1LOpZe5b/Cu/oFwzrWwAxzxshPo4ipBqWOOyvqG7wWM0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:07:21AM -0800, Borislav Petkov wrote:
> On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> > Sounds overengineered and not really necessary. Lemme take a stab at
> > simplifying it.
> 
> Ok, first question:
> 
> both background and demand scrubbing are initiated from userspace, AFAICT,
> either manually or with tools writing into the respective sysfs nodes.
> 
> So, how about I rip out that scrubbing monitor thread and all that silly logic
> around it and let userspace handle that? Userspace can poll the sysfs nodes,
> it will know when demand scrubbing is done and when that is the case, it can
> restart background scrubbing. The kernel driver is simply executing commands
> and reports status - nothing else.
> 
> Any arguments against that but for keeping the ugly logic in the kernel?

Thanks Boris!

I think it makes sense to simplify as you propose, if something pops up
we can address them later once we have cleaner code. 


-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc

