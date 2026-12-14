Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB12C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f6Xb/6zp
Received: by kanga.kvack.org (Postfix)
	id BA78B6B05B4; Mon, 14 Dec 2026 11:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B57A56B05B5; Mon, 14 Dec 2026 11:01:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1E9F6B05BA; Mon, 14 Dec 2026 11:01:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7485A6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:01:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 00B861608E2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:01:27 +0000 (UTC)
X-FDA: 85543053456.22.D0C4A71
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf14.hostedemail.com (Postfix) with ESMTP id F02E410001C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:01:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="f6Xb/6zp";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0808629006=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0808629006=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797264084;
	b=rCSEruoghmX+uLx6dG5zE8ktvJ+oguem+R/oAtKb9/hatudHdlGT2tsf8opBRW8Cpm/05E
	sQ8w22RivDeyRiuBv73q58Emn69DHsw/VBimH0P84EYjj3P9kwugCstalNTUIO6VoLFu5E
	S34+tC1Fj0Uis2+TQOYhxOZ5qhhSddo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LCouCDYgVU56xpMlW2Sc3hpnw245LphhZcWwrnSCJ2Y=;
	b=5vUmRPj9902TvQpKN9XUvNUVeeIfsjZ5JLIXvRVq/NoR6YZ9KtrlgRbfW7VaDcoIfJQOMQ
	JAUi/mhOXL2VUM6a+nqS5ARPuTdf2z+KP7Hf50iFntcozRMCO8Q70bH2c4bbyrBg4ZFqlf
	RKN5+jQoE7gp2Ma7KEhYVz9B/11CBRw=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="f6Xb/6zp";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0808629006=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0808629006=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDikVV2917398
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:01:23 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=LCouCDYgVU56xpMlW2Sc3hpnw245LphhZcWwr
	nSCJ2Y=; b=f6Xb/6zpTeZnBM/ItahIOu19g/XuHs6z+qlM59C6POzJstDYX9gVK
	wXUJSL45fnmmPI6qnTg1lOEgeo8tzDGVIppGApLo0mAmNcIiDdcCzBOtSvBU6Qbv
	3QFGNyP23kxF8Mh/j81nY155J/aZYJa3wz88nAr3iuM76BuInmUb91lDEEY/xn3v
	EGO1Xp9Z1rNP4Rrwp2HCxnkO+VW4t4WpQU7EeFuBOasolq6zLtPM+3sPYIiDwKEm
	S7Mq2avKgs0zmr5+YDzp68pqdBrdnCmLIOFsK+CWoxyq9p6lOzdYNB9Ac47R/mVi
	e901TI6ANFtJq2e4baa9VBYRe55G8gzcg==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrqnp7mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:01:18 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6c368d49aebso1958956a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:01:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264077; cv=none;
        d=google.com; s=arc-20260327;
        b=h0N2+S05QkhoweTkc88NE7gy7AObSZLyJ5dNZUyOuVdz85S4Kyb8FeZIQUgUMdx43O
         I6q5wq4ATP1Zr8NOmKkniZd9l84YUKlY64WWjp9nUTRd/WVDvpi1oa8NNZ76YinCsWsX
         4j3+GaGdBuIs6hQW7evOIlyxZ4QTjkAEMu8kba5tZyUthju45kZcXO/PQM7KTGgNabmm
         hi8ljroEV9z1QNAxG6THkh55+KbbfWzaC1WKfksZcNctfrgxFUkjG/qCKC0uLxY8Ewyt
         LyzFliRoTFRSOKUTHcg0gS8hgEf9F46lYPrq9xBjg5/Vyq7BuzHZF1D1LUh79y0joBzE
         163A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=GWB7U4rXVoTU9uHb9mzijFNbZxg1A7fBhm89tL9aOoI=;
        fh=h/BXRnJCXB9HgDDrOilfAG0GKoRCeBN1KU8ntkEBT00=;
        b=D5GYHH96soS8PTim/sCrgquD5+wAWuHukBZdJbqJ5JiHWd/Tp/w0H2guc8VyP9Iz7n
         JxSXpZAXghDl3yy827GIasLIVAtLyAYCpgmGqlpfYWSobJxQ200w09RKY6kUsTXp4Q1y
         zw7FWDCGZCbjNmIJsyrAoJPPSDeiW/9k3vRqwtf4v2sk2DNI+B4kaKEejRccsz3dBo+Z
         o+UGVKsMW81inPc0SQHNa/9WoPflPJq1rHYzTg4oLC6G0JJb+5qQRrmDEs0WTrQzNp9i
         MaeBqLEWTfkYed/UAE6NsyHpvYY/os3hVI0f0tzh8ERHPGsdOR2a/eZk+4Wbz2Pi7APa
         qlZA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264077; x=1797868877;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GWB7U4rXVoTU9uHb9mzijFNbZxg1A7fBhm89tL9aOoI=;
        b=ccXKnBtvAOpGuTk73uI5vyYWWtFA2GnMc1h8+QPXIqEvynx5eIIwwZasM5iZPN4ZeN
         Rfs6NeL96pe3+LMf0KBARYUyH4OMrkE2EQVOV8kNQ2Lr7ukqyQQp2Mlp2JNdabjLuiSV
         hNEJt6pn2TCFYdWbb/bkJpiuJteYT5mbVG9+d4LPlrfHtAXWsxbI7V8h6+d7Gpewmhjf
         qEYj6eMHaPEnOL7NuR/jvs29jLkbnJh992Mi8TwJ1QxdfTnq2Nl5rJNUd2FS33MEmfDY
         4QBA7YRuDgSBKdC1N6VptRnPQMS7RTQAzCGzfMb+4S6TUcIfKdW4N8+sgaErz/GyAFd4
         HeHw==
X-Forwarded-Encrypted: i=1; AL+hErF0RsGYXLDZnvriYqx11hal0g7A1pe1rCgKrSj1evNpzQiH8rmDd/AVn63UQ/ur8zo/9WVY2M29gw==@kvack.org
X-Gm-Message-State: AB4q+uE1shtrLcEvKhOsZPiWkOqe6AK9b8NAri85MfwqbB2sYEhEgpMH
	mL2lq0JdL9rG6qSi1JXo84XmqG8ZE//7dYBBi522fxEMO7CSWYisEl4HQOMFTWPrlNUVY1s9CrV
	WXRc3iAm98eCmSJ9sVaBi61OwqWoQ2PvTLKuUAFdOFNwWiOleCAhZwEFjEgGdj3WtEGsB3L2Wmg
	PLi7OAXN0IvAsIpeKuGPRMzU3gCQ==
X-Gm-Gg: AZFdTZf+qMyW9pWLEH6F4zvgByxfbW7TPIlNqRyugyacpFwwE855KrIfRCr77AbHzBC
	F2ucNRLcCe2HPgTrNzphx1nAXfpQk4Tq3zgyECmLHfwGjdnZHA++SoTcusZcDHsy2aEkyBLUkPE
	i4ZGp5cNRPc+9jroHUHoDTaXPjQ/XFdljK51RRYGDuWzliXvq2uhKGMATBSMWQhC+QtLsjEy+wx
	6YSu5b8LKqOAtA=
X-Received: by 2002:a05:6402:ce47:20b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6c36cb42c65mr2792017a12.29.1797264076554;
        Mon, 14 Dec 2026 08:01:16 -0800 (PST)
X-Received: by 2002:a05:6402:ce47:20b0:6ba:9132:8200 with SMTP id
 4fb4d7f45d1cf-6c36cb42c65mr2791868a12.29.1797264074876; Mon, 14 Dec 2026
 08:01:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAEmasaVGWCA7qZXhy594mCJ9sWH24cca7FQFfqxC7hJc7=xWmg@mail.gmail.com>
 <20261212035142.88062-1-baohua@kernel.org> <ayAKrCmnFYYXFEtM@quatroqueijos.cascardo.eti.br>
In-Reply-To: <ayAKrCmnFYYXFEtM@quatroqueijos.cascardo.eti.br>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 14 Dec 2026 17:01:03 +0100
X-Gm-Features: Aa3M54pxTIRG_YB4oG3JA6AKtYLnTMqYvyssy0lpPsvEVtABUs0gsp1jMo4vgj8
Message-ID: <CAEmasaU8uRjyibrxJVMjdpX81yYDyuW5nH=V0Xw9J-drhzQY0Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
        baoquan.he@linux.dev, chrisl@kernel.org, david@kernel.org,
        hanchuanhua@oppo.com, kasong@tencent.com, kernel-dev@igalia.com,
        liam@infradead.org, linux-mm@kvack.org, mhocko@suse.com,
        nphamcs@gmail.com, rppt@kernel.org, shikemeng@huaweicloud.com,
        vbabka@kernel.org, youngjun.park@lge.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX9aAIdEXXnIgE
 ONYtdJEqOxwM0Ai/c5MA0OPovuhzFHoPTd3OMllU/WT9EcOyrRNgr/s6DXjWUzKId+W0XRL/bh6
 dvdmThATtOjvQcCJmRJ2eA1VkqD8hpc=
X-Authority-Analysis: v=2.4 cv=NedzRGD4 c=1 sm=1 tr=0 ts=6b2012ce cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=Lcs83msnGlV0oiex:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=GvQkQWPkAAAA:8 a=V2sgnzSHAAAA:8
 a=VabnemYjAAAA:8 a=bxEu0sEj0UwsrT4d_bcA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22 a=Z31ocT7rh6aUJxSkT1EX:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX4GEmslxnVNF0
 ZKrcXCFZW0xk7ryAAvbHE1B4J9GYxajngReiHdMB7AxTm+eB6PfV8iKG9LrxLmJTZJ97wHgLxtl
 NekZQVwMBoDjlhbIDyUWJrW4x1aZiQsaocFaCpjYCbQqtXhiKRVZCq1YoAvcqwWxZnQXc1FpWoI
 11X+pc/toWNLgNFM+0/HeTO1XXFjJXjHe4paMQNAouXcgF6sLcZV1n3vFUghiXyoAKD0rDuH202
 SU0nJ8CWWyoL5iMJMpwJLOZO1nULbQm/t4W/WSpH5av3d7vLxikaDAnFTSyeGALeeSAnQ2dsfA2
 ikqjrgI0lnnjl44JBBbcL7b19yGT6XN1PVIbK2thTKE9V605/d9CdASZe/qrzLVH2ZPi6vl7alU
 jC7zcSUA5gQcZndPS/gZl9e86aRNcQ==
X-Proofpoint-GUID: T2bSOTMhoNwLd5pK7_OTtWFIVwN-eaVE
X-Proofpoint-ORIG-GUID: T2bSOTMhoNwLd5pK7_OTtWFIVwN-eaVE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: F02E410001C
X-Rspam-User:
X-Stat-Signature: 4pd4sdip544q9qof6bfhms3wcbks3om4
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797264083-198770
X-HE-Meta: U2FsdGVkX189idXmWVDosCWqTT6wjikEdl4I99X+sTGIQsc++iyOXYwFmEjVOYJTDOODtUv1tNoD5vxbW/sCCp4gwjH0PZXfZQLmj2UCB5LU7mEzI39M094mlOLwG0wXAzgwde9lG0asMClgmg7Qjc0MNTysp5g7P4kUDBtJr5f3OuSjcDs5QWsQYmC/jt4MKLziE5K4ldTRkwHnoE0ErCpeV+oRsugJ4XgU2XCGi1ZVU8NaosSi+fmwHeE08zhG+RQ2vDa4iCE7RtujS5O11cRsff4aHqWqJNZbape+fxa8fV6I5283iQaDHhTmLxkIHcoJkLMqg/R41en2Jx0QIS4NkXD0phosLiwlWfCKepgf97EBHwYOm8xY4PZAe0pL+h7/Af9oHvUOKLSkYQ3RM8ZlVuM+SEvZIBU0LombhvByq+IwR6RH69eMh0RaJMsmVr2eNbVfbCB6M+zuzh8tVSO6DcfxCnmTP7lAFTHE0Ssm3Je5l4ZXzKma07UDd9GKsGaJE/8+0cAo5zk6Xcw3f3lMKGej77EF7jW2QDHNqlWhwQ6KhYnw0o6zVXIRKQXy0CWsClBopZ65gb4j+r4iA4SKixC5wbzUr+Y5xEV+fvkUdlANhjqspHt6Hjen2tZgVAka5GSYuRHz4QKVvrvP6A3Hl5b7lZ7FcCCWUCeQuHrSoH7gR1p/QYxQsFJFfPG9/xsEl+eONXej0J5+EnRAptTQnA6vEucbT7gIry+HN+4RFyyVZMzKQ5+1JUxGecGJyAlmHLWixXQvs4J/XDIASDc1iYflq+TPzr85kRQ33hi5/gvVRcT8FGrGR+HPQZKiQX79kj4oUqXH5NWw1H6z+ib0fSfj3Am1o8LDGaXmfFbVobJ/9BLYEAe9Bbrp2SQWeUzomow1VAbIGU0rND1XprfX4FvwfA91mp+69RsdkWW0fOC2bNMTcHTRD4D96+d/ttcefvMjNIhZsRZx+To
 ZrwaqCx7
 wuZP7/TW6nOoWc/xFBS+X7/+80kdNU5UZe2IT4MzDNacPyN/jQbyf5AZDXpWlM5gV7Msdca0cAfCQ5kyGEyab2g3YEUJjV3Q2vfnXodTNl7MWz1wN5cWeyTNZ/XlGgZyW32Xkboxk7a2uNX5w9bZ5nlIDBHWVE2VeUeLCnVY4A0kGkmG/Kddu5HoKWcnIkR0YcklqtF/BHOvIrj2ZW7oWFs4ZuIar2STMGwiheGHLS3UoLqOWBvSV4OGqHW+loj4CsLcIeVDI18F++dMNoDJjZwJJv5wlE0YKEfjSJR4gCQT4vDyEbYsMMe/2hu+DnZxR7oDWzq3vZdM6phXmvnUOSMA/sNDL8n+BO//2KuzcNQmYI1Xckx1qAIVdVploVEvYIWwKCOM2AWd6cJ1QO3VZtAFcH6r/YctBT2w8toqOEfA3QkMNUSX31qBE7pfBWYvGduinZuoHpXLG7f2qVswGItm5nfZdDY2WdklLvmxW7GIUxM2PfJBeSIRcRc6e//Q2T+ClMWZD0jHhfMfPbcrQbyRZJ3HpOrGPPu9MAAkizevl9K4eUF4VHiiqcQ4AAxZWPRfFD/kBUCeZQTMPmgkEdoHgwxjgZDjhTOw6eV50oWsV7g0MDY2aeGWEyNqlYDK6j0vZ4yU5v1V50zK/wE7VGI3wi6T7+jSFW4X/pu6wQGLQSvAiiFyxkDN9kw4aHqd7J8LsWJhbg0HjAKnhyuJX9RJgvMGD5zOGRIBeQEQlK5p1dp9qLjx0GRGrho8F288+9VxTKw52HVxMczJmSQ2HUUYn/YFO3aq0kaadFQd7i5PQpckRmVurKuVHAK6f3QoJCw9kZyiMkbTvaFWW2AcSE3ryDBZMzoTuVmBvjLWimN4wW6yvaQD0tiw2HsCuYOCRt1s/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thadeu,

On Mon, Dec 14, 2026 at 4:26=E2=80=AFPM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> >
> On Sat, Dec 12, 2026 at 11:51:42AM +0800, Barry Song (Xiaomi) wrote:
> > On Fri, Dec 11, 2026 at 11:21=E2=80=AFPM Alexandre Ghiti <alexghiti@met=
a.com> wrote:
> >
> > [=E2=80=A6]
> >
> > > >
> > > > Yep, there's certainly a chance of swapping in a large folio,
> > > > but I suspect such attempts would rarely succeed, as this relies
> > > > on a contiguous set of pages happening to be swapped out in
> > > > sequence and getting contiguous swap slots. Meanwhile, we would
> > > > still pay the CPU overhead of trying.
> > >
> > > I was surprised by your answer because even if the large folio is
> > > split, the slots for the contiguous pages are allocated one after the
> > > other, so I thought there were good chances for them to be contiguous
> > > too.
> >
> >
> > Hi Alex,
> >
> > My point is that with THP_SWAP disabled, we won't be able to maintain
> > swap clusters with order information. The key mechanism for preventing
> > swap fragmentation is associating an order with each swap cluster.
> > For example, a cluster that has served 64KB folio allocations will
> > preferentially continue serving allocations of the same order, rather
> > than being readily used for order-0 allocations.
> > In a real system with a mix of mTHPs and small folios, without
> > THP_SWAP,=E2=80=A8all clusters will soon become polluted by order-0
> > allocations.
> >
> > I think the right approach for a system that wants to support
> > large=E2=80=A8folio swap-in is to support THP_SWAP in the first place.
> >
> > I actually tested this using the simple microbenchmark that
> > simulates=E2=80=A8a real system with a mix of mTHPs and small folios.
> > I modified=E2=80=A8tools/mm/thp_swap_allocator_test.c to also report
> > swap-in counts=E2=80=A8for both 64KB and 4KB folios.
> >
>
> I found that same issue that when splitting large folios, the small folios
> are added in the LRU such that they are then written in reverse order to
> swap, leading to even lower chances that they are going to be swapped in =
as
> large folios.
>
> Adding both Kairui's patchset and a fix I worked on, though, did not help
> much. It is possible to get non-zero 64kB swapins, but it was 1 or 2 in t=
he
> order of 5 for the 100 iterations.

Yes, I did the same and that did not help either. I think alignment is
also missing: a large folio must be aligned to its order, which is
unlikely when using order-0 folios.

Thanks,

Alex

>
> I will send a v2 disabling the large folio swapin for non-THP_SWAP.
>
> Regards.
> Cascardo.
>
> > diff --git a/tools/mm/thp_swap_allocator_test.c b/tools/mm/thp_swap_all=
ocator_test.c
> > index d4434df3dcff..516ba7519213 100644
> > --- a/tools/mm/thp_swap_allocator_test.c
> > +++ b/tools/mm/thp_swap_allocator_test.c
> > @@ -44,6 +44,8 @@
> >       "/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout"
> >  #define SWPOUT_FALLBACK_PATH \
> >       "/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout_=
fallback"
> > +#define SWPIN_PATH \
> > +     "/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin"
> >
> >  static void *aligned_alloc_mem(size_t size, size_t alignment)
> >  {
> > @@ -116,6 +118,29 @@ static unsigned long read_stat(const char *path)
> >       return value;
> >  }
> >
> > +static unsigned long read_vmstat(const char *stat)
> > +{
> > +     FILE *file;
> > +     char name[128];
> > +     unsigned long value;
> > +
> > +     file =3D fopen("/proc/vmstat", "r");
> > +     if (!file) {
> > +             perror("fopen");
> > +             return 0;
> > +     }
> > +
> > +     while (fscanf(file, "%127s %lu", name, &value) =3D=3D 2) {
> > +             if (strcmp(name, stat) =3D=3D 0) {
> > +                     fclose(file);
> > +                     return value;
> > +             }
> > +     }
> > +
> > +     fclose(file);
> > +     return 0;
> > +}
> > +
> >  int main(int argc, char *argv[])
> >  {
> >       int use_small_folio =3D 0, aligned_swapin =3D 0;
> > @@ -173,10 +198,19 @@ int main(int argc, char *argv[])
> >               unsigned long final_swpout_fallback;
> >               unsigned long swpout_inc;
> >               unsigned long swpout_fallback_inc;
> > +             unsigned long initial_swpin;
> > +             unsigned long initial_pswpin;
> > +             unsigned long final_swpin;
> > +             unsigned long final_pswpin;
> > +             unsigned long swpin_64k_inc;
> > +             unsigned long pswpin_inc;
> > +             long swpin_4k_inc;
> >               double fallback_percentage;
> >
> >               initial_swpout =3D read_stat(SWPOUT_PATH);
> >               initial_swpout_fallback =3D read_stat(SWPOUT_FALLBACK_PAT=
H);
> > +             initial_swpin =3D read_stat(SWPIN_PATH);
> > +             initial_pswpin =3D read_vmstat("pswpin");
> >
> >               /*
> >                * The following setup creates a 1:1 ratio of mTHP to sma=
ll folios
> > @@ -215,15 +249,23 @@ int main(int argc, char *argv[])
> >
> >               final_swpout =3D read_stat(SWPOUT_PATH);
> >               final_swpout_fallback =3D read_stat(SWPOUT_FALLBACK_PATH);
> > +             final_swpin =3D read_stat(SWPIN_PATH);
> > +             final_pswpin =3D read_vmstat("pswpin");
> >
> >               swpout_inc =3D final_swpout - initial_swpout;
> >               swpout_fallback_inc =3D final_swpout_fallback - initial_s=
wpout_fallback;
> > +             swpin_64k_inc =3D final_swpin - initial_swpin;
> > +             pswpin_inc =3D final_pswpin - initial_pswpin;
> > +             swpin_4k_inc =3D (long)pswpin_inc -
> > +                     (long)swpin_64k_inc * (MTHP_FOLIO_SIZE / ALIGNMEN=
T_SMALLFOLIO);
> >
> >               fallback_percentage =3D (double)swpout_fallback_inc /
> >                       (swpout_fallback_inc + swpout_inc) * 100;
> >
> > -             printf("Iteration %d: swpout inc: %lu, swpout fallback in=
c: %lu, Fallback percentage: %.2f%%\n",
> > -                             i + 1, swpout_inc, swpout_fallback_inc, f=
allback_percentage);
> > +             printf("Iteration %d: swpout inc: %lu, swpout fallback in=
c: %lu, Fallback percentage: %.2f%%, "
> > +                    "64KB swpin inc: %lu, 4KB swpin inc: %ld\n",
> > +                    i + 1, swpout_inc, swpout_fallback_inc, fallback_p=
ercentage,
> > +                    swpin_64k_inc, swpin_4k_inc);
> >       }
> >
> >       free(mem1);
> >
> > Unfortunately, this is the result:
> >
> > With THP_SWAP:
> >
> > ~/mthptest # ./a.out -s
> > Iteration 1: swpout inc: 948, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 942, 4KB swpin inc: 234
> > Iteration 2: swpout inc: 955, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 952, 4KB swpin inc: 221
> > Iteration 3: swpout inc: 950, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
> > Iteration 4: swpout inc: 953, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 951, 4KB swpin inc: 224
> > Iteration 5: swpout inc: 953, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
> > Iteration 6: swpout inc: 945, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 940, 4KB swpin inc: 229
> > Iteration 7: swpout inc: 946, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 944, 4KB swpin inc: 228
> > Iteration 8: swpout inc: 948, swpout fallback inc: 0, Fallback percenta=
ge: 0.00%, 64KB swpin inc: 947, 4KB swpin inc: 224
> >
> >
> > Without THP_SWAP:
> >
> > ~/mthptest # ./a.out -s
> > Iteration 1: swpout inc: 0, swpout fallback inc: 233, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3842
> > Iteration 2: swpout inc: 0, swpout fallback inc: 232, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3831
> > Iteration 3: swpout inc: 0, swpout fallback inc: 234, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3822
> > Iteration 4: swpout inc: 0, swpout fallback inc: 233, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3814
> > Iteration 5: swpout inc: 0, swpout fallback inc: 225, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3825
> > Iteration 6: swpout inc: 0, swpout fallback inc: 228, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3804
> > Iteration 7: swpout inc: 0, swpout fallback inc: 223, Fallback percenta=
ge: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3833
> > ^C
> >
> > Obviously, I get zero 64KB swapin without THP_SWAP.
> >
> > Also I can confirm from sys:
> >
> > ~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/ena=
bled
> > [always] inherit madvise never
> >
> > ~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/sta=
ts/swpin
> > 0
> >
> > >
> > > I missed two things:
> > >
> > > - the tail pages get their slots in reverse order, which make
> > > can_swapin_thp() fail.
> > > - sync devices prefer non-full clusters first, so there are more
> > > chances for the order-0 slot allocations to be scattered
> > >
> > > But Kairui actually fixed the reverse order here:
> > > https://lore.kernel.org/all/20261114-swap-thp-split-v1-7-dfa8d4fa448d=
@tencent.com/ .
> > > That would make large folio swapin more likely, making Thadeu's patch
> > > more relevant?
> >
> > Right, we definitely need Thadeu's patch, but in a different form:
> > simply return order-0 for swap-in attempts if THP_SWAP is disabled.
> >
> > If Thadeu's system wants to support mTHP swap-in, it should support
> > THP_SWAP in the first place.
> >
> > Thanks,
> > Barry

