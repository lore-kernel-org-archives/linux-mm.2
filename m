Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 455F5606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FK4mx1lt
Received: by kanga.kvack.org (Postfix)
	id 19FC16B05BB; Wed,  2 Dec 2026 12:40:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14F5B6B05EF; Wed,  2 Dec 2026 12:40:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03DE66B0614; Wed,  2 Dec 2026 12:40:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF6576B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:40:02 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 69EF11A0429
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:40:02 +0000 (UTC)
X-FDA: 85499756244.11.90340E8
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf01.hostedemail.com (Postfix) with ESMTP id E448D40008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:39:59 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=FK4mx1lt;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf01.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796233200;
	b=okG7vVno2WcxdleR4E7hLr6C3pvGi9ViPD+bs4u5DuR7Mwe82G4gfcFqvAeLalfz+U+B9L
	D+KtiORZT0B6p8RtzVOUNB0R7EIa/53GtjJJrbnFiEYeMNC8UQ6olLkK7nuK8ETH1QMMKe
	YjAzcwZafLVyBtZFriQ/7lUBLygXeh0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=69CUnCtboFvHutLiixGxJbCntfDUY8mbLMpWSBnY+Lw=;
	b=7wuk8w6MRy/lgyGyVI2ikATGFKsogw0LafMS9Mk/diVF1xW2MpM8lRbJ93k7wcj95K3+jg
	ozWdVjDD5fUoS4acH+HU92kYzDV+NmnfUSj7W+HRqRxk36CtPxwlln1Ib78oonluhiYLvs
	5k/VLKz3TLJriaBYYk6QLcu/1yF4GP8=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=FK4mx1lt;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf01.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com"
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HZl5T2606881
	for <linux-mm@kvack.org>; Wed, 2 Dec 2026 09:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=69CUnCtboFvHutLiixGxJbCntfDUY8mbLMpWS
	BnY+Lw=; b=FK4mx1ltE9aD6PE5Jz2ZVN+GaQsidYeYp7GNllKY3kbkvfi+V7IDg
	xtVnu/zfSffeq5Lr5xLpPk+XcUYG9JUkKO070iFJh7YepTtiBLa+ZDgvmeKZiBgM
	4aZS3cSfWUgVwveihxPp0CTufNJzbOToFFTi8VeJ507SCffLmfkFOzKe9PtRDODe
	OXdfr2nAL2sEhl/lBkHppM0HJelwV+wGsJIqk6BlWDQm35y3sz8+Z408MHPflVWg
	MTz3UR1LD2B87/De3n1ZdYQ0RKg9bEdtU4lvEVenVHbq15/G9OLw+q9NFpXK/4lB
	2k7rDQ02S612z5rGS24cJKrLfAhBESXvA==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9x5c3607-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:39:58 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b586b0a795so11016702a12.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233198; cv=none;
        d=google.com; s=arc-20260327;
        b=kc4e53N8chI9HPCNWUUOEEp8x1ogCfeQqawaNgjf63T37tQfd/6xv0KCg+UPU73TPM
         duuTnB723JBwutzQ84MuHpVrFWaaYNK5ZQZYIYf/yOk9TAkfXh6Cc9E+TDjjyMc5JAJL
         M5BBAQbY0w6he0CRmNzOW6GZbxa53JbpTDzRTNQz3R+47RAht6EX93TMyc5+dIDmAAkI
         zg1HBAGbgCfFrQ3HRLwEnVPx4jzFj0Ni9Oc4imuXc1I9/skci4ESiaXxxf7ZJR/AU8K4
         IxbandYtrFfx2+Yb7lrmHtNfZRMRn7ouCfjIfCXlA/m2ihnvjTkgZ/nbmgnb7MMQHQy6
         T+3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=ql4ZLt9ToHQgjqZ18SDlp5LwPUv1FhuJSEBdSD4qSe0=;
        fh=YeqQ4Ksso8C5U8XyGcDnhuAMpaHRE5sD2v+MlhiVr60=;
        b=Ub+6Pr3x2vxRapdwkVVju09kOmEjFcZg6ibKxTFUflS6HwjWxG3BW9mUV8crN+jvPA
         GU2CM5qmV2XfEefa6kLgWC04VfTr7zjIHQ8LztzSlhPq9Ews3pIVTLErsm/8ykG3hv+r
         v8rXxcIZ2e/84BOcNP+KR8TcxoHMSLvq51hL3qQiSw084/67PbSFcQkSvgydXZHQjuLE
         LyaeLcDofH/ehiBrm3XpHsvd+mHA5nQzuhgDU33TtHtXJ1aZxH+vpjM+kOwT/VG1TpEq
         Z+4XzyjVuRP8xgf/Bqfll7IcNjbpAFQmU+1FPNSnUPTOpiUDk2Evm1+YpYqCvziaEI5l
         JcOw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233198; x=1796837998;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ql4ZLt9ToHQgjqZ18SDlp5LwPUv1FhuJSEBdSD4qSe0=;
        b=G/gIZxMxlrE2qDdvOc4YOn3YED9iB/zZkkixnnjLsQod8yVwAtoCVzrfDu2pAvq89w
         d/VYNw2r0OHy/c/w0geplIwRzSQyykLO4bGwTZe3nU3tU19+KBdV9hjAFZOezfvPyBHt
         SdgQbxHqjqBjmzkd2diuTYBtrE8676fRDZo4HPBsfs5y2ENeWbkaahvARVg4qsHahCu/
         jdoP/gsnhprA7PNRk7UAhH0ruGo6/2079CvNgeclFBdUo1cjyqZS4GuquMGgTi6e8UU8
         4notvnjJoAgaHzMOGn8mMMdpNuKuG4pv+cSZ9a/jtfYRu3DWd2w0bBvQEEJzwi3AzEL0
         vXwA==
X-Forwarded-Encrypted: i=1; AL+hErF6W6bLykmQiwg30hkvVomHtw1TtywjidzSYQY/20WlBGLAgff5Iy8KttMK34uek4fSOxBCIsJXqQ==@kvack.org
X-Gm-Message-State: APuU4Z/1qXnfFkpRUsEeM52QBi8ikjptznPKdsHIx3IIZ1MQj7rlq4Si
	UCDjCvuQfVuOUD8HTWX+MJCVngBiUSkwMiVlUSEGro7SwMrJGPhstCSvlHPq9KrQlkXkCgcEgtB
	MiSin+r4Ln2sG2zm7mu4XpJpPcDAA3+MxnMTzLuAbu7yoxVskIWUA0fMP8+cdMAguyVa6lpxFqi
	1F8CA7giVNRVx6YM/mt3kWGfLTJw==
X-Gm-Gg: AZFdTZdzxSlB0DAZXzm07fkc1kNDXlYEHM+JTOEOibcFKMsTJZOAoyVPEQddKEXBnnu
	LV7L8PZJ+xSB/gdpAwE7No5Xg214BDmqbPpBFlTWzSTimMdSz/nce8pLYgOsvIwykw6ozOIfslm
	QiLNUBOSLgcndr28w6j6TVpeQz1IKoixrqjDskYXyckYoU30LVAWs2PTFmnbtByf21JN5Q7QkRt
	66QvuDKBWopsdnb8g==
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6ba9b131d60mr22612621a12.16.1796233197559;
        Wed, 02 Dec 2026 09:39:57 -0800 (PST)
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id
 4fb4d7f45d1cf-6ba9b131d60mr22612583a12.16.1796233197025; Wed, 02 Dec 2026
 09:39:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
In-Reply-To: <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 18:39:44 +0100
X-Gm-Features: Aa3M54oPMcjyfyHtBK3fR2iALOzyxXduTbfj5NqiLv6P9LPZkbzpAmP1sA_lfco
Message-ID: <CAEmasaXhPwzcq9y_69o_xHp2q12Mqk8wyo5K0xoG7G+pWSn7dg@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Zi Yan <ziy@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: oFaNScOE2owmX-JGOohqUE7xDduvpfnX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfXz64u89iw7duk
 A82d237VLE4ZZIo8gli2IEA9WfxiiY2Fez+zX5k3KFYD4oSL28t3Qq38c1sur/SsZ75PMB7zlV+
 /4HTvrApj2WTABgNlhKfaIxpYHJrN6k=
X-Proofpoint-ORIG-GUID: oFaNScOE2owmX-JGOohqUE7xDduvpfnX
X-Authority-Analysis: v=2.4 cv=U9sHnuru c=1 sm=1 tr=0 ts=6b1057ee cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=Ikd4Dj_1AAAA:8 a=bk7-KKVJhTdawYrioYQA:9 a=exo0XtXXlzUNWSuS:21
 a=QEXdDO2ut3YA:10 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX3KQe77Z7eYk6
 vMSILwkdaplTZA5ZqeTlpcY/AMWnX0qXRddoCr1fWG4fiEE0LJ4XjvnLWL0zgzkriBwWzhpCOEd
 PSsFUDJAeJuGCydY7WIiaW4IGwCUaDrl7NPBEEkWycIBuKqVlu+JuTb3luO94gDPv7Daqzx7scX
 Nl35STYyAZTOHitA/J8Z0SKScNb1rC3mEZnc4lE8oXBT+xK977tagDNiHL7zq1j5BX3mUNaMszs
 KHQtay2vC46eYFqgxx56dw5Xg37LtpjblZuZ2daXFcNh70TbOFXTl7HtHlt4aOIQP5X+BMYJdh3
 s3LqNjiZFVHOQ7/aKEM7AuWfyWVuHPgI6jNldbyn1pStoUIscs4lTG6NE0Quv0LxRoDxeS6a4Wv
 J5FoUUES0qLXXN1TsSSX7Csj73+iQLpIaf3weX+gqhAyjzwBaKv6yqjUQ9a+BH0rbCWIfugFKlK
 M+eOAEiSuGJVUsrZsiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Rspamd-Queue-Id: E448D40008
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 5t7u81qts8tpgpqpquyoqya4jzjwopuj
X-HE-Tag: 1796233199-838956
X-HE-Meta: U2FsdGVkX18swzpl3w4sOgyGyk36ScF5ZLqNScclg5kvaxn3Gtc7e1XsQ6co68Nz5GHUoXXyfoufJztqQCc3z45ZqzwZ4bx7WU4zYYd8tZBycm3Bgk4PvFV0T53UHDAgxhxWnNqAJg3K/IeMuFCM5Oud1hH1LI/fXcdfSoITintPHHnT/tWbzWB/KHXworlAtOoSsKdhKh0LQdYVROZcx0F4MyU1bZQjcHBc45ADVrCj3pTTB1jhJVSAlCYCcJRCBMm9jexsxPhJjMoQncp4mqKJC1lHsEl0EQOcpU6YGyF0uQoGxMEWjo5ou+ASTJ5C7DKDE1zikbR2F9G9Tt7W3VtyCsa7PBCXDNU5sXWT7I6AM4XSEOQOJD5hSG5uw8ehAPJyaITTtTDi1ySkEdeCWGysN6UeyHJ/9CvsT1xbE7jHHg5LXjBtuzOO2X5V0GDpr95RHJWK7t7XCEzYnT0w62WmS/ZJfaKp0QB/yXkVdjact2LeqblOtGW/bLBGxtI7j7FPD0pFKXhnCOlHJx5t6zyQPgEBX8XaxF0v2QaiVm7vvKFWgPsAnH3Kaf3p9zgW1jWsnaLJUU0i7QE1KOUozT825zb595jrzJMHynSowHmUXC/sLbsZDYSK57W62pPDHoP3CWx81bwIzXuAAa9dbdZ7XHJhlMSzpiEAyGaNNZXBoBfoplX+Z38Hk0ML6bDWIa4PHVtjySTICY7pnyJYxCxSg0jhWY4k1L3tFZ2sEzqydmpn8gsBK+9fyQg3vSlXZPWdU6RaU7v6eg4AeSRS4cPrJDhT58JVpp04senj6UlZ9HWTX53Wdt7hwn0l19QlHZ95uW6xDfQNbtL36jlBA5jhBtZLKPDWEPecVKHTyMUDZymtbalczueJjDy8j5bHyRgVZzi778tO9g0Y3qZruScbf//SjRdtRCXj6g+U64jw9E+0HAe/ZLn1Hanq+Eb1HVGfXJVIgqig+EntSvs
 9fiG/l5D
 QI2iAK5INFHGnCTYZpy02ufG2NRCmyNTBCik3PKQe55Dn4OUODF6SZlAd9zXTSn1H/QJQ3EKPcQFDMUNSaIc0OJJUrc5ebFbku8btlmeO6imU9QF/xg1gkEwg5aZ8zcvEIXd4g3hfBL2giCs2G4OYSRLgCK2RP0/3aHboVD5V1qJ6VMmyiqo+wLFDiBJovC+5IkcUAXdo2YEIPIF2vKfROz/RUxXE3i80plQWOQsvGpt6ZHX8t2S0tvQ09gyNEWOP8OP9qHhmDZ7UUaEkjfTRMgHjaMZ6w9Xjh/5A9Y4cKpyha+7ip3duqK1PXOizOIJifwr1Yvwd+HA6z6bFg100buJI4Hryy9aHcrZVe6y3PIpJM/G+9TeA2IKTb2cLGom0Uyj6RVexdWcLdtJciQZMXQRNZ8UJRqLlgFD4OBi3VSQ82z02spMXBDBcehDPnFH1ezWKCNm+YkXnL/aJJNHf+z++veVEhJwUd2ICOMWWEjaMMsqRrDjhy211EePtHrvby9dJrKnu1YW1EXM17fyUe1w4XdXFj1NWHfYDQLw4+R1GYzt7d9ZlJ2uwXwzIIZimtzqXjJ7e7lHIy2YPbFpHEIX0wMBwdKK2105yLBH8+9fPb5uhFHzgJBH0g0PZ1zBjTltmPnGQwdOh2lnNH6nNk6u6sGJiE9hWNgxdS7XiH9oMvJTc8UWK/JwvGwhRLSRcVcPYkQhmlg3ldfAdHms75NhTDG7UxgpF5XarRk6N9D3vQ6K3EATGIGW/dA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zi,

On Wed, Dec 2, 2026 at 5:37=E2=80=AFPM Zi Yan <ziy@nvidia.com> wrote:
>
> >
> On Wed Dec 2, 2026 at 5:28 AM EST, Alexandre Ghiti wrote:
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Why would you expect the PMD mapping still exists after DONTNEED marks
> part of a PMD THP? I do not think it is reasonable.

Because the folio is not split yet and is still fully charged to the
cgroup, so let's keep the tlb benefits too?

> Could someone abuse
> it by always allocating PMD THPs and DONTNEED part of it just to get PMD
> mappings?

I'm probably missing your point but I don't see the benefit of doing
that, the thp would still be charged and RSS would not decrease.

>
> >
> > Besides, a THP is checked for being underused only once: it is queued on
> > the deferred split list when it is created, and the shrinker drops it f=
rom
> > the list for good once it has found it not underused. A long-lived THP
> > whose pages are freed later is never looked at again, so its unused mem=
ory
> > can't be reclaimed.
> >
> > When the underused THP shrinker can reclaim the range later, zero it in
> > place instead: it reads as zeroes, as MADV_DONTNEED requires, and the P=
MD
> > mapping stays. The THP is queued again on the deferred split list, so t=
he
> > shrinker looks at it again.
> >
> > For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no lon=
ger
> > leaves it partially mapped: the range reads as zeroes at once, and the
> > memory is given back when reclaim needs it, once the THP holds more than
> > max_ptes_none zeroed pages. Below that, the THP is not split even under
> > memory pressure, where the partially mapped THP used to be split: it ke=
eps
> > up to max_ptes_none zeroed pages, the waste khugepaged already allows w=
hen
> > collapsing.
> >
> > The range is zapped as before when the zeroed pages could not be freed,
> > e.g. with max_ptes_none at 511 (the default), or when anyone else may s=
ee
> > the THP, e.g. after fork or through a GUP pin.
> >
> > Results on a large production workload (THP=3Dalways, max_ptes_none=3D0,
> > allocator purging with MADV_DONTNEED), same allocator configuration bef=
ore
> > and after this patch:
>
> Since MADV_DONTNEED is slower, why is the perf not affected by it? The
> purge is done in the background?

No, the purge is done inline. But I measured roughly that the split of
a PMD costs at least as much as zeroing ~128 pages, so we can come up
with a "good" threshold: this patch does not make MADV_DONTNEED more
costly.

>
>
> >
> >   THPs and memory                       change
> >   ------------------------------------  ------
> >   THPs partially mapped                   -97%
> >   memory mapped by THPs (AnonHugePages)   +29%
> >   underused THP splits                   +145%
> >   PMD splits                              +10%
> >   workload anonymous memory              +0.2%
> >
> >   Performance                           change
> >   ------------------------------------  ------
> >   p50 latency                            -1.7%
> >   p99 latency                            -2.3%
> >   throughput                      within noise
> >   dTLB misses per instruction            -0.4%
> >   IPC                                    +0.2%
> >
> > Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
> > ---
> > Open questions:
> >
> > - MADV_DONTNEED now zeroes the range synchronously, up to a whole PMD
> >   minus one page (2M on x86, 512M with 64K base pages on arm64). Should
> >   zeroing be capped, falling back to the split above some size?
> >
> > - A pin taken while the range is being zeroed goes unnoticed, as neither
> >   GUP-fast nor GUP takes the folio lock: a device write through it (e.g=
. an
> >   O_DIRECT read into the range from another thread) can land after
> >   MADV_DONTNEED returns. Only a process doing I/O into memory it is
> >   discarding can see it; pins that exist when the THP is checked fall b=
ack
> >   to the zap. Closing the window would take a PMD invalidation and a TLB
> >   flush per call, which this patch avoids, or GUP backing off on a folio
> >   being zeroed. Is the race acceptable?
> >
> > - RSS (and so oom_badness()), /proc/pid/pagemap and mincore() keep show=
ing
> >   the range as resident until the THP is split, where the zap made it
> >   disappear at once. memcg usage is unchanged: the THP stayed charged u=
ntil
> >   its split before too.
>
> It affects userspace apps checking RSS stats. What is the impact?

It's hard to know how userspace uses RSS, OOM victim selection uses
RSS (according to my AI) so this might make a process more likely to
be OOMed under pressure?

But note that the production workload I'm mentioning is a huge
partially-mapped consumer and you can see that it only increased RSS
by 0.2%.

Thanks for your feedback!

Alex

>
> >
> > - The cow (THP_RUN_SINGLE_PTE), khugepaged and transhuge-stress selftes=
ts
> >   use a partial MADV_DONTNEED to split a PMD, which MADV_DONTNEED never
> >   guaranteed. khugepaged sets max_ptes_none to 511 first, but cow and
> >   transhuge-stress keep the host's value: with a lower max_ptes_none th=
ey
> >   still pass, while silently testing a PMD-mapped THP. They should pin
> >   max_ptes_none or split the PMD explicitly (MADV_NOHUGEPAGE, mprotect(=
) or
> >   debugfs).
> >
> > PTE-mapped large folios (mTHP) are left for later.
> >
> >  include/linux/huge_mm.h |  2 ++
> >  include/linux/mm.h      |  2 ++
> >  mm/huge_memory.c        | 69 +++++++++++++++++++++++++++++++++++++++++
> >  mm/internal.h           |  3 ++
> >  mm/madvise.c            |  2 +-
> >  mm/memory.c             | 14 ++++++---
> >  6 files changed, 87 insertions(+), 5 deletions(-)
> >
>
>
> --
> Best Regards,
> Yan, Zi
>
>

