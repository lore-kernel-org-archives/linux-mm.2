Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65AB0606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWBh0pXD
Received: by kanga.kvack.org (Postfix)
	id 6CC7D6B05B3; Mon,  7 Dec 2026 23:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6549D6B05B4; Mon,  7 Dec 2026 23:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51C496B05B5; Mon,  7 Dec 2026 23:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CE6BD6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:30:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 49163120B71
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:09 +0000 (UTC)
X-FDA: 85519538538.19.8EA4DDE
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	by imf27.hostedemail.com (Postfix) with ESMTP id 696AD40013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iWBh0pXD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796704207;
	b=gOorfrp2oTkJcY1Q4cbwkLV3YQrlVe8v1OMaI3pTLvB6ZPxsBX3zld6k9j1rCErir3zEYN
	JVD1v5M8ubs7iov8MPyOnQdnCcGhmfg8aEReajr6PPsCyl81TgG4DifKFcjM2kq0H9AhcT
	Ye+bYZ/S3U8QD0YNtwm98Nnf8XSP1b0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796704207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
	b=TUO4P2lOor1vPz0/aN5qqb8Wz91H9LjvQN9af7t5jQBok0Lmg33mqSCGEztLjb+iWU0wSo
	TDa4FdQL4HX/Fo68kr/TZMQUzgaRps8OWd/0r02WovOyaNtqdIwiNsLCykOUlr7M+ANE2J
	YOrcjFVPARM3R3U/UbyufMSSXHMWXJo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iWBh0pXD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2613571b3a.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 20:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704206; x=1797309006; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=iWBh0pXDGGVjR757seLuh5VA1QPuISUcxJVD1qDOypi6F/djrn4f54pERi6H9mYoWT
         f1WVandRsPvAuhfC+N9e0YkQf8c9CkECXKVcoUrIXAx3nIhMcxb/4ojCDpCtB86DJ1hV
         HzCoK8pzHu2qtEpZCoRZllE/1Dl5VpyQUAeqX+JLYN9RISaSR+Zo+oqbRD1mjVcfgixy
         j1oDNggB8wAUFqZZ+tFHvI0pOJsHi675za5tpiynFKwvGuO+NEh0ktegdy1u+Dtz9zS/
         8s7cVafRT8q03YbdsVKWf7iwfGMpe8/IJIFP+nL05uVrPwEOUx9F2neSTkU1/NbzCPCD
         Pg4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704206; x=1797309006;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=dmq9r6yL0bR2g/9JHJKwApkwvG+Y5e/r82+GF38xEUjNxnF5TnW5F2srxFP5xxeMVX
         cyPD2JkfSgwPPg0gHaVfAICpWU0RwbXht3+faAVFJj4piTgiEOBtt2uyEz96NdIu/uBr
         mRa7OGorJZ+K/CE/v+ECDD1nNHEiRzBYE1I3MYN/v4U8+tMWRVgqBRRbCRh3UX53OhLL
         OxQWOpaoipbNcktnHIUbj6gmxDI8axRERwkEBboM4m0OOuvViHm0NdfKHlY53G8zzaVH
         M7zNPlU+AO9/mt1CgZ5hAv3ZzUsSpoNpYTMnAXk6eNCUdGZsMpr11k02Jb1VYCpAi+vf
         F2ug==
X-Forwarded-Encrypted: i=1; AL+hErGLnPDt5ajS0yjQd928w5MDy4Z5RtFKPwn8+lppKTJ7sdnV6hHElVRSDijNLqD6R3nqgGlRo5LFcg==@kvack.org
X-Gm-Message-State: APuU4Z+PHaW53rj75xDQEeHJWZT/keqd1cwPfLENpsQ12nmDFUS/6++W
	5MLiGUc1fsrmpIKiZKqdD1ezf9L+EvoDqI8ZBzmNFaUVdPHF/JjRdEjd
X-Gm-Gg: AZFdTZfPyjxzBJ/1AZLvsAw2qlhcm1w4p/6kTAq1ym1X7yVt7HOVslH+xTzGOzC4B0q
	A+ZnNUw2eUyld9ESB4oBxiZbAAECsg6a8ZTUC+qB0BVKZlUzkr7jGRjXrD2dM8JR+w4gito32X6
	zLLjQHU+9KOru+sWblDXhaHzxoccpUqBynXHGL1S6mAyrwyrw+QU1vmxpr/i4AjUYvVQI/5wwaR
	n3IZR2YNc+TjEhvxJXhgFUDv/U+CO80J0l5ggPqm/BUEn1OBd6wskZTA6ZFmunoc/cjM+5o1Otw
	MTHDhqZDUH2MU7EdrMB3gzgg1O3S7LLRr0b3P4RDa+GUYGSY32pHIkr0RAl+QZ003S6Fq9wH5pn
	gv8b961Gx6ZMdQp04EfpGF6Qpt+mmOru5nf5LBOdQYEeSNURMVPd5xYno/gk7gDQ9pxOIsy00zn
	MsDI00QDUFyXF3jxZvgQGZ/jKH5iCH2Vprmh0UuSnUiPLepe+gWETGMM6fdEUMpHGsO/vPP+sqO
	JytagL3LgIwEF4dAXJNxFSWXONufNUtYdWH/k0zfSvLa+ogRBJSDP1vZ6eUB9fm45TYiyBU4K/6
	iusF5uF+FGeUhDxrmM06fkUJQSJ8AEiLyr+Dq3pxgaPmzokKVfZ6IUIC5j2FWuLVz4qnicFNxIC
	P6+XypB4YUDFjmDoprGnmL8qnFrLOK3pGpKc=
X-Received: by 2002:a05:6a00:929f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8de2e8bb411mr11881511b3a.55.1796704206036;
        Mon, 07 Dec 2026 20:30:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7126512b3a.44.2026.12.07.20.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:30:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:30:04 +0000
Message-Id: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "JP Kobryn" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <oleg@redhat.com>, <peterz@infradead.org>,
 <mhiramat@kernel.org>, <jolsa@kernel.org>, <akpm@linux-foundation.org>,
 <liam@infradead.org>, <ljs@kernel.org>, <surenb@google.com>,
 <david@kernel.org>, <vbabka@kernel.org>, <jannh@google.com>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Martin Kelly"
 <martin.kelly@crowdstrike.com>, "Andrey Grodzovsky"
 <andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com> <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 1aoha9e51rqom3sgkp7wbonh7a6uhyjd
X-Rspamd-Queue-Id: 696AD40013
X-HE-Tag: 1796704207-851290
X-HE-Meta: U2FsdGVkX19Vyd8BXMlkfKlHzp4SNM/9wodrYlXIUd6/XxV6s9lGvFD/B84v+24HLKYDNH7qdKB68bJx9ss0Lo9RdGOJVi3lVJohNFNkC/FiLvc/JhnZlIe3xr5bLpMatKun3Y0a8mCUhbZg0savBjdA8y7PL8GASkmhK8Z7w5v5AHn0LQM+DWmqye9aXl8vApqgJG/zg5622H41Bs+zdsvMuPHOwoDY0Y68GOpYzSvk538DdT8mx/G72BI6qEMn2O9cDfSbNA2cfwdPxzejF79j3ZTO2V+7/pdnsFJLlffE7yOxL0A4dtEOHFt9SuH8wxuClRZ6V6juNTtMr/jem4FRINjUMjXaD06GbkjomBFwqBDA0PKmSiF45zi6d9cA4Fl6gBmA5cTwGzCSy2cvZdljBUtajly8GHnL1Tw6U6JtlUkFfJxzMO7Bu7r2OrjqzfOXaj7Ka9/iSEFr70N5EEBdIVcSzHV1w5zuhKegqrIDW6RCbrNcYR4pUxO/lGT+fnKUdwKz9WkEDf1pZRXphrmb7t59nG170D4vKFRgq2/EPp8KfFoxX+b2ilDydTwKN9/vPosDlpthmKByq3YV0uX900j4nFWU/3iioTHEKmdv1n9Ua2o8sR5XgzS3jUSK6GDmhOhzQQfBC83MEa9jWS9xnX8TyQ21tWWZrD2W27IR+bW77cIIVwdEjiPY5rjMmlbkxTLHccyL3Bf6ybDaL19tKFCj1wdrwJPEEyVKrLbGmXzfuS1FZqqJ1maaRxIlYg/tzcTtLGeE1YFB9leyFWjAzB5dzLs0+cvdAcN1X7sX0wykxWUBQ8yG9y1OBvdBkW145vB7PiS4mMMOb7xfQZdUwSR/BqTi8BWwmK4cJDRyaTBod09ud+vAbEcjBk+KlNnvLKRNnawu6SrD5GFDN4r3rokFxX4Poy4h4EIbQNjJI1zcyINhk+7uI6pMlhB7LzdleVc6lc3RGnU+YfJ
 89KkK2tt
 65hP0R0OYgKEYq2WpWMnr6/4Fyl+d4dNt3CFvCOxnUg8WNT6dvwwNCOQnKZKGh+nweyoSpfGg1fF4wkP/a7PpF6HxzprDB4cHLf6jNHFcafuyENY52XXU2ndHhrpPOh25oY3z6rHrYlDol2AzdmQDvIu+hdmOdFY0qU10ieZJM4/9lFaObyOGUCcbVJlIP7MMX/l8y8df8Kl38YU7HXpTvFb0eiOT2dHvJL/uHyzoi/lNBJ5P2dp1AtqTAJThR2xM5KyNYS5sXU2v4Up5iqEtnXz5Ra6ZJQOQ1Gx8OJcw772CRrE2Qj6HC3cVIHP7Xg0SkRlQxbuY2uU6DJZaW5h+R5LxakDWynjA0juLnegvHTYrBl52Mr+Nr/jEJNdlbGSZqGmU4vMwFSo4EYX6KOXVb4wD+O6jfQMxV3mw+C0+W6376rc5pKMuHg5Pq0epRwF5RJ2kFnv4Blx7YOTUo1SzaGF5dR74nxGghAlm10aENXVvDFTGEfo06vnPDfmWhlRiuiv/lL/brNNqdeMWO5JSgggb2LTC6ze7Rxx3CgJn7dPFp2XYCF2iUAeN7muW1SsXxR2RHyOsrX1tFXQ/lj7GgxV3jHmuWHlqnZR0Yijj7ij42Y0h1Av8DwpYdeueao6Dwn1aUhNkUZfdyUBH7vDcZZW1B0rh/i2YRWVnB3v1PVi/yTUTCVYVuWGMMo4JGu6cBBtGZnpxzr9UfPDlDkl7VbjUFaNN/1eFIVjEna9SgF0X9I6+6o5JM1rFdvZDwmbYUvFae+Xfj2MK9uhBNis8eHZusO2wKKMgFDZY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
> Are there any plans or would any help be needed to move this series along?
> I wanted to share that I tested this series as of e34ea5098071 on
> bpf-next/for-next.

Thanks for testing.
I didn't get to v2 yet, and you have the rebase already,
so pls take it over.
Don't care about authorship. Feel free to tweak patches the way you like.


