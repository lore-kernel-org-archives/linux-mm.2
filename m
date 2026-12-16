Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6BDB606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtxTkNiR
Received: by kanga.kvack.org (Postfix)
	id 80BA46B05B2; Wed, 16 Dec 2026 06:16:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BC376B05B3; Wed, 16 Dec 2026 06:16:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AB596B05B4; Wed, 16 Dec 2026 06:16:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3FE476B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:16:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C4F781C43F5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:16:04 +0000 (UTC)
X-FDA: 85549591848.20.7158B81
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf21.hostedemail.com (Postfix) with ESMTP id 040401C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:16:01 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=JtxTkNiR;
	spf=pass (imf21.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797419762;
	b=ERNuOGulKF3uVS0lm55GVJUO51gbhLQRQ/NLdNBK2Wx45YG11dVomIms+OPdlj3OkpqMnO
	KdVGXxQrC/P3DTspS58iFtllulvZ+eYvo5HJDIxmxskEJskgFxVtSSv171B5obAhuFDWSZ
	hMmPwhO8p7Q7Q+Aav+mDae64HHPeMmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797419762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
	b=PiHwC/78x7Z2UNlvGMDxLcu9BVGYnyv1VFezFK+Vyz4HMOUeOCKouOmtCvF1XlQI62fmWt
	aZTpnWiyiiDxcrTVg4yoPvZhFaLba6RCQh44A85ebLiC7UffHn5swIICIpdaaVIEzw6br8
	A5q2rzTaZ120mSnq4Kr/bjosJFPSyBg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=JtxTkNiR;
	spf=pass (imf21.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB0AKB020122
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=ekxjbUDG10sFMvG+
	s8oexUDe2dEwU3vZaa9/EmZXrD03V8e13/Sqk6nycxRLZWUMzasKIYjM7BRTQPbK
	Dgyv1eBCYHSy2bx/R1kNB8yXfpZxQPEK10C3C/tHxU9I1yffewC2Ns5MDAA0JVPr
	NVsy4TZMas9D5PHg5cQteEnhbeLVLAjMHp+Kd+3tje+jlfIfQ1twt9WzDDd9Qma/
	3mbuba2NBtAgACs6f0lF30VDPaidtEwITJJTOekYAMiGZlXQhUtYAu8+JT9+ZwsD
	R4LCo8vmWH43r6J8R4RDAXeCEjeF60MUFWDjl3NmseNKx2TaimoAXQrq/145eDrM
	hc7RjQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr2jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:16:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac9b7e31so23619451cf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419760; x=1798024560; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=JtxTkNiRRsnJYxBzRdznX0QBXHMBb4NhkJLvc7z7c6iHpJC0p3dj7jIw9ACISiZeUY
         08WtwCpxYghb/MlcMGqsNeDRsupU8V4fFQwKQuaYFDnBMRS7eyQgSjYPD8BmctZl01Zw
         jr1xPCdX47J9VANfYoC8JgNcwNYS1XmlsZ4LqDjxgtTx6M//iOm8JhK1Ghv+A68+Wzwm
         np2mF00clbEsbeaN68t3Qbdu65sEIeNXIlnn3NCjyhyWBmMc+2/mF0QBrquO2mWx7OmD
         UPuQGKVPY+n9E9DWbnDtobCpP6+I62eRyws6xYlk34pHh4Dd2qEx3JqtfWvdM7q+oEBw
         rYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419760; x=1798024560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=1vGVdyUW4YyXNi229gbRuWCtNBokwuwTvQWrpmNLv4cGuQB0S0G7SRXY0yxHC9hl8M
         pmnLgnJnl8mOleoEtf4m3Z20Lnk7wNiC1EoXzkBr1t2/Vjc7FJrvy8ahcLQr6bHEwQz6
         nxl6pXg329YoXHCUm6vwSsTH7qSp+KVE+b+OmaKsz+PYeHGg2g4FPVVqNSb3Ztg/aDIl
         Hn7v6G8Arukxd+IiAsY2Lm2oE5ui5vfsJFLHWjl2mS2x+LdZeoP6lk8/f2xAuRNfDM7O
         V9sJrB3yupe2byl/0MF2XPyNTqBmCLmhwX0V0pVntPb1Ijzxh1I4IPTm52twD8i9z13U
         VFRw==
X-Forwarded-Encrypted: i=1; AL+hErECD8UNZZX2hRUEtHMuldjq6pNeuZlZAg9tcVWm3l4/dhagXTQoR5I7aK3348RVQSX2Uh8ja1W4XA==@kvack.org
X-Gm-Message-State: AB4q+uEgTmyPy9IOpRLl6yDVFx2Dqpo+wUjgRfyOZgUl01FvwYt7d5uL
	zkUkItQFWRZN8K+McML3kTkOCyzHXO2vJtRwxhXQowW5BZN4WtPY+8W6IqCK3sfBXXkUsoOu56I
	g2GYaHfIoXSXTU1RJz3cgDNNRDy/op5DM8LwlLrWvXbHb3LVbsTNR6Q==
X-Gm-Gg: AZFdTZcBVuWO61Sovq6aOY269O+yC1n8BIa4mCAGUYKgbLbbp4+6hLxm5H8vhOwFqnx
	8lrezJRyKv5+eHBpo2+AndtB5BUzw91swCvCyZ7dDTleWEztpESGs8ZeI+du94qjz8762V15x64
	4z78WV+ITJ+YT0axdpnG3YogjH2OPdvS8/BbALvTMlcLdjb0OI1GJ1Z+TslwHXOvooHJTGJS1jw
	OdVE4kQQBmWC9WHkCwKJG+88JdN8W+PTnCXcj+qJuh1op1XU4FDxhDfK4W8DsURTWgi7IzQr7rZ
	mrueOohKNRDEd5ZNeaLMkEPrxzmLK3HSTAuavp1+wjYa1rh4OvYlkCBwMo0GbOVlALzJ9u5gwkd
	EHoERuR3lnbqInPru/A98iZdYu0mnDx9P/XDYO+HF2Lvw5WI9whqm+yAK9QfogRr0eUZWAPNU6y
	11EUkH77gksLqwCw==
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39539451cf.52.1797419759621;
        Wed, 16 Dec 2026 03:15:59 -0800 (PST)
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39538751cf.52.1797419758976;
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm69789266b.78.2026.12.16.03.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Message-ID: <159fcd5c-df8f-469e-97f1-be8abaf26a3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:15:55 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
        david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com,
        liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
        mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org,
        linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de,
        gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com,
        rakie.kim@sk.com, ying.huang@linux.alibaba.com,
        matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
        hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
        harry@kernel.org, kasong@tencent.com, baohua@kernel.org,
        qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com,
        yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215151851.84985-1-sj@kernel.org>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215151851.84985-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b2272f0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=lAoUk9JokLukCJM4c90A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: VmRtkoahYj8PrCxg6kynGgEuPBvtyCWe
X-Proofpoint-ORIG-GUID: VmRtkoahYj8PrCxg6kynGgEuPBvtyCWe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX5sixi352TYie
 oPZ6rYOM9e3CBF/f8uSEJcg/dxaKCtJTW7Efw7kU9QfswYHLmVN/sBd6+yMLlDNdALxde0emqUx
 PeTUAH5zlxgKKLiy6ekvnVXKjaRIixdTiorEOd2Y58t9oqIBnl+ylZju6DN2NnWvFqMZxgNHG4I
 BhPses9yTgXYSznuN1dzBomwayN0b7EXiVvmRuK1x9rg2sLYbvZng6J5//gc3BK8b/V62fJcguT
 JPt4GHkM10ZEoZWWofuwyh0a+FiiE6V7W1P2b7PSbp57R3Oj1QBXA6lWmrb5/T4p+NnQKi6iBdO
 ejrisphV2negYAYOgkUDYN9bnH8jExZW5s9wgqhcl5loiMyRhJlzSls6ztZ1AwkJoH7GfraEEvq
 Tv/4bva//aYCBPS6XKjqIcXdNrCQDgCVC2EO5mg8hM/HIu7PPcqK2kR6HMGqHxiQXcrl/YYdkes
 YfXLG8w/RrKrL0fZaaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX7Kvh3n+ThNMa
 v431wx48+nFq7BN+1HH6kQNJr4PGv4HGeWgOsSM7ZYEYYw6BB7Ddx+JuTSgrYB5f2h51tr2Vxuu
 gGJqmdNv76qyUx3mJGyI9Ep6xu/OaMA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 040401C0010
X-Rspam-User:
X-Stat-Signature: 3rkgfi8ekaz94umtbe53hufjuc5aiyt8
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797419761-305508
X-HE-Meta: U2FsdGVkX19u5UEIKF7UCi2+mH7ZcNVnxfE4+t6fR8ehZfYh+rIltu83ouNEQ4hYas7uroKcu/b4sTfiANzl+nVvm82N6kfNMJYU+qSVXxd7fqnxmmLn7YnivqW79ebjsXdU2oRwRTsQXLZTfG0XYC+hg8qAe+EDqRiunuwMguufXZJblIzIJDjck2Tg6NCatqZ8Dy4P9scM5saCYbe/uw8kTuE+2WOuQHOvEw7yDf1iwvz/Rw4yqJEcq0ZI1LWeJZ+1LpAVXsiFlZkUHGDFQwwUa46xiAi7zOXELU4GRtfsC6IsNnJOpJFPEj9PDP6NXye5GO3hYPfWJ6jFmCIJZLiDNBhtHlnsW5neqdxZhCX6xxO9nCLVmmUxcz3UTPBw4BiUYiymapwcdVggOZbIstI0ZbF0yptG0GKm+QcmdIqHltKL/907rrxEGimUthRAGmbM38Dc0wNQDvya1/97wPJeSahnEA/ZzJIqQs2yLaZ1vHQyDwQaUEztYOmlJBxx10YRVqJBAPMvPvyia4OMMY7QjdMYfsVfwjm3kiugJh5IdTf9gsQ07ZLBB2SWEnTsrFvWaKbhIvnuq0dDBbANJeCBon9fCmb/YgthdIKEiv2pWSwOASntjiUVReFarypc//EKVlxJntGfZSre0Km//ej1DynTQxkuQ8ZCafXcNXm97n9v/DW4mhTPWAORyR2zP+Pm5pLuhfhuS4w6i7bNMiK+yacgaKsnZLg9KdeEVm/hLo4yvD4rp4X2oyEj8CoXnKrkDC0AoTqF77TN9uRWKPwfvFfl1ImElTrDTsivDXbxZqygY8FmFOHtzSyGPIzdRgQElhNhH+Ph6/w0yTMAf05Ht144kPAjf9u9sYHwELUwFpBVP1mPWRpN6unJZtrTbI4AYd5KOXYpGQ4W3E9KG5C7rBbUUhqgaYNPZrDOoWiTgpisiYWhX/5GoQlEqMtOXOAOjcwR5uzwL5pEi7h
 ymMshpaO
 urXr4yGsnUyK+EqcxDAoA2WwHm8rxgTYw9mQ+ap5Z7YOZsTct/d4V0+z3nww13FDKXBCRVKKKD5g3q/XyU22lVivZ6gKWfKqmkLepEw9RVlcVLPdDj6Zbcnzy0qnDPszw/5S0M4IiX8+rtCqGGSWG7hLCZYuSy7yPHPir6aTkCdKFOPqdfCg5j2LnKbA5n3zwKBavQLMZQF0ma28pHTcTVayEwAK+ahzXJ06Kjim0W5kE0Nl/jMp2KugujPo4DfVBHxlNGn5+MA19eWo1ZApLCVg+TvhMdfVKBL3h4HjviIYB15jVT7dSXyyvSVPE0r0mgdlyd6Jn4YbBurMhLR6ZUWpFMJF7K3RdGsUk93dY12pPABhlObg46IEzjNp3/HZb2V5X9AsjiDxrR38BJuH025dzZNYTJTkkiFI1JYkFR+iEQRfY3GW9YMG6uvt3MVYAL6NkL4CPbmkW/AZaAp/NYBliIgTv5sF/iWVI0KsLjnSXO8NGwLzBEfgXJynM7Y+4xgh1N9psjzm8ZFRRdFcjsMSDS0Tp2swxPbyTWNcCWu970qCDR3nN4a9zz+DrtKrymICjCOsgU55aXCDH1jYQV28Yqr1hcIM66IFtqXlPUftZdWpDVAQa1xzc9qCylRAjRHZgF78Z6QTeH+Wk1e/36WsXtZxgCE4DZWd3EdDYJ7ouexaQQfoKhGjjpUs7BCXBEsN+RaeO7JhD/ClYwhHS+hpNnvdDBQRSXPP+sdj5wAkHcsDALco2aILJleVcAlBuEXWBuKZ/G9qGGO+nMtJW2aPHUpchLsCmtQOXqGAYz4HvKv4gQeWy5WJ5voOt+W5Ww2uHKAHAEm5TkkI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SJ,

On 12/15/2026 5:18 PM, SJ Park wrote:
> Hello Georgi,
> 
> On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:
> 
>> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
>> specific zone of a node, so that occupancy can be rebalanced between
>> sibling zones of the same node under a user-defined policy.
>>
>>
>> Motivation
>>
>> On single-memory-node systems that use ZONE_MOVABLE for power management
>> (e.g. phones and other embedded devices that offline and online memory
>> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
>> node badly balanced. Offlining migrates the movable pages down into
>> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
>> movable zone comes back almost empty while ZONE_NORMAL stays full of the
>> displaced anonymous pages. Allocation requests that must come from
>> ZONE_NORMAL then run into reclaim even though there is plenty of free
>> memory one zone over.
> 
> Thank you for sharing this interesting motivation.
> 
>>
>> Nothing corrects this automatically - the page allocator fills zones in a
>> fixed order and kcompactd only compacts within a zone, never across zones.
>>
>> This RFC adds a generic "migrate into zone X" capability driven by DAMON
>> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
>> capability as the existing node-to-node mechanism cannot express an
>> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
>> of the same node).
> 
> I will let MIGRATION developers to comment about the migration side change.
> 
> DAMON side change looks good and reasonable to me.

Thank you for looking into this!

> 
> [...]
>> TODO:
> 
> It would be nice and helpful if you could share measurements of the benefits
> that you can get from this change.

Sure, i can do it.

> 
>> - Document target_zone (ABI + admin-guide), add sysfs selftest
> 
> Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
> is fine to document ad add tests later, in my opinion.  Especially selftest
> could be added later.
> 
>> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>>   vaddr weighted multi-dest path stays node-only
> 
> It is ok to have some DAMON features that not supported on specific operation
> set.  We don't ask all operation sets to support all the features.
> 
> Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
> keeping it unsupported on vaddr.

Thanks for responding to all my questions!

BR,
Georgi

