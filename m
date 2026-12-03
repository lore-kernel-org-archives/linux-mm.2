Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A5FA606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UmIztfpY
Received: by kanga.kvack.org (Postfix)
	id 6703D6B00EF; Thu,  3 Dec 2026 09:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 648076B05BE; Thu,  3 Dec 2026 09:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 536B16B05BF; Thu,  3 Dec 2026 09:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 280CA6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:53:26 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 32046806FA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:53:26 +0000 (UTC)
X-FDA: 85502965212.29.B1EC96E
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf30.hostedemail.com (Postfix) with ESMTP id AFC7580007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:53:23 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=UmIztfpY;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf30.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796309603;
	b=34qG8rDgD5/X6Dlu4MTZ+w4pZp0K2jzT7+a+AQxVE3vgCzG/2crqD+0QyN1bib1Wyuc7sm
	Z+FaC0RkNr6cW7lxRHUimnYSfMDCOghZ1ykFDH9ngXQrZ7E0l/yJ+dGKyZo0oL0UT51Sml
	W1iDpFXiQ3BfF6hdaLvOD9nfjBwN3UA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x+JR1TVtbK3/dYOwrwmZOJS0XzoyP7tdloUPS9O+OkI=;
	b=3ek3sZ8ucwMozcu/+Wz3/gQFrD+nOcNyjqGSwF208ycj2ZLcuoAtElzaWvgTfebEXwkJRH
	vMGDIEEAqviHabQSIQh4931lwuF4b/5DdpUYlVofNld91bD/1+JfuFMT2AG4l4VoexNsLA
	YTgljIlBrl8Q01zOvF9iZnr2RbnB4O0=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=UmIztfpY;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf30.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EWXD91291714
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 06:53:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=x+JR1TVtbK3/dYOwrwmZOJS0XzoyP7tdloUPS
	9O+OkI=; b=UmIztfpYe32xPRCU37IE72pbS7Asx9BP37vObZmdcAeq9MLv7i9KU
	Q2RILNq6dEBcEYkWpWlFb+xMrvjeSW3yoqj4l3gRU0HP7oOkqgKb7JQhj53PtF0A
	R07yJXAj3hw3bu4X2g8RyRmEpa0oautdFZjTB5+u9axoshSYLwscgbNt9HqsFu3Q
	HsOBn1cTviWSAJl13c4jCV5nKTjTgWfZzmZ1WYiI6aHTVCgdJlW/lgSm/2axfPeR
	Qmq+YukeHJKCVfD4whfq4HfOrkOFGWdSo6y826fgv2EgJU1egvcYlVvJhlMAZpXc
	nrP1Bal8UQb22CGwfarvYAq4WXbe8bZsg==
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jba9f845k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:53:22 -0800 (PST)
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50c9af44d6so151430866b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:53:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309601; cv=none;
        d=google.com; s=arc-20260327;
        b=ITQFo15+skin1NRy1EH9wL+jpVsiiSCCCsyvon/afUdEihE9pbOZ1A1NtuVG1jJqzv
         ezPg5pfvUD2/FOdH2ZofC+SEgC0CWQb5R16uW1nBamOEE80B6ZCLzJ+/0Hv2N0mZ7qev
         BxEQNpJcPZ3XJV5f6xcBIFI4hx8mFLHFMu1LgQKb+b0gtBYQX0OMbdmWnhlrUjKN3Qgo
         yBdXncuUwVZIIFiL3gi2KmaJTFvajT581QR8I299Pw627r9v8o5k1QvQWkF/Ki5TCoiT
         91CDw7wJb55zIy8xk2JqRSeaZ4XYNG8aSUxQTRNd5E4IEvNoGy0ZIBILDbHgeQi61fJF
         Kr0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=MplqkUDBXMEpolp751aaE6eBp5N/ltOFXdniBkW+Tss=;
        fh=bC8RkelRAUyY9uXKoJKCHfUKCNsn/D0o+6iImGDjpuc=;
        b=MMZfSCi4TeSknsFrvwGRSnrd9M/ARAjmtU0ekDfGpUPmcSar232aWKgibz3O9Aw7HG
         umKhEiYJJ6NzMX+YkUg+M7t0kO/jbOpdEA73WIGRDrIzpforu/M+RiswF/+zHV0VXM7C
         kvh1/HzJdxw6ZdEjj3PaKKrA2Kf+UYX6DsnbOzmgplQWLv5CDFCvwZr6azUjtoH68JdM
         xpEkDmpttrWpFI9BAHLz7Q0WUds9LzKsI4ynCrQSXkgVoGBJuyO4bGFKdV5Hp6WYXmW5
         3texlprcjJqJ+WR3b0QM5soUnrjps3s4dz3pZ1LWeQb2RIMNvPDelCeJqG3rLv5Eur7S
         6U2Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309601; x=1796914401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MplqkUDBXMEpolp751aaE6eBp5N/ltOFXdniBkW+Tss=;
        b=zWDfkBCXUEmdFulw/l4GNUdAc/7RaMPgWndUvwKqvtdG/P3yaCzF1iDNvfU84W/x4I
         kgoWpOkf9Rdy+d9USpyUgKK7tPlW5eeBLvfKW+fZQBQP6U8pi1mU16LT3bKfo84Uk1lm
         b3+xEqqiU96DTP5JaIC70TEcUHcgoUKjOnmmdnRuJP39z4JhLf/g4slSujegIP9aaJk7
         2Jl5tOa4qPRqgJMSOnFnA39yjyeK6CvP7k30ezV2H9BdFWfOHv5sx3FhfwwOd+ZLAfhi
         5QTiRetaqWsgBHIIQBGbiMIFzMiTNlSD+N1F6ijtjfX6u8mW1CoLL3t6b5LikfQ/JHij
         qENg==
X-Forwarded-Encrypted: i=1; AL+hErFMQQI23Tc5dRmCgwHNdbuBaeb3oj+APdV8MbwNEAn3iIXIm+MFSd9YuDOJfuNo8xZmKdMsrN4DlQ==@kvack.org
X-Gm-Message-State: APuU4Z8G35PvG/t5JCtvhFD99W/lF2qnj92a/Kb9bUMbsdjIKK4ulBbJ
	c3M0vvKASUKxYPqUn7iFZPNVXvk8WHlqwTrlwxW9ACzT08O1pePlCdBQXqrx6v+fFypHkyEQa2k
	7ddBjE+Qcb1X6ku4VypXkIUxOVl8nAzoQ4qk9DS9z3AraUReEEcfCoYRBhbl/INnmpaSUrwqvkV
	xJInjgAUXKyHJEsF0PdGJCAgXQcw==
X-Gm-Gg: AZFdTZexhWcuYnA/S196yVxOfN+dpAR2snMzx38aipa4rUKg5A7cQzfkVHaeGu+4mQe
	5t0fDm5TrsNuNcgwBIoe1NyzUgw+bQseMp5t9f7yFewXYetWnWh1tWtX7EEJIlI91DToFHYjBTu
	88FSQagPCYGOHjMtXRJVGnlmvZcX9S7lmv/fwZqX1GHXbD3Hwkwr6TtOpJmSHtKr3i6JqXPACT5
	f0/2Oc5OXGNRFNPtw==
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c5249062439mr199103366b.10.1796309600874;
        Thu, 03 Dec 2026 06:53:20 -0800 (PST)
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr199099866b.10.1796309600381; Thu, 03 Dec 2026
 06:53:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <axBclzdTGie9Szz2@linux.dev>
In-Reply-To: <axBclzdTGie9Szz2@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:53:08 +0100
X-Gm-Features: Aa3M54rMXTzPBjTW0F1h6H3AK5w9ss40xIJZZ6WDjB-jOrmy5tw6JJ4ks0_8JpU
Message-ID: <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=X7jHu2Te c=1 sm=1 tr=0 ts=6b118262 cx=c_pps
 a=jJvPsHQLKLf2UdvVr97r4g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=d4qf1bUFZtz9g2vtEu4A:9 a=QEXdDO2ut3YA:10
 a=q7aydO1c4wibL4nb3gNS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX/vW3R28lQmpt
 Rf+PM3awDYg22yfmdedvJO6RWwKBbObrpjJIrI2gBW4Ti6pGZzScvaghAxw+Nnq1B/SLU22Ind0
 ozA2B2GsdKmeUzA1D/8Utwp+XYhO5x2tStZhw/ERkDwEtmh/bDiWrA+lOXjEuOJo0yRcNoXLkAk
 CfeudbEW+RK8DTmPG1HOHhrFPn6SE+y9kQuA029HLBMNp4hqEMVbdeeRjLAy6yyMmyzaV5IUgpj
 bCUs1Lsf5tW0F955OHzpXe6FNLXObbnvk5Y+NS/FCEm/9mg6KNbzDzrEN/kfuMIlEJA+9/RAOC8
 /x4XLpb3/ZqhYWQ/5thXfWXE1+tEYSx3WWvq/RkVgZ1dFqjBUHT06Sqy6ng/JwN0Xh/JFTFvfG7
 pOOgtL41o/fQja6SQArbzoEWDLsX8DKULB5lSBHvhN4Jt0sV+SvdlsSiNHlvCgXlziIAEqg3K8K
 OttE27Buw30zuxcj5iQ==
X-Proofpoint-ORIG-GUID: k5cB-_pm1Ogg6kSczYB2TtTqhVzjK4Y-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX7mn5/9oAdFFn
 ZVr4y9YWc92X4uPqZewAPvdhHExeGKhzaQWMeyqyia4b7dMmQuyBnphZkGS+bjMSfqHbBMvpOHU
 44qIA2tMug4TPX6ublTOuPhP5QZeCiA=
X-Proofpoint-GUID: k5cB-_pm1Ogg6kSczYB2TtTqhVzjK4Y-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Rspamd-Queue-Id: AFC7580007
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: es4ydyntetphxjspmcm81ioxd4d5s4s4
X-HE-Tag: 1796309603-293920
X-HE-Meta: U2FsdGVkX18tkCd/yS28NrhyW3HMxXHD7LLz/hk+SOBgonQDWFmPCpa8XWOD7eYQ7ZpCHHLRg2y9a98KMuKYKp13MYmOKYTHkj4EXhFfZ0WuO7t7PKzSzyVamyYkslAvjl9SfYTqqtfHaf0ewmmU6UEY9v4YAq1uQ/+AAx0faTV1iCeaOeNpNBXRx5dr46opZVbiADhQ/8LkmXfYUDTVUmZ3hUSyiPb1ushrDAZFsLZI0bRJOPgHHQ/f7mAT3kZKHOXWroJe0tOp7qqXuFcfZRMNy2m3KvZU3Hx+u137kIzKY3MIOc95AMIvGB4IA8S3cw3CYy04IlT/LaHUxTaGZm+VkdyhIrcrrHi+PJulycS9ue4/fK7TPPoiEj6MmmVFcp6jL7+hqiepl2uiDHuamzzmNx4xszAvRWh+BCEswRMCkXhwFmeiDVk2RLxX2FwCGKvFbygANrIwTFZ/+mGHWQo1mV8n91+Hk0F2ByeYHeijQ5iCYMEc87nqeAOP+MDotkbmakCAPhCRYwtTuPcVah37Or3AA/BtQjrRi5kDPLFTtfNoyKv4nu4rxNWLhz3rTVvQNLnxgps91EJsE1MOGujuPzh5cQe6AKvPCKTV6cqHQaxJ8+1aEOLaEA/yz81+0DOM+rutWyRsF9dScxwy8hHEKeZCNdrxmq5Hwdr9pkOScSySDkUurSnlzzGTqwX/3C0v/ynvMd0KpxtPZJU+mq9wTAo8/j9QIXhXv7eq0ctDQ58zeDGiDDhJBM7UJWf9p8Y4s3c8Mr3oWArPRMoKOpRFtEuZzkkplqNqnXbWZaKl6zNKWp+OtT4esWtoz+3OoDR8WzcivpYselQGCBzAmgTypKEvJdeTngpqNbWM7v4qUOed0bgo4CEbeZBjnXo5ZKWwe2D4sdRrWYPMJALJJt9c7b/O8ox6i4k/dj3QZ9U3tmxSM6BRgYkI+r6bgnrXwHHEoSbePptLt1eVfaA
 Ko3SDQiJ
 RleK7gTdsxC4sDX2mJf7F18vUJDscC/F5nDmtboCMXqb6ig8CTPmLU1uQUjPV14wbHnYe6mebn71YHPHv9JHr+3OIna47DiDNBBu4nGMOxieF+jkc8nbNykswedHcMKZxoUGjIXtScT3FIbLknnO72fN9d4hEHpqxfKHF7Adi9Gq3jmI0KcNdpuHUMKboiNQylko3VXNi6tbO4Ozd5EVuGBY73BTIvzoRXCxd2gx+/XtHQr38oxRvyVn5TfL5cOupQS8CJ9GeI9H1Zpfj6J7hPd5mXdtt+bDDnYegGC4Mk5KU0XZsXZz9astHp/d5cZyoyOKaaU8XL8ThH4ZjCOmO8mmEq2Lqh2JRiihc8VgDPh2OwLLoXOLm33yI3AHDL3rwF4xohqMG7NFPE4JPFKhax0B3WmtbPBQqzrl2+oWRZzlmmsqM5J8z4wn+GP6oj/fcR1l+Qztyh4MEzWiBjoDNjPH170O56JkDRgIJ3VCx/EWl9Es9g3pafCtYYYC3xhhXuEXSclFWHo7WAIN62UIv77+7Qp4ebEnIzLM9QE7v/iVm6S5rl3vXW4GGNLX9U7a5fwSvDUfjkHZkxSbi4fQvvQueFrq5/N4pKuayA4XwBcowH4wm3ri1QT1BExW1SWegzLhHeJMDrcu8KpS5NSeLilst9cBrwPLgsV1A0+YLeIZr+OBtTu7J7N44uOdR2dsMFUi479TLxi9BoZ+etOl/EEIbA6yxAgE7NJTvVLYeLXIoCSxdm4BUurK6cmooMh+b0j2y5YplrgJa5cOZKseiPXd3YNZmZUlURuiv3rrAUEalpbFytmSUumB0ag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shakeel,

On Wed, Dec 2, 2026 at 7:04=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> >
> On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Isn't the actual problem higher and unexpected memory usage? Application =
or the
> malloc implementations do madvise(MADV_DONTNEED) to release memory and ex=
pect at
> least decrease in RSS. Why not fix the cgroup memory usage as well by
> synchronously break the THP as well. See
> https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.com/
>
>

The memcg charge is not the problem I'm facing (though it exists!). My
issue is that the allocator leaves many partially mapped THPs, even
when that memory may be reused soon after (which userspace can't
easily know), and the TLB benefit  goes away.

If the allocator stops purging hugepages that are only partly free,
the THPs stay intact (along with the TLB benefit) but RSS grows
noticeably, which is also unacceptable.

So what I'm looking for is a way for userspace to tell the kernel
which parts of a THP are free, so that the kernel can reclaim that
internal fragmentation when the memory is actually needed.

But since David says MADV_DONTNEED means zap, I'll try something else.

Thanks anyway for the link!

Alex

