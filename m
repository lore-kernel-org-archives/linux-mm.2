Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4065606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LEF3eVDr
Received: by kanga.kvack.org (Postfix)
	id AB6E56B05BC; Fri, 18 Dec 2026 05:28:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67E26B05CD; Fri, 18 Dec 2026 05:28:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 956E96B05D0; Fri, 18 Dec 2026 05:28:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 347296B05BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:28:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 89131C06ED
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:28:56 +0000 (UTC)
X-FDA: 85556730672.06.DAB877F
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0F5A51C0010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:28:53 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=LEF3eVDr;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf21.hostedemail.com: domain of "prvs=081265f947=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081265f947=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797589734;
	b=jOhCq16PtTenvyAbbLL+QBklEAVfIvgJbbznF92prpVmd57/yEX+yfKPSgTnMVUFtmTr5/
	vV6KOWT00B0CYNqChrS0NIrDMzt0MTeaUGozZK6UioW/zG+Rx5o8xKQMEgYEKu3QO1moTo
	m0n2hSm1O1KbBpNCZD4h3BUhdiaSWFQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797589734;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F4Z/knQQ2xOYxLPU4dVhZ3u0x1/O8emY4jldHBu44Fo=;
	b=WzxlaMowFuQk8Ut/eq758zzNWo+FrcwvNaNgdXMT6HSCIof+owtzkXWsXzsWwa0M5GKZtg
	zDItyFtKBui6xD56bTu0VIT4PXisoSoyJJ8tZaZDHOyBdSzPI9ufIi5zzrR8VfizKahRay
	TnVorHNQDgnLLnz9kmzzPwCOiYVpo8A=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=LEF3eVDr;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf21.hostedemail.com: domain of "prvs=081265f947=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081265f947=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Omaq2943038
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:28:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=F4Z/knQQ2xOYxLPU4dVhZ3u0x1/O8emY4jldH
	Bu44Fo=; b=LEF3eVDr7DAOEZaQ7jCZZXjC5TUvgW8gdHig8Yxd0T1cvbfWWRHgP
	LvIyJA3unlbXRayF++rV7GQu5vxiE37y583qXCHOrdmaFgM/bRPkg6nP4dFmNwjA
	v35d7QsBxu/gQpQyhQGLEw8fMku49F0yLEAmSgDqPWKgCwqs/UzQAkenxA1lWA3f
	EfAlFY3za/FEkDdXwLrWkboIWtdMnOuz47TSSx19lEUZjcef1cLJ4SBTNu1+rbYJ
	MN/SD5fTN1UgCBeKYnhtGU2HYQvdbCSM14V99QhApZr/zH6M+xySfrxFAlKHslbd
	t1ZlaCXgzzfbSGJSZEP8MnwlO3/1OoFbA==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkyav4xkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:28:52 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b879462421so447042a12.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589731; cv=none;
        d=google.com; s=arc-20260327;
        b=fQpyt6ZOm/g/3bNnzs57Gedrhoh91EIJ/BCPQ0sqz82z3mpyw/c9BzmfB13fCfU20J
         RXhxLu6fQ4X52AAxF3L2PvgG8mCVJC6uhauKrg5LZCRGri+bIYosR1Z63hL19I6RGbiX
         Y8XD8Gb0I0MtWigTUOXwEjWpITLeP6AFxt6oQKgdA45lb0enusBdm8amRAfpKz4LuuqF
         sdNsUpho+sX4hoztMJAPx4K7Za1BRWx44y31yfQVwB4NE6q5/MrWmBYpHQUaY0XTxJ5P
         q2tOWE+4XAWlY6iCQZM42cPbO7RwrKdHdRHbsdPAiDZlJkhtqNYAQPX8gDz+4NNmgU0e
         44Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=C6r7tIu/mDWGstN2voLm9Z3uUwi02a9waNkkjC9vyVk=;
        fh=5h7x53fGGo3HgF4qjvv1Ggu1FQNZoK//nhAYh/WMxhI=;
        b=DSBUXUXVn9cQ6hXlbK4MwyMh3uyU0QymmVFgFAfns2ssvWEYCiHWzRelCOp6EdhNFz
         cZUnbbsVWVImowlaeStLizpdICrQfAiWYhCIILtQTXb9NgGveX8tIVrF6VVpX0kgRBP8
         B4HtYVOcQ6MDqZVmt6hpO6jwVyt+mdF55Bjqzi6Jx/J6rroNVLAZ7bBcUwgnhPBgZWEP
         92NeqEGe50+b3cqYBtIcdBAIu9hTVHSk5NOaaJ8jw8D//c58ZJ5ULViM3HJe8BG2KNA6
         ma0Zsi2nw0q3/o8jIHyrXVrXXtM4tQhcoqTcIMBgEET1KSoGOKpQj0+eruO2eHwYnuM3
         tq9w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589731; x=1798194531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6r7tIu/mDWGstN2voLm9Z3uUwi02a9waNkkjC9vyVk=;
        b=kskHfFc/SbVuT/TeK+Zr2zv7ROXIdwD3XXzbbJxspo4kjgsRcdkokRk5twLoCv+2aB
         oFgu2F8s8XHVFAcHKYUVJ/i1s2rZYT5pEn88Z2yueV5MtlPKdKx2jG816IfToLZjlRtE
         xkqyO6wJHT5FkZsa8Spi7RKRy7FOeJj05kfxcGbv2gHYVOLZFj7Y8vS90AflnhCiA25F
         mFS3eKpbgMlJ6HcZKa9nqRmvTC2GVZZFvFxUhIpQzIbcmZ66wdc22GVnxSFML42jK8bu
         zFSbUjpVBuXgUeqn6/qlpKoeKJC266EgNj3UbrOTVSR3M0toKp2SouUjwnigAn/bIAQD
         oIjQ==
X-Forwarded-Encrypted: i=1; AL+hErFEDw+J6ORp+4c766tidgZ3fIVhgx9R3bxLlUwPsweXKBZpC6BuT7g3TGQJnJLmEQyjTIvRfxXVGg==@kvack.org
X-Gm-Message-State: AB4q+uG0h0jCku7IwzcaL6Gt9aUlIVClbOrrw9iDzOXLtYQ5FJhkesLA
	G6TRhrG9DSj2aMODE6002Y9dgiEIs3PS684E3o4/J0Rl1kzoLYk21X79/0rtB6gkp4XpmfpcX0x
	nQifMB2mEwgpMeRYoRUrUsECZGLYuQm7nh8eEt2ghfL/0SsOrIF/wXEIIWXkYdBOGr8IarEEHut
	zopTxwXbYYuTrMzyjqgF1576UbWg==
X-Gm-Gg: AZFdTZdaKxNQWhK15c/xQJE60DUqKT5QmL1ICyxGiSBuqFBzhl/iZ2UyZ4IwNhwzGRU
	J/UR7/rhN/9soCUpfU5GDXfr8Kq9rUoPWO1vDcEPxkZ2mUpJKOXJyFcHp23h7aCAK0fhCEOP8n0
	o81Y/SV1PKRbHVuIibuyQX+KPUPqvnOCu3fMRkZqtvcbJHtl1cANb+HTp4jx2DPy5n8o4QvrPp8
	4Wp073WNgUz3ms0JNo2LH6IJLwm
X-Received: by 2002:a05:6402:f11:b0:6bb:20b8:3c4d with SMTP id 4fb4d7f45d1cf-6ca936205aemr2947496a12.5.1797589730814;
        Fri, 18 Dec 2026 02:28:50 -0800 (PST)
X-Received: by 2002:a05:6402:f11:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6ca936205aemr2947484a12.5.1797589730341; Fri, 18 Dec 2026
 02:28:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
In-Reply-To: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 18 Dec 2026 11:28:39 +0100
X-Gm-Features: Aa3M54oBlLC9RAeOqeeCUpWF8WHxPY1gYIHCNNk8bxbR_jT-1YWaLD16yPzr_f0
Message-ID: <CAEmasaUoiW-s24+pJsXqLsN+P=tWkk8rFPKO7rkVPXuo2fntWw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: dYNOudWf0R8hgecqWdlpnh7mITIuCfqb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0iOJXbra3tMt
 0M2izQV3r7USxesJmAEZc6ER5RIr8Rz/kBTrqdJUglMTg5zl/WtfXyYtRDNW7n7yV3aBO7jzdYm
 4m+KbRq2kfe7BH/CQ4QbeVgxPhch6Ir3os6c2sSQGWn2tqW1Log2Ahdap1hWr6YDNuYKDL62c2q
 ChxqHmQWgSIOXbURSN+feCY+KFvxcMczdnDI/IYc0XAgIWR5Fdxzq3eIXEP+1ty7iaVhoiiQjQp
 nYSJQdZIScF7iL6Aj8b2t4wloXEWin5r96Z1RcyqAJzwPtNAuQP9/nljxOY3yGoMmqehvsN+d6c
 8IVabo2Go+llTjeXqc+0afoNwJXX0oDMjXp69UYyhgWeQ2dO1bNLxKGCY8s+pBoS+hbkrno1xeW
 JqwNjf3qtVdY3bogy/9/fscALoycc3VVepB4JpuJJeSjE21rwbOOdnW0LfTzdWnapOcpt7KFI8E
 r80hngskGd+niHcukOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX6Bqh/UjY35uD
 w9Ghp0rbFYiEg4IJz5hEq0XmJuwl7hetRbDRkWS9VHoZQOtXkOtKAuIh94PAm9ItwVM9EFz/EYy
 AN8zecPQaCpmwcTjRMlsX66htbLbvTc=
X-Proofpoint-GUID: dYNOudWf0R8hgecqWdlpnh7mITIuCfqb
X-Authority-Analysis: v=2.4 cv=APblVvzv c=1 sm=1 tr=0 ts=6b250ae4 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=lnHyWSekbd9dvJqrBoQA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Stat-Signature: tu9fppcnhsjzserq3n88hqin7qmehcpc
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F5A51C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797589733-807408
X-HE-Meta: U2FsdGVkX19CKVn9eYwoBZYkFf+1wu2bNhaVBimw1dN9Jqosy4qllSMq1vzu749OZh1xOgqxtrQ/tKjtwgOHka6Ox6H99V7HtujRYlonjg9DrHDYG0eF0Pv3OBFqdbCqYT+gY1g7dUeSX57c9SFk9Ad4c74NGZYEJ177BO5huG5JU/S0F5OIEujPeNfkbmNcZ0aUhNxnTwYnrFTNp4a35ep8gQsq7YtAxop0h6CKrCVzyKUr9v/WHv9+HfT3osVdjIc5SSnrPNoKHMVSMIZoqeX0UdzpdTbXEkSy5oN15lzcNoOUdAMI3PqpVlSlvqTTfmqlqvj6pubH9Dh257H+2PuDbY5H6uzGnO8VP+IYnYthYGdRFvqXdtruuuSOnkfIuVbnWh2QhisLkIXQh/kb6mT/T7+1r83Ud7SxE7iHT3rn7604tIUlDBaIwV2WfEiAL3jZsZDbv2O5Wb+31DY3QqUjsglhY2R7Hdgn3axo6WKb7wGeAYk0Spfs/lvU5PwdmwyXCponacRnPsgjUYQsaZGGBe+b1O8yR9RvqxMvz7hEIi5bj4aDi1JaxSYfE5HoyxjqKWz1LhSY9iIoc4zLl1PcpCL3xI+I0ccuNdozhc0ojmNpFSa5ok4XT2K6jG6gf11FYLk17lndSGEljPn8gX/1kz/9XI7p3h4Zc1rS3n1VEqnpk+faJ9U3rCiIUvvpet3JXbWuGe/JeAV9aposoyorBGP8FpIOleV63WR8tbKR44g95LHdu1VS4SGDE9mBgQsl5PBLjBAhHi+IJPpErew7HpECj8HmuzIfS1auQ09y7FEr3gjImqPBqFo52jYOzdJAl7mMOSgEhVhBMTRmVQsXI4BwKk0A/L36pcWBYVywA2UfxJIVPahqcUB8mVizHt1BIoikMyQb5lx+YtWccOPGxKVQj2AYLbCuaNLIPuejBhZ4dnFO8Y1x98LATFrWoROPAnJbxIyJUP6UZrs
 fVgavK+T
 0xMBl8EI/nqpxW5C/eXdC3zycCYyr4z+0/tpBRl8y5tB0LJM31PHzSP4rirTLbVfKzZEN8VduHs7g6gg9SpdvR7pQPot85hQYcAGtr2fk1ArhLsqkMgcj6On8eO8J5pa3/NqL3Po47TWwS0iE/ilDThXik7Z1q1uid5OmYRS3zUG8RTt/91RavirLkHcKn15vyn1er25VztTaM9doSKZN6yVJM35bHQbS1XVDLGh7TM18QqjTMFuWt01Fs1zjmv/b1xw/Abo25ErX86OlrPmHZchr1jLhYBlIYfOpJLhp9p8JsT/KVWsN3mVL7IwLEN+sNyPfzgIasdj9SLKh7l4ik4uiVHeHDx1cFy6hzY5oc99NvCrq/wGkI6CScphqigyQW5ZRNcZSi09A4x7BKx/qvpk2colwk0ElZLWJ69rQarrEh094n8NN6yn4ASmdTMjdiem36zVW0aY5cybo05XX9JVBG2GUougKEm3l7atbfCFzijzIjaeuYEJ4j+5iB0ccqSYWeGQVPedJXWIUkxm8Kci4xDfglyzQYbFiUlffB+HnpnjoKUPcsNQFVtaXkUrgrod+cXp2AERvStxbh1Jq1rLzZW4Bh8YoriWqZvNjLNo2CJlyqxBlPxEishchYSTD/aDRR5aMs5CP+P63cia2TrNDqcnRL+X+iRtBN2a7wv1SVK9ow9Ig/9D/QIyTs4hM/YA0cMxCNYV8I36GbpKpyD0UNYEKGvMYGRuyvlPbk7cSTWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Thu, Dec 17, 2026 at 9:49=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> > >> +/**
> > >> + * folio_swap_to_device_likely - check if a folio likely goes to th=
e swap device
> > >> + * @folio: folio about to be swapped out
> > >> + *
> > >> + * This is a hint: zswap_store() can still store or reject the foli=
o for
> > >> + * other reasons.
> > >> + *
> > >> + * Context: @folio must be locked. Does not sleep.
> > >> + * Return: true if zswap is disabled, or if writeback is enabled fo=
r the
> > >> + * folio's cgroup and the zswap pool is full, the zswap shrinker is=
 enabled,
> > >> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> > >> + */
> > >> +bool folio_swap_to_device_likely(const struct folio *folio)
> > >> +{
> > >> +       struct mem_cgroup *memcg;
> > >> +       bool ret;
> > >> +
> > >> +       if (!zswap_enabled)
> > >> +               return true;
> > >> +
> > >> +       rcu_read_lock();
> > >> +       memcg =3D folio_memcg(folio);
> > >> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> > >> +              READ_ONCE(zswap_shrinker_enabled) ||
> > >
> > > Both of these can be checked before holding the RCU lock, and we can
> > > use guard(rcu)() to avoid the temp variable.
> >
> > Thanks! will do in next revision, the two flags will go in a local vari=
able
> > so they are read before the lock.
>
> I didn't realize you were combining this with writeback being enabled,
> I don't think we should move them before the RCU lock in this case.
>
> > > But why are we checking zswap_shrinker_enabled? The zswap shrinker
> > > won't writeback folios in a memcg with writeback enabled, so why not
> > > just mem_cgroup_zswap_writeback_enabled()?
> > >
> > > If the idea is that writeback being enabled on its own is not enough
> > > to make writeback likely, then we would want to check
> > > zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
> > > am not sure what's the intention here.
> >
> >
> > It's the second. memory.zswap.writeback defaults to 1, so checking it
> > alone would keep free-first almost everywhere, including on the host
> > in the commit message, whose workload has writeback enabled but runs
> > with the zswap shrinker disabled, and writes nothing to the device.
> >
> > The expression already is mem_cgroup_zswap_writeback_enabled() && (a
> > way for the folio to reach the device): the shrinker writes it back,
> > or zswap_store() rejects it because the pool is full or
> > memory.zswap.max is 0. The shrinker part comes from Alexandre's
> > numbers [1]: with the shrinker writing back most stored pages,
> > nonfull-first cost his mysql test 3% of throughput under iocost.
>
> Ack, sorry I misread it. On a separate note, I think the shrinker
> might be too aggressive.
>
> >
> > The way I wrote it hides that, so I'll check writeback first:
> >
> >         shrinker_or_full =3D READ_ONCE(zswap_shrinker_enabled) ||
> >                            READ_ONCE(zswap_pool_reached_full);
> >
> >         guard(rcu)();
> >         memcg =3D folio_memcg(folio);
> >         if (!mem_cgroup_zswap_writeback_enabled(memcg))
> >                 return false;
> >
> >         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);
>
> As I mentioned above, it's probably not with the local variable.
>
> >
> > >
> > > zswap_pool_reached_full is transient, unlike the rest of the items we
> > > check here. It could be a sign that zswap is heavily used, and even if
> > > it goes below the limit it may hit it again soon, but it's all very
> > > hand wavy tbh.
> > >
> >
> > It's transient, but while it's set zswap_store() rejects every folio
> > until usage drops to the accept threshold, so those folios go to the
> > device at swapout, and shrink_worker writes back stored entries at the
> > same time. The flag can stay set after usage drops, but only until the
> > next store rechecks it. In a VM with the pool always full, a cgroup
> > writing 192M to swap needed 244 write requests with free-first and
> > 19,623 without this check. With a small pool that fills and drains,
> > the check removed a third to a half of the extra requests.
>
> But do we often hit the pool limit in practice? I wonder if we should
> just only check the shrinker.
>
> >
> > > I am generally not a big fan of this heuristic, but IIUC this is just
> > > temporary until vswap lands, so it's probably fine, as long as we come
> > > up with something reasonable and not too tailed for a specific
> > > situation.
> >
> > Yes, it's meant to hold until vswap. Once that lands, we won't need
> > this.
> >
> > Until then, hosts that only use zswap regress memory usage as soon as
> > they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> > increased memory usage of ~180M without this patch within 2 hours
> > of running one of Meta's big workloads.
>
> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> sure how people would feel about that.

 Before 9a42aed48421, any swap device used the free-first allocation
scheme, so reverting both would not help Usama.

 And reverting 2ec6ad932675 alone would bring back nonfull-first on
every device which, combined with 3cedb745d354 (freeing the slot on
exclusive write faults), would restore the regression I observed on
NVMe devices.

Thanks,

Alex

