Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EF25606A6AB
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejZplY0N
Received: by kanga.kvack.org (Postfix)
	id B4DAF6B05B1; Wed, 16 Dec 2026 11:19:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFE046B05B4; Wed, 16 Dec 2026 11:19:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C5F46B05B5; Wed, 16 Dec 2026 11:19:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 330796B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:19:00 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C13211C3C6F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:59 +0000 (UTC)
X-FDA: 85550355198.06.F5EF876
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by imf29.hostedemail.com (Postfix) with ESMTP id E98CD120006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:56 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=ejZplY0N;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf29.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437937;
	b=L9SkS77xjBAf7dsZxt4jnj/5d9F9UMSW9ikOh8nhYm85Qrm8e4CLacz8yFMIjdC8Aq7RJo
	tTXoXelJLEm10F3po1ssvMmXmmczYZqyr5Cu+8lExoR2NdjU7rB5UCcTF16Rp00UtmI7VI
	XUjJ7FqGRMkcHU6cJ4BFfiB9XXsA0jc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
	b=g7AGrjnIN7PnmlgcUW4fHSCGRWFuYAL3NwXwZvczswQqR1S1E1quSyrhNNlo5uP4inNmpr
	sMKI61fFAtdm3Y0/l+GINtLlaxudNKKCQM14MIs4Bu9dKnA6xKgZfZLNphlv8mnpFKVTj9
	NcAEfpv9xZhEfB4AwrHpdEZWCYboEZU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=ejZplY0N;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf29.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMZ4831887
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kyw5IBwVpU2ZtFyGzJEcAG
	iBBzcqZBzERuU3qzfJ+qc=; b=UYRGzm4W1ro+P/JqsLrx+iaN4d5JgdOrN2XyQ3
	vIRGaPN7VFn48nMr+xN4CxccSoCEu59atjSl8nm61XwS1qM4kHQ7NjSCBWvQqqgx
	glev9M6wE26usCTV8zooV0BL/xZFZ/aujRhj92z24kzU6TzipxFUbPA7gFyck0l6
	RRWVML58LWgCTQ3HTUug7+f6UoUZZK2Zv0A56zKk9/meZ3Bbvdir3U47ILz3clEx
	cHTF058T8XKxV4DmTvBDqKgJpAi+HWSsXRhsIU3jDxfn93iRRE6nSw9kwm1RRaTU
	IlGFfcaMTkMKa4T4/dNedhVRm8nXxkGcokx5zyK2kA/8n0UQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hns6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:55 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02370d352so813069e0c.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437935; x=1798042735; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=ejZplY0N9ftATnRdJqmx1uczrkvWD7Jnm7K9+s00XYR+dM6yO7t0zD+AGrJ8mfrVfQ
         XOLKtvysFgso0owPHcsKnHZUPHi/0uHz3cflSwU+nDfX3vW9q/UwQ9Yiw0WtPSskp0Kh
         YywvarPafswwPhT78/C8N2wNq+Gcgs7Nf7M5u65vDf0f8EH8TzuIyX/l/9utobb7Zno3
         7U6DR9s8dj/gdreb2kmdKcKZH3VcWbd1BRN84IXg0oHwUsOYDsZCplIMKPGH60hQLEWw
         hEuZ5QvfvjG0jJsX0AqnwGR7/p1FSrHicbD/516+WKRIVPCIzWbLINMVDXEj82cEp0a7
         nKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437935; x=1798042735;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=FWddMfKi7HPDB307E7WDVb9Ra0xkmO5iYmI9ML9tH4UBfpMQvc8Ymslbl6sODs8Lor
         EuSgwseBV2cY4/LZFK5gp36pVMtwcPNaWiIJbg1e9Ihg63E50K7OY/Lr40ydTt2eQA2Z
         mHokQQkFFQioAEdhmMDOvju8pClPuAkmWz4jki3lrlxYY01G9QWykNsofezY+eYAXvhz
         LDdpl4tH1zUzBgVi0bxRyPTqa7sJSdd/31zEm7YxAiQ6BEmmpHR8nLXw7ZjHezPqdsPi
         B23OZFqskZ655iHDDtgY9oxcOYJquJeZZDH6LaynWQ1cuklSsCYGBWuzH/lhGaVuqk8M
         udAA==
X-Forwarded-Encrypted: i=1; AL+hErGTj9cuC0/76w9wxr34kHtg8WZJJ6LTjXRiDku66aDuSv71T7g+VLb45MQEwOpEzkoSOiUV5ECnyA==@kvack.org
X-Gm-Message-State: AB4q+uGGPQsukFZEHuXHN1Gspadd1Y7iHG+ABXN9gqjri5qla2bUXtgY
	FPjVzoYHRZ1Hu4hjp4KwQJsKBBtC8P8aVmfXXbm03Mu22sna61fDwMb5kSFsNyp04zZvuZFIjDd
	rHPD/25Yg7r4bRnO12VsCcqmMFC7ey3oVS1+NM7+jQZd4LgCtYSUT0Q==
X-Gm-Gg: AZFdTZcdtSm+X+447cNuQPJ0NkBYyhvqTxYTUgj7vaKiwgeZefYy7XGusoB0RlpZtFO
	qg5nZnoN8xtH841Juvnu7jncKcflje6JRZsVlqH7sQ57W0hXZwe+wpIo79qwNhGGnRyAHz+dtLw
	h0fdeMuC4Cge5q3OtVa50OqV1aT06MYEquDk4/8PWYOtaK8AEPB9oyNG+1MEpS4DXPAp9uujRi0
	MXIa0OztOszwD4wwM1aecR+3cYew4tEXuwdYbtofhX+fBWXqVh21IZGiqCqzWvTx3H9SUadw2gB
	sjdn+AWmJXh0IIEHbxLpDaOZjVZWF16oKJ0G98wsUhQuZxeUThCWcYdgQJ6SFFJNchRltUpw3H7
	GbSLRngICTrssIGz90JQc39dTJtSEzFLajLArWZtjBieayqg4oZPSKrtDwNZtBgroA+h5fZR9Ud
	MTf7utL/5JgxRvcXFdH7JcuP0b0h3xbfpkLqLMs39hp7RCWmFKRtMTHVDn4D4yZzw05jk7bTcvm
	w==
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909914e0c.17.1797437934817;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909890e0c.17.1797437934262;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/4] devres: fix devm_krealloc() by reusing the slab
 krealloc() logic
Date: Wed, 16 Dec 2026 17:18:45 +0100
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOW5ImsC/4WNQQqDMBREryJ/3S8mJRK7Kgg9QLfFRYg/GqrGJ
 m1oK7l7gxfoZuDNMDMbBPKWApyKDTxFG6xbMvBDAXpUy0Bo+8zAK14zXjXYU5zx7klNk9M4mBW
 /5B2SllIZwYU0HHJ59WTsex++wfXSQpfN0Yan85/9LLI9+rcbGTI0QhtRS6WbY392IZSPl5q0m
 +cyC3QppR+EbIZoyAAAAA==
X-Change-ID: 20261209-devm-krealloc-gfp-zero-ec88af5258f2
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2255;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qMeZE2Jd/PGxQbnIIxaTDxjjdaIlxObUCgg168FdVf4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnrcqkC3rKKyDtrxV8jJOh1S8bTT8mD3qZEG
 XlVC66CViyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK56wAKCRAFnS7L/zaE
 w/2/D/41KY8fSpTpB4vN7NFIg8lN7560Lj4XYxBfsvshikfAs/KI6Wsgg2v2t3PKtA3Q81z9t/x
 Am2WH/HV1oF41YA8KIhD8XgzQReqm07EzpL+PjV5ebmQLorp9MNHWQA31ezvlNBFT2HQDx72rpm
 tfcx2pWbgoeaoeGD4SlKZnEYSx40Q4yTKz/xt5Ky3ww+vsK5HMrVx1idNeFRw6Nx7kmmLZeMRrg
 6dqRWd9o7bx82wHSdDWJ/1CZKa+zGeRvFIqut4W5MUGLYecJ2pfNYsfO59cQJPULCCVLfh3rOY4
 eV6X++eGIVbH3icro7WDAAPBiUHHIcnQH9e63q/WpTjfEvKMr+MPreqT3LEMleLH1s8JsttIUUW
 trFapdeAfCu1zw/GUESKxFJB+iwD3aSAoJ8TQpycSlgZHrGv2S3EJsSJuZDkIU5rxkXnL75Hcol
 FYWm/MNqosaNl9IX4fA3HvDG0SJsvMXBs286D9+EulkANyQVt4u/gPHe1afoGkDggZ2UosSSyyi
 LYH7cWIw7JecU+lr7TRhwyL2GE/vNn50ttR2N6IpjNGeb6j/u3bJAoYX/J900ijr20Xh9StQOZn
 HCAkiLLZnUZ4A67MLRdy4qOMAKMvRzH57KaPQxMm1go9fskVLYbApe9ZGOg6Gdl/2n9aAaorbj3
 h8ftCuYj1cP/J/Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: czhBcKLb77_17jF6H-WKO86bFAkN1rVq
X-Proofpoint-GUID: czhBcKLb77_17jF6H-WKO86bFAkN1rVq
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22b9ef cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=i3UO7hq-JeCp77CczxwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX1pVs8L8BECX9
 oGCMFVRPq9x0e3HXJTMp4fomPbLtOKthe46Z2jQdv2KuWAVjO9IlqX93SdG1wArMpXAkirEb66N
 ArKgI7k9B/vMq8T3doM6zOYm3ABQt6c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX3XbyiNm1I1lt
 6ZE8mE2yLZTtwkWCsBurh9YSpjW8AmbFIGcovHygoPOmivuxBYbdLGxJJX1ctqbYI491aV4OWAF
 onQ8Q0mfZm+ts9t3Da1eOvnJt1xUGjBgDaQ+IFnppZHDPtxPoxa2f/C0ddATtZeEV42eaw+XX0j
 lWD1EgnTbITQ2vJJlJZC2DwJPrSWMnVOxXIHxcKDmWkReobuPmbaJawW6LclRx3JEfBpcufpwE8
 glKlYU8TOWiJXuK09+Kf7JbUa5Sng0pWlhjwJS9qsZcKMlyKmP4NjPkEsdaPO+qDGxtWPRyZP82
 OgeGQvrnOX954yO3Id067AAzXYduW6dUPsdpYDL0fZyqd96czueaOkMJB6jJlaRTxqNfcRxn1qq
 glikUptFd1s+hO9+/ajgteHr29RDyKdf924Ke/UlbQyUSDbKUt00taYTQlAGV+95k7Vv99UyRVi
 ZSmzDPDMEG4xnsIg/Kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064
X-Rspamd-Queue-Id: E98CD120006
X-Stat-Signature: m6feiccq4pekaibwaqayhmz91tc674qy
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797437936-248202
X-HE-Meta: U2FsdGVkX19kb4/Kjz+4WSGvaLnvWt59XlE3lDeZqyhR2WtENP+LVyWyQK4WKcxNfehOOaZEUJOoJMEQMQmLiJmhNF8lkwaamQg4ssMPy9MQ0Nh0KRhjx7fSuxmoxi8TI6nfptpILiThy96NKeN4ym/kWD5nKn5gCFfcd+J7ugrQfy+r3rqjmod3NWtf6FMtyxcpX5iWCKWKktSE817WTeTMeKCsv4KjP2gAAfiKFduL4PrTdvSnuH4yOno3VkZmbz15jv7R7bRCwJEk8Z2fzIADljb8nGzI2T2N1kYuvaKQLZoUDaEQbvwcSlYP4wHwqRGkWyGDg+nZ34FdvC0+Uz7QsWU7LMCd+kyoTDvb5mla5qG0BPS7WaCozKnvUJs4z1EtMaMzogCCjVY8OfWrlHGr7kNMPDP0lpALBR+crzE/G9aEiIGhaeG8Cr8twP6MeLOKEC2nMKGD9YZISJW1wpKwSXAyNv23q88cTh7UD6WiwtqPvBOi5MVJkrjSiBxpvmfpbtHCUiSX70ma4HCRkeLCURS2rJUPgDCZzNMF+HzCU4SlDYBOyQNbZbhoF7nEAx5ptNBZqxKM1XX8FlQ35z69SN1dk8t6AXfh+DGMC+5o95uQj3xe0Ej9xtnjDNInSJtcqMRU0934TZqYxYy3wsKqo+lIb/6/+ItpkzUtzHWG/0BIV7lyrUeH5W9Bw/3RTJ9zbGx8pKebiUenUYK/bBgJLaQQRWcamqzpoUUTYF/2+as2xulpATvGthip5p7UQ1yy02kEjoO3Y91bN9vxh5KpsnPwqlLvGyUMer1k89t41oHsljuGEDY8dUIt7Pw3RwEBwiOaT92k/srBEmlljhP9URCDDqgs6Ph6+OVvIuvQZ5l5XeAeqdmGueUFRDgxFW8Hzm0yTjD64mgOdpaj7LZnfUrJDLD4qjtNPTvrVV1rbWEp6uqBBkCT2iHsLSYpqt/WtU+7Q65qHO7q625
 HgB6LFOe
 1ruCNbjwJjvjuiTCn0FomnyQI16NfWS/85oOOlITvFLAeMr3bPNxPuNNDSrvIpuJOCOvbTF5mVaYQ2K0pUtDzZrNbsy0pgVO1mVaxeQgE2vOAGs/3jz+CIfwtdHF+Gr+oCICj4lG9SSEpG/Yh+LZRh4yxH366fXZbcMojsAYm5/mYBjkEjqDIyOyfWmQUKo8fjNatvNFzxY/4QrNQdZWkV+oNQAgi2dj+iKgPyI3kj2zMha1kqa1wqLTctUbjWZUfbZDeOkw+DWJoQsrZnyh3UV6WXxTxlqXsgefN3oEmD4ozijkcbeci6Ycot6F1Z1GW55hycICCsbzT1xi0XOZrP37e+EEnrPFAXiqv+OmOgnljxYn+GzCpBSiqCm696dMxRZB/tO3NWkfpY3JDd5AnV9XJgz6Nt1XAfWOD5zfLfSbudLS9XE8U9UrYoQy6C4YyI1Ls1uH0poAP1C7vBlbSkaWbr5ZxPrqThpjbvg3MmB+ptX06yvpHEzFW+3/EeWWsQHLS1ytTbT4B5638w9aluracrRDVkEdlovABwKxWltRqkNpd3ObIIqYQIie+isQR304+qFQ1d9Ek2zt/oHzDBKHYlVQzOLT2fxRIM3DSu9rEvDiX4x4jd2opJjBTFniMdBfZH+I07aVX4zkAlPDt858LMGp3dh92+/26qCzpawapNuBiXKaze4j3U1tB0A7aeqhOdMEAaCAhNTw8NOIjT47Kgm7w56Gg0msboCRrf5oQNuPBHkIwvu3zNsSVuPKm4TONTBZ5106RG1HlmEYiGzmZZM1BdSZvVgGUPbAazfmFTFhGs9ABjkX/O8SBRr6TKhlnbOszSwCUcdIAu2e9D6enwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When shrinking, or growing within the same kmalloc bucket, devm_krealloc()
returns the old pointer untouched. It doesn't honor __GFP_ZERO and doesn't
update the KASAN and slub_debug bookkeeping. It also calls ksize(), which
unpoisons the whole bucket.

krealloc() got all of this right after several fixes, but devres can't
call it: the devres list node lives in the same allocation as the payload,
and krealloc() frees the old object while it's still on the device's list.

Patch 1 exposes __do_krealloc() as __krealloc_node_track_caller() that
never frees the old object. Patch 2 rebuilds devm_krealloc() using it: if
the chunk moved, swap the devres node and only then free the old chunk.

Remaining two patches add kunit test cases for the above.

I'm sending v2 as RFC as I'm not sure if this is the right approach.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Implement devm_krealloc() on top of the new krealloc() variant that
  doesn't free the old object, so that __GFP_ZERO, KASAN and slub_debug
  are handled the same as in krealloc()
- Stop using ksize() and pass the exact size to the slab allocator
- Verify that the chunk is managed by the device before it's resized in
  place
- Link to v1: https://patch.msgid.link/20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com

---
Bartosz Golaszewski (4):
      mm/slab: provide a krealloc() variant that doesn't free the old object
      devres: use __krealloc_node_track_caller() in devm_krealloc()
      mm/slab: add a kunit test for __krealloc_node_track_caller()
      devres: add kunit tests for devm_krealloc()

 drivers/base/devres.c           |  73 +++++++--------
 drivers/base/test/Makefile      |   1 +
 drivers/base/test/devres-test.c | 199 ++++++++++++++++++++++++++++++++++++++++
 include/linux/slab.h            |   8 ++
 lib/tests/slub_kunit.c          |  75 +++++++++++++++
 mm/slub.c                       |  22 ++++-
 6 files changed, 335 insertions(+), 43 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261209-devm-krealloc-gfp-zero-ec88af5258f2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


