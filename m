Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DB1F606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adpXhq0P
Received: by kanga.kvack.org (Postfix)
	id 26C5C6B05D9; Mon, 30 Nov 2026 12:40:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 243AD6B05DB; Mon, 30 Nov 2026 12:40:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10B896B05DC; Mon, 30 Nov 2026 12:40:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A2BB86B05D9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:40:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC7FB80B37
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:22 +0000 (UTC)
X-FDA: 85492499484.30.3C6E33F
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id 18A97160008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:20 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=adpXhq0P;
	spf=pass (imf08.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060421;
	b=uQmyxtbIo9qziqNCK5B23C8wA/nnNx4SavDVRSLuUgHmvsJpOwHT+bxcpCgj4tjzuX7lFx
	DY1bwKGpIzkUPmT4qSbm6nFJ9UoGQr7H3k29QDV6cPXSyBcUos3vMNYgFFSEAOT4bEJLva
	WXN8QyjYzY5uUtTKq1LP50bbv0T4gwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
	b=5Fmw4pbdh/o1U7sKVziDjbbGuypakzT73gNCmH471Hebi9BYsV5AIu+zEwvfWZSTB4Yvh/
	r5vZ0mFDfpFeiJLBZ4LxAO7asuVDDnTbnQF9lFY/+F2c6ZWUjoWtl6PdrrOjiD4k5RcK4a
	aOMZ80GGa3n7H9QakTxe98AfIoTAOl8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=adpXhq0P;
	spf=pass (imf08.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5361e313e63so151002401cf.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060420; x=1796665220; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=adpXhq0PuWOWz32lzPJQPMRbj2U66TW0SaOPt8Dr6/s1urWQ4skP6circTHYg2l4I+
         LmquirPuQEtVQ+6fff1NpMIhHh0LdPhni0mOE1U08ohH+qizn4X2YmnpRygujd6Xx4uz
         3i4xXwpAORYGyUH83HuR5w9SBmN31F4xOtkwiY+hkvLXT7rtE8RRh+xGNKenbma3nB5A
         mmgeH2tZXKneiJPu+t9/GUpHbmhOSidOgT50pr96sWEZTL1jVeXwHA8JAoTPYLiTC5JZ
         yq211VAQJTs8wb0+2RLcokkpFrwmzl0yGUS+Png9ckJvWtddsGfepnlfighgfWzUupP0
         eaQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060420; x=1796665220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=Ofe1L3QIRJxlcc+f4NPmYmxG06mdNpzCuzshD6Vl7fW7sXZiHq59YM8vXB+KwRzN10
         X8WMs9uKlv82A1II9fdpTHW8HBz5RbLnNDdxNc6xqI9yD7p158K6ADc3wCVfCAPHDRsk
         Xb+9QRCyUx33hIOpngFoN6WLyb3JvxcmRL2uw7vxY6Sognq7CHR4pRH06vOzKfOsXMYu
         t6Y/SzZfCg/j7aOt+Iim12PRiurmNg03bsDWqa/XrGdERiZgfAnLAFmkdFwch3pYUBHC
         mp9OC/KblLLM3ap9dEw5PisKpSYqTeQ4+ByFJQcIy4c6lA8J9iP8+LRfxcZUZj0gvx/c
         ErYw==
X-Forwarded-Encrypted: i=1; AL+hErGBj1W6hPqGJyCrmTm/lCtBbOOiKP0NzhBnaWVnh68s3COJT/dTcNX6nWWWjPpa3o0CwPZq0Xh72w==@kvack.org
X-Gm-Message-State: APuU4Z/TACUBvZtADt5V3GX1jBVtMXoPqxU6xQhNdoV6ic6hRL/NbRbc
	4Z7Qd2pg9HU1tiRX3E3J6EHgo75cSy5WlUl1IzuDfac7xwwdb1Dax/UI
X-Gm-Gg: AZFdTZctrnDuC7Z5n10soU+bJuW6wWeD3Ez5/B6KTMvG3E4GiyUIZ6tQCOApSMVMUzi
	t5We2zNTBjPwvNFfHZvThEQ/Yxg9cAIe3S/NPDVubwniZlvcxKOhpGkKxHiP6FJ1S4LeBk2f0Fj
	dvDu9Wzm9YNOoYAHAGvUJEQz6cmegDv/+/4QIwZNyhhLVRDU2N7G6RQib3vrCFuEkUo+RNH2yi3
	AVje6LYOUqWo/S2rO1DExt/D5miN4BbpH5PhJbiQ1ms0XoVYqfFscW4ecaiKL0Ba378QxrrRCP8
	FeBFIrC5xVn0DMGOrxxEWr1BWBCXcyzUBQ30moTYU5wp8P2FP7WYgbOlosKDesgIyj+q6hhHU5d
	EGiZ/AHsqjlj1P4haGQBuis0Gmy2QSKt4H+1BBOQCJRgY0lETEpnQiUN5d6xE8F5Z9cJMQygPfZ
	/PR8wTQm+xMVjFOnk/jud63UEeZOOO+bYyVpJwIQyHgkc1Xcj/7PdYRokE++qYtBD1613PtHGfa
	8f82Iz7lYU92FuunH4W4+HZXc3EmAt87YRbAGKd4GntjjGiHVUVw95SiSMOUe65amGL17BJX4eG
	E23EQBhMzexxeP4fTF0G3ANGIkl1G1Xe4fH0loPXF/bVZZOrbSve/7O8/1mPX7DaJBU2t/IBzsK
	EmKcI
X-Received: by 2002:a05:622a:4d93:b0:55d:324a:81f9 with SMTP id d75a77b69052e-55d76a194a2mr674637341cf.41.1796060420029;
        Mon, 30 Nov 2026 09:40:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc8895beesm110018021cf.11.2026.11.30.09.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:19 -0800 (PST)
Date: Mon, 30 Nov 2026 20:40:17 +0300
Message-ID: <9703937a63f083eedc4b9cb15231f32d.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
 <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 18A97160008
X-Rspam-User:
X-Stat-Signature: 4teaozemtu8jjpcgqtg6umr6mt5dw4qc
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796060420-977787
X-HE-Meta: U2FsdGVkX1+95FYuT2AtTK9z+qEZV8uHdcPHulGYcGD/8jyMQznXIFA3i/F0uJLhY7xyZseCBviAlv6oSjMcTqSChmbFO9uLnkevWk4c6Ab8UX7r0Ij7rrDUpcmc6JTIYIFq7HlMizbpdWkXFf51Vidn7SbE2nrSB8PZ3cnTe/RXMmKcie5yOnIMLEFDVMUwXXthCTYVgVOH5JFGD/hXCpax3GNQ3QU31o9TB1cOV5lQrdehQyja7Ix7whupwRM9jzYTWVU07gs3w+kkmyB5x2Ij75AC88VZ7cigPVtosIq1N32ZH+9ye7605+ZeJM4/dtJF65BSfFS8s3iTdcUxvqu0Kmtkxi4Y/B0sXReXEaNd881lwAVpfGMuFHzSmHiAmWhMZUxblv4erfNiQXh+uLU8d7QjSo83fwky9Ho2LeCsUdLSdc8j6U2hjstxysyh6PWd4ViwnMzbKyvCyPyMPpSg0153bNmMk/a9JpkH+3tjfnquaQ9rH3PWKjgxp9GewBZHhuLuAfa/5PE7f43kXTib23SvqF7Kr24OX5Z5XRQYEv6z2N2ZUu1A+qRFm3zAxqonUJdMDvHbMJApMx5N3rTKa5cYBmyVUDbvqzHwnlULh+UBt57KOoV1EF/ZghLlnhrkKrETHRRhi+WxojKvCFw2yaqfBcwVmETVfOAFhjIlMq3VmyTEAtMcdM9G+y8PhKdMJJhNOMv0nOg3Ofj051SpV6rBpiOzftLVTnuTaYrcEYebdA27h3ZgRThYKxrsbOLXTRdh8y1iWOGIs/+inwQC/v7sKhMizia0JvXAm+TpgB/HgO07QnfzDpLegfHFutwUalUZsi/enxTPraZvLu4BaFamqRsWPnFomchIsGJWsXO5NWolN5OxzXqL+UVm6MUm/LJRNzMgaunt19FzPsBaJ7FtvLcBbQidKPfGtyc3lg1gXatapnkE4USYJDprYt+eqBWWYYC3tnc86MM
 k5YYqm5x
 znFedF1Z+2rd3jUynjp0iIc4MXqO6B5g50zqo0Jn4vapU5nw4cVV9iwziwDvC4FFleGZd+gND4FRdJ00TG47/pLWoMncZoyoIpwF1iOPhzEpz7TZa7QEayrnwIEwYC8tqI+72iCjIwLq92kItgzb5cZpTqvlJD3s0YW0yKBqWfv8k0g8c/pSE6pbx4bbMGHihp6EdE3rz9rljROEw1O4XK5+0leWwpKfVEE0z57xwRYZ+EdsQp4eWrpGrb+iILd+xXtJF1t0QEudc4Z2zC96ngDWHa3BCv6+4nLer/TzEBvqE8+BfBF02y9PKGpNMovOxp/cKw2lrBlguYmRtgAofw+aLpRy3J1OS3AWJPmjw0tTNKogc//jEgKhU8qz0QI6JhlnRxqb1y3lswf7HPVdx4y2VdU/zQIA4dWWr2bihn2GSYFSA3rHZT89oj1H9BVdxJubvJsjA36X2YyRyNb48da0FRNkZ5zAmiPFGcFKNTRYJoyAtb8ddCj1ZzTCJgh2u10e3tcbJnF2ONCj3jlhO7J1qf2tUiNwY83kead1sRmvgqOAhIVat5XapCfaScGauThzGZrHA5BZmpzh3oPvbBURMJVGwqJvyZouAJ1uRPYywj48LNok79NlsFd2u1E+H5mp4JIyJLco5CZsjpJAxDamUjNEGDzo8Jloe+QxZaStz9w978TKMzt+fHCdLAg+XDiATstatRLoksJnmnDRoD5gveF0OJNCTg/kU8w8wKdwxrEWSCFOREu+pKC1IESWl4y6aT/F+X/mYggFogwxivElwVilpYO+FJO0Zsmgrkfchm3y4gr0NJN0P9p3rH5ARKIDG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, v3 uses bool proc_mem_force_write_allowed(void) and caches the
decisive probe results internally:

https://lore.kernel.org/all/20261130173950.41003-1-ndokutovich@gmail.com/

