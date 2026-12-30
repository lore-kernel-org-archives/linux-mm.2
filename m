Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BC8C606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MGaRwL02
Received: by kanga.kvack.org (Postfix)
	id 246026B05B7; Wed, 30 Dec 2026 05:02:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CFE36B05B8; Wed, 30 Dec 2026 05:02:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 070946B05B9; Wed, 30 Dec 2026 05:02:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 89B166B05B7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:02:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 052471C45AA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:02:41 +0000 (UTC)
X-FDA: 85600210122.14.6BAF6E9
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf01.hostedemail.com (Postfix) with ESMTP id 816F240009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:02:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=MGaRwL02;
	spf=pass (imf01.hostedemail.com: domain of "prvs=1824978608=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=1824978608=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1798624958;
	b=37e65yQkBLZHriSlPWEsM/UVSgLAnQwhz6Z+EJE+sDIhZSnh9tUxvj4APBrOT8iNFhTRzg
	jCO8BLbMXtBU61Ce4U4g29Q25pc5JfYHDhRzsUmSI8SSLBUi77N5TJFAxwmHsXH/YwoVQe
	akkU7dbW6C3ZKEzeAjEyFcTARe0tSPU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798624958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sb2FGpp7xRhFbSTw2imC/I7GnVirkvk2a0UgZm9Knv0=;
	b=c7skIR63nfRp3ku5yx7/FUOpQWAnfJHhHojm1uf9MYN4kQy2puQkWqyMJG4sHVV1sHN/gQ
	xqBraBPonCE+cDoCTKtjPB5NvQPdHqFMt+ncugUYW+AZq0MWyMSuwOvN48KnxiKAA4elEk
	KeW48vIO5/TG1Q00lywjDIXTpoHVI58=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=MGaRwL02;
	spf=pass (imf01.hostedemail.com: domain of "prvs=1824978608=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=1824978608=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BU9oE692875663
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:02:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Sb2FGpp7xRhFbSTw2imC/I7GnVirkvk2a0UgZ
	m9Knv0=; b=MGaRwL02SgvncDLp9Xzt3+daLVFuvCTqkxo3hKmtIik4k7pv8CuhZ
	QFP6WOgDrAn3s2iyYQle26Luf6uEsgMBSGlWbXUX27keo0SGJ7Tx2m0sITRKunKy
	0EmEmfwuAgNxVOO6g8HuHrouEWHdC52xrDXtnBW5zyKhrgiaoNzbmM9YZy6omrT0
	nnOtGHg4ibuL6Mj+pKksebQUi1IGmgrv1pSRFuoJlYmQgjcnKR6Fx9YbD6Ckznqw
	/zmiwwe0htSe+YxxA6+/tIEtHKLbSmT5V1J7CPbwNWLIU82F6lDVrRc2BUbmvnt1
	S6RVHBGtxj/keWcp3Ejez5g2IPklPC9ZA==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jvpmmsvt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:02:37 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso5884857a12.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798624956; cv=none;
        d=google.com; s=arc-20260327;
        b=aYpCZDXT/v19VfA6tVnkmYxyXZ65lt5Ui9t15gmki9uwEkU8mZ2/rWkBqP8d7udF31
         ezK4nZ4DVhKMnWjInO5gcytGbxZPM7xHbRcyjKmvnQPk6tSnQmjkXCCpU1WXE6rmwG/k
         9v5dZTb3H1crY701UQrVRwKENOLhHlwo8vGlv3GxLxcIjY71kZDeCjA4AAGbIsbes+yE
         dbGE+R3eIMGCOq6zmXJ8h9kIwdnQATJ5pU3xiX7bGPGWcSfXuLmZwYgMbvcxmSxbidlo
         /7eRpr1xDVYY3JiUDLKdRQYUvqNitbqvgWyDL/alphA9Q5LLhyYzkxJgX9r0MBzBYOIa
         M0cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=QIqC52CctedlBQJpN8p00Uup1yQqyoAki30ZzvZuTCk=;
        fh=CdGSgZu0iBs8m7un6Hog90yqbckVD5nN3tSGbJu9pUM=;
        b=CWp4xoED1KRAe1+OSxMV5WOrRfuCncz883Trc85ZMUs5jen8CoI43rCDk+Bl165GTM
         s/9/JQNDZrO4nvxov4+Bo2s57QVRnT10yqG8qLt/zMhOmhkmS+a8VlaJB1HVUhW7+0kd
         6rSla1M40CiOe9LRcnG89XS7+2HB7WEedD0HsCHgBKhEc+YlrLYiycmApsBzEwA5D2Eg
         pzxHHuSU8AfLSSQkdog4FXPENcgpODxHZs/4BicD7kPhWRnddiuwy2lmwtlmxe8ExERw
         9uM90vOH9qwiPRKrXnzQMYgaJI52zYgelYvtW26RyBtVM73zq1Ac2hSbauX9LQpL62SN
         JR2A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624956; x=1799229756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIqC52CctedlBQJpN8p00Uup1yQqyoAki30ZzvZuTCk=;
        b=bnAZD4twkAn0Kmn2rm18pm3iuUTsgOn6jxJIXy+ozYF3wK9cpCZOn/qKZt9M3rfk7r
         WAyYfrGAnyzcwuAmBSBGXormj1v1E3whng1m7cDrNaDuByyRmXDOvpLz/8ZOgIKYJjPz
         XK8PetDLP/eHOElwGbjKYVRUF+JusF5njg2URcxGwCFtaaYImI9ZxAOPThobl/DhYZhI
         7dz4uwhJ6joAhTKkyTbrulH6YPdYuKySoBQfjtyjeIEXWHS05qS/+93N4v0okuu2TCX5
         ubRGbkGxnfqnaJttcc9cuQ1WTSZJEiVX9n6PPe/IlMbMV8ZBdaYBx+q0m+s4ssU7oexL
         yquw==
X-Forwarded-Encrypted: i=1; AL+hErHhHwowQm8OSgHbgYr8gF/z41gdbhNm6gYj3zAUIEQqXykpoByeA3LST+Efc6IMx/W6dNCcE05m4A==@kvack.org
X-Gm-Message-State: AB4q+uGQSKYuCY19mpV1Ang63ui3qNWCcZqzSYlsD4kYbcTs9iQQ6K6p
	1gecW6KaIKOb2fvYkXW85Xb2uHq4rExUqOdxatnUqCoEfjoe98Ks0U+16EmijEMQZcw0dITgjMo
	F5qCF0aJSR+7ALBgZFPlGApNtn2Ld/OhmTSJUked5WHtQLPlpb+zobqac79pF2myEGPzPRoHzPS
	XGWMFD2JgI/4jfSdCVo4zp3IPwDw==
X-Gm-Gg: AZFdTZc1pqC49oj7Z1iNjssXVBzPO86sXlJRJGQeWhShsWxtO+rYuEca6O9mh6slOLc
	hLMmEgUbsGiLxif3b/ep6HJE66vMVzNLw8gtHGcja24txlBAzyxL35eG1VpYi9E5h/7ET2PgBl0
	P/Tcs/IgtcsyKDFkl0O2MMZrYyZFUphQuyUBgsdIQ/Bir8VCIAQH4q7QYfSCQ+Li/Ri5D+MCBpS
	UkXq3+ZSml1PidgNJk5+x+Byo6A
X-Received: by 2002:a05:6402:2815:b0:6c5:d2a1:8a86 with SMTP id 4fb4d7f45d1cf-6d2fed37bb1mr13600027a12.4.1798624955918;
        Wed, 30 Dec 2026 02:02:35 -0800 (PST)
X-Received: by 2002:a05:6402:2815:b0:6c5:d2a1:8a86 with SMTP id
 4fb4d7f45d1cf-6d2fed37bb1mr13599986a12.4.1798624955398; Wed, 30 Dec 2026
 02:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
In-Reply-To: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 30 Dec 2026 11:02:24 +0100
X-Gm-Features: Aa3M54oJe5sFUwm7OCV5rCx5pbHxYw4HyaVmSU8bQZ08OhHOXwwIPwtEdN1Sx_E
Message-ID: <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: daejun7.park@samsung.com
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Joanne Koong <joannelkoong@gmail.com>,
        =?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
        Hao Jia <jiahao.kernel@gmail.com>,
        "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
        Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Tma4jgtPtTzasKmH7Eev5_44_oHvSAwJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX+lbMgWMRRutA
 41Y2TMf76nNYvdt6T43s5K9LMl4eKhULUo2Ad8Ouh1sLik6VyEBQtVqWWK7M8wfflVI8lFCpvly
 jpbzaR41lP0iM0hpB9diMGg/DPPUXPsX8qrWmavwEDm4HOMhnaMskfNS+vu2gprRIoIR8E/enlG
 OyDFfeXrbZbbE2S12kDQ8H5aYsvFhkSOiiNkQ5KnKg0ZLheULZjdXXsXUG9mumm9ajQnfRZKArl
 qF/bXWHH6lBRT0kPdkqoAaxFvBjijN4NnkeTHUnP0aPK39WLtPqy5Jj0E5E5krCsVR86tW9L2kP
 0pDG6rUt0o2rkegERzujzPze0txwoNbJfScGHMKJv2LtvdpiZgZQjZztKfe5QKw+7TKiRwjBju/
 AAlvPdwS3yOmD5Ksvjz0MnDABvd4CJdHyEJGC7Tm5WLCrDW3xbXVPl8VO18g9w1014zANghkgH3
 vH7jc6GP3e8l1kH16Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX5wJZTUzpnaNv
 PntpFxL7xSUp7n4SwSwpCt5aEp5iyFAchZSQpt3J8nEaCZ5vveBs/95JcSbvhVIEUO/8zuFgjPm
 9B9THNhsKaWH5tBi3DGvExbHLHp0kC4=
X-Authority-Analysis: v=2.4 cv=VvK2kO2n c=1 sm=1 tr=0 ts=6b34d6bd cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=FF_vu5OE-_R-ZEyj:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8
 a=cJ9wrIDpHV3x64BAcmgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Tma4jgtPtTzasKmH7Eev5_44_oHvSAwJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 816F240009
X-Stat-Signature: sf9h3omfi5zxjde3yz3yxxe4kdx1mjy8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798624958-82094
X-HE-Meta: U2FsdGVkX1/IdAV+c4nq5RHcqjI1vBeLeOtrebZlxPQ8yJYQqsiasWiEeLyCFH+rvUYsXxoEC9QbU/ms0mkT9TT2zQibNHszEdS3tOakgqa9EaFj9WY6x5aN0yqnVgz9CvXwSPL5PipkPXOcRJa6Qf5LFbc46SyZGQxRxQdY/0bMMGdiD1Kbfc6CN9Yz7I/Qwj+JneIJ+jPtAZ09fdhi3FJ3xyV/UktAU4iNtMMesS25FT/ppoHXHT77ubt+8c2FEi6KjbK6HZK9V6cHkCI1ifwNIwAsA/LHu+ZATmEPWXtfcmKTcI5m6O0VF12S4X+cvZEgIaM3Q8ONPyWKRBy6Zam92f8rZx1wMKmwgnGn+WppIQ2cZ6EZsKeDbERQFLKSjdCCOjvNqbFg8ArlsBLAD8fCiSkFYaSdbhGGOMxP2HXepxvVj+Z44g3aKMvgOeGSb/H+7mP16u8lo01BOkScvSgBUo1vLNjTtX0NQpAvEOxP3Oqo6GXZx7dMWvnW/Y6JH5gRsiFUhO1KBry2ptGmKJUaE2X9ZcUCmgJOJhmaDiQBz1ZjVTCF/I5sbS8hVF0/9ZibWfpXApLN7a856Jp/oRHJt1SJCfevxJkSel3QYnLGRIYb6e6ZiXYQANgFCxCVueH+UjXKejXZT3UwYGe2a3ZuxpMQYALuZcOWezO7nDiz8YQrwsLMTGw0GCyiAFwLr1fq106iT30ljHDC6+vUhH7dmP002xF9kFj3GP9TQBUcc8Zpibl4V7unIKmYzMsbdqt+6oFrAYR8Utkp0IbDAUMngb2CGQJO5XYiwMKe1tSTshzy0z4WNok+UuhuBosEg4MWWGEmPfEDEVPK+a2XoVzPb5FVY0wOd+DiaLoTgDSmasZZPKnazfRzzbQ9wLCzxvEiLFmTk8WMV5qiRPythPIj7AkOCmwt9TNiLdluvGEL45qXKSSHNLwsQyFRWKqdN2KORxp+4CmJ9lSU4uI
 9lvHUQbZ
 TzRei6GQGZpOr1HpgX35xxVq/sfjhuwNLwXBS865A3tG6jsixjL1DHIPRID1MG4zM/+floRik5dTHet6KX2fu0XjErMJ08jFeD9EzScVbA5mp/UNEOXSHskIQxZIerWayVwLBaPhDsLAXIxk+ngM8wwGQoz3sFtx02t4RRaPquvadVXWUX9wQu0Vw7Tkk2fN+4A+hMt7X4tiDDb2TWA0eO4TqwcQyX0hKDsbWDdDuK9Nm4zW7+7LWw2gWYaF14FNzU8sctb6pIo84q1xndXBaiLIIoHFu3WvjZWJubDXwhNT97sv/BNJZtCaIi/LQb+zg7WVNhs3i2cTgtEDPBtHthM7SteJPA+D0gNv98b/KMQdiSOGFJKqJoHJSxNjNZMu4WFw3hYrz4QOoo3DP9sxqykeh+ualspb9DUbfbIGciVT0wn5Rw0Bgf7z8vxrrf888oF3KgBOQLHvAOtxZYUOVhImHBRlcpplT4AWrWQ+vap7ahHRcNQAOPZXCpkwZt8J8mn++cCAhwwmehfYYiG5lhOY+sy24DJJsyuBkSiTo4rHmDTf9HjCYtRu7azHjGl4KZDtPQwlmubHO1x9DXusiv7davCsg+xPBElZsycv4JdWs0hX20TnvPVn91mmeyuzCFrvJEOIKV62QsiAlsprWGcbA/3u4j6SqE52k2WjlsYQdxAjDzD/TL6dZGuB+lC/bhF9IXkw7uYZu3exjpjtPWysIJKUZ69kMCjITfswkwoEuJSDa0ptCTqykWETn5WB44b/+CFbV19PcefXXDwU9r/asfJR2I6TwVSUPpLBPPP1sznwHYppUSGrPZGgnLizagEsvagFIbJb4H3P6uZkkC27GGcueKLLA93+QyR76LyjIlFwbr91QEdIrkmPQDyhLBvdblx1bjsxTOU/oDG+lY32cb/7abPSFymdg1QY3//ZhdNI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daejun, Yosry,

On Wed, Dec 30, 2026 at 4:15=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> >
> From: Daejun Park <daejun7.park@samsung.com>
>
> When a cgroup is at memory.zswap.max, zswap_store() stores the folio if
> shrink_memcg() wrote back at least one entry. A large folio adds one
> entry per page, so the number of entries can keep growing. With a limit
> of 16M, reclaiming 2G of 2M folios took usage to 260M.
>
> Store the folio only if at least one entry per page was written back. A
> negative value from shrink_memcg() means that nothing can be written
> back.
>
> One call writes back up to 32 entries per node, even if the folio is then
> rejected. With one node, folios of more than 32 pages now skip zswap
> until usage is below the limit.
>
> The check ignores the size of the entries. Usage can still grow when
> later pages compress worse than the ones they replace.
>
> Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Changes in v2:
>
> - Compare the number of entries written back with the folio size instead
>   of checking the limit again (Yosry). Single pages are checked as
>   before this patch.
> - Drop the selftest, which Yosry found a bit arbitrary. Nhat, I can send
>   a new version separately if you want one.
>
> Limit 16M, one node, lzo, zswap shrinker off, 2G reclaimed, half of each
> page is random. Usage is the highest value read after every 64M:
>
>                                                     base   patched
>   2M folios, usage                                  260M     17.1M
>   256K folios, usage                                262M     16.1M
>   128K folios, usage                                186M     16.1M
>   2M folios stored in zswap                          25%        4%
>   256K folios stored in zswap                        46%       21%
>   128K folios stored in zswap                        62%       51%
>
> Usage can still exceed the limit in three cases, as before:
>
> - A store that starts below the limit can exceed it by one folio, for
>   each concurrent reclaimer. That is the 17.1M above.
> - Later pages compress worse. When the first 1G has 128 random bytes per
>   page and the second 1G is all random, 128K folios reach 379M and stay
>   there. 64K folios reach 189M and return to the limit.
> - The limit is lowered. After going from 256M to 64M, usage with 128K
>   folios is still 256M when another 1G has been reclaimed. One call
>   writes back at most 32 entries, which is what a 128K folio adds.
>   With 2M folios it is still 256M after another 480M, because the calls
>   first only clear referenced bits.
>
> The check for a negative value is for "[PATCH v9 03/10] mm: zswap: Store
> large folios in batches", which makes nr_pages unsigned. Without it,
> -ENOENT passes and the folio is stored: with patches 1-3 of that series
> on top, test_zswap_writeback_disabled then fails.
>
> No Cc: stable. v7.3 and later could take this patch, but I have seen the
> problem only in synthetic tests. Before commit 6f34b4126b8b ("mm/zswap:
> support batch writeback in shrink_memcg()") in v7.3, one call wrote back
> a single entry per node, so with one node this would reject every large
> folio at the limit there.
> ---
>  mm/zswap.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869a..0518441b1eb1 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1403,8 +1403,7 @@ static struct shrinker *zswap_alloc_shrinker(void)
>   * Scan up to SWAP_CLUSTER_MAX pages on each per-node zswap LRU of @memcg
>   * and write back the reclaimable ones.
>   *
> - * Return: 0 if at least one entry was written back, -EAGAIN if entries
> - * were scanned but none could be written back, or -ENOENT if @memcg has
> + * Return: the number of entries written back, or -ENOENT if @memcg has
>   * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
>   */
>  static int shrink_memcg(struct mem_cgroup *memcg)
> @@ -1439,7 +1438,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>         if (!scanned)
>                 return -ENOENT;
>
> -       return shrunk ? 0 : -EAGAIN;
> +       return shrunk;
>  }
>
>  static void shrink_worker(struct work_struct *w)
> @@ -1522,7 +1521,7 @@ static void shrink_worker(struct work_struct *w)
>                         goto resched;
>                 ++attempts;
>
> -               if (ret && ++failures =3D=3D MAX_RECLAIM_RETRIES)
> +               if (!ret && ++failures =3D=3D MAX_RECLAIM_RETRIES)
>                         break;
>  resched:
>                 cond_resched();
> @@ -1635,12 +1634,17 @@ bool zswap_store(struct folio *folio)
>
>         objcg =3D get_obj_cgroup_from_folio(folio);
>         if (objcg && !obj_cgroup_may_zswap(objcg)) {
> +               int nr_written;
> +
>                 memcg =3D get_mem_cgroup_from_objcg(objcg);
> -               if (shrink_memcg(memcg)) {
> -                       mem_cgroup_put(memcg);
> -                       goto put_objcg;
> -               }
> +               nr_written =3D shrink_memcg(memcg);
>                 mem_cgroup_put(memcg);
> +               /*
> +                * Each page adds an entry. Store the folio only if at le=
ast
> +                * as many were written back, or the number can keep grow=
ing.
> +                */
> +               if (nr_written < 0 || nr_written < nr_pages)
> +                       goto put_objcg;
>         }
>
>         if (zswap_check_limits())
>
> ---
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> change-id: 20261223-zswap-max-recheck-7f41b112336c
>
> Best regards,
> --
> Daejun Park <daejun7.park@samsung.com>
>
>
>

  I'm wondering if synchronous writeback in the store path is the
right thing to do:

  - it adds latency in the reclaim path
  - it cannot guarantee the number of entries being written back which
leads to a lot of rejected stores (LRU inversion)
  - it only makes room for the current store, so usage stays at the
limit and every following store pays again

  In addition, global limit handling is not synchronous: it starts a
worker when the pool is full which writes back until the pool
  reaches 90% usage.

  I tried a solution that triggers an asynchronous worker in
zswap_store() either at global limit thresholds (global-like) or at
90%
  usage down to 75% (early start), here are the results on some
synthetic workload:

  0% THP                     v2     global-like   early start
    stores at limit         226k         695k           562
    rejected stores         100k         695k           562
    time at limit          26.3s           0s            0s
    alloc mean            10.0ms        5.6ms         5.9ms
    reads/s                 2956         3550          3474
    pages bypassing zswap   2.7%          16%            0%
    zswap peak              128M         128M          119M

  30% THP                    v2     global-like   early start
    stores at limit         171k         482k             0
    rejected stores        82.4k         482k             0
    time at limit          20.6s           0s            0s
    alloc mean             7.9ms        4.2ms         4.4ms
    reads/s                 2935         3233          3202
    pages bypassing zswap   4.0%          17%            0%
    zswap peak              129M         129M          117M

  100% THP                   v2     global-like   early start
    stores at limit        30.4k        19.5k           105
    rejected stores        27.2k        19.5k           105
    time at limit           1.1s           0s            0s
    alloc mean             1.5ms        1.6ms         2.1ms
    reads/s                 4124         4007          4056
    pages bypassing zswap    79%          53%            1%
    zswap peak              129M         129M          128M

  Both worker versions have better allocation latency (except with
100% THP) and better or similar throughput, but only the early start
has almost no LRU inversion.

  What do you think?

  Thanks,

  Alex

