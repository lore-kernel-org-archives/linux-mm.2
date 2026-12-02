Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79710606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UOfjkT1Z
Received: by kanga.kvack.org (Postfix)
	id 9DBDA6B05D6; Wed,  2 Dec 2026 09:26:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98B696B062B; Wed,  2 Dec 2026 09:26:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 853B86B064B; Wed,  2 Dec 2026 09:26:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 49A5E6B05D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:26:46 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BE5B040334
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:26:45 +0000 (UTC)
X-FDA: 85499269170.16.512D2EF
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4C1D9100013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=UOfjkT1Z;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796221603;
	b=H1A8eeV0CFf8SjNPUfEP8ZZ0IJBC0tk2iVOkTrHdvzLRcES2TLDXTM4VmO6PT69OZRckW7
	Xl1tZSgmkkjFF1HVdXtwCrbWgTVQwm9sK6NiM36BN4gt2tMMDhOC42HFl29QC+nMcdwJ9H
	4LkMqm4bP9qyr/waWNmB0ij6vlkj/5E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4WCf0ot7IPM0LE/BmgE4X8HwHGvze5jxBi/+OEwAH00=;
	b=cMnGQvB7/yJk/zh20FnIazTOWeFS83aQS1xozHRpWv4HwxOfK26Ri0pwP9CNUyPJvTGC30
	L0yrIavnuXGOsXQm5RYNuYAg/1cS6O26OidLLe+OCGmzZnPBVSqoYB3ziTqIMwJEn2XEG5
	yJfcqzKH5oJvslfi/tb57hQ5NxYFYXk=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=UOfjkT1Z;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com"
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQRvv2189482
	for <linux-mm@kvack.org>; Wed, 2 Dec 2026 06:26:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=4WCf0ot7IPM0LE/BmgE4X8HwHGvze5jxBi/+O
	EwAH00=; b=UOfjkT1ZYHh7jzHvQVVdf6XIS7y7VcezJhheMpPKgLSftoQlB+KdU
	OUT1Pc7tLyiSyADNu9tRNOEs1lUcmZnw+xjYbDf846PTBaP6vvTuFq7JddLX7ZKe
	KbnFv4E7Pbgr7FryCIVEIMMp7lwvs2h/Pq6kXBMNsIgufZrmkwi8vN/ZYNO+AuiR
	AULlahglAtaxxWmpM8Vn6KUB5XBAsadyeIljgaDfqUF4n/Jr6xa4wxpQeosIo7+F
	y3Pph2UDZlFgVWEuQCaYU12BP8RzGwRVAtUgnlpZFPv/fBdNXICBmMX/7TlOcTWJ
	vAfp0UG/SF41ZKS3cYsXbvV9Ujr+JNE6A==
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9x5c1hc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 02 Dec 2026 06:26:42 -0800 (PST)
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c40bbd26f74so1143002166b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 06:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221601; cv=none;
        d=google.com; s=arc-20260327;
        b=Z6LZZMnkXyyZgPqTd3xgNM6LREf8fes+S1oPaKfAOFD5426RRP6Fm6BUtB85wgN5De
         ahSUjHrruXEap+fmCWexZ24Spz2iauuzS9cWoQVhBw1nzVO5X30i7mA0r0le5FBM6RY1
         BrAWb6fXrvTWm/FpMdYbf1V0ZL9zpi2o0l4f+LB2BSNSrxKQ1xyFgXm8g56RWNMowcfr
         apJx+rcLU3Z4JgMIis7BtCppvLBD9OH2P/k6irpTp97nuq8/2oa1Fcr1H6ZkLR3oShu3
         gQslt2JPWpj93plIChKLcf/NuKg7DkV1ExaWA4Q+7AvLrsqsoAFVfHc5o/xFf/OWxsqN
         z8FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=O+ilaNBMWlK3zutSsEq2Y6Y6rFisxr/HiTVYc7QgkF8=;
        fh=UyxGF/votwKV0hS5bzNNd98pbTlaOsQA8SeO50NO7T8=;
        b=eqtJjUZ4q9rypIIL8pH2b5mJ5r0jSu5rOLYkBu9G9ZtO+RCDUnxEQJk4qhjzAFEByV
         fuNK9gaowug9AiO6ru2qtxIK+PyY1bgLSeXGdEYEPfDEvPS1PrO3iB9CyjszzxjtvQ1r
         6yZtVF9YBst6Ojq+BAA7wnMjfk8YpgxrYLZaSANDmCOvCeiHeHXEqy/cWiO9MPnaOG4c
         Jfxh9gcsuur4VwlwzLLJcm9UVeuQPNY9RpE8NrChCzI4WaEE3zdvvQFEF3HF3wts1EhM
         HHcXdTz13118wXGh5Xkrr7i0Bcra3Jr+y6fc9jPgo6cWDpz7g1bYDego2C0S9kuaJkRM
         1TvQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221601; x=1796826401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+ilaNBMWlK3zutSsEq2Y6Y6rFisxr/HiTVYc7QgkF8=;
        b=HVyM/vjU7579HaIjbcjRI9hwBc+f56PVtL6dje6jHpAfLYQZTrSrZ/gfV40hvIU3Ic
         XEIjD0mthNptR0jZj9B7Duc2B+PbY9n1nSVUNtB0E47aF5GYIswyPdDDyiQz9DZ8o+jO
         d/WrXVUYQOpf36OVmR9/esM3RT6Q74FkAEaXdtrDAmGbvRymV8aMEpCn8MNEyLM7E/nH
         cDBjeJSTFwiypcJyPh1iUSRtOAMrNS6kVHRbNIvJkJuJ3mmd7ulVr0ktrLUfGYnKkyWj
         VZgmDdpIVk/+KNpWt8Nog5geGMN3D9YnB0+DdyfSDugubazS6b0oz6NuJSZzGWJS1jBh
         MvoA==
X-Forwarded-Encrypted: i=1; AL+hErHzyzviwXo0BnCHm+/HpDjwbYBAbLd9zoOwQXdLl39S7NhMy8K76ONgF/6WM4iqODjOuccWtv4NNg==@kvack.org
X-Gm-Message-State: APuU4Z+lEyqg8TevmyVobCAp9avg3SUNnl3y228Dp3KEUjrVR9P6roAk
	JqBkXExX8A2Urb7+csWXL1txiV76W14/hJCY6Emb4RuzNVQ5fyEVMtgPIbaigCACaPhoOXKaYH3
	q9al056eY4YvckndNMEojskXf0PIHQRuMzNgwa5G+AmODN0JVucbqkLrnuMA7SscRsmuGxo5Xwx
	eB5noFUAxbFMslgwWsbL7SPDBSWg==
X-Gm-Gg: AZFdTZdmH4OL6V9OTRiAQMnxCR1mZtdap+kvYz/FDPw5GV5Tpl4aoxHr5Q/FVXQEXHk
	oXXIBxfA3gMB3uHHtkQJ3miK+sSb0QTmmMMQBSzUfwZvzZxOISgb+HpProD4YEQKxb+k2QJmgX3
	d7hMtEfwQFOMwAiIPGNztQYkn6yi9YYuDdiMHWNiYzZSmhhhclWQudGx/o1x4Bp7ldolnzbb9GU
	abPX1QTxP/Lm1oJWw==
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3348864466b.10.1796221600930;
        Wed, 02 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id
 a640c23a62f3a-c513aacd82cmr3348860366b.10.1796221600330; Wed, 02 Dec 2026
 06:26:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
In-Reply-To: <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 15:26:29 +0100
X-Gm-Features: Aa3M54r5vrL-XHd4EfqNGAwPpSCVTE1TRtnXwl8T_kSuKza8TrDfsmauBRGz6FM
Message-ID: <CAEmasaXHshPc4tOap+QfJHje8nSaLLyydabeXpML37LOTsSdog@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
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
X-Proofpoint-GUID: cJOEQ3tvT5rAyCjmJFJ9lJj7t-uWisX1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX0uzICQxbgojj
 mzIuYS2O/0H0L0p2wTNYJuVLIHLEnwxF9pOcfIlCv3Lty7dv5RndiH2P6pLzimQPuyMcsQMjH6p
 zxdydhS1cg+smu9Gjx4vPur3bDQMgQ8=
X-Proofpoint-ORIG-GUID: cJOEQ3tvT5rAyCjmJFJ9lJj7t-uWisX1
X-Authority-Analysis: v=2.4 cv=U9sHnuru c=1 sm=1 tr=0 ts=6b102aa2 cx=c_pps
 a=D+UBI74RbQA8i2EYnbuvxw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=ijyvdVqPOxiXapKr-pMA:9 a=QEXdDO2ut3YA:10
 a=PsfoTyiJ_72bb7xyA04f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX8JIhfpD46xuW
 vwTiw7xTvoTuYUNCSe562MIlSlhNekYUKHH2ZdrOBvzvwa7r/2ZziknrVeKtAYlESaFDReYV10M
 ygiaYAPDH1t+KOQ7hyL3ccbCat9AtZtAFcNCtmAXBhQ1ICoTp4Gb1d30FqiwZZB/v69edRKreBC
 d1A8HufNPEq38tt4dML0aqovNxgpvxPwTtTPtiJjLb+1H0GUM85gtUANS2GJQFzjsfWlu0Z+zpP
 53ty97k5xR3anPK7L5s4i1uC8uyyKWVcm9s6+StwqUdj29D8oSP2G3uDhG43ir81urot+alJY2M
 LTYX6oUcN/8FmRC7Scb1TUPvkuBxw1GLyIdrTydGckJfNHSHSjsbXQeCz6clxPsoXzQTl3h2eZv
 rnSutuX1jkIpyO/h4ZWEMRp+dk1nVqrEYG/+dHewMdlxDJzwQrxMSgpAEBINguHE+fxGi07xqd+
 OO/6VZfJylW9pd/0nTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Stat-Signature: w75at3oispjd88ruugs56nfok4ptz9a3
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4C1D9100013
X-HE-Tag: 1796221603-271531
X-HE-Meta: U2FsdGVkX18+1d7KludZ7qImMrxNd2vgzxLfao9Vfxejv8XYNC3X429Wyh9r2CW0tpNZjmxPp/g5Ahlw1xEzoDPRS6a2eF8XhIKUsivUvJ6nLHlCq2MK4zsUVKRDXjtymcKj4n09Zyp1LzTgWuGVnEMqHQ+eycjTZYbnPvIEHIvjC6Zt0P+G/yEY3QBvs7KXzeT4nji9+gAvsOn94W9FAO0mtUuIAmXpoWbxyXyue+wtAKI2pJao3QK1JqrEJyfecUcE3SG36Ld9kyKrU5soaJiF48ZiaryxGyU30R0kLA8Df6/KHZrb2VXkyXaHFb3z+OFdC5rXndOz2ldGIYSFcfg5Uc6opMh8uLT+YFcSWqjE6kFx/P4IjosPSRuIARiNeUdw/9D7IFjYM96gOwMdJ+bTr9vgdt+2MBNbz1auovThXdTyRU4NOT4H1PvFQAXThT10P6WPoXg1ntmzz5eeN9+mFzARHvcqnArn2AoC0lbpjM13ZkuLbXRxxgxG65tkBz/+S9RiN6ohkObGrZ3n0GTciiM4VG6lmwpVygt2/9swA3hlVDiGjnM94VTeC8flXjcQhONnE2kEni2oB6EItub6s9Ook4u8E0d6CmwSgNfD/5WUJUTSw5dnPF+h+0iqBlxLo7343tgTL+sSQTg8FLbKKMGeoYgpkqwuSUPlwnigsvqMW6tciSxiYOizL3QrScYZbTD8P3A8bU9kMdE+s3aaAQfaFJgmrKHjPAqPc0iwY/tZLpP1+TmBBB1FKxlmCSCq8UBUK4763Zcrnh+CJjFAiFKLMWh2U2ysF1k2sxlb0GFWgAbV5lPotNg3/achU7b74XmMqn3yDl2h9Fn1737esw5AJ5TU2lCUADtfc2i6bgCGkj0F0+YKKU2L6LllGWTAHqas+3Dn/OaZKdr6n3p3PvbQO4N9v4YyVdGbHWGVAcGJPjKFr4uZgqjVcH2CObGYWRJDjPUoVfjw3Y6
 /dXSR5/M
 cZrmJrnudpLRbAcbv8fI5UPMKRh7lDsDoXOtNPTBWX6l/GEtzdzbQVP58ANoHcTjfVVV6UgBveFB3G4tjBhOlg0czT5DHhS86RB5QNrzbHU/goYaoGbcujz5DrCYCzfv3Xhjsok1rJK/zQXWcZyFFhYrKKeGbqkdwOSKX0baU1RzmGwU4/0ArzdvtX+3pWrE/1WB/eXNjQCd9UjC1DjnNYVcrEgBw2KQQ7Pacwuj0CZyDZW8mgPqajPVO3QNAXQDcO727kMAZ7eo6r/outxxPPJbD6x3ZHgeoYxFZeb7/SBCojr8NAJpfsyzmL0SYju3rvusarxUd914rz7dlMYBoVGBYKu1gQqFBIXrmrJEPr0kEWZ86SfCSiID04+/VB1+khF5cFNyiYhRc++onYhBePawWjw0zUZdwbdOYNrMvA+P/I7FT1kFRHrSopGs83CQ9I1EP4R/zFoc1ii0sDmSbuF/+RMFatOD3SGtDDd3UUtRDyiYzfCMQCcF2e1HsBr8BTJXBTo9vqneg6tUfFYiCDM6k1GKim6qwHO7Q2vnO9Xg5eAPM6Rfl0i8iQMygG3ALtjan3Tsn5Qo1Lrd4QH9+hDqGvoe+DyKorVXF5KC82mlsj+1W9yE+Jui4Xa0NrAq8cKJPFcOw/L8DaizWeIaWyxruVWJF5R80shhvOhkripOvwU6gI/qk9ukLB5jAlcemHpINp8DEnZYY/zk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Wed, Dec 2, 2026 at 12:22=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/2/26 11:28, Alexandre Ghiti wrote:
>
> Hi,
>
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Right. User space should avoid doing stupid things.

I think it's hard for userspace when a hugepage becomes partly used,
it can either keep it whole and waste its free memory, or give the
free pages back with MADV_DONTNEED and lose the PMD. I see
MADV_DONTNEED as an honest hint from userspace: "I have used this THP
for a while, but I'm not sure I'll need all of it in the near future,
but I'd like to keep the TLB benefits as long as possible. But under
memory pressure, the kernel can take it."

>
> >
> > Besides, a THP is checked for being underused only once: it is queued on
> > the deferred split list when it is created, and the shrinker drops it f=
rom
> > the list for good once it has found it not underused. A long-lived THP
> > whose pages are freed later is never looked at again, so its unused mem=
ory
> > can't be reclaimed.
>
> The job of the underused shrinking is to detect over-allocation. Not "use=
r space
> used it and then partially freed it".

I thought the goal of the underused shrinker was broader than just
over-allocation, which raises these questions:

- do we need to detect *underused* THPs? I think we do, to reduce
internal fragmentation over time.
- for now, zero pages are the only way to detect them, so should the
kernel clear the freed pages or should userspace? Userspace already
uses MADV_DONTNEED to tell the kernel that the THP is sparse and can
be reclaimed.

>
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
> > diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
> > index 087920c38163..4ca675435856 100644
> > --- a/include/linux/huge_mm.h
> > +++ b/include/linux/huge_mm.h
> > @@ -28,6 +28,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, st=
ruct vm_area_struct *vma,
> >                          pmd_t *pmd, unsigned long addr, unsigned long =
next);
> >  bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma, =
pmd_t *pmd,
> >                 unsigned long addr);
> > +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> > +                      unsigned long addr, unsigned long end);
> >  int zap_huge_pud(struct mmu_gather *tlb, struct vm_area_struct *vma, p=
ud_t *pud,
> >                unsigned long addr);
> >  bool move_huge_pmd(struct vm_area_struct *vma, unsigned long old_addr,
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 00abd4d250a9..d28ba827f1d5 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -3413,6 +3413,8 @@ struct zap_details {
> >  #define  ZAP_FLAG_DROP_MARKER        ((__force zap_flags_t) BIT(0))
> >  /* Set in unmap_vmas() to indicate a final unmap call.  Only used by h=
ugetlb */
> >  #define  ZAP_FLAG_UNMAP              ((__force zap_flags_t) BIT(1))
> > +/* MADV_DONTNEED: zero part of a PMD-mapped THP in place instead of sp=
litting */
> > +#define  ZAP_FLAG_ZERO_PARTIAL_THP   ((__force zap_flags_t) BIT(2))
> >
> >  #ifdef CONFIG_MMU
> >  extern bool can_do_mlock(void);
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index 4fc888ddfb69..121da9397194 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -2623,6 +2623,75 @@ bool zap_huge_pmd(struct mmu_gather *tlb, struct=
 vm_area_struct *vma,
> >       return true;
> >  }
> >
> > +/*
> > + * MADV_DONTNEED on [addr, end), part of a PMD-mapped THP: zero it in =
place
> > + * instead of splitting the PMD, and queue the THP for the deferred sp=
lit
> > + * shrinker, which frees the zeroed pages once the THP is underused. R=
eturn
> > + * false if the caller must split the PMD and zap the range instead.
> > + */
> > +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> > +                      unsigned long addr, unsigned long end)
> > +{
> > +     unsigned long haddr =3D addr & HPAGE_PMD_MASK;
> > +     struct folio *folio;
> > +     spinlock_t *ptl;
> > +     pmd_t orig_pmd;
> > +     bool ret;
> > +
> > +     /* With max_ptes_none at 511, no THP is ever underused. */
> > +     if (!READ_ONCE(split_underused_thp) ||
> > +         khugepaged_max_ptes_none =3D=3D HPAGE_PMD_NR - 1)
> > +             return false;
> > +
> > +     if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
> > +         mm_forbids_zeropage(vma->vm_mm))
> > +             return false;
> > +
> > +     ptl =3D pmd_trans_huge_lock(pmd, vma);
> > +     if (!ptl)
> > +             return false;
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     if (is_huge_zero_pmd(orig_pmd)) {
> > +             spin_unlock(ptl);
> > +             return true;
> > +     }
> > +
> > +     folio =3D pmd_present(orig_pmd) ?
> > +             vm_normal_folio_pmd(vma, haddr, orig_pmd) : NULL;
> > +     if (!folio || !folio_test_anon(folio) ||
> > +         !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio)=
 ||
> > +         folio_contain_hwpoisoned_page(folio) ||
> > +         folio_ref_count(folio) !=3D folio_expected_ref_count(folio) ||
> > +         !folio_trylock(folio)) {
> > +             spin_unlock(ptl);
> > +             return false;
> > +     }
> > +     folio_get(folio);
> > +     spin_unlock(ptl);
> > +
> > +     flush_cache_range(vma, addr, end);
> > +     clear_contig_highpages(folio_page(folio, (addr - haddr) >> PAGE_S=
HIFT),
> > +                            addr, (end - addr) >> PAGE_SHIFT);
> > +
> > +     /*
> > +      * Mark the PMD dirty, and soft-dirty, as a write through it woul=
d. If
> > +      * the PMD was split meanwhile, let the caller zap the range inst=
ead.
> > +      */
> > +     ptl =3D pmd_lock(vma->vm_mm, pmd);
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     ret =3D pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> > +           pmd_folio(orig_pmd) =3D=3D folio;
> > +     if (ret) {
> > +             touch_pmd(vma, haddr, pmd, true);
> > +             deferred_split_folio(folio, false);
> > +     }
> > +     spin_unlock(ptl);
> > +
> > +     folio_unlock(folio);
> > +     folio_put(folio);
> > +     return ret;
> > +}
>
> There is not a lot I like about this code :)
>
> Why can't user space just do reasonable things instead?
>
> --
> Cheers,
>
> David
>

Thanks for the quick review!

Alex

