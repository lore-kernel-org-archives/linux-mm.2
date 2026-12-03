Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23E33606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ht+xQ/F6
Received: by kanga.kvack.org (Postfix)
	id DFEE76B05B4; Thu,  3 Dec 2026 09:11:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD6846B05B6; Thu,  3 Dec 2026 09:11:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC54B6B05B8; Thu,  3 Dec 2026 09:11:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A5E716B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:11:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 92B3E1406E9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:11:08 +0000 (UTC)
X-FDA: 85502858616.01.5F9C2E5
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0B8C94000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:11:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="Ht+xQ/F6";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796307066;
	b=qnseos/jOPSRiL/AV3LSQVtPKlwJ0DDZI4qcf7B519YBxnM55+esZfEm3/jvX+1ndF7Y+/
	FvGecCkelJnv5Sjom0JPSB1dxiKgqmVWu35cu/udqpN35Wtcadve4zfXyW5YRq8MxXHVTF
	hftdf2fyMEkvfsI3ZK19cDFPcIh+EqI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sYQXEunUHY0Z4huin1/ZiP8j8ZySJsg/i4prTMzdJew=;
	b=O22sie6GY68ece5U5Z1UWJ/nDd7MRuQkTx7lHwgG34sIgOopoQdHYSs9eMRqisjRjtF6Sw
	OLrEier0mxglw5cOEUOqMnI4cGjBQvh3cdn3ZKZR/rD8bZ1SZ/2IT+My8ZerZqDLYy9ylN
	vheKI1Y2htt8wIqx8m0oBBOHmH3mLUw=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="Ht+xQ/F6";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAahO2141855
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 06:11:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=sYQXEunUHY0Z4huin1/ZiP8j8ZySJsg/i4prT
	MzdJew=; b=Ht+xQ/F6aiqflt83NzXwwL6oz2Bm3Ty8G1ZbPua3UEwGRRe5kCf4y
	2FtyisLD07QWdHnzWzjzdXI7E8ZbY8hcTefRiuFpifPaLyMj313UC/L2aHYRqxjN
	SJ64BXtuJhgvejWWKCL725WsH8y/RMryzvw9aZiwnbcrvfvy53ucOSS33qouwZiY
	uaTMyPnphXtQpan67/pWhnnZvgR6IIUysg7DsGd9BgbEYU0YSedf1CEvEot2zRIw
	liI1DKzNfLBff3JoxfIbFrhyiAidE4bqSVYNwDiZOn/7xuF7k1tZyw814S/I/J4p
	+BkXnG8/mbb6lK2opE//zODTNMiYshBPQ==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jawbvbua0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:11:04 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb7caso818158a12.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307063; cv=none;
        d=google.com; s=arc-20260327;
        b=W4XgFQ++B8tAfSUlznzEqVr0VMiEIIgmXlK9NdWMJfV7eGEPRVn2hXCfSWnBgIZN6V
         90iKKxnUe8zoaUTKTgpV+tg7JbBj0SpX2fOmPCg+fikm2jmjqeNjI4Ww1rV+gvMvUA5F
         /BIILQxVTOA9+2G7V6thW3h6PVr0bQB4lzCwg+cY+doswIESTq6Zq//W1F/fYg0U6nfK
         HcV8UapLgPCxdAudIAU1SXUjDZfgX7DfhVqnKoxl54wTlVYGkV/tu3l3zDX5wgCb1pr2
         SYUiqIt88jsaYVfSnqfA//RfQY+v9u1MyCIJw1GUqqJJ/KWehwPJ4LO4dLcUb6qkkgqd
         IiLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=T09g0GG6c8u4329izPXCHab1gJgFCI6JfVS1qid95OA=;
        fh=1rlAPgDFd6txbngZ3F/+oDk9dU1J0z/VVNEBwIhD1hw=;
        b=K0dglh3IKg3G6ewoAF4msJpy5/jkgqRTGPb9npTOoqUmB8KwepPQ64uY+amsmLGdRQ
         phZEdmLKNonvppmKnxf+UasiBk6+ZXYn7+r3jiZQqvWM3L7vpG0WdSfNpwtzu6h+ANQv
         tIbqcU/5Xp9QbnGG1RVO0mLcubmF+QJIv9TWikbB4sBWEqEXeXUaKL2eU/RsKwTNPQKc
         E3kkN8/M+FirMQJa6lo7T7Ds8h7pyFeKm1vHPQ6gPbfXo2OpmBozRowDeJWD4ykzEUxU
         wmnYx5rs3pDmcQta1sLKtpr3SzYIH/29qs8EDqzGhn0jw6m3gOXCSXZQ/P0rH5VUFB9r
         ajkA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307063; x=1796911863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T09g0GG6c8u4329izPXCHab1gJgFCI6JfVS1qid95OA=;
        b=NMQMsfGt/sEym67HwvFfEqAEz97dmDThu8r9++5tOo9cyWdvzndpIpAgNnOtCobjm5
         XruTfCXIYHnufKiyIjg+GfoEMhZOuk4ddVYEqit614ysd8zE1Q0hSDjYLKBntzH4mbfZ
         nMUa5qA0qQvIaXVqxOpqoRNUqZf/ySJS6vEA3le1Ab4qLXfs/wk0lifM8sW384OG7ulU
         6tirJjFAEeIJ0nlpfX38fDSlx2Qhf2ez1mbRlrGmgtWB5xR7A0rlXsIymtrfkve5BKAL
         RGYn9RUDJHD9FPdjshgAndgay80RTEyjUkat7dtcvaQnQ9IDsZD3VY6rMBEXeUmApVtX
         rZLQ==
X-Forwarded-Encrypted: i=1; AL+hErHkjKJ1mKyaCaqqBJHjI++viphA+CC3qd8Ln4yudVQwUZZGq2NOZN/2+A1jzg+RTs1qfrXFl9Uu/A==@kvack.org
X-Gm-Message-State: APuU4Z/UanOsNfiKmUiPNI9z6Lj4DKmBkQeun6ZPnGI+aR6fsREXUXo2
	tJTWBTGP9Ni/kwqLSxbJI8nZ6xcvunZx9XwCOMKNkrVkmS5SONKKaRv/4Mhc7bFYjEUlw4Jox73
	KcTEiKN2Pgfe22qRCoMHnciBwvRGmW2Jr1pBSxXbpqaWPNsZ4kBgTXererxRoPx3v3vN56oiSb3
	HKCWQns7nNDDFcE008EYxMpyRaag==
X-Gm-Gg: AZFdTZfcsA1LWjbCbRYgIQEYjWDJj6FnwWq4UWvA3VybeNHRh5kIMZIBAkD/4trUEEY
	dnxbJr5MYmiCn3ILo91upR6Sw+CM+0yBbFUkLZZpXw5CNrugWiW/hnm2Gk5ugnn8d1S00AqNP4A
	2MfFzgcvn4bA5DR22PwMpMFC/BPzUov3xyBFhdSjCUrhSL3Q+vwr8W2uuxyg1Vfgu12yH0YUlX0
	umpUcyT5Ar93lF/ew==
X-Received: by 2002:a05:6402:d0b:b0:6bb:579a:c506 with SMTP id 4fb4d7f45d1cf-6bc997bf98emr1451004a12.2.1796307062828;
        Thu, 03 Dec 2026 06:11:02 -0800 (PST)
X-Received: by 2002:a05:6402:d0b:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6bc997bf98emr1450969a12.2.1796307062167; Thu, 03 Dec 2026
 06:11:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <aw_5scncVDiSIJmU@gremlin>
In-Reply-To: <aw_5scncVDiSIJmU@gremlin>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:10:49 +0100
X-Gm-Features: Aa3M54qqHMQblRO5Mbzc0kzipN9v7LvWenYeiRrbSk4GkYn90w8OZizEyEBU7Oo
Message-ID: <CAEmasaUFoGkFVC9jPch4peuxBejbPL3O=5Ak4d+fRKdZbKbjpQ@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Suren Baghdasaryan <surenb@google.com>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: qGavlniRZ1t_hgrmqNQvAkgtpIiCBXwi
X-Proofpoint-ORIG-GUID: qGavlniRZ1t_hgrmqNQvAkgtpIiCBXwi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX3VP2HJ3hh6He
 57RiEQEtRTyUpkw3QdLqzJiJ2yb8HDkVzVpr2KRH4PzMnhzLqk97AhRjbfE9cCZuAU4lqU15nPZ
 +tztnLPw8TKlnxJm4EhHwXpreWQDh7w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX0d8qxMHM1kkG
 GS7XQJcqiWWjZd2Y/w/BkbXtJ2Ln5RGUgX9YQzodlIW7DjFoMcMpTuzSKAeTXKp+FsMhQUhnIcr
 U+MVKoRvwC8GoT4J7I+x0i3iDQeCfKL0YEv6CuXz/BmlE3YaVuvn2dfl64hXvYck5AZgW6RvOB1
 bIE/Wvq9xXLxXPL1EUHsiqgfvZVhIjwsPPXRrcnvAUz9MVCVkQZTh/VaVxttnmNMsl36T+dp2ep
 3l9GWMF4amk7UQTDmH9+CzC9YMxju6Viuy/KPcUuu2KoP7jvHXoqNG/QrVD+GPg1xf9JjWVwNfT
 PamkzSPmoQyZLebB3N8tgU7lYeaJ8Jz7xHhYqglQ5MfrlLsO/jzOpYCezL2ICq0okk+xd+z1Q+y
 88/fqGQry9wgp+r7mAB/DwV8wPOs4nWWanwtsXZj9FQa/N+KvC0vpgAaEuqdcV3IjGf2JwLdXB7
 W6hn3FqIwm5NggGnNfw==
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b117878 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=QAe3uNRbGF2Qzqz5BLcA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 0B8C94000F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7cpsh3ai1qbok3f5g4atjnnwagpekbyh
X-Rspam-User:
X-HE-Tag: 1796307065-412209
X-HE-Meta: U2FsdGVkX1+gchmZsf+ZmMHr5VtVjYfLdzemLKVA1SuKQa7leJBF48fAqSFgGMQSIrPazkd0e8WQzhqCQJyXXxBwxZQv3vtcAj7vZpYgnsdltfWj+J65FGTzWuTkp9yhEZB6XAatmD0yPfy/WGNhGSOikwJMy8u/G6sKKYuqZEH/CWPqrHhBZMj7T4MRJmYTBXtbBN5XK8Gro7sjxO5N2l22flK10CI/g7cGyyGiA+f8VtXkEVv4KDT75lMuACL1oNa6iPOlYYVSoth+GxOeGWOyYFyxsbJLLmCxXJ6X1p6op4EHFecTBl10sQJL1fyK3/ox0Ev44VZVvAa06Go3BineA47zXMlq0L2a2EHbaT5G4TtUTg4tX+aknuciTlHCaa3EJ0bRTjnvh32RnStVyK5IVs5Cj6ErO6rBFwHfe1LZVitmXaT+lDYN3418Hnucdqu/zW0wC+S4B7YYKMowMKXcR+FQOcLG5r1m9tf+7ycfBSudFTBWr6qO0dZ0SRx4gYi6LtIze4+rcohVk7cdAopvUkbmOlLU1EtjJITF8oT185tGlHnB/Ql6lsGXFf7KfDlWFw776BMpU8YktbubJGrqi05sFEOL0aLOiKNfzOrMUdBNUx5RHR/VFRrFU1/RTAQY2S6ML2EpUa5QWPhwaVOQucZgWtiKClbYYCV1QDbDXfFuiPTSbTxJV5nocIOUTyup6Xmp+cNoX+qGzaHjxeg//epvhCyNGbpLrJI6OsJJvh+5Z1NrNBtnn8c3lOkcyy6GZaQebYYqpG0D9xkiCFymyf9ep6a7dv2sb9z+m9yP7Uu1vMReO7IEhQ1/ixmWd1eQudKH+SahMa+73N+kzwuQOrHwfrUbW48tUDT33zqyQeoQU84Jckhl/xK0ojL9+DclxcYYqvDyI4kek4chmyzgRNn7HhpwxQdfiUgWu1UGrq9VzB8NORdyJ8tT52pk5mCWsOtXntSJNKWODig
 PhhBIWIy
 FRa0w1qWeJOm0JhrcBDdHFkGT5MXNz4ph7YuaTha5pp92kFAIvTimQyPK6WgoDZCFsIpEV64FlX6pKwWVYav5kRqmjTpx4H5t+Q5TiCWW9ypEVpMhsL4ponSsXU/tzEu92n+oeS2ITrohUZafhkSmV+gUPh+5OTMJWGseD62pxEatVkfH0s9HFjH9K0dFMViKIAlQiMyt06wCVo0g10w1mA+HddmyJT+Zn3QtGwOJbTqpFm60wRm9AK7dpDq0Fbdvz5xNr/0GB+QfcronNyXlcZ5e6PA1mteyWaqIndSmf17hogdIVR6eZ2ru68lLtiBfwBAYwJjI2rDA6uRDuwIFBCa4kKEVvYZPDo2ZqDODEut1evPYQNSGF/2QG2JuQywYNkpRclJoPbzEkTuu4RB7E8lRLf4fZ3b6PWy6QnKbDapMTtnaNUoI9ecU/35r0kVJ+8/ToR5XPcueL6z0prpA9fduqFwopW3ElFsCiudSBL6Fa7xBO/m6bmPmgaP4hXFIsViljFrQtp5jYhm6b5NwmCatNIwSsHN7Nx25RruPB+FVM2J4RSxOr3pLbsdd7S75na9x04H46mCXgA+6GKcu8YNc3trkScHPleTmghPjvYlF0FUdxpN1hcWMMRbqm+ol5GpkhK+SBXyoml0ZaMU48BYTrJwvS+KV09ClD/iH/c0HIeAqzFrsNFhBEb82yuFSbi3EXmzNWGraqUD3Dr2au45o6TaYysDaIE78UTcozR5GpBXUEd+R1PdMYP2XIUpl/VoRh8StAdNAkBtzcfzIZoSN0+MDXz+ZsFQjl6fJKdxgiTj3vLZgQuOl7iZWJX7VOwx/q4KGHoX4SYg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

On Wed, Dec 2, 2026 at 12:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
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
> This whole thing reads like AI, too dense, too may words, not to the poin=
t,
> not for humans.
>
> It needs human rewriting to be succinct and sane.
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
>
> OK I see this is an RFC, I will leave it to the THP maintainers for an
> architectural review, but the code needs rewriting for it to be
> in any way upstreamable.
>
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
>
> This reads LLM-generated and packs a ton into each paragraph. Can you wri=
te
> this for humans please?
>
> >
> > PTE-mapped large folios (mTHP) are left for later.
>
> Is that the plan going forward? Weird to have a million words on open
> questions above then nothing on this :)
>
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
>
> Do we really have to expand this horrible interface any further?
>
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
>
> This comment is horribly schloppy. The functino name has nothing to do wi=
th
> it, and this is now a function you're exposing to a header called 'zero
> huge PMD range' but the comment talks about a use case?
>
> Horrible sorry.
>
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
>
> This feels like it should be abstracted.
>
> > +
> > +     if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
>
> Why are you using the legacy VMA flag interface in new code? And why
> explicitly reference an x86 feature?...
>
> These are all signals that you didn't abstract things correctly.
>
> > +         mm_forbids_zeropage(vma->vm_mm))
> > +             return false;
>
> No (SHORT) comment to explain why these are excluded?
>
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
>
> Err what? You just use vm_normal_folio_pmd() no?
>
> > +     if (!folio || !folio_test_anon(folio) ||
> > +         !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio)=
 ||
> > +         folio_contain_hwpoisoned_page(folio) ||
> > +         folio_ref_count(folio) !=3D folio_expected_ref_count(folio) ||
> > +         !folio_trylock(folio)) {
>
> This is DISGUSTING :) I'm sorry. 7 conditions all in one continued line of
> varying types.
>
> You need to abstract the code in such a way as to avoid something like
> this, it's totally un-upstreamable and isn't what kernel code looks like.
>
> THP code is horrible enough let's not make it worse.
>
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
>
> Why is this function now exposed? Also _horribly_ open-coded shifted
> values.
>
> > +
> > +     /*
> > +      * Mark the PMD dirty, and soft-dirty, as a write through it woul=
d. If
> > +      * the PMD was split meanwhile, let the caller zap the range inst=
ead.
> > +      */
>
> Where are you marking it dirty? Also please don't mention soft-dirty it's=
 a
> distraction and no need to point a niche thing out (begs question as to w=
hy
> you didn't mention anything else niche).
>
> I find the comment actually quite confusing here in general. Needs to be =
cleareer.
>
> > +     ptl =3D pmd_lock(vma->vm_mm, pmd);
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     ret =3D pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> > +           pmd_folio(orig_pmd) =3D=3D folio;
> > +     if (ret) {
> > +             touch_pmd(vma, haddr, pmd, true);
> > +             deferred_split_folio(folio, false);
> > +     }
>
> Again this code is just utterly horrible. Also you already checked for
> pmd_present(orig_pmd) above...
>
> THP code is horrible enough without just piling on more horrors.
>
> > +     spin_unlock(ptl);
> > +
> > +     folio_unlock(folio);
> > +     folio_put(folio);
> > +     return ret;
> > +}
> > +
> >  #ifndef pmd_move_must_withdraw
> >  static inline int pmd_move_must_withdraw(spinlock_t *new_pmd_ptl,
> >                                        spinlock_t *old_pmd_ptl,
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 8942e57744a9..afa301cf8eaf 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -281,6 +281,9 @@ static inline int mmap_file(struct file *file, stru=
ct vm_area_struct *vma)
> >
> >  /* unmap_vmas is in mm/memory.c */
> >  void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
> > +/* clear_contig_highpages is in mm/memory.c */
> > +void clear_contig_highpages(struct page *page, unsigned long addr,
> > +                         unsigned int nr_pages);
> >
> >  #ifdef CONFIG_MMU
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 66600e82605c..35114546008e 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -888,7 +888,7 @@ static void zap_range(struct madvise_behavior *madv=
_behavior,
> >  static long madvise_dontneed_single_vma(struct madvise_behavior *madv_=
behavior)
> >
> >  {
> > -     zap_range(madv_behavior, 0);
> > +     zap_range(madv_behavior, ZAP_FLAG_ZERO_PARTIAL_THP);
>
> No explanation? So somebody reading this 'just has to know'?
>
> >       return 0;
> >  }
> >
> > diff --git a/mm/memory.c b/mm/memory.c
> > index 82e1ec8e44e7..36a43b7ece84 100644
> > --- a/mm/memory.c
> > +++ b/mm/memory.c
> > @@ -2112,9 +2112,15 @@ static inline unsigned long zap_pmd_range(struct=
 mmu_gather *tlb,
> >       do {
> >               next =3D pmd_addr_end(addr, end);
> >               if (pmd_is_huge(*pmd)) {
> > -                     if (next - addr !=3D HPAGE_PMD_SIZE)
> > +                     if (next - addr !=3D HPAGE_PMD_SIZE) {
> > +                             if (details &&
> > +                                 (details->zap_flags & ZAP_FLAG_ZERO_P=
ARTIAL_THP) &&
> > +                                 zero_huge_pmd_range(vma, pmd, addr, n=
ext)) {
> > +                                     addr =3D next;
> > +                                     continue;
> > +                             }
>
> This is also UTTERLY disgusting lord above. And no comment, obviously...!
>
> Don't indent like this, don't put so many conditions on one line, _refact=
or
> code_ to accommodate your change sensibly, don't just add technical debt
> into open-coded bits.
>
>
> >                               __split_huge_pmd(vma, pmd, addr, false);
> > -                     else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
> > +                     } else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
> >                               addr =3D next;
> >                               continue;
> >                       }
> > @@ -7674,8 +7680,8 @@ static inline int process_huge_page(
> >       return 0;
> >  }
> >
> > -static void clear_contig_highpages(struct page *page, unsigned long ad=
dr,
> > -                                unsigned int nr_pages)
> > +void clear_contig_highpages(struct page *page, unsigned long addr,
> > +                         unsigned int nr_pages)
>
> Why are you exposing this?
>
> >  {
> >       unsigned int i, count;
> >       /*
> >
> > base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
> > --
> > 2.53.1-Meta
> >
>
> --
> Cheers, Lorenzo
>

This RFC will stay at the RFC-stage I'm afraid.

Thanks for the thorough review, I'll keep all your points in mind for
future patches.

Thanks,

Alex

