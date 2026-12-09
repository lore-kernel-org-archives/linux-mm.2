Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CFA8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FPxSdm/s
Received: by kanga.kvack.org (Postfix)
	id 57DA26B05B4; Wed,  9 Dec 2026 04:11:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52D526B05B5; Wed,  9 Dec 2026 04:11:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F5416B05B6; Wed,  9 Dec 2026 04:11:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CD3096B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:11:22 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 51143120333
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:11:22 +0000 (UTC)
X-FDA: 85523876004.11.D43AF09
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf31.hostedemail.com (Postfix) with ESMTP id E60E82000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:11:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="FPxSdm/s";
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf31.hostedemail.com: domain of "prvs=080397c32d=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=080397c32d=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796807480;
	b=BX1SfU35R29AoLITCv75reZT7HzVqExDWOl39WFwWQHOMkiIVJRxr+gm2sp8ji2OlhvE+W
	IXOLSfGagJiU+zerQHSPkTIQN38Dm7xI8qGKS4ZNDQGPLtv+73+2Ecn0wzKYudihVBEjD2
	9flSLM6lPRGgOEuyTh4xJWZZoMQH5gM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z9lp6Tb1s0u4lz18rsnvWP8gPKDxv5avTxFaoKCjjls=;
	b=tnCtQ+2BIZPgvdAJcYMxz6kxVBihEr63fsODpsd7jDaFR88AOWxMuyYOto3yuj5UK8PxvD
	htu1OYfsRBGFhnOOqDhjCKEzJHtZ1tFikL7YrGmTYhAb8qQ7WtVYQvy2sTDyzorfIwfXJy
	whx9JJWiQrjTwdGDhNxb7I9K2cwd+uk=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="FPxSdm/s";
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf31.hostedemail.com: domain of "prvs=080397c32d=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=080397c32d=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B981P6q1072792
	for <linux-mm@kvack.org>; Wed, 9 Dec 2026 01:11:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=z9lp6Tb1s0u4lz18rsnvWP8gPKDxv5avTxFao
	KCjjls=; b=FPxSdm/s0nIlixstlHKSdEsVopyF6PvwExSOsoyWejhFYED9ybP7K
	2/f2RWx10MUiKd5/ReA6osFH509KqLHZtOQ9xD2CSEczLtKuQQ1Y7yutQtmgYNjc
	C7zUtFBKmE0Pd9B6YFZYv5RjuWX2h2cXcy7W/tjr8CDB1d05qgVojCaRC1fGcPIs
	aO9duEirYxMf+dJ7KEEvLjJlQH27y9lN0BcW8Ys8wIfFsz0AJcCQRqnBBYL1n7mX
	8dLKWgYZ7/Dex4n7eHYByH0rUyuuONVNchgnF9p0yVrKDReVxTqGDY505YjbKzPc
	0LZOyqAa2JsA01bXvkfUyNSeovQcmfEOg==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jenmex4bw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:11:18 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6ba4be5f951so373004a12.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:11:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807478; cv=none;
        d=google.com; s=arc-20260327;
        b=JRFBkQpirovR+7jbRkCmmltMahT1VCmrMcwN7IhVOH25J7LWGbl1t0e2JoC/93SaNX
         XMwGxhS8BbGAaZnfjSO9rGWR3+bCROpkmxbxa6PSzNYY9Uj+lAIFa8Bq5+HBB+nieUxr
         +pTgr5IdLw8VudjG5oTC1uSoLFT6u6vxAGDxKNMEuSb89flzOBqpfbXWQ5P09Wacqi2+
         k72D23zAPi4Rg+ZoP8kenfQDeg34PcRsPUYmYAZxWRv+OtncezINqsHFbny0Oju8d5HR
         PygJ3mJJyTdgRCjh0g1pUStSybcGUHljPCBgy30sXJv2Q/hi9jk2DsL5IBCMcEcxBs9T
         GB6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5RpdiUj1X7rcPUMCwl2SIn0DngjkKUL20SeEjxNwZxw=;
        fh=gg7z1P1mkJ03YpOjDHclWE1uZ0XqAkf74R9GzPo9YH8=;
        b=d5/+wzy/SEM4Yb/ZS32sEcr4N8/wU6oLYJN+xRmYnpxUbP3oAO7MEa6+n4NAO0E7po
         61tpxgilmjkYEoGKHbR2ep5j9+7V4VjHtoKVHlQtfqSZJFYh1yoNhGV5J0qZBLeB2eDw
         yc4rJH4ERyktVF92xoHDoDkdTAqjbBZZZ32LULJAWhhWGZ0rIeEOv+wJ+zlXqfg6Pq7M
         w7WM7W8Dn5mwoMJzG08vDhRNgFCPlRYwbq/h9ztVNIUr7DDSqhaCOlBhrqO+SQJEM83e
         KkBwGMXfxyPV2CNgkq2s0YiA3ceVQpyigZ0sggKtVokLVxrHm4bhkLuH08s3lwkdg3UB
         Wolw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807478; x=1797412278;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5RpdiUj1X7rcPUMCwl2SIn0DngjkKUL20SeEjxNwZxw=;
        b=McebBPeHP38JbFzA+wQjwZh/bi6KCevUC9UDV7c4pqVPWb8VPgZW6nzoM0yvWuZzLN
         timFQaZi9m+qHUoxw8Ye79YjW+4Z9A91/gwsS96/4E9XKTwn4fHvzFRQsD8LdIFGCiOm
         pW/UergIl4jVL4/eOi+0NTwW5vpybm/BDSrda3Q0eYMSnPysPPEWfL7cz0/rbqBNx+WY
         Vu8BcmOJefAmTKg8krO8gGdCUqiNKJZTygELNjMaRBIkATSvEl2j1Vo650trRP1z94UJ
         hs9hro2SCZ8felWZ/WFzmZXk8qzcwPme7NljVV3aY94Of4ieqVRGai29cIPs+62dZFiB
         9CvQ==
X-Forwarded-Encrypted: i=1; AL+hErG92uiwbS+rawUMivYIpRQoHiYawyN10F7ZnZ0aMJTj0DzNiit8hGmzkceP7PtSLf0RmMsCY5/VmQ==@kvack.org
X-Gm-Message-State: AB4q+uG5H1AIZBxNK4su7BDA/lc7lnxqcs/spAtTqOHmRAm5gPhV/D0g
	KjXpqIQaTERdOvIshFT/f35Ml0uZzGYG4VyRKxL//XdZvtgQUCoR4sN7l8zJFJz1y1f4MvxlvNE
	yIIz1BWAMmeDHs7SL6vKzR+Kl0e3k8dcTq3uVsWJFZTcDfRvwpLh0Pepm1HDLYFGC5yb8vv/eCs
	OBP4fLaxdPGcqUKUbscdZtIoUf0A==
X-Gm-Gg: AZFdTZcIcQ69MiSE51LcKDyNImA0dzkS2pzNcyacKXV/qFCVozM1NC808PGjqEqx2EK
	hQULFnoWyMepImq53nw1RooFv7E9UjYhV7XtRZ3ukEu89EvYXAsGbcswCjqDLHjtoZN4uGyxxj+
	Wxu47K9ua9o0igMJVIdRRDxm1P340cehvXy2DNy4/xT+Zdvz6ax4wuRP+eNgwhp6smo+qzKKwQx
	nZPkeM/lPtaVGwavw==
X-Received: by 2002:a05:6402:e08:b0:6b3:c089:5806 with SMTP id 4fb4d7f45d1cf-6be5d6f546dmr1139218a12.4.1796807477605;
        Wed, 09 Dec 2026 01:11:17 -0800 (PST)
X-Received: by 2002:a05:6402:e08:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6be5d6f546dmr1139196a12.4.1796807477219; Wed, 09 Dec 2026
 01:11:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev>
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 9 Dec 2026 10:11:05 +0100
X-Gm-Features: Aa3M54rFB9JaGvNiDaIsYzEfkpxOHizdt8MvdjEdRPQ2vA4VZ8yjEfmWqnfEz9k
Message-ID: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org,
        chengming.zhou@linux.dev, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX+8cxdhxJPwrb
 HXJxFEQf9BAXUBPETTPf9E+eEebrO7SFMOXV20mljyMnZIe/6vRQ7Nx5OYwjYp78t1E4+Y2Z3Nm
 hhVKv205aU2cHEYNtDwkgiEXOX3pSIz35v/NRJ1nqhZnbpsvSo2I296wwrU66KDj8EwAcQO5gEm
 xhYplDy3QhJGsdYLB1niCnKlsZY3BloaBaQ3r1br7cK5ezVFxr3QA8X6XC2z87fliBj+9LZ2JNp
 8UvyeNa2sBot7p0IeLhtkK0x9RGwa3oJeGhsJp2s1mZqaTBd8atZ3giTGMuPZVg9yOor1zFUmcg
 WVYOPnhRuIt/SGHJqhVn2nmVXbmw+w5f8WhbCbdMz77WVWhYs6ER6y28mPTfvEjay9WfdJV/z39
 brBZPIwaopRhnHGPVFaov6L4k0Oq8wKnUTi61XOVadU4Dz22EGVuwBIZjRwjWCG1XHxgRdIGn7R
 zOvXk8qktnlGOL/Xc8w==
X-Authority-Analysis: v=2.4 cv=V+PoQuni c=1 sm=1 tr=0 ts=6b191b36 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6KCmMJh8PKfWAb6vJZwA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-ORIG-GUID: m_wSe8xFfk9kmNzYdjqskqzu1fvcqVLP
X-Proofpoint-GUID: m_wSe8xFfk9kmNzYdjqskqzu1fvcqVLP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX7X3/zo0SpLB7
 CsjlfnEM2/oWMbsa0gLrdPYGVTYgGCuEiT9sslOLFFc70WAFZtUrt7Mce3VzxYR7fcusZDk8LM+
 t81gB3Sg4O+4xeUb57oLo5wbQUtXf+Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Stat-Signature: fjs7fpcn4jontf4i4w1nosowyresuc3c
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E60E82000A
X-HE-Tag: 1796807479-695021
X-HE-Meta: U2FsdGVkX19+zkGFS1XexAmn+FIJE3bSkvDx1WSzojLj6cZJ2hjwXD2TF3xLL2j4JXMAahTvrqJ5cF69V6Jp1I3S99gdfWRHoqIx3B2CJ5BMtKCMySEAiOa0x8w5jnDWh2VPOQGEtzaOMQp6GTpwXxX1jJfCnUkLBbFyfUGWlDGOtdvaqvgVlcuEAwqJc1X6RmvKQ21cekogVGIACGEx6i6XcqaKAhSeE5Fk6Jk5NVHU7S6zHy6EcYl3gwQ+rD9xE0H9r966ymM8OnIu0hCanVPhA2NEjH7H0rDz3EkzSSdBdARc03i+e437OZ3UGCcrZWjiVFU7UJJnXEkhrs4/pr0/vJ7+ltORO9YtASNEIXo2+hMSJy0TUwFNQlD0GwwdIeW/qf4QUldAOf/VwWih7/SFLFLwbeP1k2YnCmWEeasxNB6foCxViU1fsPF0uJQjAVLsn6QS13Etksb2y6iArWUSJ93lHDiJ7rnfgXfCz23iK6H2mm0Bw6JhFYVnr8Xb/ZScr2IkOwrK69ehCnAE1t8OJtUQ6ZVy7LvApCsffBArpSOgC2wd98Fjdsy+5I54JrF9z+6ikS5ReLCoHNzBqx4gm1yXJlTI8RD+WDOBLVpvKZNd0e0DlqgepXJ5tSblwOXB/fBpHfPSfTdK8frhc4H+j550RoJPu02bDdcrnxOUXKzedVdswU2GzpW/0QIpWJ+RYl/RucrnkzZMkT0jNj4C+0c5BAZkkbdqAu5aaBv3uDhi2hryUM0uZ2Vqobq5URcHzH+fsR64guWXyHE0MfX/wukE5tSl3qivNJ/zO47B8exVZE5yPCTnDRIWyIey0gQjKLZAGJuCZL0UBhkgVtt1Ivg+cv5PoyS3hxoBeFrDHg3X7iwNdUxYFaFTVKr3B69yDH3vXEJFeOjR2IUlm6O4k8jFQaXmB8oBeJ+ze7lV1KE562uAj/f/M/ZJDf/S6VDZYEZTPOXoVYqO6r2
 koNoXN8I
 q/vj0OsEbveuCLiATFalrJ5RmHo75WIioh4078lXbs+H1S1/KpBh8VEFLR/HsR8An4XvdcH+78+ARAr1pQLSpKwVm0ZJvIQkd2HN2jU3RZziq48BMMZjMBD19gk3EvyLIXtmV1Dsec1dk5ylTuVPcgNLmgUI45qFlzzzdV8Ocaf7S5veXEYE9eeHFyN/utLFVZwuFxmIYZWDIjysPkGlHTVMThZ+klYF5rFk3+ohEaCKEIXd+apIfqJ/cofa7tVxPJEVB+O2FEFGIDjcerR+QG8E7fEeuG4XIv8f9ECe5EV2QNH6PkvJa5l9MEf2YMl+XZU2HBHIZF27FqJ02Dov+YkeJIDF+WGGS6JrRoA01AvtbORHNfSOquC+STDAgV6BUOjuxCqSitfHoKczEl6eRpfA1wRmzxOQVFkVnkH7kZf3kZzoMaBqnpeu14vFeyVr8qDJfA57sJPRjoglJ0f5sfPf83pZILZMtdmr6E7vm/AYDM1RjlY/dVO1Sn2YVTD7JFwcKU5RzbcorDOk9KzTILKz5X/C7CBExw8KkcA5jCpVSyMrz91qBvDmK2AdZth7V2kVHvvawIbtvQBTXF2TgiNcZFrYMIgX3h0QqHjnD39aeeVF43ITZ+nGZ1XDJQn9aRGf601l3+uotCEM/v6Ar/VTonqe1HR4eiWecETOutK3zOEELKUepFB3txA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Usama,

On Mon, Dec 7, 2026 at 10:07=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> >
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
>
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.
>
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
>
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.
> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..76cae521135cee 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
>
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
> - * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * spread out the writes, or if swapout writes directly to an asynchrono=
us
> + * backing device, to keep the slots of a swapout batch contiguous so th=
at its
> + * writes can be merged.  When zswap is enabled, swapout stores pages in=
 memory
> + * rather than submitting contiguous device writes, so reuse nonfull clu=
sters
> + * first to avoid fragmenting swap tables and zswap XArray nodes across =
the
> + * entire swapfile.
>   */
>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>  {
> -       return (si->flags & SWP_PAGE_DISCARD) ||
> -              !(si->flags & SWP_SYNCHRONOUS_IO);
> +       if (si->flags & SWP_PAGE_DISCARD)
> +               return true;
> +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> +               return false;
> +       return true;
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         }
>
>  new_cluster:
> -       if (swap_prefer_free_cluster(si)) {
> +       prefer_free =3D swap_prefer_free_cluster(si);
> +       if (prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>                         goto done;
>         }
>
> -       if (!swap_prefer_free_cluster(si)) {
> +       if (!prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> --
> 2.53.1-Meta
>
>

  For the record, Nhat suggested the same thing on my patch [1], and I
  measured it at the time but never posted the results. That's why my
  patch kept free-first for zswap: when the shrinker is enabled, most
  stored pages end up on the device anyway, written to the slots
  allocated at swapout, and nonfull-first regresses the workload under
  iocost.

  The test runs mysql/sysbench in a 256M memcg, with zswap and its
  shrinker enabled (it wrote back ~90% of the stored pages) and iocost
  on an NVMe swap partition. Nonfull-first relative to free-first, 5
  runs each:

    throughput                              -3%
    p95 latency                             +10%
    iocost wait                             +9%
    device write requests per transaction   +8%
    device read requests per transaction    +13%
    pages per write request                 -8%
    pages per read request                  -12%

  [1] https://lore.kernel.org/linux-mm/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdX=
usG_EtkDNY8cbLbGtAw@mail.gmail.com/

  Thanks,

  Alex

