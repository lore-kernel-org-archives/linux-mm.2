Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70AD5606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwZMB1Wm
Received: by kanga.kvack.org (Postfix)
	id 92AAC6B05D6; Wed, 16 Dec 2026 05:11:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 902EC6B05D7; Wed, 16 Dec 2026 05:11:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CA3F6B05D8; Wed, 16 Dec 2026 05:11:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 561766B05D6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:11:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E32C740983
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:15 +0000 (UTC)
X-FDA: 85549428510.09.9488B98
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4283B100009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=PwZMB1Wm;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf05.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415873;
	b=eXNqnJYx1Tkr2VUimzunv/YGQnJJjQhxcOwsMaAdJkTaYdQd7tM9/xXiX8r7Exj9YMtGO9
	P+nqwuwejrvRiWD0z0xRphp6X2rJgJNJKsuoDjqoK0VgKPxy9rvnZ+J0XHiy7dOd9gYjvc
	Yfp02PiJemNqGVzHS44r0GOweXMRJvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
	b=w9WKCvxSIkaL9/4veCMXJDzD5y8iB3w2WdB+9lQOdX4P/09qX5WL7UeHopCn5AvStPbtXb
	I6ruaPf4lr6DWbamignWqxphQN1pkKnutwheOr3EajbRPJ4ITOZo6xYM3b5tyQEHt9aVO9
	krZzEuNwAeCIp2Ct1NfM5tvC340k3vw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=PwZMB1Wm;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf05.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qEkn009136
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=fp1qnakrrwTXx68+
	2y7fN77w+1tsY1BBN8MaWRmJSw3LREdLRWq5CoPd7CJ27Qj1UmSazW0HQPK2b9XO
	ioCvAEecIGRKQeJBpMgJswYg8LBUHPr8gAQ+AzfeMtMS7gEUd1DmZGS7p2C7Y7Sb
	xjwS3SCkQ7EbsKXMsrct1bfSHYb+0J+TPufszQTq+qtIHgYge/9SBFcQ0bZTQF1U
	0DRWT1sYlOJpKSYRHH15nmMGesTBBE0Ugq61eFCh1xvb6t+k0wB8eO8BspksIbRK
	d2AvdjEHv0yUlw9jvHDk7+E17kxvKOC9j7Vxlb47sXV1H1W1HMovYP7JSu2FoQQ0
	C+rVzw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g2x5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:12 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213659143bso36330806d6.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415871; x=1798020671; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=PwZMB1Wmgr8yj0nx/5R6cyhT1dgtRL404BYnz5RoUiPoXppG/E/9SbOB32C5t1rua0
         dAT3V8W9Re/6sewzl6ffYWi9Tl+82gPZvywCWYPh+pGontIRDFf4F+3fA/GswqMc4VyD
         ArNIVFOfQLz2UFZC8WOyE9IWdL/S9vVpLHnBy7eA6ekyh2zS8ic8CT9AUGjoeYSvAWEZ
         mltV+6b+pFG7O5PJ62kFQatUreqzm0ldHipk0SRPQtlcSDoxKC56Y8GZvAGcRzxxC6os
         QhORqx3CafXyzFQSfoQHTp8WAgGzU/xGi4xayxXeomlblAN0YWyudZFfUKADHccRN2bh
         u2rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415871; x=1798020671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=qS/DuAZ/Sxpj2wRtambCpTCmaOZcWzsW6gnSRyRcl3NAJLHYjbuPLnd9VwH2W39HTv
         aUIZ4+aZ3NfqOe4vkfvqq7Oj4835itUSKAI3EJ7r1z6z6eya7jtYM8WgY7IMkUcYOPoC
         b20uCsv51kG8JGeoTynL3/OsHmtMHi7wuWB2h79WNg5TK3aWcV9JJG233Ug71g9XCcq0
         +tWSjYcCblUMqtRn0NDFjYOX0CrUTZduqWHUB2CZV3ROnatzZ8vGlPHwT4Thz70QDf+R
         3NU4apIZY2kkMxMqhHTmOD2s3uapU9KZhrXiefOwpAqr4Fkpe1VAnmkirhD4LoqbDtHA
         GiZA==
X-Forwarded-Encrypted: i=1; AL+hErHuC/Yvub+0QRjR5ZMlJVwZ2osn+c80VerAprAVHkCgaXbtqunmORCbQAsiRXawy5znDkuhh/z1qA==@kvack.org
X-Gm-Message-State: AB4q+uHKAjpvujIsDFp72Rji4ai+Ok2Fq6BV3aBB2bQKjL6fKsaOAPz6
	+mqay/QrC/T49sDATB157//6x5lxWecNFw2VPEfrpxRe/hQ9XYJI1cygt/xBX5VTssOZ8C2s9+V
	86BJahxeGHerIOVSUFWSXnfgoVQffaEPIlV1Girn5NY0JSU9RWCBrUA==
X-Gm-Gg: AZFdTZdWdVAt5EcKAyUE3geq3NYI03u1bS0DmjnKl2xGqKRh5HoCcNHEGHE1pFVDtqo
	hTNCAcVA/Vlq8q+6N7ywCcBq0Sw+8TrDGbR+v6USdEbknt838k7LgDlZLrXQy7rwYlyotTAlRU3
	xdeJHLx7GIsdevv+KeHmsYUjbiurz3lQRrKKaAiqUXJVYxA4DtsJdWzRt14rIv8bBVetdjPuSlH
	9JsdQ3xKCwbovPfMitKVZHPjghh0urlatwjRQ4ML2vKYTIpSeqa7BEVzeZTg+Edg3+RY4rX4m3B
	fSJ7SylZKt3kodu6NrNjQyyE+fWIC/TSAQnuJIKBVdnaEjEy/XDh/kbLw6JlXtPEP0OHl6OiNR/
	dDfGM2kA6fX8z40K6pw7p1BQxKsSp62tLkzP5kmmBsHFGJBICy8ycU0JcQ0O48Y49ntBd4xY2Nu
	3tzqt4cDLQ5yH8og==
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20188291cf.21.1797415871446;
        Wed, 16 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20187821cf.21.1797415870810;
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm1635492a12.15.2026.12.16.02.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Message-ID: <0f9ff2a9-d812-418c-a494-348b497e309e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: Jin Jo <jinjooo0321@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
        linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2luQuiQw05vmP2ku-KYHndgAcw2cFTTw
X-Proofpoint-GUID: 2luQuiQw05vmP2ku-KYHndgAcw2cFTTw
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2263c0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qOQG-nqM748sf2GxuccA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXyJ/XkJnZVAWw
 IJWaqQfIc5rDVKTLJqoIhTq3bTBTHNyy7LFxfosJd75gprAwK43UwQI0i2d1sztL++qv6pV4IQC
 EeixiVSDU3rX3paZ/x7+2au3qbWXuaQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX09YLCzDWxXyA
 NrDu9IflRIpdea2qRK65+9msLOETb/ZLPf65lK2aI9rBr/DQ4IwQNELuyetkZchSwB9dHl7/751
 3yUiUdUYqTFQ4ldt9VXpcTA3Ecny+b8Q6i2H0ezFeJ2TsNesjFTBP9xyLyXt4W0zaOZUOYwneLd
 bdku/Gg5M0ALhmAOJedO2yJr+kEUBWQMwWZr+Q/n1ChceH4HLtulKWDG/V6tIhJ9nSB4X8sBnBf
 5Qb2S3Xf5d1xKqAVZMXb8LdHq6EPFFDSrNEgkFi7orHmAZ+eZmMLKxqbN+Cger/jMMVpns8SVnk
 Hpjzkn8el+aza3ccEEG6IX/eVxdP15ioEFpF5jHltrfGJhRWT+wMDQQAJFXyfexLnC0k4TALdoK
 xGZYecu+xdpiphSSmXdt/lH/ycuZz+3C9ExDN/72GOz9LzXnltRQR1N1AKcZDWcWn6MBsWfp4SY
 CE6frPjETryUI7UGaIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ein4h45us9bcqu664mnmz16kwk4zi6w5
X-Rspamd-Queue-Id: 4283B100009
X-HE-Tag: 1797415873-410047
X-HE-Meta: U2FsdGVkX1+Jm29P6EjskFSYcxq6/xZ5DhXPs18mh03lgAE38Cb/kihgSiv9ROvyfBAB8BLViGwEQlbfHLb79XdiFBsQ5G76ONcx/6tdxMJ3mF20Kc9WHt55FIBAeKrVFFQrFTKpmmL2uYnEyecKiKoFVGbgnhW6+5UwsQNlEVR9/+zTFfJKhVns12h+1XQAOXK4W9GTWAI6Fk9sbaJJr7TkTs6EkoLAyMRlrFFozvI6IwrhAjIh4C/cXnNolmWRivwSDD3UHIIXlzTOpOfn0YcyX1eBmFm2XmzKychT6LLBwQtZLyc0GvX8HEBJ40qsbU376LQIm5DsV7ctdWkGOBEuyC4oHBh5pAKPDhSGJq5QpFDtbRLKNs1ra4iMMf59jXNXYnv4XzPQ19tXIhJuOVuHEVcDIDD9IqDrty7/9nnqKKJ7MOTvl1c9WWvUM7eKtVE/qBzJcvbBNULf4mA4I/mH55E+ZIuRqQC8OQnotm9EPEsXN8mDMYTxhrBLjZMyeI+qguiTaGio2XEm18KBvJUQhFZ0BuUThNPYTs4zXohCaeE9cmZVVDB/uwwuGyhEo4OpDtNrkOp6EZB+jiblHDWLajkAtMBZ+VVjD7LVnrasMz6NSEW1t4/29Josgu1D37cbG/Bkbk0HD/5q7Tx5HERCBeQ2vasbbOv8jrOhkHN+x2Q7HG1ENAMGsLlDnBJ4NRkt1agkKRneiSSwKSSLP7Cu1eRbPrMNKtn8QxK0vy/M3Lrc2djmH2MlvaGFbl/jr8tX6xlImVhFSD1XQ8tAnaXW3U9TDdrIcfmLYTBUxE7KZZE3fbIIVrl7o+3rnVzcdhLJq+Mt4ndJ1dbgIs1KCStYj1s2eyEh02Oc3IoDITyJnU55CcOmKJR7CQuOzL77DyBQx/KGS8GQddy8zOv9JGwYiXVihPAaf1rybrGpWvYHpSV/IwENFaa/W1UZiGebzpuinQn2KfNApI61U4U
 6227dfsy
 F6RqrtEWo+1b8n7NvPn99Lvo2pbsPoKN29xqslava3k8Gjr2zkf4WfGK6yZQSGw0u5ljM9R2GvteVfI4E4Ym+JSDvqeR77ccR4WMQcORTFJTb1x6vue2oaajZZVBsMi3pw6+cqX2rtnbo3p9v+/975/SDMDLoPHWJ9I0y7/UFcwpt5RLf3ZN9bjoqr45Y14PgR1/6Bf0lMJW0ATzaq1VKpzuzcQC8o51z4r02gW5D/GkbMK1twNQoyILxGu6OQww2kxKzXL5OEJFFkSQFHwM9KkzOD0asIOKWha/Mt8NHzwblCqamruGWGcfOwZdJ+Wz/mLyK5p+ypT1or1cSwlH2FFgfCVIPSS0VXEaTwvi1ShQLmQ3RdiKkMWfZngfJ/Hw7OLVwKz9V/TUck/BNdRxynyfrlXPM8GHw/tBxQQv57Nvx+VTaLQHPJMDK5VlcxTlxh3tt/8WZ/d1IQQFhjyETSNh4PHyiK5HuA4MzupH3lNSBfRghRXxBuRv3onzOpddHxgZAYaopR13q0DCC1jDkVbbLsVrQEa2Ji1cE9fre0iUkkgLt1/AgiDlE+Jcvh3grExfaYNUC2xAqyBLJ1TulXxqDo5cVqgXXw2CJwzSkM2pEK2BWV8jE6jK/Hi7LYAsRmVBn6Uo3VL9eVzdLaObT4tMapsvIZNeJpW/873kzzoCDJ7w1YuD0VrxehaLiro+KlzMtifGOkp2i8WFCwGje/C65ftHvnYp31RGzX5ewr7qv+qItwlLQtYqCumTGCvSnCO6OWT1pOnk06kvdBW56gJ2lZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jin,

On 12/15/2026 5:11 PM, Jin Jo wrote:
> Hi Georgi,
> 
>> Figure out if "ceiling" the right exposed semantic, or should it be an
>> exact target that fails rather than falls back
> 
> I think an exact target would be more appropriate for the
> ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
> ZONE_NORMAL and the migration succeeds, we incur the cost of copying
> the folio within the same zone. With an exact target, if allocation
> in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Thanks! This is a good argument.

> Is there a DAMOS use case where falling back to a zone below
> target_zone would be useful?

Probably not. I will take your suggestion.

BR,
Georgi

