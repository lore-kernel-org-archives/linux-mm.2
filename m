Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CBAA606A329
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq7f8aqD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PKXWy42S
Received: by kanga.kvack.org (Postfix)
	id DBFFD6B05B8; Wed, 16 Dec 2026 11:19:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D94766B05B9; Wed, 16 Dec 2026 11:19:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5EC16B05BA; Wed, 16 Dec 2026 11:19:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2A3826B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:19:09 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B15171C3FB6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:08 +0000 (UTC)
X-FDA: 85550355576.09.E1ECE19
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf29.hostedemail.com (Postfix) with ESMTP id 09B44120013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:05 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=pq7f8aqD;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=PKXWy42S;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf29.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437946;
	b=5JmB3NhgVKG2151Crbh3AVCCjXikRLIdGRpS/G5hDuu7t+LaaB0TNkfjoXY74TCUDZbDva
	vjkToBc+2/D2zRUUyeFOkwUIaQ8c8N6tM/cl3GdYbDYhLlRIwD8jARMVucERYwMxbNwSqG
	usZnlJwW4N6zgY7s8v6W57lnwLVh0BE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
	b=KY1oPSm5TcqB6cWnbPD3msnbEk1svoa/jhmposOxKnCalrSbVbBCYsFhWl3H2PC/om3rEU
	K85zupeSv3HQEKwv2h/b9L0627Reh4SX1Bdm+Z58hYD5guy+O5CqpNyojZlMxi6L1eDaKc
	/ChAtarElJGFVP4fENKH4HqS0J8fI18=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=pq7f8aqD;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=PKXWy42S;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf29.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFou3W2893696
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=; b=pq7f8aqD4B8IeFgQ
	SBcGcX9LVjpbwN3Vcz+pTkLQFemt28VKb6GBPK+dgSNt9ZQ/Q6JOhY4+CgIyXP4i
	sms7K2dcpW5tBlB+4ds2Sg0XhuvEpI2kF+tQ8k1ixx2uXnzNWuZoKyld7H01TaBt
	oWrqczUBanT+vDgVoyFAP0MhadHB4wm0D/CONfbYhJ3HATts44fRFiDB5bsRV4ef
	ikCj9hYJxRuHCBxTtt79211W306rHjDgouiSDV/15rF1Nk+KvN+NQb7m2PAzmye6
	IFkFGDf3+VNZmgb+falVNLzBIQp9YvNAksR+U4NUH/f/qTsgecg/FCMmNaxqQfbQ
	VrNI5A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crgjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:04 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d27e34c97dso367623137.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437944; x=1798042744; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
        b=PKXWy42SP76UYCZ2Qs2FVESnME0YOnFzhmP+P8y7uRnxlsR985JA75dw9WxifQGzzd
         0RoJGwQTQ4yas+yMnGRn7E4tS94DN1K/+phTuqXle4Ukuv1rVrIknS0m+00IJqoHqzXm
         payc4iWYo15qGBl8h6B/3oITl3LzXqp0TqtWCsUDyVbK9aFxqJlBeM6Md3hLJwbC0bu2
         eUzUn6LODqDCdZ+O42ppO0iz9+q5nrAaZz7/1Gy8TQQysfbNTnytQf5E3KYVk9Zy76or
         TZR+Q/9DJ+5TGwl5ccbWUPLwlRoqEcj1PsuJw4BTWBhlt1cnE0ifREzV9Oye/GiK8rfm
         ztLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437944; x=1798042744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
        b=Sf3k8oxkW+jyEUVhK1GO+HfWd3jBkMZxCjlld9feKZRMwmHapnalAjFHLM6D5swG5A
         AiFIlSdwhblwbK74u399qwbmFWplRhfgsxbOZShqSwmfLW0esVlF/KPY3ceO1cFJsR74
         OlMR7UFzLOzc94yAWRzQnCal4806YKXQ2g+eXP0OvW/f6kfjmdMwQqNNiL5kv1j1/cvf
         T9FNdIUVW0b9JP6CbhmJgNOEQVEAaVOj6TWkUNFUh6nJdn9iMkijL/EiyV8M/wXi06fM
         fDkY1Q31jC1wH1PE1rQmxlRcswS8J3j7y5QqXFLxeHBMhLPoSpMuNWtHIeKsdBSl18Ix
         G3aw==
X-Forwarded-Encrypted: i=1; AL+hErG1OrKXGA1BpHVyVuQMXbZ4YB7P02gFkiLeyVIJyuEke+s1LAp6JNvEkJumjNe0Z8YfG3tt/LwW3Q==@kvack.org
X-Gm-Message-State: AB4q+uEL46bBZb87ORMGA+FgLcaErI7AdwrSfP8GpNYLfFTOlw6WL48U
	3+iSy0Y7zvqYJNUUrO8IFxySrNqwEM6gcZQDpAA7zaegXOUia2PeGkISnF9CWgbJ4helUwjSaiA
	Sg1xY6vHIb9gFcXw0b5OuhBJhTz4mzAanmnczZc6G3nDKwucqf1VvLQ==
X-Gm-Gg: AZFdTZfUm3lIUFBH36ijbDFqQgA8WCbi5fbrEybCzj1J7g5Zyh0Glebit39KoohRAaj
	TSgRby++R0W4jFXAAkUwvT0HQyTeETtNyBvV+X7wHShsLq9AhHQjmHe78XWtyI/gG7Zt06jDa1S
	YVgsuXZVY/6mJfiHJrR/lPsoojNMo6e4J+Y6Z2+LPMZAPQr1Xg0HMOSUhdO+KGtD/jPbLfngOr7
	MFeGwPwqcFXhK3XzjZsEzoLovg24yaVmvV3rZrnCdtPzMbg8vWQv3QU6XuR1Kd2wojZsK1FkePb
	db3VBAI2N8XdYSN01mF+n7nZZMAqC4Ora0Y0aYsR3/N7m9gf+xtOELdaoeina74S+N2bFD3pnwn
	ySWtN68hmtOC9l482pIIwDIUhv/c9K3jclL0pzphDPur8qz6poYjLLs72itW74PUb97kSGNPmgh
	e3NGWyHIKjlu4kh6ELxY7RGXwhIctjPjGMp9PQ0PHZ5xBGrT15Q+hE5M5pKGOKLYuIxTc0Bi7pk
	Q==
X-Received: by 2002:a05:6102:2d0e:b0:7db:7ff1:e2df with SMTP id ada2fe7eead31-7dbd24969b0mr879900137.8.1797437943723;
        Wed, 16 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7db:7ff1:e2df with SMTP id ada2fe7eead31-7dbd24969b0mr879877137.8.1797437943165;
        Wed, 16 Dec 2026 08:19:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:19:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:49 +0100
Subject: [PATCH RFC v2 4/4] devres: add kunit tests for devm_krealloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-4-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Johan Hovold <johan@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
        David Rientjes <rientjes@google.com>,
        Roman Gushchin <roman.gushchin@linux.dev>, driver-core@lists.linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7164;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bAVwh0dcqFiNt6ohdw/kqZFfUpKXBKkkY2Fe+Bmp2Tw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrns5bgRmS8El/X2TrhgOHMr+P15NKakiIqui
 rWrjmp+9ZSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 w4iNEAC5Rvvl637UIonQz91adm0x/4J/BQbM6rBtYXCfpu4xn+AmvHCK9ypa0uhMfRZsr0+kNa1
 d7gZclC30WJ/unHQlarFudyMxx0bBc2NXIJZNCm651IhryLehs8OpVhBlSSCHxYI/L8JmIVIiyp
 QIF2l+JHt2qQkl6600Rzc2vt72Mx7hfIIFr6osc67HRNrQkyrb6HZA9qvzSX9NMMWjHiFAL0mUY
 3LMZBotuvFy36SHu/fZrK/BKslW7uLwtMpY5DpfQRqNlyParV7RtlW9B4x4A7yWhk9MU+HF+AQv
 AylAYh4I2cFEbocykAZo/bKIid7Ge8Ze9B3bXgM8IrFFrEk9i/sRxer78rZLmi1JP/xW0+lO6XJ
 X9wP6oRRSlhxLSRXqKvJ0E9yk9c70bOirluwg6RjMz6+BAkvsmeNOui9dLWLi8W+0XIallFSMUz
 saGKE1KjwTqRuB6LLl64O9y2UYtfkB9Cm7Q2aB84o0HsCvQgTc086AFCsQE8YT8sWkjOu6sbMMH
 p3uLWauGafoDi9o9bNQ2AbjNPJZkASbxqXQ68pWuEZYtGUSoYHF2WuJH5CvEganhb8YKtifzk0E
 roytkeUJMcFyCW/mgS8vpl+kIr33n9g02G8auyDGOvFKNpPrDw0vBuMVCsXNk23bGrsGB/Y25GW
 NHXfVQY8HvOaQqA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b9f8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=oi_sPE5UH4MUlQd7PLkA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX/Xo7LnnIQFN/
 uDJbeOg2GtQIzys2w2P2Un4mAt5/LuA+qaqj94k7dSnjfLMT9BbNFLEScjUjCCkcBmAkiIxRGLi
 hCloIE80OHNhAjqodZOL7EjQC6JFlNM=
X-Proofpoint-ORIG-GUID: CBDNUMC95hBkvlnyJxEmxVG__WU6hMW9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX7bfYpifzucg5
 uhciuUH7hUjnH1l/1yExkHf+oQDr/FP3RtyyEZO7W+ubLe1EEjkvDhZKKyurRntiKOVDld6h5sn
 qQZWi8NXXkrbVVN/CdcTfuVxiLn0bQAHJPG73WDEuqA3sy3gnKQyqPWT/IIPZF5n3zJ4ENtBUFF
 W92Pkg5NJsYA3dBMZaHNQOY5Za5bGswZ3iipcHPVF4Y3ud4h8YV1VCH6cuxo64iPyKeA57e8dq9
 brL0wrNmbl1e+3g1JsuvLK46iFjsGWjWAQJHGNya5VCAubRlq6+/dh0aCz7bL19gCIeShbqFX81
 DorV9WAKOuuVJm5+N6UmsrCzlezBFBXi0UoyDDLJzrGPkQpvd1y/tWQY8rr1tbVnCjO5paG4+QR
 GYBrah6I9RXhD0a025V3bBXgj5jM4j73CloNvnAjqj144Dl0XZLjJrKY6ihm1BTqveJTch3HoUe
 dh63XcURJJPZKsuLHFg==
X-Proofpoint-GUID: CBDNUMC95hBkvlnyJxEmxVG__WU6hMW9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ujzx369zzt6bawhh5y4sw3exgu4nj4q6
X-Rspamd-Queue-Id: 09B44120013
X-HE-Tag: 1797437945-589009
X-HE-Meta: U2FsdGVkX1+Jpl/N+l1/eduiNxEQOz0x9Df2wKJbiFBSpVOOsCGSDh2g8qTYAl4/nHoMrv8v4YpWRozjCtw6PPRG2uaBuFccOpunIyBGlLzrl3IEnrvtAf5PlAReH5+gkNm/2kcTzjJ01CHc8hIL8D186CGiP4ARZhxJmVU+6J0akGXdLpXmQ6pHfgN03ulTzlwwhhTfzb4CVb3z0/KZLjv4SIQlV6rLuVdtaKRzaUU85lUWMRUn9bYiK5I/lk2ZWnLOSLX5m50G1xM52TBY4PGT6DAo8NcBGZ3ffx4aGni89TBHgAuluAs/YgHuUaL7SJBT27REfa2A/AcoKxQVakCyil33JZeKTyNAR//WghUvUuWsh0U0A12WpWo+D0mhovgDrsL9GS4ge5MrEOSrCjB+EkcWUImIaOe9XGSRFpHHoJUjuI3aix/F3gKJropawD2SOdm49xxAXq4EXuBfhiTdXh22QLg5n9Um/HxnRER40wQnEQa88Qtft8ZIWvjM5IFJYr2lGkmzCONQne0PzvXpNJQAHA6BbdPCHa2UC/7xd95FycioFdEqnl3jzOCF2awmlUcvGw5cXjje8xkzj/IC39LT0P7hKFvoBTqozNDfi9KCOY/CmrhHAb03afHov2OFEVQAIVDguVxpgNyi8QVt7ynVn6pLF9Zpby8hib7j33whEI2W1XSp66hArv3xKcLmp6GS3u1KYd3A4zc1pznhwW6Wec6B6oavXAI59FHxxfKXn5Bi5UgPEf+3p+rP9i8uUgbrkt678+CX8cKQS4oIlkWJxvcZL/PFHoK1RU/Y+ROwJxMZwtxUw0UKkgUsSAJ1v++SQsZ0bvhQiZvJdP4Lb5boqgtspzKs0lOYhs5SZxoZAWx3kJT5bL5gKI8e5bNvYpt2ISBHph5dUNEGTZPreuVWJ2lQjEzPrv8tVVlNQlJFC0NYYNTIStdXlpRqPh8mLrXdOKAssYaovlj
 shgK6VpT
 hBemIEAcLBbZrRRr0futbUtlqQq9CJjBkDxWDckGhWeEdQWAEphG3RgJimjKRQHszJZhwgI5iHgmtb+Hjycgotv02TIrhQWkHsavhp50trApZBSuImdWXxifA/ZxRJWcdYlj+DwWDVkmp2TvVMDOzf9ct/uHg8tzQGznMjpU45M0Yb5PQ0pnzehP8cPMDKK7E/9uNbgAL0+X2vMe6hZe6R8rZ23JFltf+dRzIHwcBRXpKydpZ0za615h93HauqVTtANPTjpY6KOIYJM/XVClOvGOyzKiZxobdEAn+2LUEySug+ud2MbpWTkO8iPjW5Tj3o13jk8I4uwme+1jg745FsH7s+mpht1zVDMO12PQ0uJL8rLZnLzrvE4ekhAS+dRpaF7uwWbnFUbDtWGJwt8gu2uXn9bkDCYTWfbV44S39Gp62GnC81aNZDiR35x8nvwgcTr6X6hvMgNC/mx9zMyM2P33Et4Y/ExdAbDnFTdkSiovm2C4+D2VXhdcvPazuCHVe7Tw+QXLJhHwy95RXhnbtC6w9R197+DmJMOy2uffZZG0lWePmZ8ilSRuiET0+01Y3XnU8OyYrQCA8JcF1P2j965u1eJhioXW2xzOgMVRQyNBAwi5fuq6swwsW/hujo0obavna9LiwrwuVv60BGfA2K8fc6Vypq8kP+wCs74HE9E5G1tXZcJwyMzxMCzLE7ja0H6o+dlylUuyLY8LjgFICQBsWF7GJZBbFwKaW2Pyh1sDkyiKiwkNKS0ENTg7EFV+HAbhM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add test cases covering in-place shrinking and growing with __GFP_ZERO,
moving the chunk, NULL and zero-size arguments, and rejecting chunks that
are unmanaged or managed by a different device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/test/Makefile      |   1 +
 drivers/base/test/devres-test.c | 199 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 200 insertions(+)

diff --git a/drivers/base/test/Makefile b/drivers/base/test/Makefile
index 9ced7bbd569fc49ba2719aa0cab57c7d8245dde1..95f96e0f6d7a093ab4e3585ae65db5c933c4715e 100644
--- a/drivers/base/test/Makefile
+++ b/drivers/base/test/Makefile
@@ -3,6 +3,7 @@ obj-$(CONFIG_TEST_ASYNC_DRIVER_PROBE)	+= test_async_driver_probe.o
 
 obj-$(CONFIG_DM_KUNIT_TEST)	+= root-device-test.o
 obj-$(CONFIG_DM_KUNIT_TEST)	+= platform-device-test.o
+obj-$(CONFIG_DM_KUNIT_TEST)	+= devres-test.o
 
 obj-$(CONFIG_DRIVER_PE_KUNIT_TEST) += property-entry-test.o
 CFLAGS_property-entry-test.o += $(DISABLE_STRUCTLEAK_PLUGIN)
diff --git a/drivers/base/test/devres-test.c b/drivers/base/test/devres-test.c
new file mode 100644
index 0000000000000000000000000000000000000000..6a5a4d68ca94c6eb4cf62767c426468d57deedde
--- /dev/null
+++ b/drivers/base/test/devres-test.c
@@ -0,0 +1,199 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) Qualcomm Technologies, Inc. and/or its subsidiaries
+ *
+ * KUnit tests for managed memory reallocation.
+ */
+
+#include <kunit/device.h>
+#include <kunit/test.h>
+
+#include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+static struct device *devres_test_device(struct kunit *test, const char *name)
+{
+	struct device *dev;
+
+	dev = kunit_device_register(test, name);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+
+	return dev;
+}
+
+/*
+ * Shrinking and growing back within the same allocation must zero the memory
+ * that was exposed again if __GFP_ZERO is passed.
+ */
+static void devm_krealloc_shrink_grow_zero_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kzalloc(dev, 48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	q = devm_krealloc(dev, p, 40, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	q = devm_krealloc(dev, p, 48, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 40; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+}
+
+/*
+ * Growing beyond the current allocation must move the chunk, preserve its
+ * contents, zero the rest if requested and keep the new chunk managed.
+ */
+static void devm_krealloc_grow_move_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kzalloc(dev, 16, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	for (i = 0; i < 16; i++)
+		p[i] = i;
+
+	q = devm_krealloc(dev, p, 2048, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_NOT_NULL(test, q);
+	KUNIT_EXPECT_PTR_NE(test, q, p);
+	for (i = 0; i < 16; i++)
+		KUNIT_EXPECT_EQ(test, q[i], i);
+	for (i = 16; i < 2048; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0);
+
+	/* The new chunk must have replaced the old one in the devres list. */
+	kunit_warning_suppress(test) {
+		p = devm_krealloc(dev, q, 32, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_ASSERT_PTR_EQ(test, p, q);
+	for (i = 0; i < 16; i++)
+		KUNIT_EXPECT_EQ(test, p[i], i);
+
+	devm_kfree(dev, p);
+}
+
+/* NULL pointer: equivalent of devm_kmalloc(), the result must be managed. */
+static void devm_krealloc_null_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_krealloc(dev, NULL, 32, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	for (i = 0; i < 32; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev, p, 16, GFP_KERNEL);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+}
+
+/* Zero size: the chunk is freed and ZERO_SIZE_PTR returned. */
+static void devm_krealloc_zero_size_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	void *p, *q;
+
+	p = devm_kmalloc(dev, 32, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+
+	q = devm_krealloc(dev, p, 0, GFP_KERNEL);
+	KUNIT_EXPECT_PTR_EQ(test, q, ZERO_SIZE_PTR);
+}
+
+/*
+ * A chunk managed by a different device must be rejected and left untouched,
+ * even if it could be resized in place.
+ */
+static void devm_krealloc_wrong_device_test(struct kunit *test)
+{
+	struct device *dev1 = devres_test_device(test, "devres-test-1");
+	struct device *dev2 = devres_test_device(test, "devres-test-2");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kmalloc(dev1, 48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev2, p, 40, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev2, p, 2048, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	for (i = 0; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	/* Still managed by the original device. */
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev1, p, 40, GFP_KERNEL);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+}
+
+/* A chunk not managed by devres at all must be rejected and left untouched. */
+static void devm_krealloc_unmanaged_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = kmalloc(48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev, p, 40, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	for (i = 0; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	kfree(p);
+}
+
+static struct kunit_case devm_krealloc_tests[] = {
+	KUNIT_CASE(devm_krealloc_shrink_grow_zero_test),
+	KUNIT_CASE(devm_krealloc_grow_move_test),
+	KUNIT_CASE(devm_krealloc_null_test),
+	KUNIT_CASE(devm_krealloc_zero_size_test),
+	KUNIT_CASE(devm_krealloc_wrong_device_test),
+	KUNIT_CASE(devm_krealloc_unmanaged_test),
+	{}
+};
+
+static struct kunit_suite devm_krealloc_test_suite = {
+	.name = "devm-krealloc",
+	.test_cases = devm_krealloc_tests,
+};
+
+kunit_test_suite(devm_krealloc_test_suite);
+
+MODULE_DESCRIPTION("Test module for devm_krealloc()");
+MODULE_AUTHOR("Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>");
+MODULE_LICENSE("GPL");

-- 
2.47.3


