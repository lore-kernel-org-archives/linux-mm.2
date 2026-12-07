Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB4C1606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DCUu3BrN
Received: by kanga.kvack.org (Postfix)
	id EC1546B05B1; Mon,  7 Dec 2026 05:15:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E99066B05B3; Mon,  7 Dec 2026 05:15:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D87A06B05B4; Mon,  7 Dec 2026 05:15:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AAEC96B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:15:13 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 30EE080320
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:15:12 +0000 (UTC)
X-FDA: 85516779264.06.53476A8
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf12.hostedemail.com (Postfix) with ESMTP id A5CB14000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:15:09 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=DCUu3BrN;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf12.hostedemail.com: domain of "prvs=08016d3d25=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08016d3d25=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796638509;
	b=o8va0l7od4ez4yD2vOqRH/Am1xv6uCD3nt+b0m6vhqkeCJ59f3tC60SC2aPg7kUTO+W4hu
	vTadJYt/FtfC8JhCt73OmNGCUsrgJRZ4JAIREORlc6ydip9V4sxCkK2emCMKir+ScmduvF
	YcHM3SIxgH5Y37cSzmATlhKULX02UVI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HBQJhy1E2qoXRNSMdN9SghX2NfuRwbz9HV0RRcRx5R0=;
	b=hg/E9JIAJdV9I7gz6DEEbr+U0VDsR+4iEOnsiWZi1zrrAkp0/3d6GqepBt7sCeU4hyZ7Sm
	+VZlRSwkDzZyr2udxQCZekjJiElqilitZbK+fgcykdigetO11V3BHfBqawc8md3meggL/K
	lXz+KuBQUnywhQB0QNx4PWjmLMptU7I=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=DCUu3BrN;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf12.hostedemail.com: domain of "prvs=08016d3d25=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08016d3d25=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76iZCx3429946
	for <linux-mm@kvack.org>; Mon, 7 Dec 2026 02:15:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=HBQJhy1E2qoXRNSMdN9SghX2NfuRwbz9HV0RR
	cRx5R0=; b=DCUu3BrNkuhJxRGHIPE91mS8xJPJ6Cliw2BHTRzOGRK5IJCd4z7JC
	PHeJ8eYZUB0Cs3ugK8bLXEB2FPui+mIfrGj2RFmnxdH4LJEgJdK0wb/PJEmvG1iS
	2zAvYP9bz3y6b06lH/njIQrZfzdv1+5rJMPrv3I8/gQC3N6G02DL7dbWzs0xUtKE
	ueOxmdhdNcpifLZvAJ2ycCjv2taG7Qh0XS4jMu3zdBmlicXUcxK6CmipTvmMC86+
	oyN4KJJ/e4vTfXLKEeww2iiPuqk3UaHBSjmJSnr7Wfdk2e2kYTHTy/eXmX1mPiDs
	Z5XaCwDpLtEt8pP4cF9jx0iNJhgQj9EpQ==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jchaaftk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:15:08 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b5654ad27fso1943300a12.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:15:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638507; cv=none;
        d=google.com; s=arc-20260327;
        b=sh3IxoU2hG4Kv7j4SaSSxKK0rKuuP7uEdhJZF1jF4xi9DJEcgDtsPUuqyxzxa7JGkI
         r7hWt7XJ5zqMjOIRks62aNM7a/+jgNtlAQw5/SI7ra8OQ9b9LQFSZHVLxsRZhO30IJsA
         z4GSH/h/pQONVnPO3CVBX1JZwDHgkpTtKJkNyAAe9afWol3Ph05+RyKcCjnbIaB0giBk
         kasnNXYo5kAbFCTzs148ToBYQ2qmP5D1kROQJSX83zJR0vXeqXOTErqQUC4Gj1l+CEh9
         VbyzirBbuK6x2xaKGlgiFStzvMm/1zm7Mugxnp5/VBomMZbM/51KZR6r+JyhNgrhKjxN
         ibXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=HE57eWe9WbAqjY/xOMD2ywOvcLu8+9t9Y6er8xGH2F4=;
        fh=35VtPJBuvRcx+JBasITHD0su1YPxU9Qz6WRSsIFn7Ao=;
        b=HZw1OTiW/4HPonDKysAZuS/PMaI1mWEamzN3qipe5XXaQ9YYcVKN/rCNAHqpfPTfRE
         /53FvtDrAoToyeSITai5a3o6w/G50p2QPB12tUbkBJ3iI0BLeVJJei/nHZAUJSRnEGRg
         rGSR9CDd+665ofKyq0N9nRH7uRw3ZbDhukSGEL69FgKpRQ/vHMBnn8fC3BXlw2ezd6Lw
         Iq/KNudWQRjBiVW24SqSlJYmBoyHIBGtiC6l1qSrNKfH+9e0r338IOnpFdeYtMo9zdky
         KSTw1pD0/5/dJPggOSk840kxNknsRIFm0AI1q2+YZDEvPoS3OJXdZ5Yf/2KlXOsJIcrx
         giEA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638507; x=1797243307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HE57eWe9WbAqjY/xOMD2ywOvcLu8+9t9Y6er8xGH2F4=;
        b=hZmZMgQ6UwxHQUfBE5sn2xLAwA1EHdFseIgtb/vBwRnT/rFQF8TiiOGYeHIu5XipsE
         YlczhrJtsPaA9QyBykrRVbckrV1YSMza5DrhZtbbJmwyCV5sBKF52GZ0D20w7pV1yudD
         FUlO5RlqTLfzgIqi46jayTdwfd4qMBeGOmqqN8iUHcEPeSFdkmwLZEyb0n0HGb4JKiG2
         AZNH+jV+OReo0wBsfAkLQFvcCLkL1yfq3+lYH0bieL/noze4LpdUMsw5iuWi+GVz7Ac4
         MweYo/8YfOPeC509K+UkFQ6RS2KP3R1Q355BCsYcpisQ7reYPB2x25YpReAS+ryyWDf5
         lwkw==
X-Forwarded-Encrypted: i=1; AL+hErGjNS2El6VFKfAT8ze00bjAg1q3wS90tYte4Y4C4vy/9Lvmm2O61D1qB6vf1IzId3pPwQsGIbXV9Q==@kvack.org
X-Gm-Message-State: AB4q+uEVCEKwerfNy3gubx1Lapm2TJ8pgZcubLu5rZGJLxm/pLxt3jWy
	gs8sju9ogKBhPx9qPsQzNRMaNugq4StEZoYhXghUqcRPplnnOggsYAdJUyf1c64cjjmDr0km5aa
	i2MBUa3RF3g5WsOtrOSX4CJpaYERzwU9jT1NgpNG8Ms1/7UlnuTuUMPB3W1JbHksTjvX4/XZSch
	7dO6Zt/11/Sh2d1fFVDq4AlUKW9Q==
X-Gm-Gg: AZFdTZdTgRP0zZLLHFLcF30vyKqdPBnq1PKbZggD8YT0Ci8iqPSVTY0VfUQdV6k/+8T
	lCpHuXrtsmNxwCO60C0Sw/y2n9otr5NOYuaE4oPlMSsaQpQ26mUVoS+bH69HH8SCojW5WakBocK
	8t4P3XSouSavkBEaNPPsHIfn3xZRtcf5JyaCP49SbitKiuFR+ciyFudAcj4Vk9C1Gc6wZhDFrTC
	vV3uNXIVHN+Hp77EQ==
X-Received: by 2002:a05:6402:c9e7:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6bcc1c0ce10mr5898582a12.26.1796638507159;
        Mon, 07 Dec 2026 02:15:07 -0800 (PST)
X-Received: by 2002:a05:6402:c9e7:b0:6b7:9ced:824 with SMTP id
 4fb4d7f45d1cf-6bcc1c0ce10mr5898547a12.26.1796638506684; Mon, 07 Dec 2026
 02:15:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <20261204031611.7827-1-lance.yang@linux.dev>
In-Reply-To: <20261204031611.7827-1-lance.yang@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 7 Dec 2026 11:14:55 +0100
X-Gm-Features: Aa3M54o2CiduXug5fdNwPtSQvZY0qgFs_hLZdAsyWXWBcMycoMLE3o_ELMb8q8U
Message-ID: <CAEmasaXsHLFX5yUsmFmiVMMy+A2R7ZsYmcUW5v8PqTSqvuuL2A@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Lance Yang <lance.yang@linux.dev>
Cc: alex@ghiti.fr, akpm@linux-foundation.org, david@kernel.org, ziy@nvidia.com,
        baolin.wang@linux.alibaba.com, liam@infradead.org,
        nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
        baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, ljs@kernel.org,
        surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
        jannh@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX9Oy4zf69EybE
 n6qvrodXinFK8GdUQ5GUl5FNtBd9BQ5HjXLia2/HPmofIOft6OSCxm7EYLRAITQvXjKWji+acDH
 0tgH577Rm/waoZwTvfsBVqjStjVpdVt+Dd2wBZscQE1Y5eHIbsXmTOrDuDoIuUoKWG80A1JmGrU
 4zco7lU12RB87Y8eglgzOzuX7fo998ya7yIz8KvYpcdLNB8ctTulFG93RMCq5b6gOkEcry7ECzk
 i19wFzyDR4Eccbj9l+0XqGhs3GkvLs9leLBG64Q5cIBhjQCpBf3tXh9mjvhA3o59ieYdq8XdJFQ
 YgqVqd1li9lddsG/V2NLIDYRmUyTDbJttw/lgYveOwez87cvldUt17ejFjLkqQ4bgU9CwEOchuu
 bBM/K205rdNZ7OHAkR2T6hnB4vBq0JpcmGYovIFjCqhAJ5JBJyXTwbf3qULf7d8kkryYguuDml1
 KNqbP1VG/i5C/Uh8/mA==
X-Proofpoint-GUID: tGJYGPvAHzfq9nfDgyo-96rZcc-SKWLu
X-Proofpoint-ORIG-GUID: tGJYGPvAHzfq9nfDgyo-96rZcc-SKWLu
X-Authority-Analysis: v=2.4 cv=OPqyTiaB c=1 sm=1 tr=0 ts=6b16872c cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=rkphG_ADZ9jF2knf3u8A:9 a=QEXdDO2ut3YA:10 a=VzYV69SsQLkmnS9OQLw-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX12fPABpLilXu
 YLrw762dFWVu0T8V2zDOyjcyWoF6ttdA3SGtAfFTicN01p/3BUWfB3Y45kgzAQqZ0+TubqWfd4t
 KOFFBqs6hYhYcQe7nKJwAgnen/cqHjo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A5CB14000A
X-Rspam-User:
X-Stat-Signature: euecjgc7qk5n95ph6641kw4td1u6zo3p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796638509-185731
X-HE-Meta: U2FsdGVkX197duwkoMMLhqAZjfnmdAXGwMhuG5GtUnDHNrGcIrog5fK/5e0LCFqJSDOmP+bmsoqySnAeUraJwPdik9FZ7X5W4B+388Ass/NnrKk2eTkV73jXPa69IvVWuewCuIhtnCK3g9CH6cwQQPTyvpj4NEpenYX5NDU4BWRHBmMSGnsv1RrdKVYBYfg+DGRoX9M7riPg5OQTnUJmL2gQIZEuEnp11spMY6d34ijyB7lh86I5MGsZYNghtxuaCDLtUl8iKJhRWYpwz3HUOMb2yghsi8c0aRzND8C6Q95MndtsfSfdnTy65YlTjdb7rGgoiCA+MGbqI/zE46U9akAOg/Zvj7dlIiDDf8PphDq8DAZDrRSAasbNpNFhqNMfugkJVAwTtpGXKfQ3PvXMSvfuPJ31yyNkCdBtcsMjj6DuPfwQnIeeiHAKOXF2XHka8V7Wm4Vb15SKM7WGRc+4Ijtyv7ISZAiLlyn9n2T//x1M7JKISvzQh9hizP7cXbqkYLEZWdY/yqR6doV6bBQ6p8N88vJUARtBTrlJUFMKcXWuFAllVNyGdM4OxFuzQ6eWkiatrRLq1ApVzS0CVGxXc4tke/epvFGB3LYL94lSYL2mpWf62gqil1bImbeQ5idLgso4bK6pFVD6cJuagdgNwh4Gp048eJqj8q6e+taInCDfLyOyY8Vwzxr8Pf5BMeIKhZTS/b4Mzl9S51iM7FfAmSzGyEYqoyttyrfIXqevxPhQdrMldKt6yatoYx1tMLI1PMTXKLaaYH05rjRWVC08XbJD8byhCCMyzWSB/UviTHWJsW+n15mo1vf+c+yad6ZgCc5VbIUO7EZEHPEC1GbACfdq8mzCJiY9JaOADQXKBrxSivEZlUo28faswPN0ht7GX158w9bxVmZnYrJ7t7y9sgSFy5TyjTS0ILEDmFBOchEEOfh+Luk8J9SwxR2M9xnVoAyPA5njiG/QSP56hii
 tAUIuWbj
 gafwkg6yufzSRC+p8MknoMTvmm5XYR51fOdsVQk3m5TY5YqqVvR2oi2eY3/f2FVYjiPPgKLYhy40TR9OmBxCFCxCW8jvOt5CEsdDJy9j2aUxFAMyhSdsym1H4fRzpKRkiZQO+JkJ8o5sMH+zS7sUE4gruuL8zW4IjPSBj1oDBviZe+WuP6qGXLA07bbpAFp/vL1L/eRDpUkCH2uF3OrRKCYLPbceddS34ArA/WGPeSIXpkzLxshuDIAzTDyfMbiwV2xBGHn2wMFcl1Dx9v6yvnhvFqtzNxoIlRwXZACxFXpHCxMLNmiiNKgvJGOapKAbeR1GCSHVegdH9JCdKlmMlDIQsQe9Qe+K3qTQaCDnrpPm/aOk2MqtfOAZnFW4/A4KXNlq8V6ipCc4AGxLHviFVAalc41yFvqry3d0BBP/wQI8R41sKDU6GkRnOwZEtFpub0kykKCQsUSSj1Sz7IcuCRu6l1v+T/eGbtaQBSlFjdnWpEpXRaTcF3FjzpXc3dmU4L8JuJcMqnvHke1Kr8ozow5t1rwKNMTOL+yHbodGepFZ174rKU9Vbu15KNIWNL5z/XpWmeVxpXCz4skSPZxGegB3yym463rA9YIFN9X3NNj0OelO7nnuaMRB91lSvpfddGjrE05Xvg6YIBfBmaQx4CvkOTRZx9kJ9FOBkVKhjB8KDJAApnfq8sCh7eA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lance,

On Fri, Dec 4, 2026 at 4:16=E2=80=AFAM Lance Yang <lance.yang@linux.dev> wr=
ote:
>
> >
>
> On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> >MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> >the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> >stays allocated and charged as a whole, now partially mapped, until the
> >deferred split shrinker splits it under memory pressure. Until then the
> >process has lost the PMD mapping, and the TLB reach that comes with it, =
for
> >no memory benefit.
> >
> >Besides, a THP is checked for being underused only once: it is queued on
> >the deferred split list when it is created, and the shrinker drops it fr=
om
> >the list for good once it has found it not underused. A long-lived THP
> >whose pages are freed later is never looked at again, so its unused memo=
ry
> >can't be reclaimed.
> >
> >When the underused THP shrinker can reclaim the range later, zero it in
> >place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
> >mapping stays. The THP is queued again on the deferred split list, so the
> >shrinker looks at it again.
> >
> >For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no long=
er
> >leaves it partially mapped: the range reads as zeroes at once, and the
> >memory is given back when reclaim needs it, once the THP holds more than
> >max_ptes_none zeroed pages. Below that, the THP is not split even under
> >memory pressure, where the partially mapped THP used to be split: it kee=
ps
> >up to max_ptes_none zeroed pages, the waste khugepaged already allows wh=
en
> >collapsing.
> >
> >The range is zapped as before when the zeroed pages could not be freed,
> >e.g. with max_ptes_none at 511 (the default), or when anyone else may see
> >the THP, e.g. after fork or through a GUP pin.
>
> Nice work (looked pretty good at first).
>
> >Results on a large production workload (THP=3Dalways, max_ptes_none=3D0,
> >allocator purging with MADV_DONTNEED), same allocator configuration befo=
re
> >and after this patch:
> >
> >  THPs and memory                       change
> >  ------------------------------------  ------
> >  THPs partially mapped                   -97%
> >  memory mapped by THPs (AnonHugePages)   +29%
> >  underused THP splits                   +145%
>
> Emm ... some work may shift from workload threads to deferred split, I
> guess :D

Partially mapped THPs do turn into underused THPs indeed.

>
> Afraid overall host CPU usage could go up even if workload p99 latency
> improves ... right?

I guess it could in certain workloads, in this case, cpu usage did not
increase (kernel cpu actually decreased ~4%).

>
> >  PMD splits                              +10%
> >  workload anonymous memory              +0.2%
> >
> >  Performance                           change
> >  ------------------------------------  ------
> >  p50 latency                            -1.7%
> >  p99 latency                            -2.3%
> >  throughput                      within noise
> >  dTLB misses per instruction            -0.4%
> >  IPC                                    +0.2%
>
> And yeah, I understand why you want to keep PMD mappings intact. Some
> workloads may already rely on MADV_DONTNEED zapping mappings (a partial
> discard splits a PMD mapping into PTE mappings).
>
> FWIW, An opt-in flag for process_madvise() or a new madvise() advice might
> make more sense, just saying ...

Thanks, I'm exploring other alternatives!

>
> [...]
>
> Cheers, Lance
>

Thanks,

Alex

