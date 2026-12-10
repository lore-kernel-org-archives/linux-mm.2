Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30168606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp
Received: by kanga.kvack.org (Postfix)
	id 302906B0768; Thu, 10 Dec 2026 04:42:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B4046B0769; Thu, 10 Dec 2026 04:42:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A3F16B076A; Thu, 10 Dec 2026 04:42:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A74B26B0768
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:42:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2F0781A0631
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:42:21 +0000 (UTC)
X-FDA: 85527582882.30.1C075BE
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf29.hostedemail.com (Postfix) with ESMTP id C55B412000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:42:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=08045ef0b4=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08045ef0b4=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796895739;
	b=jB9D/Gr1ueTd30GkluajLCy/+uKzodh87W1FAQvV9Mb7D26Z592RSyJ5nnbM7Zp91Nu3Zq
	sfMvhBrEPbf7vlOKQcar093gOfepgUeZKGz0KLOnLdsBQtFxCoUdC6n9UD5tH9xKI4AoOj
	shqXFu7jePavgz/3vYowHtx6fausE5c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796895739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcmltdPzFE=;
	b=LDBc96MFhnEB/0txIJy8/5IifAJZQj2De4asMuY400IIalAoixH3ZUup/QR+d5R37yPXuH
	zYzSt0450lZaO+5kFRxJDSzLAWPxAwe4DyYjo347yqVf/1h9MsFjfwVuz3Teap05hWwHTI
	xA8KAl9HtVBOV8chKyB/h5XoJ/Lk0+8=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=08045ef0b4=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08045ef0b4=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7rVv84179575
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:42:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcml
	tdPzFE=; b=IN6VFGMpoVvqHv0ZmjzpdTfsUaJ0SsNnRBQqUgm4E+0Box6RiDO1j
	BXohFiZqbFHmrXX3b6Mj8Aa1X8Z8Qlq9aaOtzP/LyaZkUvHTUyPuJ5APQOamtZPw
	A8OAgjlnzxV0L7z65bsDVthuvu5Idp5QSE+VVk3E1lL5YXhyh111JXz8lrp8JD+p
	Kw5umht67tSgZLTF/yU9nMUoPVjOllIlqr8KowIt522d9GCiBl7lV5Nf9IhdjPau
	J7dpo6cd1b6GAb+Alu33LHGc0pVx77JOp5IvP4atW10nuKR4F9KFlOUYwd4gmKrD
	RSSQV9tIBMS4uEnZhaiY27NdcnoPc2/IA==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr370eab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb7caso754915a12.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895736; cv=none;
        d=google.com; s=arc-20260327;
        b=UHL0rILDJX+dUjkpu/4MwXyUlBXzMY8RAM/55vwwc10cxyvbDCkf5FdDUpvsk4kNX7
         sjhyz+2NYFA1QIGJmpea4LGg4sC2EMMJc2soHVvac7XdVvEnSK1TWjAP4cWKXooteHVD
         9YdEi6Q19ZSCvN/ZJDAmIR7E0Vjb3zimMFZR2PGXU7bfJ6XKYIcEsldeqoog8UTnzUGf
         QQMtMMF7paiWPU0zjGTv5WMpkypu6n6Cmgr3UwcRzpyq2G97fp0pM58PSa9JWGtzZoqj
         sJp4kQhDzNJNJ4C11oTRUHao3zJXLmJ+KjAV9rE8fjJX+3n55exH33Zn8lvIDmvaR4ta
         n09Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        fh=KthoPQ9vhNkWqa1kRSBBUt6Ffiks7AKpk70GAU9pzKA=;
        b=pyk5Sqm+j9P1pD0Fo6irtWpsCiYzbIitxuFZOty/Ek/6coLGfFx/71qrqG8GGmO/5s
         +utJ59EstpKszZPDHewCk/1+h8Z8zdgZNWRElgDBbiFQHJNcHy8MtW3yV7qnkdyrtYtT
         pGXvpeGloUOmRcpIlhMHoIduhKu4PjoMPltikuw3s1Pl9//w9Lo9TtjRJtQIyN6OscI7
         nH9A4Vc1IIIuj21zfhbsGUrP1nQ8y5xHhIIleliLJ0YGWqQZYC04xGNqS/m6/ekYgNbA
         5vTOsSVXF4RQ3mljgh0QYrOgM8Fl0ifoyZ/hi6sKOT660S7OsrpF2fHCT4qxH4sLzB3M
         Jv+Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895736; x=1797500536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        b=T+vL+yflKwFwa9qIC7JoBS9UO1mlBLmH1vFiuFlOPe5Cp8BQvMipVaw+GRsCuAIghi
         sk5GdUnKdkuYxn2a+B6ejJX4AIT0yhC4O+got0Bl6+XpQpBrMxW9xS4/ys7ctZSXyzfo
         jC44rRYGTn1ElMzcK+Oq7LWQ21tCwHsNk2t1dVgw4CF6iJNppjCxAxklTU/DS1vPSScI
         DWSMv28lS+iuw4cyfFGzOyh1kwlq43zElvdhjm4n+tc4nNRdwrui5RWY48l5gwoPbnFz
         jOfY3wwgnllYU1qjZ6a3Kds0SGEkB92hZ4c1A0hMTCYnBvY8dfqRlsIU268cdBCKjhjZ
         cjqQ==
X-Forwarded-Encrypted: i=1; AL+hErHXi6YvGmt9xQDPjgW/Re38oqWURZJtaS3lcQXMbs88bBca9JR7gzd9aK+H/W4hzlJlzamPFObQQA==@kvack.org
X-Gm-Message-State: AB4q+uGJO6EKPM4/PKOd8RKrzBb4IlGuxD639ZCCOIzA9304Uq2h5p2d
	PCWYpN8NiomQdJ4Vr3mv5PpXcnTLum9ME8fxbBVEu/MhhsMEgJ3hyiJDTCg5Q1habF2hDSbOjGU
	hfDZzk/ymUawKNBbtV2NhfB60W5a/AP96SXMbosvf75DUx34MFQJOCFOPqBvkMLheiDt1nuaJg+
	Ls2K7HaNCRkf2V4yY81AgGnCVMdQ==
X-Gm-Gg: AZFdTZf41r+8TzfTGuzVNj6Ig6Rz+LcOnM4xa3lAX8BzZRFoKNa2DMl8I6TJ7r/3YXE
	LPaegb6/uwE0QeBdrJTnOp+U+OWRdnbhdPk9P7K4fmMR2U/xlTxmby+oaCTkx2tAN2yP8be9bGR
	Dt1LtEwL3BSo2aG+XR7sl6uVfYGuutCfvNfimkG+Vfcsy5/dzRlbo9/3YIZ9zDCW9TEpnnuHH6w
	AfvgWZF+Ui52CKVWg==
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id 4fb4d7f45d1cf-6bfd90bc9fdmr831255a12.9.1796895736241;
        Thu, 10 Dec 2026 01:42:16 -0800 (PST)
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id
 4fb4d7f45d1cf-6bfd90bc9fdmr831236a12.9.1796895735772; Thu, 10 Dec 2026
 01:42:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 10 Dec 2026 10:42:04 +0100
X-Gm-Features: Aa3M54oEBrXr4l5Tk-CoY_C-vveGuqlbw7r28FKNPbKyYsvUivODhxer-cWqvKQ
Message-ID: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX2I6p0XzWBWc+
 2YdH2QiIRgU1DeTXhc+S7sPzOEkal0HNC7dnC2/Zc+/HfWCQ3r+I9ZcOLsYL+qYh0FogGxvcs7g
 sQlKYzr5BW/523HfqFK4yxje75cdtOrXb+1zbgwtJXETSf83lzhu3FzBaDug73DDgu8OsjkXkxy
 3h9PSS3ZFX0zes1LxWn4ehqNDMpQTOfoaDnZCP+azEYxQRs1g2FZBEJdacdwnbDOzG/PKXeDO+1
 RdY+m0c9cV+KOd3KJn6wA9u7HoRdNiefloBAT/tefSJIYXYuf9bhRIZprdftWImS/fl1pjzMJrb
 Y+MjKe8uItd97Ba8FKF51LJ3gqYr9rIBHduBIjsryaWBUdnLgPEAdSqeigy2gXCN3dKzvpshsz7
 Ql+GgorPSpi2yPQQB2vX9Rr3gnr9kPrroExSTtVzQMMEC3TkxPXrYZoL4vc5bDAyuHRpTV8B4UZ
 DK4pXsWuKo6YHGs3lIw==
X-Proofpoint-GUID: HhZ5grrMqvnXcyLBwSKMz-VdzqxZa-jR
X-Proofpoint-ORIG-GUID: HhZ5grrMqvnXcyLBwSKMz-VdzqxZa-jR
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1a73f9 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=xdHMd2p6yPdt_hyJj54A:9 a=QEXdDO2ut3YA:10
 a=1oAhN8tkTtOBK6_UvoHx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX7eEAUEp0JDZj
 bpXcLrO4Yv9cD78mlhvvC4foJZ5X1OipRYXQ2+BE3Z2crhWoQ5Ds3PNIqdR/iGyiTnmodHATuJF
 NF6w1qMMa1o46sTjPZmvLD+liOTyEZI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C55B412000A
X-Stat-Signature: e1u58ugr3z91yjsah7dpbn7rs1rei6gx
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796895738-279125
X-HE-Meta: U2FsdGVkX1+x98pwZJv3mQmgzoECpV91knV87wKw7JwB8GNBC/+3Cn6arWrCqXx46p1fajk+JoBr0jyTG8c76baiNXJDeP1zxBp1ksmc9rulTbXKXsns+4EuXuzTDyNBX0PdE9tdQl9O7HaTvgvULvmUJhp23Igulr4xMhM6QD/ybV6vP51VwmTrL6xYWyQAPVZIePQBz0C1yWkjdk3OXC3V03wy3F0/xzWTmAVOO6J5ovoReAyZq2idWAQ22JZV5ub0dOR7cf/ZuaTdoVA6xmdocCFmEpew9vb7Oh4u4A5vHSN07py74Uw0dKNATb28tvI70Cy7xcbZkHjw5CNfn1VCdideaszjN9oOORwXeZVAIABwdzsx+QfpLdINEjqhJiDE9pHTjTp3QKihHeKrOqwxz48nM3RRqyQHg7voFQp825D1D9d0qR2TBm5X6x1cx6hVes13pm9A+xPbKdfZV7scWS/O3rIW3Wo+TFmOhH+TL078Dp/rvZo9BYDT3W0Kn7pPk9JZuM4FeHaiKaDl78q6o7XMhODr2L7O0nqrQgFuMkaQKDhbkIksvVj/0Q126Wpe6Ju6wqPdL0QKCFnxZI9HRN4mCXJnE/83KxR540T6+kwZcmEl4yT4A0JGTvQ68NPPHcUKPE3GBPnkmAyy5pQumr4CZ6edoP1YThxohxhe42gF2p6zQZ/jWHDLpEAxLXJlvo1mvK0octtMgcED0zlySdw1g1UhegqrT1i7AMc8yqUDkIPtE3ScjIPxVhrDxnNlNPTAn4tIeV+WILmifh212IrKXZIkC1pSUqR12RhGJAR+0DHtKP+ckdWL/yZwN1zKxVLvIIi2+YOFxxk8sgrPjeC2TXecKWfNxba8QiW/hHCfbc7x4CEPYBJqOcA6wH3Lt/5OGSfCefXkyhyG89oPByWp6AcWL1HXDEPERWHx5D7LZJHTLARovBr/q8bgg8UrEPkMvmPEy3XgaXI
 roEkDePw
 6h5MHAVTDt89HcHJa1bnDcJEXEA8NNqx0FLECmxEDX/4eDpAnHNRdLZUnmgT9IH4i/Jciv9JY9RHM/Z7I2zPIzvDrsJJ1uoXubdNk5ch74AydDXW9QdlVCWs246Hnimps8OMhHpM40ecmVC5MVj1N2aod65Ch8wVz3L3aWoIaHBYPjzYgKSTmd2yaatVHhmjwQAnoXJ8MypkyGFAJ746lszK8MjGYFZWuhkm4JNQSO9I95zES+ljzywlzj58j+IKQfJCdkyqE6oBjHyoxsnVBGLTCrZ4CVitpjVv5a0Zi1+YygCAa74mnNE+8a0ImtoBaVkkf0dl1c60TDr/rzumiqgW3CEJbXIn8T3dgmVhkuBrE+lyodxW5SomuuMUO0ZJiRFkCbbaRmnlroUavu2EqhF7mmi8lf+Z9JjoCzZJlMYdvyFKh3cjQNoIq9hAZw+fWf8DvFYnaZXow5Wqu2K4yN7Z/ZjG8Ra/VC4DhSlWO/ipO/4TIIYkKBT1nxkHZw6D4+eK0SvYAxSGl9vzL7L1TRYbH9bDP94k8v7XWTQrSXtk9so9AJD4WDSfgGQaNu/OkvCyeWCs5bZDeLTzjES4aco/H9jVxYDJxXISOmr8NvA8Jzo8UE73HBLI+adPYvpVP72qCVQOCNqVcf9WeBymXD9W4MhOydYOD2okPYpi9BBFO14+7+qcaulgK3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

(thanks Nhat for ccing me!)

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  mm/zswap.c | 23 +++++++++++++++++------
>  1 file changed, 17 insertions(+), 6 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..75635319314a9 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ct=
x *ctx,
>                 return -ENOENT;
>
>         mpol =3D get_task_policy(current);
> -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), =
NULL, mpol,
> -                                        NO_INTERLEAVE_INDEX);
> +
> +       /*
> +        * Avoid OOM kills, reclaim will fall back to other memcgs or usi=
ng disk
> +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> +        * randomly OOM killed from writeback.
> +        */

This comment could be a bit clearer by explicitly stating that only
non-reclaim paths can cause an OOM, but since that's already in the
changelog, it's fine.

> +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_N=
ORETRY | __GFP_NOWARN,
> +                                        BIT(0), NULL, mpol, NO_INTERLEAV=
E_INDEX);
>         put_swap_device(si);
>
>         /*
> @@ -1121,7 +1127,7 @@ static int zswap_writeback_entry(struct swap_io_ctx=
 *ctx,
>          */
>         tree =3D swap_zswap_tree(swpentry);
>         if (entry !=3D xa_load(tree, offset)) {
> -               ret =3D -ENOMEM;
> +               ret =3D -ENOENT;
>                 goto err;
>         }
>
> @@ -1233,9 +1239,9 @@ static enum lru_status shrink_memcg_cb(struct list_=
head *item, struct list_lru_o
>          *
>          *    Temporary failures, where the same entry should be tried
>          *    again immediately, almost never happen for this shrinker.
> -        *    We don't do any trylocking; -ENOMEM comes closest,
> -        *    but that's extremely rare and doesn't happen spuriously
> -        *    either. Don't bother distinguishing this case.
> +        *    We don't do any trylocking; -ENOMEM comes closest (e.g. whe=
n a
> +        *    memcg is at its limit), in which case retrying immediately =
is
> +        *    unlikely to help and the walk is stopped.
>          */
>         list_move_tail(item, &l->list);
>
> @@ -1262,10 +1268,15 @@ static enum lru_status shrink_memcg_cb(struct lis=
t_head *item, struct list_lru_o
>                  * Encountering a page already in swap cache is a sign th=
at we are shrinking
>                  * into the warmer region. We should terminate shrinking =
(if we're in the dynamic
>                  * shrinker context).
> +                *
> +                * Also stop hammering if the allocation is failing (e.g.=
 hit
> +                * memcg limit).
>                  */
>                 if (writeback_result =3D=3D -EEXIST && ctl->encountered_p=
age_in_swapcache) {
>                         ret =3D LRU_STOP;
>                         *ctl->encountered_page_in_swapcache =3D true;
> +               } else if (writeback_result =3D=3D -ENOMEM) {
> +                       ret =3D LRU_STOP;
>                 }
>         } else {
>                 zswap_written_back_pages++;
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

I agree with this change, so you can add:

Reviewed-by: Alexandre Ghiti <alex@ghiti.fr>

Thanks,

Alex

