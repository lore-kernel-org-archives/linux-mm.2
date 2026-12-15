Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6636606A32F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JYrg482X
Received: by kanga.kvack.org (Postfix)
	id A7E056B05B1; Tue, 15 Dec 2026 06:38:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2E606B05B2; Tue, 15 Dec 2026 06:38:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91D386B05B3; Tue, 15 Dec 2026 06:38:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5C3B46B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:38:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DCE091A0E41
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:05 +0000 (UTC)
X-FDA: 85546018530.03.DEDDD43
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0DF221C0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=JYrg482X;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf18.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334683;
	b=jBCxjA/cvQPnXzZYMN805+1yyL4Nu/1rlm34STEYBsX4jtoGFQlpQBDXAO6TW8/iOf1Xuz
	1QZLlhXkg7bjr80IHp7OzYqO3pSDzcEkczNoRP5GnaMP7QSIprLVZQEMIdAwgiCH2qwyfD
	hligUOGOyaIb60IhX0+OYpUsKMrXYlg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
	b=l4mWrZ/k0cwqsPeM1mRUiG0Op43TaGzqwEzmwwDRIL6w97PBVrgtN58ozo/L0Wfq9H2Ome
	066zqruz9dHUIoRYPH2aFECrWggBASqkgaEm7loHA0prRbEGMkTIRlydkfXpIVCZP3OlAX
	c6ok+t3G6YCrKJWmTAmNPsOJdQEhQX8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=JYrg482X;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf18.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U25r2433872
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=eBwPQZLu8l89bV3UpUXexx
	mh/fbam1cDZ73c7IzkJ5M=; b=LoeHuEOkPMgoePs1KZ90kHMtSaIvcLy6eeNip5
	I7ts7B29iMF3EUwPbX7t1QaPMbewPVS7WEf6Edimv3/KW7XyXujYPWzjfmLR4ran
	NJJuTfmP++q854tTzSLDYZqUbAcQtsX1kj/N2dcPc72TqLSAxay7ldZ+JvfL9FUC
	ji9W3xyGnkDoC1O1ujzco3vX9tyE6KS3Z9PhOwCvPPAQeT08kmpnUSv69xWRGm7w
	w4pmg0XN66tiYyxH3Ofn8+aNK7F/D14LxV6FS9N40T7ZVcCNgYZP/F8E9HS63fb3
	IxOR8fT+XdbmEyniH13hZ42RPpxuNrSXlVEq0H1e9n+ZUMJw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1463-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1947666eec.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334681; x=1797939481; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=JYrg482Xx1SDE3dwoKgv/7f7nBOjwjnyRg/jeG/hoWJhculxGqW1+hhkh6RVsc6D32
         AhuZdEE6th3xAHEz5oztLvt2WgYJYuhpXaujwMj4BAIZlN6tgLnLFuYAowOUmyVj9BzT
         /XZ2LPOcHB6SSivlv4OTF+ll8bgHm9jp1N4V1BKEBXF4PBj3YfSfEzczZRS8Kj68GSEq
         aZQq3sk5wYtpr0m8kI7+0++7oU5Y3sGSOASi6ZtgGh+IkRqPAwpyUSBlLisLiMJZGw17
         H2CfgZdFWEEpBgVoP/7i0a8R9Ej/VhH4Zju4qggSXk7LadCuWgBxzZkB+7q/QbA2916q
         zqNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334681; x=1797939481;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=lcQzMzNWz8pWDLFCMz9e0+3KbPw4EdFYBe3tH5xI1MMvHGZtSu+m6UybN9iQWzTtwL
         AWu9HklLMHcM+oASLZ8XaEFuHeNjYJsyZBhIDDnPidNLDRKxvxMlXVA/iZ5iYAIfFJsv
         Yy1mI2DLTZryIUBqwaUzeMEYTgHGm09P3JSmKm3TBJheYQcJBSPs7+kWrcV0LAkLqp75
         Fwxxh0Y2dFNdbZ/GricOQqQZbx+B90DMk1B4sBDdTbHo5gXKtV6l7Lq/nmkN3keFOsOi
         WpQv9+fiL5ybbyT1OPAtr2cCUL8pMRF/cMjeZJwi5WKZL5Mio+SsoeC+Zroiek/iIYyt
         pk2Q==
X-Forwarded-Encrypted: i=1; AL+hErGjGfwZtCkJEVdItqigDM4YHA1KsB1U+Zvl/e8mp2nWdqD6x9CvBs9jTfw0a0aELnrIQ2PI1T0B3A==@kvack.org
X-Gm-Message-State: AB4q+uHDNpKKBAatltV1Baj0BnUIAgkj96wigJdxolzQoCZAGMR6jcm1
	QZblf2gqqlZwmIN3SZoMBzzlk1dGVmVtjYrt2TwH7euag4bNPL+SO6jxrsbuG3MuO/FHPVUJQVQ
	NyHG1gDLaB1zYoYHSUSVWLdhyNz19P1tzCzmT6Eiqzdihpfykpwfn/w==
X-Gm-Gg: AZFdTZezsyBh/RCgfmI0cD/1Gx2Y7Lp7Boj1HL0ikJzwsyg3hOYQYJQaLe84uA37SMc
	SretEGqp73O8mYPWQJENYyE5UoCfRtkaqbn9Vu6DNoDV+Q7+rUEnzPFnJfozZuSWT6qXXNZU8/n
	ebC3mv+UM1vFK0EpJ2wxKIQfACaaD7VKA5IfpwVztfYecItjdNFE0/HYfyf+6KJrZ1+BUnfu7FE
	VHqAMIXUOR4Q8fKlqhcosQrpq5rFvanRQ5EcU6iZgKEd+hmAqBB/Hudb06RI1HFPkcGz3fjTgag
	dUmYy1JsXdZsFnMr1xS2RgX+BykvBnZ9YLr2NyGIZq6KZ3roM1Pk6pBlkcmaxhWNWU1B2xlIgAu
	1K8ZgwoqfpEhyx/J3qQ8k8q54rvh5nluIoN8i/GmVQfQEUYM//6EB1kg27umT63MFbSFp5S8Fjp
	+mX9Hj0cZ1vfKFBiSOEXbMP/h/vucR6g==
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11747079eec.5.1797334680596;
        Tue, 15 Dec 2026 03:38:00 -0800 (PST)
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11746932eec.5.1797334679858;
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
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
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 03:37:55 -0800
Message-Id: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX1ajboGh9jw5V
 XInhg7/oHuyA8Z/0Lt+MHstlZowV9gimE9o9ZdRDsTzQvRGy5xzj+3KcMl9qLAfVDHorlGEA2iF
 OH1RmXYrbJ4CeZaX4vDvts07qDETOkg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212699 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7c2DSRdwlPQIyOYFp0kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: ABEiD8fWI3Arj2qV7xOFX8wiF7Dt5Z3T
X-Proofpoint-GUID: ABEiD8fWI3Arj2qV7xOFX8wiF7Dt5Z3T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX78GIWN99WSM6
 4Inkd7ttFBwiizrhszZQ+o+w3rgfBxxrE0jAdvtXDgtDXX852uZtMkET/zL2UjNGsHn63BNvB5F
 h48+yMyWD8+R3U1fpmRGx4UfBbgjANI0yvQFleQiskx4wZgOpVCNoTMHvXSXyPB45c1msh7mSfE
 PJgxborukmOzGIKOZ5HAAhRVB8h4dygQkSTgMPdi1xx46m4OCew15xx3ca9CLN0zRrXtPNPomM4
 cjlIMdRg4Jc5cqjDgNEkP8uigGtmgrD8Nc6Pag/ecXEOm717YSon6VoiDqk5M7ZZ8P5qKBsSWh4
 alcT5FmUZ43fXe/BD7QdV12txakUWnKUrPa2ZDZSo8mthjs2hO7SFr3AbuYafyGakAKYAK16cxE
 drMxl3Q7l0dHu7n2KJoQ5gva5Wj6fK1uWIPjf/1gOMTLU/v9NLDzybLzIpR2CwjyWTcFSp6r6/K
 BDGTksgCblboRprS0YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046
X-Stat-Signature: j6ftxwc137wo6ekribk899s3ci1k3fiu
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0DF221C0012
X-HE-Tag: 1797334682-287731
X-HE-Meta: U2FsdGVkX1+pbaibl2Auzf3vkrw1yEhH85mHVOF8GlMrOChVqbw3Ssc2fwh+iwzDMN833hmlXMMdV0o/cckx7u9el3ghLENKi7lu2upTjLmm0SENOYAgiV7oCbMBu70wjZbqg9ib167hYQhSNrx7/rd58+laXIrcg14k+DsymhOGcUxgL1oJIx9tLAOR7g6A7lakQ5Rgn2Vo2ls9GQvXCtXr83zZ6uE6TO9lc64O1dzkfoEyU+WD5X5AQAU0B/TPreA+WQDfGagPiVXpfUcqHXZjW2kausjcgO5c0TkdMw5/OPuwStI0jFsfK2gTaNu30KFaFIGfV8b1acOVpBKNk6dYM8yhgOHQ+nuwWm2JAu9hxZq9wSRwiNm1mwqQ/VVx8inwHru/gMEGF9NkCCz8ulH2pnI1BksqFCzYzwHw24KHWBQMMS9p4At1U9cMiMcAEdkDdIPNF+OIAW19i21mXgJQcxDS7csRf7OirFy1kGKCuCmId0W9D9pcP7frbVpMje57O7i/mz5mMcLOKyHF/gJpab9umNjXbf8yS8YMwXgF/+L5VXcRDjR8yADPddpVCwYlTrbD+7sM76r4Qjavkxen6uCeFFL2JD+fUudiCafeTcl/OSrfFnq4Zo289KrjKHpA7Xh9fI30MEhGPptJuvaqYB23AuhtisxRAshcdMGCP2ILTE32CXppgrs1hDSfuOw3GbxkzsiMQpGdnEyCoWr/3EnDMAX5QnHTAjQxqGpIpRtEpdH02awQtqLolS5if8UL3bk2CgJPOb/vfRUyB6MiOeSukex2UNUhe1lKPBTHZY9JuiuLHyJMqaVmn5h8f9NmXSYz8N4Qe6Hra7CEFPbNim1/Tvl1S45oxtg754fQ01M6MtmNFLNz2EjELkm12pqSka+Kvhw/QXI4aOLfsF/WPUO1cY1s9iHEh5k0xgGQrxxSPT4vShK8hFYt0eMiXdamxlASTsLso688QYS
 bkhRkzDt
 fHNDa4axxOeACIoa4CTJP9HqnKLbWzHxeU6z2yM37pi2HsFA7xF4HZ8SlU7wNvo3AEaOpp5COcpWY1acGb6lE6g0mpdzrX5HtDVtkRXP1Iay3qBxF/gvErgW6YdIY77KcwQAFOxF/9i9PIhPW7pfwz3wVZsQeo6+odm5RPbJXw+lrL0VaBv8hlhB7631LOMijcRFiQiiFMc9HoYBlGCVJGKm+aw+quvQk/lW0aMzK+C163RGtuyBMBQME+Sx6O/VAEUFQhTt0lBOeO/OCRqkrNVfAIqrC7dx7KgEP1SkOBmJii3j6FMyo0YTWEvQpgL0t9Z4TG5KQ3AjixWah2ZvVvafhE5PGom44/tcZ/IrxxXGsUKF3xI5eq9NiFmN18o1oJ9hDOqKlV16vPZoQjL4zsO3YDiDT5mxhSl4NYv3xAFHDgeqIF/ZtrstFjPxsmd4k3w+z6SpbokE36DjsF40YEWwV9zi6E/K5nzwH0QDZix1v8PVq8eBSLzL1/euS1xhSUcMPc4Fe8ryTLJqziDpuds6j0kIp+jJWz1p+SJWG13LmQL0souvRTQ/6mFJseQOA4yKt2aJUX+MSOfIXHqU+m/EVb9cp+ekP1VPqFVS4EmBekmvMGijQD5wryzle2JqVqHBs+zyKzi7Xgsf74GKJbnf7Dq/4eepmUBHNxHd3t22y4ZHBbHgisT2pGMJ8DS938P+qO9AM52N1IbPlMOY//NBZ7fA4PJ27kSn/31KuasaZZN5sFQkY5RTSrHTLPVjypPBHiSNUXEOrSSI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
specific zone of a node, so that occupancy can be rebalanced between
sibling zones of the same node under a user-defined policy.


Motivation

On single-memory-node systems that use ZONE_MOVABLE for power management
(e.g. phones and other embedded devices that offline and online memory
blocks to save power), a hotremove+hotadd cycle leaves the zones of the
node badly balanced. Offlining migrates the movable pages down into
ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
movable zone comes back almost empty while ZONE_NORMAL stays full of the
displaced anonymous pages. Allocation requests that must come from
ZONE_NORMAL then run into reclaim even though there is plenty of free
memory one zone over.

Nothing corrects this automatically - the page allocator fills zones in a
fixed order and kcompactd only compacts within a zone, never across zones.

This RFC adds a generic "migrate into zone X" capability driven by DAMON
policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
capability as the existing node-to-node mechanism cannot express an
intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
of the same node).

Patch 1 adds migration_target_control::zone_idx, a ceiling on the
destination zone of a migration. alloc_migration_target() reselects the
gfp zone bits so gfp_zone() yields the requested zone; the allocator 
still falls back to lower zones if the ceiling zone is full.

Patch 2 adds a per-scheme target_zone for the migrate actions, plumbed
down to zone_idx. With it set, the operations layer no longer treats
same-node migration as a no-op: a folio is skipped only when it is
already on the target node AND in the target zone, and migrated
otherwise. This makes intra-node zone balancing an ordinary DAMOS scheme
(e.g. a paddr scheme over ZONE_NORMAL, action migrate_cold,
target_zone = ZONE_MOVABLE). Exposed via sysfs next to target_nid;
defaults to DAMOS_NO_TARGET_ZONE (-1).

TODO:
- Document target_zone (ABI + admin-guide), add sysfs selftest
- The vaddr path not wired yet — only paddr migrate supports target_zone;
  vaddr weighted multi-dest path stays node-only
- Figure out if "ceiling" the right exposed semantic, or should it be an
  exact target that fails rather than falls back
- Check if a NUMA_NO_NODE target_nid combined with a zone target (migrate
  within each page's own node to a given zone) is worth supporting
- NUMA_NO_NODE + zone target (migrate within each page's own node to a
  zone) is not supported yet
- hugetlb - the patch1 zone constraint doesn't apply to the hugetlb
  allocation branch, which is fine for the anon use case for now

Georgi Djakov (2):
  mm/migrate: allow migration target allocation to be capped at a zone
  mm/damon: support migrating to a specific zone with migrate_{hot,cold}

 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 23 ++++++++++++++++-------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 mm/gup.c                 |  1 +
 mm/internal.h            |  3 +++
 mm/memfd_luo.c           |  1 +
 mm/memory-failure.c      |  1 +
 mm/memory_hotplug.c      |  1 +
 mm/mempolicy.c           |  1 +
 mm/migrate.c             | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c          |  1 +
 mm/vmscan.c              |  1 +
 16 files changed, 112 insertions(+), 15 deletions(-)


