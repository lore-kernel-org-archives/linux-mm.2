Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 032C8606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GMhSxG5Z
Received: by kanga.kvack.org (Postfix)
	id 1507A6B05B6; Fri, 11 Dec 2026 09:19:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 127D66B05B7; Fri, 11 Dec 2026 09:19:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 016566B05B8; Fri, 11 Dec 2026 09:19:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C873C6B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:19:11 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5B1F0A0ADF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:19:11 +0000 (UTC)
X-FDA: 85531909302.28.E828A2D
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf28.hostedemail.com (Postfix) with ESMTP id D0D21C0018
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:19:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=GMhSxG5Z;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf28.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796998749;
	b=ZMCkJyu1Ln5j2NTiPT5SFuUM/oqA9KKpycICEP4WsFVvOVheWT72BQpXk8JCQ2sKnsWXUj
	K0ehY83f9k99sO6Q3ub4d6HLZSz1oSCrIWVgywpou/XTlQ0OHXLqnsi+/aMI8yY7wKVh/s
	0MuzFKultZ/Nc1j5CRiYkLGboSyN/a8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/MuD4REIjQm9awGeXoA/zlfp7RytdpjaSnTZcdoLkd8=;
	b=vFrgP4GVxW01b3IYeB2tZoEK7A1woRpUSPBIJcAnistdl0X8yrmBK4ZTt6es+AOMjssYVU
	ZbDomskRm07XiGVdE38oKFQDJQ9mBtANXkbKY1G9EordDmvgkEQIGObfEAL30w/agamKOI
	2OoJENV+SpkvI13p3Eot7iFkaXgyUwQ=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=GMhSxG5Z;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf28.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com"
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8olB43835282
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:19:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=/MuD4REIjQm9awGeXoA/zlfp7RytdpjaSnTZc
	doLkd8=; b=GMhSxG5ZuEJADiR6YM7jJv6uHygcqnPvNbOm8pw/0gTEN1riOXINB
	7rrIGfP/jzIIV/AanIu1o17pbqxdiqvk7YJx9JwE8V6XEtiIOpI2Gh2tvWW/R0lw
	SJ1XHwwZY7BsKUWuXIpGDJS1VGvgvsHghEfPU2ioizDpQYFUsWA3wiNkh5CawMa+
	kOY0K5I+eTlUTc88M9vbc75aQhKWrU88Nm6lyp3zD0EXgv/iwIeTS/MWQcq5vOVD
	GArv9hxoA3OIwf9mdrRRolhxxaiXamZw7vkwm2S/Z0jRQ1I53F/A3VV8S8ZNrhBw
	N8TcMp/Lc9Ap5rZy6Jylpt7pFZ0OAS5DA==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfjhvu70v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:19:07 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb848so631241a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:19:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998746; cv=none;
        d=google.com; s=arc-20260327;
        b=m0ppGn7PqK4p1fUTWPQm5TTHhiPMOF24daVNlEY1a5k+CVhHYvSdWzndGOOVlJMrIW
         tW83ogjO/sz+rY6ugehBK+eM7IbuGUcVT1q8GG02IIli7PwyTs2ltph5iGydFNrni0RT
         LJlvkTy8jsKtJMMkJj5pC7GuklNJDAuMFORqTlt+wMSstSFFdpIiZ05j9sylB5vLRrVJ
         ErKlzhCwy9fAPY5Ifgp7p5CM0n6JiL0nmF8dD+z+jrX0+VFG6VGSk1O1sOW3AmCuNz5d
         QaDDYDcVlEAD+KhMYPGveI90ojcjFLJCNGOAqBTGRmF9D/iZ3FNWZ5mUqFacTBCOHqDO
         t/4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=1kwMYyisTDPbQdsJZah5Zdywv651Lb7oFbZ+GawYiiQ=;
        fh=QAxzBjSnvnQBxf8Bc9DXfj1OXePeuX5+DszSsdbiA7I=;
        b=k2KsKAWskDirK9/efvlUo9Wob+wCtP1HVpqknr6/dPC1ZkD4xq6r/e38YDaY8NkHaL
         3R7RKG1lbl6Xcx8BUJwDlV9uXcPFKrgAp9POOWgvQaTdu0BRorj5pJKiBbrsEWlsyk5V
         I0p+WeZn8WW7Zozz3pZTMzz3FeemrYxFwE9sZKJyA21A6Je7qsh3WVz2gjJx6GzyOPsM
         qnjJLmIM+QujeC3mYh0fmxl6kbna+T4V/f2/BU5U4VxfuU88z1tzTxJBbcQoxFulUAg/
         OylOg4CgaZHzYHY6Js7qy1BznkqWjjzHfrzERb11qSG9D0ClKUfr6bYEq9uaRqVKw/yz
         JLlg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998746; x=1797603546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kwMYyisTDPbQdsJZah5Zdywv651Lb7oFbZ+GawYiiQ=;
        b=TB5fn6KwNkfYwXkwXyQ9Kawzx1qrtIr4XxhkaF0m7K7BghH1GNzqbe+DZ5Gf/EubwW
         JnFodXqDoAeoKTc7+0k/y6vy+D607qIASvF1nmXIRLvLJIwN4VWQQ8BrlKq+9XrK1M2H
         DssZiVyBe2/V0tiT721TCbpH9xVu4ynwWkqxOxVr7kfhlxMHIE7K4M35CkqqcR2cxbmx
         +kHbk6gePdtc9gzt0aeMRqsrDhbIPCirDF1yFN63iDcwAiWF578vdCTHHRv4M9Eew+Zt
         uJv84kf/Oxf9vX+VEfhYeq81ZAIP2UMdgkeZ2LIHXV51ZwJpjzgejPyjHETV/o5ncPXu
         FUlQ==
X-Forwarded-Encrypted: i=1; AL+hErFVv+epqdUHOnZS2+WfSMfbSC0j57PtXpG/nvyku/2hEVmfVDGmg6QaXU2IbFZydEGsTMnIwHr9dg==@kvack.org
X-Gm-Message-State: AB4q+uG3oYGAPXcctEB1ErnD/ZjhgFONIo4n4CmrGle/LaECQQ93cc8d
	LiY8RYlG2R5vYXIaAm/W8A/OyIL89ekA2ypy8LSs8rWM6rJwaWvyBKSbJkY99jUauATcQNpIRP8
	i8eMKg8kyNoyN7awAPudaBh8ZWfW2/5O3AYIX+xdiltEzghy49fcSee3jMnxkms1EwFQvPat8PE
	oGJIyDXKZX7PsLloPoUf/7KPyfNg==
X-Gm-Gg: AZFdTZeai+O9pDUtVD4MVxjWyXMSjjWUWc1OfaDo4k721Spru5d32G2D7i9BsAdvOpz
	7B0dGY3AaPaWi+7OPbDa+JJd6iY1bziIotYTOp4B3hYhhpnsME2HdSnyym7y0zrQZqk2UGrCLoi
	MdhTA3XMsbQDtZp5uxgCXIAel/e72hJRb7q3XrgCewbkJ7DSdhPpF7pGgVt9W6yuIiiMU6yb5bN
	cpl1iWbqWEsVytOwA==
X-Received: by 2002:a05:6402:2347:b0:6bc:a422:faa5 with SMTP id 4fb4d7f45d1cf-6c16d556ed7mr1973229a12.42.1796998745868;
        Fri, 11 Dec 2026 06:19:05 -0800 (PST)
X-Received: by 2002:a05:6402:2347:b0:6bc:a422:faa5 with SMTP id
 4fb4d7f45d1cf-6c16d556ed7mr1973173a12.42.1796998745309; Fri, 11 Dec 2026
 06:19:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 15:18:53 +0100
X-Gm-Features: Aa3M54qYVISvu2qTlbiXc-7ZmnHsKG_etKiBdlFR0wChhjT8JJ_JRjHGD5FMbvk
Message-ID: <CAEmasaVh8R2MW2Wm_xJWU5Obj5nANms8KcgED_0gZGKPtVzJsQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c5E+0h9l c=1 sm=1 tr=0 ts=6b1c065b cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=pxH8_QAg_2qbHa2zJ_gA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX3ldJx2w9mnXE
 AI09RKuJK0X4gyNZwjHbN5D6ty+m/XflM4APtAA++n+yh/HVXt6vcpegtGduFDyemJ8psTDz0gu
 sx2XI0ut3sCU/G6WcfswbjbKh48YgtavufpJjkSVdy0ENLLzCbvpfobJ9Bm1wjGUAe6rQxnuYD0
 KblPU0lhdA6DgAmpc0tWkd8Zw3vs2xQ5YlOd34g6e60SxFb8V7eOQoe4A5A/KoDrNOuiDEzYw3p
 zCsS1cPuZHsvIQd0hrHl1t4T6WvSW16rNT7GlQGyVueuU8vP3VxBrohjOD+0z+Uen6IOruFykTZ
 +bJ8JIzYbNPjkAWXT5kAwU8zkhp7HwRRB8wN3X+/d7QVs3KXEINjzR/i8QQzDT/FEpyq31Opyiu
 uvmq9iL8ia71OF4PPry/esxYhHoktafeyUvV1g1WIarDRrDWqr2A3rf7GybLeFQB3GzUmFrxlca
 KffY0U3JTPCuvDMIwLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8U+Egs9oyeEA
 vdJP7JPu/Xtfd07S9d8toMsC5MT0DkaIA+PP3+xF3Od6G3Hjkv/C8UEKGHzXzD2psWPNpsqSUeh
 cIzHXe2EfOJ6UXicaM0lDc4BKYdUWlw=
X-Proofpoint-ORIG-GUID: 1OOmCIViVH2oCtYaeKiTRIKe3bQOWVUL
X-Proofpoint-GUID: 1OOmCIViVH2oCtYaeKiTRIKe3bQOWVUL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Stat-Signature: miy91e4cjpo9cytodu1g6hp76dh1dodt
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D0D21C0018
X-Rspamd-Server: rspam07
X-HE-Tag: 1796998748-345710
X-HE-Meta: U2FsdGVkX18rqHgcLXQxoxi7Zr+Cz2jQF9vWyMlEC74QVltz1XlYI5r0WH7nJKmLfJoOvwTaJobXIKoytJQ9/ZU+4UHq1ayY1MHmxZnyWHzvRITibpYSk+vdm5mLr9hs/Q06n6aBrq/DJ33fPir0xxgeOlzrzHb0EmqkfFx6CRXGHwelBYPBjHw24UAI8Oz7oS2nKEbyud55iXCxvOMVJ1x5vlY6AU1zYclV1o0VtjvLF1nGbd9JnTtlMqbglYuPzF9wB7+H+A0pX/MIvv2VC+qJn1SC+gYQaKK6TT7M/vbILxkpcWbBMVhezAgV5eG2SUnuQmJrTe/NhT60VPcbs16KFZa2/0RrfJ2DlCbC7pAtI6vNxJbTcEfXsIVNOA/aRT4ipt16MyeXw3WL+UzOpfkus8fBoyhceG+Aq08/2seHPvk1yTtrSjZ2f5siA3IqpmAXN7k2MmjevhsSPXB1eVrzpVZFaOfgooBHhcQ5ys63Ph23OdKPsdzXorZaoExV53Vq/ptghUN1qAGW4SXvl6aN62FvDGhnpd+pq+9xVzlrBYquDl5vxKoX1mT4Bc2mNLwueq8YsgYd6HicDaSgUo/8gDF4QB92XUrg7AgXbdbhqsy173PTg06VI745PPgGo296dFxuVFL6j03hzMxduSqfdfB5UY9TVssg6cnfHjVqNaU7aTPKD10vUK7BEDhLbDxo8saeWoAz0/BOckACkSEiKwiYz0MWxWci7d6rEHqz9xI6q3Pm1ogcvIKNtpcOv/2t4b5+s/e+jcDTe5Ei/nmbW7sOP8u0bWzgag1DDFhK0sxZBnyFcqPEP2+S6eHQFy6X0dlANOH5BhEAREWKYVkXvyJG5cU9id3DcK86nwO9GgSIz2i/CaJk39S9VqzXUqU5QELaYA5sJbCdl685gXJi6yIYbPMNXe8NgyXs4f5rXqrYUy8TM5D6IKCXS9qiy9wY+orD9SM6lND3K4/
 VjXrvXYH
 BFit5q+4KfluDJts9H8yyHYTiWsj7fsX3XX8aFim1+M//2uwxeuVbKKEtbL6QDZnsH6pHNbyfyDusK4FrY6ehzvWPMN2nPYwk0rTPR2YOyRQ7Q90G7/aZYv70a+R5paqDwmw+KgrlHC92UamF/5dWsWsvEqEiGlRHLD/Hrhsp1TzJsC0XbSPlraU62qhSj9/knDL11qgKTT6PFKjoFB9EUEK/Tycqvp56vSyV4Nwt1klvd22lKzUJ9yrN7Vn2ra1+BppyECiEZUd/0vLqKOsdiffIEIoR9/Q9J0he3kD6r2Vmv9VDxmBv+IP1VWlmdwKsVUZDb4sw8gZpY88Lur4OfmJuYvLWw6IbzmuSE4Jy3KNbW17IIuFruy40W4Wjy1EoOYRAi7lrYrdcdRU6IUaDL7wqqgPX+wfLFzmIYQbT+yEnvOke3I6pfSpmyrjc8HN7/hpm8zSaYFIc0oj24dCv0VmAHMxWOWms6QLPGBeD0ZMuEWpe4LNEpLqOYNxuPnrN4sIIi7z93CK+yGi6tbBgczMQk1s8ry36cQK+gHUH+cfTeifwj7XvqGput68HW/lGPNQ6BU360BScJn0OMICsDTjhz07Sm8VBOGxWdNQ4PpbQLWRcLkkM5idm27ayNlJJyjTnMC+n7C+ZmfJL4KvdNahKN/pZSawR23WD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

So I have just sent an RFC [1] for folio->index on which I have spent
a reasonable amount of time, probably not perfect but good to know how
much code that represents and what are the gaps of this solution.

@Chris Li I started with this solution because it sounds clean and
short, but I will revisit your idea if this one isn't deemed
reasonable.

Thanks,

Alex

[1] https://lore.kernel.org/linux-mm/20261211141555.1093608-1-alex@ghiti.fr=
/T/#m51e71538437de2911509410c94c7841cf625077e

On Tue, Dec 1, 2026 at 6:57=E2=80=AFPM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> >
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when the
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minted
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.
>
> Results
> -------
>
> Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup sized
> so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> shrinker on so entries are continuously written back to an NVMe swap
> device (classic LRU; MGLRU off). Anon workingset counters over each run,
> baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> mysqld aborted, which happened on both kernels, are left out):
>
>   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -29%
>   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -71%
>   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -79%
>
> Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> reduction is not from doing less work. The run-to-run variance of these
> counters drops as well.
>
> Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> within the run-to-run variance.
>
> Changes in v5:
> - Patch 1 of v4 ("mm: swap: move LRU insertion out of the swap cache
>   allocator") landed with the zswap writeback dropbehind series and is
>   dropped.
> - Rebased on mm-new, which has zswap writeback dropbehind: the writeback
>   buffer is no longer put on the LRU, and it is freed when its writeback
>   completes.
> - Sashiko found that a refaulted writeback buffer was not activated with
>   MGLRU. A swap-in now takes the buffer over from its writeback completion
>   and adds it to the LRU itself, and the completion drains its LRU batch
>   after putting a buffer back, so that it can be activated. The drain is
>   rare: 2 out of 48.8M writebacks over 16 runs of MariaDB sysbench and
>   kernel builds on NVMe swap.
> - workingset_refault_lru_managed() is introduced in its own patch.
> - zswap_folio_is_writeback_buffer() and zswap_lookup_and_clear_shadows()
>   are renamed zswap_is_writeback_folio() and
>   zswap_get_and_clear_writeback_shadow(), and the swap-in handling of a
>   writeback buffer moves to zswap.c as zswap_swapin_writeback_folio().
> - zswap_is_writeback_folio() now walks a folio's offsets with a
>   single xarray walk rather than one lookup per page.
> - zswap_invalidate() now leaves a parked shadow alone rather than handing
>   it to zswap_entry_free(). A buffer whose write failed is redirtied and
>   stays in the swap cache. If it is all zeroes, which happens for a zero
>   page stored in zswap as part of a large folio, the next reclaim takes
>   the zero-filled path of swap_writeout(), which invalidates the slot.
>
> Changes in v4:
> - Usama pointed out that patch 1's changelog referred to "the next patch"
>   and to the "upcoming" dropbehind series, which does not work for a patch
>   posted in two series. Both references are gone.
> - Kunwu Chan pointed out that mm/swapfile.c still refers to the function
>   by its old name in a comment; patch 1 renames it there too.
> - Usama pointed out that reading the slot's shadow in the swap-in path
>   before allocating races: the allocation can sleep, so another swap-in
>   can install a folio, have it reclaimed and leave a newer shadow behind,
>   and this caller would then win the insertion but refault against the
>   stale snapshot. __swap_cache_alloc_folio() now hands the shadow back
>   from __swap_cache_add_check(), which captures it under ci->lock at the
>   point the displacing insertion succeeds. zswap writeback took the same
>   racy snapshot and now uses the same output.
>
> Changes in v3:
> - David pointed out that the boolean added to workingset_refault() in v2
>   makes the calling code hard to read. The boolean is now internal to
>   mm/workingset.c and the callers use workingset_refault() or
>   workingset_refault_lru_managed(), the same way remove_mapping() and
>   remove_mapping_reclaim() do. The three existing callers are left
>   untouched.
> - zswap_writeback_entry() now restores the shadow into the slot on the
>   error paths taken after the buffer was allocated: the allocation had
>   already overwritten it and nothing was parked yet, so it was lost.
> - Dropped the "if (!shadow) shadow =3D ZSWAP_WRITEBACK_NO_SHADOW" fallbac=
k,
>   which can never be taken: the swap table already marks a swapped out
>   slot with xa_mk_value(0), so swap_cache_get_shadow() never returns NULL
>   for one.
> - Rebased on mm-new.
>
> Changes in v2:
> - Sashiko pointed out that v1 evaluated the refault after folio_add_lru(),
>   which picks the MGLRU generation before PG_workingset is set. Patch 1
>   now moves the LRU insertion out of the swap cache allocator so the
>   refault is evaluated before it, as it was originally.
> - Sashiko also pointed out that a failed writeback redirties the buffer
>   and leaves it in the swap cache with its shadow still parked, so a
>   later zswap_store() on it would hand the parked value to
>   zswap_entry_free(). zswap_store() now bails out for such a folio:
>   writeback already decided that data belongs on disk, so it is written
>   there instead of being compressed again, which also keeps the parked
>   shadow intact until the folio leaves the swap cache.
> - The buffer folio a swap-in consumes is already on the LRU, so the
>   refault there cannot activate it by setting PG_active: that leaves the
>   flag disagreeing with the list the folio is on, which shows up as an
>   mm/memcontrol.c lru_size underflow when it is freed. Such a folio is now
>   activated with folio_activate() instead. One still sitting in a per-CPU
>   batch cannot be moved safely and just misses the activation; a counter
>   on that path measured 0.0007% of the activations over a 10 run test.
>   This is only needed because zswap writeback still puts its buffer on the
>   LRU: once it stops doing so, workingset_refault_lru_managed() has no
>   caller left and can go away.
>
> v1: https://lore.kernel.org/all/20260817144622.137133-1-alex@ghiti.fr/
> v2: https://lore.kernel.org/linux-mm/20260821093606.2231216-1-alex@ghiti.=
fr/
> v3: https://lore.kernel.org/linux-mm/20260825172604.3243589-1-alex@ghiti.=
fr/
> v4: https://lore.kernel.org/linux-mm/20260911092012.92399-1-alex@ghiti.fr/
>
> Alexandre Ghiti (3):
>   mm: swap: refault on swap-in, not in the swap cache allocator
>   mm: workingset: add workingset_refault_lru_managed()
>   mm: zswap: preserve the workingset shadow across writeback
>
>  include/linux/zswap.h |  17 +++++
>  mm/internal.h         |   1 +
>  mm/memory.c           |   2 +
>  mm/shmem.c            |   2 +
>  mm/swap.h             |   3 +-
>  mm/swap_state.c       |  51 +++++++++++--
>  mm/vmscan.c           |   4 +-
>  mm/workingset.c       |  64 +++++++++++++---
>  mm/zswap.c            | 168 ++++++++++++++++++++++++++++++++++++++++--
>  9 files changed, 284 insertions(+), 28 deletions(-)
>
>
> base-commit: fc6d9d5585a0d285bb857d11ef5ac1b972507d08
> --
> 2.53.1-Meta
>
>

